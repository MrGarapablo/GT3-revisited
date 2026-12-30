-- The new race copies the Sunday Cup's first one: its opponents, entry rules and prizes.
function on_events_load()
    if events.has_course("tsukuba") then
        events.add_race("am_sunday", {course = "tsukuba", laps = 3})
    end
end
