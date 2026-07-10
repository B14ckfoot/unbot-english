
function NPCFrame_ToggleRoleMenu(menu, otherMenu)
	if (otherMenu ~= nil and otherMenu:IsShown()) then
		otherMenu:Hide();
	end
	if (menu:IsShown()) then
		menu:Hide();
	else
		menu:Show();
	end
end

function NPCCommand_OnEnter(self,tipType,title,text,command)
	GameTooltip:SetOwner(self, "ANCHOR_TOPRIGHT");
	GameTooltip:AddLine(title,0,0.7,0.7,1);
	if (tipType == 1) then
		GameTooltip:AddLine("Add a "..text.." bot.",0,1,0,1);
		-- GameTooltip:AddLine("Outside combat, right-click the bot to configure its role and equipment.",0,1,0,1);
		-- GameTooltip:AddLine("Target yourself before using this command.",1,0,0,1);
	elseif (tipType == 2) then
		GameTooltip:AddLine(text,0,1,0,1);
		GameTooltip:AddLine("Target yourself or an NPC bot before using this command.",1,0,0,1);
	end
	-- GameTooltip:AddLine("This command cannot be used in combat.",1,1,1,1);
	-- GameTooltip:AddLine(" ",1,1,1,1);
	if (command ~= nil) then
		GameTooltip:AddDoubleLine("Command:",command,0,0.85,0.85,0,0.85,0.85);
	end
	GameTooltip:Show();
end
