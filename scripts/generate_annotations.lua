#!/usr/bin/env luajit

local SOURCE_DIR = arg[1] or "doc"
local OUTPUT_FILE = arg[2] or "library/lpp-vita.lua"

local TYPE_MAP = {
    ["int"] = "integer",
    ["uint32_t"] = "integer",
    ["uint64_t"] = "integer",
    ["size_t"] = "integer",
    ["float"] = "number",
    ["double"] = "number",
    ["number"] = "number",
    ["bool"] = "boolean",
    ["string"] = "string",
    ["char*"] = "string",
    ["const char*"] = "string",
    ["void"] = "nil",
    ["table"] = "table",
    ["function"] = "function",
    ["any"] = "any"
}

local function trim(s)
    return (s:gsub("^%s*(.-)%s*$", "%1"))
end

local function map_type(raw_type, known_enums)
    if not raw_type then return "any" end
    raw_type = trim(raw_type)
    if TYPE_MAP[raw_type] then
        return TYPE_MAP[raw_type]
    end
    if known_enums[raw_type] then
        return raw_type
    end
    return "integer"
end

local function get_cpp_files(dir)
    local files = {}
    local is_win = package.config:sub(1, 1) == "\\"
    local cmd = is_win
        and ('dir /b "' .. dir .. '\\lua*.cpp" 2>nul')
        or ('ls -1 "' .. dir .. '"/lua*.cpp 2>/dev/null')

    local p = io.popen(cmd)
    if not p then return files end
    for line in p:lines() do
        if not line:match("[/\\]") then
            line = dir .. "/" .. line
        end
        table.insert(files, line)
    end
    p:close()
    table.sort(files)
    return files
end

local function parse_doxygen_block(lines)
    local doc = {
        brief = {},
        params = {},
        returns = nil,
        notes = {},
        example = {},
        defgroup = nil,
        enum_name = nil,
        fn_sig = nil
    }

    local mode = "brief"
    for _, raw_line in ipairs(lines) do
        local line = raw_line:gsub("^%s*/?%*+/?%s?", "")
        line = trim(line)

        if line:match("^[\\@]defgroup%s+") or line:match("^[\\@]struct%s+") then
            local grp, desc = line:match("^[\\@][%w]+%s+(%S+)%s*(.*)")
            doc.defgroup = grp
            if desc and desc ~= "" then table.insert(doc.brief, desc) end
            mode = "brief"
        elseif line:match("^[\\@]fn%s+") then
            doc.fn_sig = trim((line:gsub("^[\\@]fn%s+", "")))
            mode = "brief"
        elseif line:match("^[\\@]enum%s+") then
            doc.enum_name = line:match("^[\\@]enum%s+(%S+)")
        elseif line:match("^[\\@]brief%s+") then
            table.insert(doc.brief, (line:gsub("^[\\@]brief%s+", "")))
            mode = "brief"
        elseif line:match("^[\\@]param%s+") then
            local pname, pdesc = line:match("^[\\@]param%s+(%S+)%s*(.*)")
            if pname then
                local is_opt = pdesc:lower():find("%(optional%)") ~= nil
                pdesc = pdesc:gsub("%([Oo]ptional%)", ""):gsub("%s+", " ")
                table.insert(doc.params, {
                    name = pname,
                    desc = trim(pdesc),
                    optional = is_opt
                })
            end
            mode = "param"
        elseif line:match("^[\\@]ingroup%s+") then
             -- Ignore Doxygen group tags in Lua hover docs
         elseif line:match("^[\\@]par%s+") then
             table.insert(doc.brief, "**" .. trim((line:gsub("^[\\@]par%s+", ""))) .. "**")
             mode = "brief"
        elseif line:match("^[\\@]return[s]?%s+") then
            doc.returns = trim((line:gsub("^[\\@]return[s]?%s+", "")))
            mode = "return"
        elseif line:match("^[\\@]note%s+") then
            table.insert(doc.notes, trim((line:gsub("^[\\@]note%s+", ""))))
            mode = "note"
        elseif line:match("^[\\@]code") then
            mode = "code"
        elseif line:match("^[\\@]endcode") then
            mode = "brief"
        elseif line ~= "" then
            if mode == "brief" then
                table.insert(doc.brief, line)
            elseif mode == "code" then
                table.insert(doc.example, line)
            elseif mode == "note" then
                table.insert(doc.notes, line)
            elseif mode == "param" and #doc.params > 0 then
                doc.params[#doc.params].desc = doc.params[#doc.params].desc .. " " .. line
            end
        end
    end

    return doc
end

local function parse_cpp_signature(sig_line)
    if not sig_line then return nil end
    -- Matches return types including array brackets like "int[]" or "number[]"
    local ret_type, func_name, args_str = sig_line:match("^([%w_%*%[%]]+)%s+[%w_:]-([%w_]+)%s*%((.-)%)")
    if not ret_type or not func_name then return nil end

    local args = {}
    if args_str and trim(args_str) ~= "" and trim(args_str) ~= "void" then
        for arg_part in args_str:gmatch("[^,]+") do
            arg_part = trim(arg_part)
            local atype, aname = arg_part:match("^(.-)%s+([%w_]+)$")
            if atype and aname then
                table.insert(args, { type = trim(atype), name = aname })
            end
        end
    end

    return {
        ret_type = ret_type,
        name = func_name,
        args = args
    }
end

local function emit_function_doc(out, module_name, doc, sig, known_enums)
    for _, b in ipairs(doc.brief) do
        table.insert(out, "---" .. b)
    end
    for _, n in ipairs(doc.notes) do
        table.insert(out, "---Note: " .. n)
    end
    if #doc.example > 0 then
        table.insert(out, "---```lua")
        for _, ex in ipairs(doc.example) do
            table.insert(out, "---" .. ex)
        end
        table.insert(out, "---```")
    end

    local doc_param_map = {}
    for _, p in ipairs(doc.params) do
        doc_param_map[p.name] = p
    end

    local lua_arg_names = {}
    for _, arg_info in ipairs(sig.args) do
        local pdoc = doc_param_map[arg_info.name]
        local ltype = map_type(arg_info.type, known_enums)
        local opt_mark = (pdoc and pdoc.optional) and "?" or ""
        local desc = (pdoc and pdoc.desc ~= "") and (" " .. pdoc.desc) or ""

        local safe_name = arg_info.name
        if safe_name == "end" or safe_name == "type" or safe_name == "function" then
            safe_name = safe_name .. "_"
        end

        table.insert(out, string.format("---@param %s%s %s%s", safe_name, opt_mark, ltype, desc))
        table.insert(lua_arg_names, safe_name)
    end

    local ret_ltype = map_type(sig.ret_type, known_enums)
    if ret_ltype ~= "nil" then
        local rdesc = doc.returns and (" " .. doc.returns) or ""
        table.insert(out, string.format("---@return %s%s", ret_ltype, rdesc))
    end

    local prefix = (module_name == "Global") and "" or (module_name .. ".")
    table.insert(out, string.format("function %s%s(%s) end\n", prefix, sig.name, table.concat(lua_arg_names, ", ")))
end

local function process_files()
    local files = get_cpp_files(SOURCE_DIR)
    if #files == 0 then
        io.stderr:write("Error: No lua*.cpp files found in '" .. SOURCE_DIR .. "'\n")
        os.exit(1)
    end

    local out = {
        "---@meta\n",
        "-- Auto-generated LuaCATS definitions for Lua Player Plus Vita (lpp-vita)",
        "-- Source: https://github.com"
    }
    local known_enums = {}
    local global_constants = {}

    for _, filepath in ipairs(files) do
        local f = io.open(filepath, "r")
        if f then
            local content = f:read("*a")
            f:close()

            local module_name = filepath:match("lua([%w_]+)%.cpp$") or "Global"
            if module_name == "player" then module_name = "Global" end

            -- First pass: collect enums in file
            for enum_name, enum_body in content:gmatch("enum%s+([%w_]+)%s*{(.-)}") do
                known_enums[enum_name] = true
                table.insert(out, string.format("---@enum %s", enum_name))
                table.insert(out, string.format("local %s = {", enum_name))
                local idx = 0
                for item in enum_body:gmatch("[^,]+") do
                    local clean_item = item:gsub("//[^\n]*", ""):gsub("/%*.-%*/", "")
                    local k, v = clean_item:match("([%w_]+)%s*=%s*([^%s]+)")
                    if not k then
                        k = clean_item:match("([%w_]+)")
                        v = tostring(idx)
                    else
                        idx = tonumber(v) or idx
                    end
                    if k then
                        table.insert(out, string.format("    %s = %s,", k, v))
                        global_constants[k] = v
                        idx = idx + 1
                    end
                end
                table.insert(out, "}\n")
            end

            -- Collect VariableRegister(L, SCE_CTRL_CROSS) constants
            for const_name in content:gmatch("VariableRegister%s*%(%s*L%s*,%s*([%w_]+)%s*%)") do
                global_constants[const_name] = "0"
            end

            -- Second pass: parse Doxygen blocks and functions (WITH DEBUG LOGGING)
            local lines = {}
            for line in content:gmatch("([^\r\n]*)\r?\n?") do
                table.insert(lines, line)
            end

            local debug_blocks = 0
            local debug_fns = 0
            local module_declared = false
            local i = 1
            while i <= #lines do
                -- Match /** or /*! Doxygen block starts
                if lines[i]:match("^%s*/%*[%*!]") then
                    debug_blocks = debug_blocks + 1
                    local block = {}
                    while i <= #lines do
                        table.insert(block, lines[i])
                        if lines[i]:match("%*/") then break end
                        i = i + 1
                    end

                    local next_line = ""
                    local j = i + 1
                    while j <= #lines do
                        local candidate = trim(lines[j])
                        if candidate ~= "" and not candidate:match("^//") then
                            next_line = candidate
                            break
                        end
                        j = j + 1
                    end

                    local doc = parse_doxygen_block(block)

                    -- Print first 2 blocks of luaGraphics.cpp to inspect actual format
                    if filepath:match("luaGraphics%.cpp") and debug_blocks <= 2 then
                        print(string.format("[DEBUG %s block #%d] defgroup=%s fn_sig=%s next_line='%s'",
                            filepath, debug_blocks, tostring(doc.defgroup), tostring(doc.fn_sig), next_line))
                        for _, bl in ipairs(block) do
                            print("   " .. bl)
                        end
                    end

                    if doc.defgroup and not module_declared and doc.defgroup ~= "Global" then
                        module_name = doc.defgroup
                        if #doc.brief > 0 then
                            table.insert(out, "---" .. table.concat(doc.brief, "\n---"))
                        end
                        table.insert(out, string.format("---@class %s", module_name))
                        table.insert(out, string.format("%s = {}\n", module_name))
                        module_declared = true
                    elseif doc.fn_sig or (not doc.enum_name and next_line ~= ""
                        and not next_line:match("^enum%s+")
                        and not next_line:match("^struct%s+")) then

                        local sig = parse_cpp_signature(doc.fn_sig or next_line)
                        if sig then
                            debug_fns = debug_fns + 1
                            if not module_declared and module_name ~= "Global" then
                                table.insert(out, string.format("---@class %s", module_name))
                                table.insert(out, string.format("%s = {}\n", module_name))
                                module_declared = true
                            end
                            emit_function_doc(out, module_name, doc, sig, known_enums)
                        end
                    end
                end
                i = i + 1
            end
            print(string.format("[DEBUG] %s -> %d comment blocks, %d functions emitted", filepath, debug_blocks, debug_fns))
        end
    end

    -- Emit global constants
    table.insert(out, "-- Global Constants & Enums")
    local sorted_consts = {}
    for k in pairs(global_constants) do table.insert(sorted_consts, k) end
    table.sort(sorted_consts)
    for _, k in ipairs(sorted_consts) do
        table.insert(out, string.format("---@type integer\n%s = %s", k, global_constants[k]))
    end

    -- Ensure output directory exists and write file
    local out_dir = OUTPUT_FILE:match("^(.*)[/\\]")
    if out_dir then
        os.execute('mkdir -p "' .. out_dir .. '" 2>/dev/null')
    end

    local out_f, err = io.open(OUTPUT_FILE, "w")
    if not out_f then
        io.stderr:write("Failed to write output file: " .. tostring(err) .. "\n")
        os.exit(1)
    end
    out_f:write(table.concat(out, "\n") .. "\n")
    out_f:close()

    print(string.format("Successfully generated %s from %d C++ files.", OUTPUT_FILE, #files))
end

process_files()
