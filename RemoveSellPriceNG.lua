local SELL_PRICE_TEXT = SELL_PRICE or "Sell Price"

local function RemoveSellPrice(tooltip)
    for _, region in ipairs({ tooltip:GetRegions() }) do
        if region:GetObjectType() == "FontString" then
            local text = region:GetText()
            -- 12.0+: tooltip text can be a secret value (combat/instances); string ops on it error out
            if text and not (issecretvalue and issecretvalue(text)) and text:find(SELL_PRICE_TEXT, 1, true) then
                region:SetText("")
            end
        end
    end
end

TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, RemoveSellPrice)
