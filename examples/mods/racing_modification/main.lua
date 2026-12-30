-- Road cars and the disc's own racing versions. Labels differ between releases, so each one is checked with has_car.
local s2000 = {car = "s2000_lm_race_00", name = "Honda S2000 LM Race Car", cost = 200000}
local nsx = {car = "nsx_r_proto_lm_01", name = "Honda NSX-R Prototype LM Race Car", cost = 400000}
local impreza = {car = "impreza_lm_race_00", name = "Subaru Impreza Super Touring Car", cost = 250000}

local conversions = {
    s2000_e_99 = s2000,
    s2000_eu_01 = s2000,
    s2000_eu_03 = s2000,
    nsx_r_92 = nsx,
    nsx_r_02 = nsx,
    impreza_wrx_sti5_98 = impreza,
    impreza_wrx_sti6_99 = impreza
}

function on_gtauto_items()
    return {{
        id = "racing_modification",
        label = "Race Mod",
        tooltip = "Turn your car into its racing version.",
        icon = "icon"
    }}
end

-- Nothing is changed here: the game checks the credits, asks the player and does the work.
function on_gtauto_select(item, garage)
    local target = conversions[garage.car]
    if not target or not garage.has_car(target.car) then
        return {message = "There is no racing modification for this car."}
    end
    if garage.credits < target.cost then
        return {message = "You need " .. target.cost .. " Cr. for this modification."}
    end
    return {
        confirm = "Turn this car into the " .. target.name .. " for " .. target.cost .. " Cr.?",
        replace_car = target.car,
        cost = target.cost,
        title = "title",
        working_message = "Racing modification in progress...",
        done_message = "Your " .. target.name .. " is ready."
    }
end
