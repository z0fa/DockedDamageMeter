local __name, __exports = ...
local Addon = __exports.Addon --- @class Addon
local useHook = Addon.useHook
local onLoad = Addon.onLoad
local onAfterLoadingScreen = Addon.onAfterLoadingScreen

local module = {}

function module.init()
  useHook("OnShow", "secure-widget", ChatFrame2).apply(
    function()
      module.toggle(true)
    end
  )

  useHook("OnHide", "secure-widget", ChatFrame2).apply(
    function()
      module.toggle(false)
    end
  )

  useHook("UpdateShownState", "secure-function", DamageMeter).apply(
    function()
      module.toggle(DamageMeter:IsEditing() or ChatFrame2:IsShown())
    end
  )

  module.disableFrame(CombatLogQuickButtonFrame_Custom)
  module.disableFrame(ChatFrame2.FontStringContainer)
  module.disableFrame(ChatFrame2.ScrollBar)
  module.disableFrame(ChatFrame2.ScrollToBottomButton)
end

function module.refresh()
  module.toggle(ChatFrame2:IsShown())
end

function module.disableFrame(frame)
  useHook("OnShow", "secure-widget", frame).apply(
    function()
      frame:Hide()
    end
  )

  frame:Hide()
end

function module.toggle(value)
  DamageMeter:ClearAllPoints()
  DamageMeter:SetFrameStrata(ChatFrame2:GetFrameStrata())
  DamageMeter:SetFrameLevel(ChatFrame2:GetFrameLevel() + 1)
  DamageMeter:SetPoint("BOTTOMLEFT", ChatFrame2Background, -2, -4)
  DamageMeter:SetPoint("TOPRIGHT", ChatFrame2Background, 2, 0)
  DamageMeter:SetShown(value)
end

onLoad(module.init)
onAfterLoadingScreen(module.refresh)

__exports.Main = module
