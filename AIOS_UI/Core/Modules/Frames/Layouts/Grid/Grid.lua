--[[-----------------------------------------------------------------------------
AIOS_UI
File: Core/Modules/Frames/Layouts/Grid/Grid.lua

Description:
  Grid layout widget for AIOS_UI.
  Provides simple column-based layout for tabular data.

@module UI_Grid
@version 0.1.5
-----------------------------------------------------------------------------]]--

local ADDON_NAME, ns = ...

local Grid = {}
Grid.__index = Grid

-------------------------------------------------------------------------------
-- Create
-------------------------------------------------------------------------------

function Grid:Create(parent, opts)

    opts = opts or {}

    local frame = CreateFrame("Frame", nil, parent)
    frame:SetSize(opts.width or 360, opts.height or 120)

    local self = setmetatable({
        frame = frame,
        rows = {},
        columns = opts.columns or {},
        rowHeight = opts.rowHeight or 18,
        spacing = opts.spacing or 4,
        headerHeight = opts.headerHeight or 20,
        sortColumn = nil,
        sortAscending = true,
        onRowClick = opts.onRowClick,
        data = {}
    }, Grid)

    self:CreateHeader()

    frame._grid = self

    return self
end

-------------------------------------------------------------------------------
-- Header
-------------------------------------------------------------------------------

function Grid:CreateHeader()

    if not self.columns or #self.columns == 0 then return end

    local hasHeaders = false
    for _, col in ipairs(self.columns) do
        if col.header then hasHeaders = true break end
    end

    if not hasHeaders then return end

    local headerRow = CreateFrame("Frame", nil, self.frame)
    headerRow:SetHeight(self.headerHeight)
    headerRow:SetPoint("TOPLEFT", self.frame, "TOPLEFT", 0, 0)
    headerRow:SetPoint("RIGHT", self.frame)

    self.headerRow = headerRow
    headerRow.cells = {}

    for colIndex, col in ipairs(self.columns) do

        local header = CreateFrame("Button", nil, headerRow)
        header:SetHeight(self.headerHeight)

        if col.width then
            header:SetWidth(col.width)
        else
            header:SetWidth(100)
        end

        if colIndex == 1 then
            header:SetPoint("LEFT", headerRow, "LEFT", 4, 0)
        else
            header:SetPoint("LEFT", headerRow.cells[colIndex-1], "RIGHT", col.spacing or 12, 0)
        end

        local text = header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        text:SetAllPoints()
        text:SetJustifyH(col.justify or "LEFT")
        text:SetText(col.header or "")

        local sortInd = header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        sortInd:SetPoint("RIGHT", header, "RIGHT", -4, 0)
        sortInd:SetText("")
        header.sortIndicator = sortInd

        if col.sortable ~= false then
            header:SetScript("OnClick", function()
                self:SortByColumn(colIndex)
            end)
            header:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
        end

        headerRow.cells[colIndex] = header
    end

    return headerRow
end

-------------------------------------------------------------------------------
-- Get Header
-------------------------------------------------------------------------------

function Grid:GetHeader()
    return self.headerRow
end

-------------------------------------------------------------------------------
-- Sorting
-------------------------------------------------------------------------------

function Grid:SortByColumn(colIndex)

    local col = self.columns[colIndex]
    if not col then return end

    if self.sortColumn == colIndex then
        self.sortAscending = not self.sortAscending
    else
        self.sortColumn = colIndex
        self.sortAscending = true
    end

    if self.headerRow then
        for i, header in ipairs(self.headerRow.cells) do
            if i == colIndex then
                header.sortIndicator:SetText(self.sortAscending and "▲" or "▼")
            else
                header.sortIndicator:SetText("")
            end
        end
    end

    table.sort(self.data, function(a, b)
        local valA = a[colIndex] or ""
        local valB = b[colIndex] or ""

        local numA = tonumber(valA)
        local numB = tonumber(valB)

        if numA and numB then
            if self.sortAscending then
                return numA < numB
            else
                return numA > numB
            end
        end

        if self.sortAscending then
            return tostring(valA) < tostring(valB)
        else
            return tostring(valA) > tostring(valB)
        end
    end)

    self:RefreshRows()
end

-------------------------------------------------------------------------------
-- Refresh Rows
-------------------------------------------------------------------------------

function Grid:RefreshRows()

    for _, row in ipairs(self.rows) do
        row:Hide()
        row:SetParent(nil)
    end
    wipe(self.rows)

    for _, dataRow in ipairs(self.data) do
        self:AddRow(dataRow, true)
    end
end

-------------------------------------------------------------------------------
-- Position proxy
-------------------------------------------------------------------------------

function Grid:SetPoint(...)
    self.frame:SetPoint(...)
end

function Grid:SetSize(width, height)
    self.frame:SetSize(width, height)
end

function Grid:GetFrame()
    return self.frame
end

-------------------------------------------------------------------------------
-- Add Row
-------------------------------------------------------------------------------

function Grid:AddRow(values, internal)

    local index = #self.rows + 1

    if not internal then
        table.insert(self.data, values)
    end

    local row = CreateFrame("Button", nil, self.frame)
    row:SetHeight(self.rowHeight)

    if index == 1 then
        if self.headerRow then
            row:SetPoint("TOPLEFT", self.headerRow, "BOTTOMLEFT", 0, -self.spacing)
        else
            row:SetPoint("TOPLEFT", self.frame, "TOPLEFT", 0, 0)
        end
    else
        row:SetPoint("TOPLEFT", self.rows[index-1], "BOTTOMLEFT", 0, -self.spacing)
    end

    row:SetWidth(self.frame:GetWidth())
    row.cells = {}

    row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")

    if self.onRowClick then
        row:SetScript("OnClick", function()
            self.onRowClick(values, index)
        end)
    end

    for colIndex, col in ipairs(self.columns) do

        local cell = row:CreateFontString(nil, "OVERLAY", col.font or "GameFontHighlightSmall")
        cell:SetJustifyH(col.justify or "LEFT")

        if col.width then
            cell:SetWidth(col.width)
        end

        if colIndex == 1 then
            cell:SetPoint("LEFT", row, "LEFT", 4, 0)
        else
            cell:SetPoint("LEFT", row.cells[colIndex-1], "RIGHT", col.spacing or 12, 0)
        end

        local value = values[colIndex]

        if type(value) == "table" then
            cell:SetText(value.text or "")
            if value.color then
                if #value.color == 3 then
                    cell:SetTextColor(value.color[1], value.color[2], value.color[3], 1)
                else
                    cell:SetTextColor(unpack(value.color))
                end
            end
        else
            cell:SetText(value or "")
        end

        row.cells[colIndex] = cell

    end

    table.insert(self.rows, row)
    return row
end

-------------------------------------------------------------------------------
-- Update Row
-------------------------------------------------------------------------------

function Grid:UpdateRow(index, values)

    local row = self.rows[index]
    if not row then return end

    if self.data[index] then
        self.data[index] = values
    end

    for colIndex, cell in ipairs(row.cells) do
        local value = values[colIndex]
        if type(value) == "table" then
            cell:SetText(value.text or "")
            if value.color then
                if #value.color == 3 then
                    cell:SetTextColor(value.color[1], value.color[2], value.color[3], 1)
                else
                    cell:SetTextColor(unpack(value.color))
                end
            end
        else
            cell:SetText(value or "")
        end
    end
end

-------------------------------------------------------------------------------
-- Remove Row
-------------------------------------------------------------------------------

function Grid:RemoveRow(index)

    local row = self.rows[index]
    if not row then return end

    row:Hide()
    row:SetParent(nil)
    table.remove(self.rows, index)
    table.remove(self.data, index)

    for i = index, #self.rows do
        if i == 1 then
            if self.headerRow then
                self.rows[i]:SetPoint("TOPLEFT", self.headerRow, "BOTTOMLEFT", 0, -self.spacing)
            else
                self.rows[i]:SetPoint("TOPLEFT", self.frame, "TOPLEFT", 0, 0)
            end
        else
            self.rows[i]:SetPoint("TOPLEFT", self.rows[i-1], "BOTTOMLEFT", 0, -self.spacing)
        end
    end
end

-------------------------------------------------------------------------------
-- Get Row
-------------------------------------------------------------------------------

function Grid:GetRow(index)
    return self.rows[index]
end

-------------------------------------------------------------------------------
-- Get All Rows
-------------------------------------------------------------------------------

function Grid:GetRows()
    return self.rows
end

-------------------------------------------------------------------------------
-- Divider
-------------------------------------------------------------------------------

function Grid:AddDivider()

    local index = #self.rows + 1

    local row = CreateFrame("Frame", nil, self.frame)
    row:SetHeight(2)
    row:SetWidth(self.frame:GetWidth())

    if index == 1 then
        if self.headerRow then
            row:SetPoint("TOPLEFT", self.headerRow, "BOTTOMLEFT", 0, -self.spacing)
        else
            row:SetPoint("TOPLEFT", self.frame, "TOPLEFT", 0, 0)
        end
    else
        row:SetPoint("TOPLEFT", self.rows[index - 1], "BOTTOMLEFT", 0, -self.spacing)
    end

    table.insert(self.rows, row)

    return row
end

-------------------------------------------------------------------------------
-- Clear
-------------------------------------------------------------------------------

function Grid:Clear()

    for _, row in ipairs(self.rows) do
        row:Hide()
        row:SetParent(nil)
    end

    wipe(self.rows)
    wipe(self.data)
    self.sortColumn = nil
    self.sortAscending = true

    if self.headerRow then
        for _, header in ipairs(self.headerRow.cells) do
            header.sortIndicator:SetText("")
        end
    end
end

-------------------------------------------------------------------------------
-- Get/Set Data
-------------------------------------------------------------------------------

function Grid:GetData()
    return self.data
end

function Grid:SetData(dataTable)
    self:Clear()
    for _, row in ipairs(dataTable) do
        self:AddRow(row)
    end
end

-------------------------------------------------------------------------------
-- Expose to namespace
-------------------------------------------------------------------------------

ns.Grid = Grid

ns.UI_Grid = {}

function ns.UI_Grid:Attach(UIFrames)
    UIFrames.Grid = {
        Create = function(_, parent, opts)
            return Grid:Create(parent, opts)
        end
    }
end