--https://github.com/Micha26404/entity-replacer-cli
--19.12.2026 version 1: keyboard only, no region selection and f4 extended tooltips prototype names.
--19.12.2026 version 2: added C argument for limiting radius of entity A search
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
commands.add_command("replace", "mark for deconstruction entities A in radius C (default 20) then place ghost B: /replace A B C", function(cmd)
    local surface = game.player.surface
    local print = game.player.print
    --local posx = game.player.position.x
    --local posy = game.player.position.y
    --local posxy = { posx, posy }
    local p = game.player.position
    --print(pos)
    params = cmd.parameter:split(" ")
    A = params[1]:gsub("\"","") or -1
    B = params[2]:gsub("\"","") or -1
    C = params[3]:gsub("\"", "") or 20
    local radius = C
    print(surface.name.." "..A.." "..B.." in radius: "..C)
    local count = 0 --matching entities count
    local epos
    local dir
    local entities = surface.find_entities( {{p.x-radius,p.y-radius},{p.x+radius,p.y+radius}} )
        for i = 1, #entities, 1 do
            if (entities[i].name == A) then
                count = count + 1
                epos = entities[i].position
                dir = entities[i].direction
                entities[i].order_deconstruction("player")
                surface.create_entity({ name = "entity-ghost", inner_name = B, position = epos, direction = dir, force = "player" })
            end
        end
        print("found: "..count)
end)
