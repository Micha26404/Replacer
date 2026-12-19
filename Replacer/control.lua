--Micha26404 19.12.2026 version 1: keyboard only, no region selection and f4 extended tooltips prototype names.
--mark A for deconstruction then place ghost of B
function string:split(sep)--split arguments string to table
    local sep = sep or " "
    local result = {}
    local i = 1
    for w in (self..sep):gmatch("(.-)"..sep) do
        result[i] = w
        i = i + 1
    end
    return result
end
commands.add_command("replace", "replace one entity for another: /replace A B", function(cmd)
    local surface = game.player.surface
    local print = game.player.print
    params = {}
    params = cmd.parameter:split(" ")
    A = params[1]:gsub("\"","") or -1
    B = params[2]:gsub("\"","") or -1
    print(surface.name.." "..A.." "..B)
    local entities = {}
    local found = {}
    local count = 0 --matching entities count
    local pos
    local dir
    entities = surface.find_entities()
        for i = 1, #entities, 1 do
            if (entities[i].name == A) then
                count = count + 1
                table.insert(found, i, entities[i])
                pos=entities[i].position
                dir = entities[i].direction
                entities[i].order_deconstruction("player")
                surface.create_entity({ name = "entity-ghost", inner_name = B ,position = pos, direction = dir, force = "player" })
            end
        end
        print("found: " .. count)
end)
