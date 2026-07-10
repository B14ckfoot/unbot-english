--=============================================================================
-- UnBot action bar key bindings
--=============================================================================
BINDING_HEADER_UnBotFrame = "|cff0000ffUnBot Controller Bar|r";
for i = 1, 10 do
	_G["BINDING_NAME_CLICK UnBotCommandButton"..i..":LeftButton"] = "UnBot command button "..i;
end
_G["BINDING_NAME_CLICK UnBotCommandButtonFunc:LeftButton"] = "Close UnBot windows";
