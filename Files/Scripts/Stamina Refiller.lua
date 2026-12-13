--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Stamina Refiller       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Stamina_Refiller = true                                              --~ Enable or Disable Function Execution.
Stamina_Refil_ID = 20138                                             --~ The Stamina Refil Item ID to be used.
Current_Stamina  = 15 * 60                                           --~ Amount of Stamina to use Stamina_Refil_ID Item.

--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
-----------------------------------------------| Stamina Refiller      |--------------------------------------------------|
Module.New ('Stamina Refiller', function(Module)
	if Stamina_Refiller
		and Self.Stamina() <= (Current_Stamina)
		and Self.ItemCount (Stamina_Refil_ID) >= (1)
		then
		Self.UseItemWithMe(Stamina_Refil_ID)
	end
	end)