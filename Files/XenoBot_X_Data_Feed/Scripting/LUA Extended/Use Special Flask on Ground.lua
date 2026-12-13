function useVialOnGround(x, y, z)

    local vialID = 2874

    for index, container in Container.iContainers() do

        for slot, item in container:iItems() do

            if (item.id == vialID) then

                local status = container:UseItemWithGround(slot, x, y, z)

                wait(1000)

                if (status) then

                    return container:MoveItemToGround(slot, Self.Position().x, Self.Position().y, Self.Position().z)

                end

            end

        end

    end

    return false

end



registerNativeEventListener(WALKER_SELECTLABEL, 'onLabel')



function onLabel(name)

    if (name == "useFlask") then

        local position = {32370, 32235, 7}

        useVialOnGround(unpack(position))

        return

    end

end