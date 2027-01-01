local rm = require("__pf-functions__/recipe-manipulation")
local tm = require("__pf-functions__/technology-manipulation")
local misc = require("__pf-functions__/misc")

data.raw["mod-data"]["adequate-alternatives-techs"].data["rotary-valve"] = {name="rotary-valve", weight=5, gleba=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["ferrous-wheel"] = {name="ferrous-wheel", weight=5, early=5, vulcanus=10}
data.raw["mod-data"]["adequate-alternatives-techs"].data["invar-furnace"] = {name="invar-furnace", weight=5, early=5, vulcanus=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["invar-rod"] = {name="invar-rod", weight=5, early=5, vulcanus=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["torque-sharing"] = {name="torque-sharing", weight=5, early=5, vulcanus=5}
data.raw["mod-data"]["adequate-alternatives-techs"].data["hydraulic-inserter"] = {name="hydraulic-inserter", weight=5, gleba=5}

data:extend({
    {
        type = "recipe",
        name = "rotary-valve",
        icons = {
            {
                icon = "__IfNickelMk2__/graphics/icons/high-pressure-valve.png",
                icon_size = 64
            },
            {
                icon = "__base__/graphics/icons/iron-gear-wheel.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 4,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "invar-plate", amount = 1 },
            { type = "item", name = "iron-gear-wheel", amount = 1 },
            { type = "item", name = "pipe", amount = 1 }
        },
        results = {
            {type="item", name="high-pressure-valve", amount=1}
        },
        lasermill_dlc = { helium = -1, unlock = "rotary-valve" },
        allow_productivity=true
    },
    {
        type = "technology",
        name = "rotary-valve",
        icon = "__IfNickelMk2__/graphics/technology/high-pressure-valve.png",
        icon_size = 256,
        prerequisites = {"high-pressure-valve"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="rotary-valve"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "ferrous-wheel",
        icons = {
            {
                icon = data.raw.item["flywheel"] and misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/flywheel.png") or "__base__/graphics/icons/iron-gear-wheel.png",
                icon_size = 64
            },
            {
                icon = "__IfNickelMk2__/graphics/icons/invar-plate.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 1,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "invar-plate", amount = 1 }
        },
        results = {
            {type="item", name=data.raw.item["flywheel"] and "flywheel" or "iron-gear-wheel", amount=data.raw.item["flywheel"] and 1 or 2}
        },
        lasermill_vanilla = { helium = -1, unlock = "ferrous-wheel" },
        lasermill_dlc = { helium = -1, unlock = "ferrous-wheel" },
        allow_productivity=true
    },
    {
        type = "technology",
        name = "ferrous-wheel",
        icon = "__IfNickelMk2__/graphics/technology/invar-processing.png",
        icon_size = 256,
        prerequisites = {"invar-processing"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="ferrous-wheel"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "invar-furnace",
        icons = {
            {
                icon = "__base__/graphics/icons/steel-furnace.png",
                icon_size = 64
            },
            {
                icon = "__IfNickelMk2__/graphics/icons/invar-plate.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 3,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "invar-plate", amount = 5 },
            { type = "item", name = "stone-furnace", amount = 3 },
            { type = "item", name = "high-pressure-valve", amount = 1 }
        },
        results = {
            {type="item", name="steel-furnace", amount=1}
        },
    },
    {
        type = "technology",
        name = "invar-furnace",
        icon = "__base__/graphics/technology/advanced-material-processing.png",
        icon_size = 256,
        prerequisites = {"invar-processing"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="invar-furnace"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "invar-rod",
        icons = {
            {
                icon = "__base__/graphics/icons/iron-stick.png",
                icon_size = 64
            },
            {
                icon = "__IfNickelMk2__/graphics/icons/invar-plate.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 7.5,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "invar-plate", amount = 1 }
        },
        results = {
            {type="item", name="iron-stick", amount=10}
        },
        lasermill_vanilla = { helium = -1, unlock = "invar-rod" },
        lasermill_dlc = { helium = -1, unlock = "invar-rod" },
        allow_productivity = true
    },
    {
        type = "technology",
        name = "invar-rod",
        icon = "__IfNickelMk2__/graphics/technology/invar-processing.png",
        icon_size = 256,
        prerequisites = {"invar-processing"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="invar-rod"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "torque-sharing",
        icons = {
            {
                icon = "__IfNickelMk2__/graphics/icons/electric-motor.png",
                icon_size = 64
            },
            {
                icon = "__base__/graphics/icons/electric-engine-unit.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 6,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "electric-engine-unit", amount = 1 },
            { type = "item", name = "iron-gear-wheel", amount = 6 }
        },
        results = {
            {type="item", name="electric-motor", amount=(misc.difficulty == 3) and 7 or 10}
        }
    },
    {
        type = "technology",
        name = "torque-sharing",
        icon = "__base__/graphics/technology/electric-engine.png",
        icon_size = 256,
        prerequisites = {"electric-engine"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="torque-sharing"}
        },
        enabled = false
    },

    {
        type = "recipe",
        name = "hydraulic-inserter",
        icons = {
            {
                icon = "__base__/graphics/icons/bulk-inserter.png",
                icon_size = 64
            },
            {
                icon = "__IfNickelMk2__/graphics/icons/high-pressure-valve.png",
                icon_size = 64,
                scale = 0.25,
                shift = {8, -8}
            }
        },
        categories = { "crafting" },
        enabled = false,
        allow_as_intermediate = false,
        allow_decomposition = false,
        energy_required = 1,
        auto_recycle=false,
        ingredients = {
            { type = "item", name = "fast-inserter", amount = 1 },
            { type = "item", name = "pump",          amount = 1 },
            { type = "item", name = "high-pressure-valve", amount = 4 },
            { type = "item", name = "advanced-circuit", amount = 3 }
        },
        results = {
            {type="item", name="bulk-inserter", amount=1}
        }
    },
    {
        type = "technology",
        name = "hydraulic-inserter",
        icon = "__base__/graphics/technology/bulk-inserter.png",
        icon_size = 256,
        prerequisites = {"advanced-circuit"},
        unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
        effects = {
            {type = "unlock-recipe", recipe="hydraulic-inserter"}
        },
        enabled = false
    }
})

if mods["BrassTacksMk2"] then

    data.raw["mod-data"]["adequate-alternatives-techs"].data["fast-motor"] = {name="fast-motor", weight=5, early=5, fulgora=5}

    data:extend({
        {
            type = "recipe",
            name = "fast-motor",
            icons = {
                {
                    icon = "__IfNickelMk2__/graphics/icons/electric-motor.png",
                    icon_size = 64
                },
                {
                    icon = misc.VariableGraphicsPath("__BrassTacksMk2__/graphics", "icons/bearing.png"),
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "bearing", amount = 1 }
            },
            results = {
                {type="item", name="electric-motor", amount=(misc.difficulty == 3) and 2 or 3}
            },
            lasermill_dlc = { helium = -1, unlock = "fast-motor" },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "fast-motor",
            icon = "__base__/graphics/technology/advanced-material-processing.png",
            icon_size = 256,
            prerequisites = {"lubricant"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="fast-motor"}
            },
            enabled = false
        }
    })

    if misc.difficulty == 3 then
        rm.AddIngredient("fast-motor", "electromagnetic-coil", 5)
        rm.AddIngredient("fast-motor", "iron-gear-wheel", 1)
    else
        rm.AddIngredient("fast-motor", "nickel-plate", 5)
        rm.AddIngredient("fast-motor", "copper-cable", 5)
    end
end

if misc.difficulty > 1 then

    data.raw["mod-data"]["adequate-alternatives-techs"].data["induction-circuit"] = {name="induction-circuit", weight=10, fulgora=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["induction-furnace"] = {name="induction-furnace", weight=3, vulcanus=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["arm-conversion"] = {name="arm-conversion", weight=10, fulgora=10}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["gimbaled-rocket-booster"] = {name="gimbaled-rocket-booster", weight=10, vulcanus=10, gleba=5}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["controlled-rocket-engine"] = {name="controlled-rocket-engine", weight=10, fulgora=10}
    data.raw["mod-data"]["adequate-alternatives-techs"].data["frying-robot-flame"] = {name="frying-robot-flame", weight=5, gleba=10, vulcanus=5, late=10}

    data:extend({
        {
            type = "recipe",
            name = "induction-circuit",
            icons = {
                {
                    icon = "__base__/graphics/icons/electronic-circuit.png",
                    icon_size = 64
                },
                {
                    icon = "__IfNickelMk2__/graphics/icons/electromagnetic-coil.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "electromagnetic-coil", amount = 3 },
                { type = "item", name = "battery", amount = 1 }
            },
            results = {
                {type="item", name="electronic-circuit", amount = 3}
            },
            lasermill_dlc = { helium = -1, unlock = "induction-circuit" },
            allow_productivity=true
        },
        {
            type = "technology",
            name = "induction-circuit",
            icon = "__base__/graphics/technology/electronics.png",
            icon_size = 256,
            prerequisites = {"battery"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="induction-circuit"}
            },
            enabled = false
        },
        {
            type = "recipe",
            name = "induction-furnace",
            icons = {
                {
                    icon = "__base__/graphics/icons/electric-furnace.png",
                    icon_size = 64
                },
                {
                    icon = "__IfNickelMk2__/graphics/icons/electromagnetic-coil.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 5,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "electromagnetic-coil", amount = 40 },
                { type = "item", name = "nickel-plate", amount = 10 },
                { type = "item", name = "steel-furnace", amount = 1 }
            },
            results = {
                {type="item", name="electric-furnace", amount = 3}
            }
        },
        {
            type = "technology",
            name = "induction-furnace",
            icon = "__base__/graphics/technology/advanced-material-processing.png",
            icon_size = 256,
            prerequisites = {"advanced-circuit"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="induction-furnace"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "motorized-inserter-arm",
            icons = {
                {
                    icon = "__IfNickelMk2__/graphics/icons/motorized-arm.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/fast-inserter.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 1,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "fast-inserter", amount = 3 },
                { type = "item", name = "repair-pack",   amount = 1 },
            },
            results = {
                {type="item", name="motorized-arm", amount=2},
                {type="item", name="electronic-circuit", amount=1, independent_probability=0.5},
                {type="item", name="iron-gear-wheel", amount=1, independent_probability=0.5}
            },
            main_product = "motorized-arm"
        },
        {
            type = "recipe",
            name = "motorized-arm-inserter",
            icons = {
                {
                    icon = "__base__/graphics/icons/fast-inserter.png",
                    icon_size = 64
                },
                {
                    icon = "__IfNickelMk2__/graphics/icons/motorized-arm.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 1,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "motorized-arm", amount = 3 },
                { type = "item", name = "repair-pack",   amount = 1 },
            },
            results = {
                {type="item", name="fast-inserter", amount=2},
                {type="item", name="electric-motor", amount=1, independent_probability=0.5},
                {type="item", name="iron-gear-wheel", amount=1, independent_probability=0.5}
            },
            main_product = "fast-inserter"
        },
        {
            type = "technology",
            name = "arm-conversion",
            icon = "__base__/graphics/technology/fast-inserter.png",
            icon_size = 256,
            prerequisites = {"advanced-circuit"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="motorized-inserter-arm"},
                {type = "unlock-recipe", recipe="motorized-arm-inserter"}
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "gimbaled-rocket-booster",
            icons = {
                {
                    icon = "__IfNickelMk2__/graphics/icons/gimbaled-rocket-engine.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/engine-unit.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 15,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "high-pressure-valve", amount = 2 },
                { type = "item", name = "engine-unit",    amount = 1 },
                { type = "item", name = "invar-plate", amount = 5 }
            },
            results = {
                { type = "item", name = "gimbaled-rocket-engine", amount = 1 }
            },
            lasermill_dlc = { helium = -1, unlock = "gimbaled-rocket-booster" },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "gimbaled-rocket-booster",
            icon = "__IfNickelMk2__/graphics/technology/gimbaled-rocket-engine.png",
            icon_size = 256,
            prerequisites = { data.raw.technology["gimbaled-rocket-engine"] and "gimbaled-rocket-engine" or "rocket-silo" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "gimbaled-rocket-booster" }
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "controlled-rocket-engine",
            icons = {
                {
                    icon = "__IfNickelMk2__/graphics/icons/gimbaled-rocket-engine.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/advanced-circuit.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 10,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "fluid-regulator", amount = 3 },
                { type = "item", name = "advanced-circuit",    amount = 1 },
                { type = "item", name = "electric-motor", amount = 2 },
                { type = "item", name = "iron-gear-wheel", amount = 2 }
            },
            results = {
                { type = "item", name = "gimbaled-rocket-engine", amount = 1 }
            },
            lasermill_dlc = { helium = -1, unlock = "controlled-rocket-engine" },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "controlled-rocket-engine",
            icon = "__IfNickelMk2__/graphics/technology/gimbaled-rocket-engine.png",
            icon_size = 256,
            prerequisites = { data.raw.technology["gimbaled-rocket-engine"] and "gimbaled-rocket-engine" or "rocket-silo" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "controlled-rocket-engine" }
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "frying-robot-flame",
            icons = {
                {
                    icon = "__base__/graphics/icons/flying-robot-frame.png",
                    icon_size = 64
                },
                {
                    icon = "__IfNickelMk2__/graphics/icons/gimbaled-rocket-engine.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 30,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "invar-plate", amount = 2 },
                { type = "item", name = "gimbaled-rocket-engine",    amount = 1 },
                { type = "item", name = "rocket-fuel", amount = 1 },
                { type = "item", name = "electronic-circuit", amount = 6 }
            },
            results = {
                { type = "item", name = "flying-robot-frame", amount = 2 }
            },
            lasermill_dlc = { helium = -1, unlock = "frying-robot-flame" },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "frying-robot-flame",
            icon = "__base__/graphics/technology/robotics.png",
            icon_size = 256,
            prerequisites = { "rocket-silo" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "frying-robot-flame" }
            },
            enabled = false
        }
    })

    if misc.difficulty == 2 and mods["ThemTharHillsMk2"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["mundane-coil"] = { name = "mundane-coil", weight = 10, fulgora = 5 }

        data:extend({
            {
                type = "recipe",
                name = "mundane-coil",
                icons = {
                    {
                        icon = "__IfNickelMk2__/graphics/icons/electromagnetic-coil.png",
                        icon_size = 64
                    },
                    {
                        icon = "__base__/graphics/icons/copper-cable.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 1,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "copper-cable", amount = 3 },
                    { type = "item", name = "nickel-plate", amount = 2 }
                },
                results = {
                    { type = "item", name = "electromagnetic-coil", amount = 2 }
                },
                lasermill_dlc = { helium = -1, unlock = "mundane-coil" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "mundane-coil",
                icon = "__base__/graphics/technology/electronics.png",
                icon_size = 256,
                prerequisites = { "gold-electronics" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "mundane-coil" }
                },
                enabled = false
            }
        })
    elseif mods["ThemTharHillsMk2"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["gilded-coil"] = { name = "gilded-coil", weight = 10, fulgora = 5 }

        data:extend({
            {
                type = "recipe",
                name = "gilded-coil",
                icons = {
                    {
                        icon = "__IfNickelMk2__/graphics/icons/electromagnetic-coil.png",
                        icon_size = 64
                    },
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/gold-wire.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 1.5,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "copper-cable", amount = 2 },
                    { type = "item", name = "gold-wire",    amount = 2 },
                    { type = "item", name = "nickel-plate", amount = 2 }
                },
                results = {
                    { type = "item", name = "electromagnetic-coil", amount = 3 }
                },
                lasermill_dlc = { helium = -1, unlock = "gilded-coil" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "gilded-coil",
                icon = "__ThemTharHillsMk2__/graphics/technology/gold-electronics.png",
                icon_size = 256,
                prerequisites = { "gold-electronics" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "gilded-coil" }
                },
                enabled = false
            }
        })
    end

    if mods["ThemTharHillsMk2"] then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["precision-multiregulator"] = { name = "precision-multiregulator", weight = 10, fulgora = 5, gleba = 5 }
        data.raw["mod-data"]["adequate-alternatives-techs"].data["precision-arm"] = { name = "precision-arm", weight = 5, fulgora = 10, gleba = 5 }

        data:extend({
            {
                type = "recipe",
                name = "precision-multiregulator",
                icons = {
                    {
                        icon = "__IfNickelMk2__/graphics/icons/fluid-regulator.png",
                        icon_size = 64
                    },
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/stepper-motor.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 5,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "high-pressure-valve", amount = 2 },
                    { type = "item", name = "stepper-motor",    amount = 1 },
                    { type = "item", name = "iron-gear-wheel", amount = 1 }
                },
                results = {
                    { type = "item", name = "fluid-regulator", amount = 2 }
                },
                lasermill_dlc = { helium = -1, unlock = "precision-multiregulator" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "precision-multiregulator",
                icon = "__IfNickelMk2__/graphics/technology/high-pressure-valve.png",
                icon_size = 256,
                prerequisites = { "gold-electronics" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "precision-multiregulator" }
                },
                enabled = false
            },

            {
                type = "recipe",
                name = "precision-arm",
                icons = {
                    {
                        icon = "__IfNickelMk2__/graphics/icons/motorized-arm.png",
                        icon_size = 64
                    },
                    {
                        icon = "__ThemTharHillsMk2__/graphics/icons/stepper-motor.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 2,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "stepper-motor", amount = 1 },
                    { type = "item", name = (misc.difficulty == 3) and "ambifacient-lunar-waneshaft" or "iron-stick",    amount = (misc.difficulty == 3) and 1 or 4 },
                    { type = "item", name = "iron-gear-wheel",    amount = 1 }
                },
                results = {
                    { type = "item", name = "motorized-arm", amount = 1 }
                },
                lasermill_dlc = { helium = -1, unlock = "precision-arm" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "precision-arm",
                icon = "__IfNickelMk2__/graphics/technology/mechanical-engineering.png",
                icon_size = 256,
                prerequisites = { "gold-electronics" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "precision-arm" }
                },
                enabled = false
            }
        })
    end
end

if data.raw.item["cooling-fan"] then
    data.raw["mod-data"]["adequate-alternatives-techs"].data["metal-cooling-fan"] = { name = "metal-cooling-fan", weight = 5, fulgora = 5, vulcanus = 5 }
    data.raw["mod-data"]["adequate-alternatives-techs"].data["quadcopter-robot-frame"] = { name = "quadcopter-robot-frame", weight = 5, fulgora = 5, gleba = 5 }

    data:extend({
        {
            type = "recipe",
            name = "metal-cooling-fan",
            icons = {
                {
                    icon = "__IfNickelMk2__/graphics/icons/cooling-fan.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/iron-gear-wheel.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 3,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "electric-motor", amount = 1 },
                { type = "item", name = "iron-gear-wheel",    amount = 1 },
                { type = "item", name = "iron-plate", amount = 3 }
            },
            results = {
                { type = "item", name = "cooling-fan", amount = 1 }
            },
            lasermill_dlc = { helium = -1, unlock = "metal-cooling-fan" },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "metal-cooling-fan",
            icon = "__base__/graphics/technology/plastics.png",
            icon_size = 256,
            prerequisites = { "plastics" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "metal-cooling-fan" }
            },
            enabled = false
        },

        {
            type = "recipe",
            name = "quadcopter-robot-frame",
            icons = {
                {
                    icon = "__base__/graphics/icons/flying-robot-frame.png",
                    icon_size = 64
                },
                {
                    icon = "__IfNickelMk2__/graphics/icons/cooling-fan.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 20,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "steel-plate", amount = 1 },
                { type = "item", name = "cooling-fan",    amount = 4 },
                { type = "item", name = "battery", amount = 2 },
                { type = "item", name = "advanced-circuit", amount = 1 }
            },
            results = {
                { type = "item", name = "flying-robot-frame", amount = 1 }
            },
            lasermill_dlc = { helium = -1, unlock = "quadcopter-robot-frame" },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "quadcopter-robot-frame",
            icon = "__base__/graphics/technology/robotics.png",
            icon_size = 256,
            prerequisites = { "robotics" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "quadcopter-robot-frame" }
            },
            enabled = false
        },

    })
end

if misc.difficulty == 3 then
    data.raw["mod-data"]["adequate-alternatives-techs"].data["lunar-panel"] = { name = "lunar-panel", weight = 5, fulgora = 5 }

    data:extend({
        {
            type = "recipe",
            name = "lunar-panel",
            icons = {
                {
                    icon = "__base__/graphics/icons/solar-panel.png",
                    icon_size = 64
                },
                {
                    icon = "__IfNickelMk2__/graphics/icons/ambifacient-lunar-waneshaft.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "crafting" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 5,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "ambifacient-lunar-waneshaft", amount = 6 },
                { type = "item", name = "advanced-circuit",    amount = 6 }
            },
            results = {
                { type = "item", name = "solar-panel", amount = 1 }
            }
        },
        {
            type = "technology",
            name = "lunar-panel",
            icon = "__base__/graphics/technology/solar-energy.png",
            icon_size = 256,
            prerequisites = { "advanced-circuit" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "lunar-panel" }
            },
            enabled = false
        }
    })
end

if mods["space-age"] then

    rm.AddRecipeCategory("induction-circuit", "electromagnetics")

    data:extend({
        {
            type = "recipe",
            name = "nickel-biosmelting",
            icons = {
                {
                    icon = "__pf-sa-compat__/graphics/icons/molten-nickel.png",
                    icon_size = 64
                },
                {
                    icon = "__pf-sa-compat__/graphics/icons/nickel-bacteria.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            subgroup = "vulcanus-processes",
            order="a[melting]-d[nickel-ore-melting]-bio",
            categories = { "metallurgy" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 16,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "nickel-bacteria", amount = 10 },
                { type = "item", name = "carbon", amount = 1 },
            },
            results = {
                { type = "item", name = "spoilage", amount = 2 },
                { type = "fluid", name = "molten-nickel", amount = 100 }
            },
            allow_productivity = true
        },

        {
            type = "recipe",
            name = "graphite-nickel-casting",
            icons = {
                {
                    icon = "__pf-sa-compat__/graphics/icons/molten-nickel.png",
                    icon_size = 64
                },
                {
                    icon = "__space-age__/graphics/icons/carbon.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            subgroup = "vulcanus-processes",
            order = "b[casting]-bca",
            categories = { "metallurgy" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 10,
            auto_recycle=false,
            ingredients = {
                { type = "fluid", name = "molten-nickel", amount = 100 },
                { type = "item", name = "carbon", amount = 1 }
            },
            results = {
                {type="item", name="nickel-plate", amount=12}
            },
            allow_productivity = true
        }
    })

    tm.AddUnlock("biosmelting", "nickel-biosmelting")
    tm.AddUnlock("graphite-molds", "graphite-nickel-casting")

    if misc.difficulty > 1 then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["hydraulic-arm"] = { name = "hydraulic-arm", weight = 10, vulcanus = 10 }
        data.raw["mod-data"]["adequate-alternatives-techs"].data["biocultural-science-pack"] = { name =
        "biocultural-science-pack", weight = 5, gleba = 10 }

        data:extend({
            {
                type = "recipe",
                name = "hydraulic-arm",
                icons = {
                    {
                        icon = "__IfNickelMk2__/graphics/icons/motorized-arm.png",
                        icon_size = 64
                    },
                    {
                        icon = "__IfNickelMk2__/graphics/icons/high-pressure-valve.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "crafting" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 12,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "engine-unit",          amount = 1 },
                    { type = "item", name = "electric-engine-unit", amount = 1 },
                    { type = "item", name = "high-pressure-valve",  amount = 6 },
                    { type = "item", name = "tungsten-plate",       amount = 1 }
                },
                results = {
                    { type = "item", name = "motorized-arm", amount = 6 }
                },
                lasermill_dlc = { helium = -1, unlock = "hydraulic-arm" },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "hydraulic-arm",
                icon = "__IfNickelMk2__/graphics/technology/mechanical-engineering.png",
                icon_size = 256,
                prerequisites = { "tungsten-steel" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "hydraulic-arm" }
                },
                enabled = false
            },

            {
                type = "recipe",
                name = "biocultural-science-pack",
                icons = {
                    {
                        icon = "__space-age__/graphics/icons/agricultural-science-pack.png",
                        icon_size = 64
                    },
                    {
                        icon = "__IfNickelMk2__/graphics/icons/musculoskeletal-bioculture.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "organic" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 10,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "musculoskeletal-bioculture", amount = 1 },
                    { type = "item", name = "cardiac-bioculture",         amount = 1 }
                },
                results = {
                    { type = "item", name = "agricultural-science-pack", amount = 3, always_fresh = true }
                },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "biocultural-science-pack",
                icon = "__space-age__/graphics/technology/agricultural-science-pack.png",
                icon_size = 256,
                prerequisites = { "tissue-cultivation" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "biocultural-science-pack" }
                },
                enabled = false
            }
        })
    end

    if misc.difficulty == 3 then
        data.raw["mod-data"]["adequate-alternatives-techs"].data["biograbber"] = { name = "biograbber", weight = 5, gleba = 10, late = 5 }
        data.raw["mod-data"]["adequate-alternatives-techs"].data["ambifacient-lunar-wanespine"] = { name = "ambifacient-lunar-wanespine", weight = 5, gleba = 10, late = 5 }

        data:extend({
            {
                type = "recipe",
                name = "biograbber",
                icons = {
                    {
                        icon = "__IfNickelMk2__/graphics/icons/grabber.png",
                        icon_size = 64
                    },
                    {
                        icon = "__IfNickelMk2__/graphics/icons/musculoskeletal-bioculture.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "organic" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 15,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "musculoskeletal-bioculture",          amount = 6 },
                    { type = "item", name = "bulk-inserter", amount = 1 },
                    { type = "item", name = "stem-cells", amount = 2 },
                    { type = "item", name = "philosophers-hormone",  amount = 3 }
                },
                results = {
                    { type = "item", name = "grabber", amount = 2 }
                }
            },
            {
                type = "technology",
                name = "biograbber",
                icon = "__IfNickelMk2__/graphics/technology/mechanical-engineering-2.png",
                icon_size = 256,
                prerequisites = { "tissue-cultivation" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "biograbber" }
                },
                enabled = false
            },

            {
                type = "recipe",
                name = "ambifacient-lunar-wanespine",
                icons = {
                    {
                        icon = "__IfNickelMk2__/graphics/icons/ambifacient-lunar-waneshaft.png",
                        icon_size = 64
                    },
                    {
                        icon = "__IfNickelMk2__/graphics/icons/skeletal-bioculture.png",
                        icon_size = 64,
                        scale = 0.25,
                        shift = { 8, -8 }
                    }
                },
                categories = { "organic" },
                enabled = false,
                allow_as_intermediate = false,
                allow_decomposition = false,
                energy_required = 2,
                auto_recycle = false,
                ingredients = {
                    { type = "item", name = "skeletal-bioculture",          amount = mods["BrassTacksMk2"] and 2 or 4 },
                    { type = "item", name = "stem-cells", amount = 1 }
                },
                results = {
                    { type = "item", name = "ambifacient-lunar-waneshaft", amount = 1 }
                },
                allow_productivity = true
            },
            {
                type = "technology",
                name = "ambifacient-lunar-wanespine",
                icon = "__IfNickelMk2__/graphics/technology/tissue-cultivation.png",
                icon_size = 256,
                prerequisites = { "tissue-cultivation" },
                unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                effects = {
                    { type = "unlock-recipe", recipe = "ambifacient-lunar-wanespine" }
                },
                enabled = false
            }
        })

        if mods["ThemTharHillsMk2"] then
            data.raw["mod-data"]["adequate-alternatives-techs"].data["fluid-bioregulator"] = { name = "fluid-bioregulator", weight = 5, gleba = 10, late = 5 }

            data:extend({

                {
                    type = "recipe",
                    name = "fluid-bioregulator",
                    icons = {
                        {
                            icon = "__IfNickelMk2__/graphics/icons/fluid-regulator.png",
                            icon_size = 64
                        },
                        {
                            icon = "__IfNickelMk2__/graphics/icons/cardiac-bioculture.png",
                            icon_size = 64,
                            scale = 0.25,
                            shift = { 8, -8 }
                        }
                    },
                    categories = { "organic" },
                    enabled = false,
                    allow_as_intermediate = false,
                    allow_decomposition = false,
                    energy_required = 2,
                    auto_recycle = false,
                    ingredients = {
                        { type = "item", name = "cardiac-bioculture",          amount = 1 },
                        { type = "item", name = "neural-bioculture", amount = 2 },
                        { type = "item", name = "philosophers-hormone",  amount = 1 }
                    },
                    results = {
                        { type = "item", name = "fluid-regulator", amount = 1 },
                        { type = "item", name = "mutagenic-sludge", amount = 1, independent_probability = 0.05 }
                    },
                    main_product = "fluid-regulator"
                },
                {
                    type = "technology",
                    name = "fluid-bioregulator",
                    icon = "__IfNickelMk2__/graphics/technology/high-pressure-valve.png",
                    icon_size = 256,
                    prerequisites = { "tissue-cultivation" },
                    unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
                    effects = {
                        { type = "unlock-recipe", recipe = "fluid-bioregulator" }
                    },
                    enabled = false
                }
            })
        end

        rm.AddProduct("biocultural-science-pack", {type="item", name="mutagenic-sludge", amount=1, independent_probability=0.1})
    end

else
    data.raw["mod-data"]["adequate-alternatives-techs"].data["nickel-leaching"] = {name="nickel-leaching", weight=4, early=1}

    data:extend({
        {
            type = "recipe",
            name = "leached-nickel-plate",
            icons = {
                {
                    icon = "__IfNickelMk2__/graphics/icons/nickel-plate.png",
                    icon_size = 64
                },
                {
                    icon = "__base__/graphics/icons/fluid/sulfuric-acid.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = {8, -8}
                }
            },
            categories = { "chemistry" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 16,
            auto_recycle=false,
            ingredients = {
                { type = "item", name = "nickel-ore", amount = 8 },
                { type = "fluid", name = "sulfuric-acid", amount = 10 }
            },
            results = {
                {type="item", name="nickel-plate", amount=10}
            },
            crafting_machine_tint = {
                primary = {0, 0, 0.9},
                secondary = {1, 1, 0.5},
                tertiary = {0.4, 0.2, 0},
                quaternary = {1, 1, 0}
            },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "nickel-leaching",
            icon = "__base__/graphics/technology/sulfur-processing.png",
            icon_size = 256,
            prerequisites = {"sulfur-processing"},
            unit = {time = 1, count = 1, ingredients = {{"dummy-tech-point", 1}}},
            effects = {
                {type = "unlock-recipe", recipe="leached-nickel-plate"}
            },
            enabled = false
        },
    })
end

if data.raw.item["nitinol-plate"] then
    rm.ReplaceIngredientProportional("controlled-rocket-engine", "iron-gear-wheel", "nitinol-plate", 0.5)
    rm.ReplaceIngredientProportional("gimbaled-rocket-booster", "high-pressure-valve", "self-regulating-valve", 1)
    data.raw["mod-data"]["adequate-alternatives-techs"].data["bionitinol"] = {name="bionitinol", weight=10, early=1}

    data:extend({
        {
            type = "recipe",
            name = "bionitinol",
            icons = {
                {
                    icon = "__IfNickelMk2__/graphics/icons/nitinol-plate.png",
                    icon_size = 64
                },
                {
                    icon = "__pf-sa-compat__/graphics/icons/nickel-bacteria.png",
                    icon_size = 64,
                    scale = 0.25,
                    shift = { 8, -8 }
                }
            },
            categories = { "organic" },
            enabled = false,
            allow_as_intermediate = false,
            allow_decomposition = false,
            energy_required = 10,
            auto_recycle = false,
            ingredients = {
                { type = "item", name = "nickel-bacteria", amount = 3 },
                { type = "item", name = "titanium-ore",         amount = 3 }
            },
            results = {
                { type = "item", name = "nitinol-plate", amount = 1 }
            },
            allow_productivity = true
        },
        {
            type = "technology",
            name = "bionitinol",
            icon = "__IfNickelMk2__/graphics/technology/nitinol-processing.png",
            icon_size = 256,
            prerequisites = { "bacteria-cultivation" },
            unit = { time = 1, count = 1, ingredients = { { "dummy-tech-point", 1 } } },
            effects = {
                { type = "unlock-recipe", recipe = "bionitinol" }
            },
            enabled = false
        }
    })
end
