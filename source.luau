--============================================================
--                 C L   S Y S T E M
--              main idea, keep in mind i made this just now so expect bugs
--============================================================

local CL = {}
CL.__index = CL

local HttpService = game:GetService("HttpService")

CL.Windows = {}

---------------------------------------------------------------
-- Window
---------------------------------------------------------------
function CL:CreateWindow(info)
    local window = setmetatable({
        Class = "Window",
        Name = info.Name or "Window",
        Tabs = {},
    }, CL)

    table.insert(CL.Windows, window)
    return window
end

---------------------------------------------------------------
-- Tab
---------------------------------------------------------------
function CL:CreateTab(info)
    local tab = setmetatable({
        Class = "Tab",
        Name = info.Name or "Tab",
        Sections = {},
        Parent = self
    }, CL)

    table.insert(self.Tabs, tab)
    return tab
end

---------------------------------------------------------------
-- Section
---------------------------------------------------------------
function CL:CreateSection(info)
    local section = setmetatable({
        Class = "Section",
        Name = info.Name or "Section",
        Elements = {},
        Parent = self
    }, CL)

    table.insert(self.Sections, section)
    return section
end

---------------------------------------------------------------
-- Toggle
---------------------------------------------------------------
function CL:CreateToggle(info)
    local toggle = setmetatable({
        Class = "Toggle",
        Name = info.Name or "Toggle",
        Value = info.Default or false,
        Callback = info.Callback or function() end,
        Parent = self
    }, CL)

    table.insert(self.Elements, toggle)
    return toggle
end

function CL:Set(value)
    if self.Class == "Toggle" then
        self.Value = value
        self.Callback(value)
    end
end

---------------------------------------------------------------
-- Button
---------------------------------------------------------------
function CL:CreateButton(info)
    local btn = setmetatable({
        Class = "Button",
        Name = info.Name or "Button",
        Callback = info.Callback or function() end,
        Parent = self
    }, CL)

    table.insert(self.Elements, btn)
    return btn
end

function CL:Press()
    if self.Class == "Button" then
        self.Callback()
    end
end

---------------------------------------------------------------
-- Slider
---------------------------------------------------------------
function CL:CreateSlider(info)
    local slider = setmetatable({
        Class = "Slider",
        Name = info.Name or "Slider",
        Min = info.Min or 0,
        Max = info.Max or 100,
        Value = info.Default or 0,
        Callback = info.Callback or function() end,
        Parent = self
    }, CL)

    table.insert(self.Elements, slider)
    return slider
end

function CL:SetValue(v)
    if self.Class == "Slider" then
        local n = math.clamp(v, self.Min, self.Max)
        self.Value = n
        self.Callback(n)
    end
end

---------------------------------------------------------------
-- Save system
---------------------------------------------------------------
function CL:SaveConfig(file)
    local data = {}

    for _, window in ipairs(CL.Windows) do
        for _, tab in ipairs(window.Tabs) do
            for _, sec in ipairs(tab.Sections) do
                for _, el in ipairs(sec.Elements) do
                    data[el.Name] = el.Value
                end
            end
        end
    end

    writefile(file..".json", HttpService:JSONEncode(data))
end

function CL:LoadConfig(file)
    if not isfile(file..".json") then return end
    local data = HttpService:JSONDecode(readfile(file..".json"))

    for _, window in ipairs(CL.Windows) do
        for _, tab in ipairs(window.Tabs) do
            for _, sec in ipairs(tab.Sections) do
                for _, el in ipairs(sec.Elements) do
                    if data[el.Name] ~= nil then
                        el:Set(data[el.Name])
                    end
                end
            end
        end
    end
end

return CL
