--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Spells Index List       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Spells_List = {"Exori Max Vis", "Exori Gran Vis", "Exori Vis"}       --~ Spells arranged from the strongest to the weakest
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Ambient            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Monster_Range = 3                                                    --~ Minimun Monsters_Range for execution >=
Monster_Count = 1                                                    --~ Minimun Monsters_Count for execution >=
Mana_Percent  = 10                                                   --~ Minimun amount of mana percentage ratio to cast
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Function |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Targeted Spell', function(Module)
    if  Self.ItemCount (3155) <= 0
    and Self.TargetID() ~= 0
    and #Self.GetTargets(Monster_Range) >= Monster_Count
    and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
    then           
        for spellIndex = 1, #Spells_List
        do
            Self.Cast(Spells_List[spellIndex])
        end
    end
end)
