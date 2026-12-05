-- Titan Clash (MC 26.3) - Standalone Lua Script (Custom Biomes: City, Volcano, Mothra Cavern)
local TitanClash = {}
TitanClash.MOD_ID = "titanclash"
TitanClash.VERSION = "26.3.2"

TitanClash.Assets = {
    godzilla_evolved = {
        geo = "assets/titanclash/geo/godzilla_evolved.geo.json",
        animation = "assets/titanclash/animations/godzilla_evolved.animation.json",
        texture = "assets/titanclash/textures/entity/godzilla_evolved.png",
        loot_table = "data/titanclash/loot_tables/entities/godzilla_evolved.json",
        resolution = { width = 128, height = 128 }
    },
    kong = {
        geo = "assets/titanclash/geo/kong.geo.json",
        animation = "assets/titanclash/animations/kong.animation.json",
        texture = "assets/titanclash/textures/entity/kong.png",
        loot_table = "data/titanclash/loot_tables/entities/kong.json",
        resolution = { width = 128, height = 128 }
    },
    king_ghidorah = {
        geo = "assets/titanclash/geo/king_ghidorah.geo.json",
        animation = "assets/titanclash/animations/king_ghidorah.animation.json",
        texture = "assets/titanclash/textures/entity/king_ghidorah.png",
        loot_table = "data/titanclash/loot_tables/entities/king_ghidorah.json",
        resolution = { width = 128, height = 128 }
    },
    mothra = {
        geo = "assets/titanclash/geo/mothra.geo.json",
        animation = "assets/titanclash/animations/mothra.animation.json",
        texture = "assets/titanclash/textures/entity/mothra.png",
        loot_table = "data/titanclash/loot_tables/entities/mothra.json",
        resolution = { width = 128, height = 128 }
    },
    rodan = {
        geo = "assets/titanclash/geo/rodan.geo.json",
        animation = "assets/titanclash/animations/rodan.animation.json",
        texture = "assets/titanclash/textures/entity/rodan.png",
        loot_table = "data/titanclash/loot_tables/entities/rodan.json",
        resolution = { width = 128, height = 128 }
    },
    mechagodzilla = {
        geo = "assets/titanclash/geo/mechagodzilla.geo.json",
        animation = "assets/titanclash/animations/mechagodzilla.animation.json",
        texture = "assets/titanclash/textures/entity/mechagodzilla.png",
        loot_table = "data/titanclash/loot_tables/entities/mechagodzilla.json",
        resolution = { width = 128, height = 128 }
    },
    kaiju_gear_set = {
        geo = "assets/titanclash/geo/kaiju_gear_set.geo.json",
        animation = "assets/titanclash/animations/kaiju_gear_set.animation.json",
        resolution = { width = 64, height = 64 }
    },
    textures = {
        orca_sonic_rifle = "assets/titanclash/textures/item/orca_sonic_rifle.png",
        tactical_pulse_rifle = "assets/titanclash/textures/item/tactical_pulse_rifle.png",
        apex_heavy_railgun = "assets/titanclash/textures/item/apex_heavy_railgun.png",
        neural_kaiju_crown = "assets/titanclash/textures/item/neural_kaiju_crown.png"
    }
}

TitanClash.FXPresets = {
    shake_light = { intensity = 0.25, duration = 0.35, frequency = 18.0, radius = 24.0 },
    shake_heavy = { intensity = 0.65, duration = 0.75, frequency = 24.0, radius = 42.0 },
    shake_cataclysm = { intensity = 1.10, duration = 1.25, frequency = 30.0, radius = 64.0 }
}

TitanClash.Kaijus = {
    godzilla_evolved = {
        id = "titanclash:godzilla_evolved",
        display_name = "Godzilla Evolved",
        faction = "apex_guardian",
        rivals = { "titanclash:king_ghidorah", "titanclash:mechagodzilla", "titanclash:rodan" },
        hitbox = { width = 4.2, height = 8.5 },
        xp_reward = 250,
        attributes = {
            max_health = 1200.0,
            attack_damage = 28.0,
            armor = 18.0,
            knockback_resistance = 0.95,
            movement_speed = 0.28
        },
        skills = {
            atomic_breath = {
                min_range = 6.0,
                max_range = 36.0,
                cooldown = 14.0,
                charge_time = 1.5,
                beam_damage = 42.0,
                knockback = 1.8,
                sound = { event = "titanclash:entity.godzilla.atomic_breath", volume = 3.5, pitch = 0.92 },
                visual = {
                    effect = "spiral_pink_atomic_beam",
                    particles = { "minecraft:end_rod", "minecraft:dragon_breath", "minecraft:flame" },
                    beam_radius = 1.4,
                    lighting_flash = true
                },
                camera_shake = { intensity = 0.70, duration = 1.4, frequency = 22.0, radius = 48.0 }
            },
            spiral_pulse = {
                radius = 12.0,
                cooldown = 22.0,
                damage = 35.0,
                knockback = 2.4,
                sound = { event = "titanclash:entity.godzilla.spiral_pulse", volume = 4.0, pitch = 0.85 },
                visual = {
                    effect = "expanding_energy_ring",
                    particles = { "minecraft:soul_fire_flame", "minecraft:sonic_boom", "minecraft:flash" },
                    shockwave_rings = 3
                },
                camera_shake = TitanClash.FXPresets.shake_cataclysm
            },
            apex_roar = {
                radius = 20.0,
                cooldown = 30.0,
                slow_duration = 5.0,
                sound = { event = "titanclash:entity.godzilla.roar", volume = 4.5, pitch = 0.80 },
                visual = {
                    effect = "sonic_roar_wave",
                    particles = { "minecraft:sonic_boom", "minecraft:cloud" }
                },
                camera_shake = TitanClash.FXPresets.shake_heavy
            }
        },
        spawn = {
            biomes = { "titanclash:city", "titanclash:cyber_ruins" },
            weight = 3,
            min_group = 1,
            max_group = 1
        }
    },

    kong = {
        id = "titanclash:kong",
        display_name = "Kong",
        faction = "hollow_earth_titan",
        rivals = { "titanclash:godzilla_evolved", "titanclash:mechagodzilla", "titanclash:king_ghidorah" },
        hitbox = { width = 3.8, height = 8.0 },
        xp_reward = 220,
        attributes = {
            max_health = 1050.0,
            attack_damage = 26.0,
            armor = 14.0,
            knockback_resistance = 0.85,
            movement_speed = 0.34
        },
        skills = {
            axe_cleave = {
                reach = 7.5,
                arc_angle = 130.0,
                cooldown = 8.0,
                damage = 32.0,
                knockback = 2.2,
                charged_lightning_arc = true,
                sound = { event = "titanclash:entity.kong.axe_slash", volume = 3.0, pitch = 1.0 },
                visual = {
                    effect = "charged_axe_crescent",
                    particles = { "minecraft:electric_spark", "minecraft:sweep_attack", "minecraft:crit" },
                    trail_color = "cyan_blue_arc"
                },
                camera_shake = { intensity = 0.55, duration = 0.45, frequency = 24.0, radius = 32.0 }
            },
            skyward_axe_slam = {
                jump_height = 18.0,
                min_range = 6.0,
                max_range = 30.0,
                slam_radius = 12.0,
                cooldown = 14.0,
                damage = 46.0,
                knockback = 3.5,
                crater_effect = true,
                sound = { event = "titanclash:entity.kong.sky_leap_slam", volume = 4.2, pitch = 0.88 },
                visual = {
                    effect = "skyward_axe_meteor_slam",
                    particles = { "minecraft:explosion_emitter", "minecraft:electric_spark", "minecraft:block" },
                    shockwave_rings = 2,
                    dust_pillar = true
                },
                camera_shake = TitanClash.FXPresets.shake_cataclysm
            },
            beast_leap = {
                min_range = 8.0,
                max_range = 28.0,
                cooldown = 15.0,
                damage = 24.0,
                sound = { event = "titanclash:entity.kong.roar_leap", volume = 3.2, pitch = 1.05 },
                visual = {
                    effect = "primal_leap_burst",
                    particles = { "minecraft:poof", "minecraft:dust_plume" }
                },
                camera_shake = TitanClash.FXPresets.shake_light
            }
        },
        spawn = {
            biomes = { "titanclash:hollow_earth_jungle", "titanclash:city" },
            weight = 3,
            min_group = 1,
            max_group = 1
        }
    },

    king_ghidorah = {
        id = "titanclash:king_ghidorah",
        display_name = "King Ghidorah",
        faction = "apex_storm_alpha",
        rivals = { "titanclash:godzilla_evolved", "titanclash:kong", "titanclash:mothra" },
        hitbox = { width = 6.0, height = 10.5 },
        xp_reward = 400,
        attributes = {
            max_health = 1600.0,
            attack_damage = 34.0,
            armor = 20.0,
            knockback_resistance = 1.0,
            movement_speed = 0.31
        },
        skills = {
            gravity_beams = {
                min_range = 8.0,
                max_range = 42.0,
                cooldown = 13.0,
                beam_damage = 38.0,
                lightning_strike = true,
                sound = { event = "titanclash:entity.ghidorah.gravity_beam", volume = 4.0, pitch = 0.86 },
                visual = {
                    effect = "triple_golden_gravity_bolts",
                    particles = { "minecraft:wax_on", "minecraft:electric_spark", "minecraft:flash" },
                    storm_clouds = true
                },
                camera_shake = TitanClash.FXPresets.shake_heavy
            },
            hurricane_wings = {
                radius = 16.0,
                cooldown = 20.0,
                damage = 26.0,
                knockback = 3.0,
                sound = { event = "titanclash:entity.ghidorah.wing_storm", volume = 3.8, pitch = 0.90 },
                visual = {
                    effect = "golden_vortex_gale",
                    particles = { "minecraft:cloud", "minecraft:end_rod" }
                },
                camera_shake = TitanClash.FXPresets.shake_heavy
            }
        },
        spawn = {
            biomes = { "titanclash:volcano", "titanclash:city" },
            weight = 1,
            min_group = 1,
            max_group = 1
        }
    },

    mothra = {
        id = "titanclash:mothra",
        display_name = "Mothra",
        faction = "apex_guardian",
        rivals = { "titanclash:king_ghidorah", "titanclash:rodan", "titanclash:mechagodzilla" },
        hitbox = { width = 3.6, height = 2.4 },
        xp_reward = 180,
        attributes = {
            max_health = 750.0,
            attack_damage = 16.0,
            armor = 10.0,
            knockback_resistance = 0.65,
            movement_speed = 0.38
        },
        skills = {
            god_ray = {
                min_range = 5.0,
                max_range = 30.0,
                cooldown = 12.0,
                beam_damage = 28.0,
                blindness_seconds = 3.0,
                sound = { event = "titanclash:entity.mothra.god_ray", volume = 3.2, pitch = 1.15 },
                visual = {
                    effect = "prismatic_solar_beam",
                    particles = { "minecraft:glow", "minecraft:end_rod", "minecraft:enchant" }
                },
                camera_shake = TitanClash.FXPresets.shake_light
            },
            silk_cocoon_shield = {
                radius = 10.0,
                cooldown = 24.0,
                heal_amount = 45.0,
                sound = { event = "titanclash:entity.mothra.blessing", volume = 2.8, pitch = 1.2 },
                visual = {
                    effect = "luminescent_silk_aura",
                    particles = { "minecraft:cherry_leaves", "minecraft:glow" }
                },
                camera_shake = TitanClash.FXPresets.shake_light
            }
        },
        spawn = {
            biomes = { "titanclash:mothra_cavern", "titanclash:hollow_earth_jungle" },
            weight = 3,
            min_group = 1,
            max_group = 1
        }
    },

    rodan = {
        id = "titanclash:rodan",
        display_name = "Rodan",
        faction = "volcanic_sky_terror",
        rivals = { "titanclash:king_ghidorah", "titanclash:mothra", "titanclash:godzilla_evolved" },
        hitbox = { width = 4.8, height = 4.0 },
        xp_reward = 240,
        attributes = {
            max_health = 980.0,
            attack_damage = 27.0,
            armor = 13.0,
            knockback_resistance = 0.82,
            movement_speed = 0.56,
            flight_speed = 0.78,
            thermal_aura_radius = 6.5,
            thermal_aura_damage = 8.0
        },
        skills = {
            supersonic_boom_dive = {
                min_range = 12.0,
                max_range = 48.0,
                cooldown = 11.0,
                dive_speed = 2.4,
                sonic_boom_radius = 18.0,
                damage = 38.0,
                knockback = 3.8,
                ignite_seconds = 5.0,
                sound = { event = "titanclash:entity.rodan.supersonic_boom", volume = 4.5, pitch = 1.08 },
                visual = {
                    effect = "mach_cone_fire_dive",
                    particles = { "minecraft:sonic_boom", "minecraft:flame", "minecraft:lava" },
                    shockwave_rings = 3
                },
                camera_shake = TitanClash.FXPresets.shake_cataclysm
            },
            cataclysm_shockwave = {
                radius = 22.0,
                cooldown = 17.0,
                damage = 34.0,
                knockback = 4.2,
                deafness_or_slow_seconds = 4.0,
                sound = { event = "titanclash:entity.rodan.shockwave", volume = 4.2, pitch = 0.92 },
                visual = {
                    effect = "volcanic_pressure_blast",
                    particles = { "minecraft:explosion", "minecraft:ash", "minecraft:flame" },
                    shockwave_rings = 2
                },
                camera_shake = TitanClash.FXPresets.shake_heavy
            },
            pyroclastic_inferno = {
                min_range = 6.0,
                max_range = 36.0,
                cooldown = 15.0,
                fire_burst_count = 6,
                damage_per_hit = 16.0,
                burn_duration = 6.0,
                molten_ground_radius = 8.0,
                sound = { event = "titanclash:entity.rodan.inferno", volume = 3.6, pitch = 0.95 },
                visual = {
                    effect = "magma_firestorm_barrage",
                    particles = { "minecraft:flame", "minecraft:lava", "minecraft:smoke" }
                },
                camera_shake = TitanClash.FXPresets.shake_heavy
            }
        },
        spawn = {
            biomes = { "titanclash:volcano", "titanclash:city" },
            weight = 3,
            min_group = 1,
            max_group = 1
        }
    },

    mechagodzilla = {
        id = "titanclash:mechagodzilla",
        display_name = "Mechagodzilla",
        faction = "apex_cyber_titan",
        rivals = { "titanclash:godzilla_evolved", "titanclash:kong", "titanclash:mothra" },
        hitbox = { width = 4.5, height = 9.2 },
        xp_reward = 380,
        attributes = {
            max_health = 1500.0,
            attack_damage = 32.0,
            armor = 24.0,
            knockback_resistance = 0.98,
            movement_speed = 0.30
        },
        skills = {
            proton_scream = {
                min_range = 8.0,
                max_range = 44.0,
                cooldown = 14.0,
                charge_time = 1.2,
                beam_damage = 46.0,
                knockback = 2.0,
                sound = { event = "titanclash:entity.mecha.proton_scream", volume = 4.0, pitch = 0.84 },
                visual = {
                    effect = "crimson_proton_laser",
                    particles = { "minecraft:crimson_spore", "minecraft:redstone_torch", "minecraft:flash" }
                },
                camera_shake = TitanClash.FXPresets.shake_heavy
            },
            missile_salvo = {
                min_range = 6.0,
                max_range = 38.0,
                cooldown = 18.0,
                missile_count = 8,
                damage_per_missile = 12.0,
                sound = { event = "titanclash:entity.mecha.missile_launch", volume = 3.5, pitch = 1.05 },
                visual = {
                    effect = "swarm_missile_trails",
                    particles = { "minecraft:campfire_cosy_smoke", "minecraft:flame", "minecraft:explosion" }
                },
                camera_shake = { intensity = 0.50, duration = 0.9, frequency = 20.0, radius = 36.0 }
            },
            tail_drill_thrust = {
                radius = 9.0,
                cooldown = 12.0,
                damage = 29.0,
                knockback = 2.2,
                sound = { event = "titanclash:entity.mecha.tail_drill", volume = 3.4, pitch = 0.96 },
                visual = {
                    effect = "spinning_plasma_drill",
                    particles = { "minecraft:electric_spark", "minecraft:crit" }
                },
                camera_shake = TitanClash.FXPresets.shake_light
            }
        },
        spawn = {
            biomes = { "titanclash:city", "titanclash:cyber_ruins" },
            weight = 2,
            min_group = 1,
            max_group = 1
        }
    }
}

TitanClash.GodzillaEvolved = TitanClash.Kaijus.godzilla_evolved

-- Hệ thống Biome mới của mod & Script riêng cho từng Biome
TitanClash.CustomBiomes = {
    ["titanclash:city"] = {
        id = "titanclash:city",
        name = "City",
        worldgen_id = "titanclash:city",
        kaiju_pool = { "godzilla_evolved", "kong", "mechagodzilla", "king_ghidorah" },
        ambient_sound = { event = "titanclash:biome.city.siren_and_traffic", volume = 1.8, pitch = 0.95 },
        visual_theme = {
            sky_tint = "smog_amber",
            fog_density = 0.025,
            particles = { "minecraft:campfire_cosy_smoke", "minecraft:ash", "minecraft:electric_spark" },
            building_collapse_fx = true
        },
        run_script = function(ctx)
            ctx.biome_script_id = "script_biome_city"
            ctx.kaiju_damage_multiplier = 1.20
            ctx.clash_frequency_bonus = 1.35
            ctx.hazard = "falling_debris_and_alarms"
            ctx.camera_shake_on_enter = TitanClash.FXPresets.shake_light
            return ctx
        end
    },

    ["titanclash:volcano"] = {
        id = "titanclash:volcano",
        name = "Volcano",
        worldgen_id = "titanclash:volcano",
        kaiju_pool = { "rodan", "king_ghidorah", "godzilla_evolved" },
        ambient_sound = { event = "titanclash:biome.volcano.magma_roar", volume = 2.3, pitch = 0.80 },
        visual_theme = {
            sky_tint = "molten_crimson",
            fog_density = 0.04,
            particles = { "minecraft:lava", "minecraft:flame", "minecraft:ash" },
            ember_storm = true
        },
        run_script = function(ctx)
            ctx.biome_script_id = "script_biome_volcano"
            ctx.kaiju_damage_multiplier = 1.30
            ctx.fire_skill_multiplier = 1.40
            ctx.shockwave_radius_bonus = 1.25
            ctx.hazard = "magma_eruption_and_superheat"
            ctx.camera_shake_on_enter = TitanClash.FXPresets.shake_heavy
            return ctx
        end
    },

    ["titanclash:mothra_cavern"] = {
        id = "titanclash:mothra_cavern",
        name = "Mothra Cavern",
        worldgen_id = "titanclash:mothra_cavern",
        kaiju_pool = { "mothra", "kong" },
        ambient_sound = { event = "titanclash:biome.mothra_cavern.sacred_resonance", volume = 1.7, pitch = 1.15 },
        visual_theme = {
            sky_tint = "bioluminescent_cyan_gold",
            fog_density = 0.015,
            particles = { "minecraft:glow", "minecraft:end_rod", "minecraft:cherry_leaves" },
            crystal_light_beams = true
        },
        run_script = function(ctx)
            ctx.biome_script_id = "script_biome_mothra_cavern"
            ctx.kaiju_damage_multiplier = 1.05
            ctx.healing_and_shield_multiplier = 1.45
            ctx.blindness_duration_bonus = 1.5
            ctx.hazard = "sacred_spore_mist"
            ctx.camera_shake_on_enter = nil
            return ctx
        end
    },

    ["titanclash:hollow_earth_jungle"] = {
        id = "titanclash:hollow_earth_jungle",
        name = "Hollow Earth Jungle",
        worldgen_id = "titanclash:hollow_earth_jungle",
        kaiju_pool = { "kong", "mothra", "godzilla_evolved" },
        ambient_sound = { event = "titanclash:biome.hollow_earth.ancient_pulse", volume = 1.9, pitch = 0.90 },
        visual_theme = {
            sky_tint = "emerald_rift_light",
            fog_density = 0.02,
            particles = { "minecraft:falling_spore_blossom", "minecraft:electric_spark" },
            floating_monoliths = true
        },
        run_script = function(ctx)
            ctx.biome_script_id = "script_biome_hollow_earth_jungle"
            ctx.kaiju_damage_multiplier = 1.18
            ctx.axe_and_leap_multiplier = 1.30
            ctx.hazard = "gravity_anomaly_pockets"
            ctx.camera_shake_on_enter = TitanClash.FXPresets.shake_light
            return ctx
        end
    },

    ["titanclash:cyber_ruins"] = {
        id = "titanclash:cyber_ruins",
        name = "Cyber Ruins",
        worldgen_id = "titanclash:cyber_ruins",
        kaiju_pool = { "mechagodzilla", "godzilla_evolved" },
        ambient_sound = { event = "titanclash:biome.cyber_ruins.reactor_hum", volume = 2.0, pitch = 0.88 },
        visual_theme = {
            sky_tint = "neon_crimson_steel",
            fog_density = 0.03,
            particles = { "minecraft:electric_spark", "minecraft:crimson_spore" },
            laser_grid_arcs = true
        },
        run_script = function(ctx)
            ctx.biome_script_id = "script_biome_cyber_ruins"
            ctx.kaiju_damage_multiplier = 1.25
            ctx.tech_beam_multiplier = 1.35
            ctx.hazard = "overload_arc_turrets"
            ctx.camera_shake_on_enter = TitanClash.FXPresets.shake_heavy
            return ctx
        end
    }
}

-- Hàm chạy script riêng của từng biome mới
function TitanClash.ExecuteCustomBiomeScript(biome_id, context)
    local biome_cfg = TitanClash.CustomBiomes[biome_id] or TitanClash.CustomBiomes["titanclash:city"]
    local state = context or {}
    state.biome_id = biome_cfg.id
    state.biome_name = biome_cfg.name
    state.worldgen_id = biome_cfg.worldgen_id
    state.kaiju_pool = biome_cfg.kaiju_pool
    state.ambient_sound = biome_cfg.ambient_sound
    state.visual_theme = biome_cfg.visual_theme
    state.kaiju_damage_multiplier = state.kaiju_damage_multiplier or 1.0

    if type(biome_cfg.run_script) == "function" then
        state = biome_cfg.run_script(state)
    end
    return state
end

-- Cơ chế cho các Kaiju đánh nhau (Kaiju vs Kaiju)
TitanClash.KaijuCombat = {
    enabled = true,
    friendly_fire_between_same_faction = false,
    clash_aggro_radius = 48.0
}

function TitanClash.CanKaijusFight(kaiju_a, kaiju_b)
    if not TitanClash.KaijuCombat.enabled or not kaiju_a or not kaiju_b then
        return false
    end
    if kaiju_a.id == kaiju_b.id then
        return false
    end
    if not TitanClash.KaijuCombat.friendly_fire_between_same_faction and kaiju_a.faction == kaiju_b.faction then
        return false
    end
    for _, rival_id in ipairs(kaiju_a.rivals or {}) do
        if rival_id == kaiju_b.id then
            return true
        end
    end
    return kaiju_a.faction ~= kaiju_b.faction
end

function TitanClash.TriggerKaijuClash(attacker_key, defender_key, skill_name, custom_biome_id)
    local attacker = TitanClash.Kaijus[attacker_key]
    local defender = TitanClash.Kaijus[defender_key]
    if not attacker or not defender or not TitanClash.CanKaijusFight(attacker, defender) then
        return nil
    end

    local skill = (attacker.skills and attacker.skills[skill_name]) or {}
    local biome_state = TitanClash.ExecuteCustomBiomeScript(custom_biome_id or "titanclash:city", {})
    local base_damage = skill.damage or skill.beam_damage or attacker.attributes.attack_damage
    local final_damage = base_damage * (biome_state.kaiju_damage_multiplier or 1.0)

    return {
        clash_type = "KAIJU_VS_KAIJU",
        attacker = attacker.display_name,
        defender = defender.display_name,
        skill = skill_name or "basic_strike",
        final_damage = final_damage,
        knockback = skill.knockback or 1.5,
        sound = skill.sound,
        visual = skill.visual,
        camera_shake = skill.camera_shake or TitanClash.FXPresets.shake_heavy,
        biome = biome_state.biome_name,
        biome_script_id = biome_state.biome_script_id
    }
end

-- Bộ giáp & trang bị Kaiju đầy đủ
TitanClash.KaijuGearSet = {
    set_id = "titanclash:kaiju_gear_set",
    display_name = "Kaiju Carapace Set",
    model = TitanClash.Assets.kaiju_gear_set,
    pieces = {
        helmet = {
            id = "titanclash:kaiju_helmet",
            display_name = "Kaiju Helm",
            slot = "head",
            armor = 6.0,
            toughness = 4.0,
            knockback_resistance = 0.2
        },
        chestplate = {
            id = "titanclash:kaiju_chestplate",
            display_name = "Kaiju Carapace",
            slot = "chest",
            armor = 11.0,
            toughness = 5.0,
            knockback_resistance = 0.3
        },
        leggings = {
            id = "titanclash:kaiju_leggings",
            display_name = "Kaiju Greaves",
            slot = "legs",
            armor = 8.0,
            toughness = 4.0,
            knockback_resistance = 0.2
        },
        boots = {
            id = "titanclash:kaiju_boots",
            display_name = "Kaiju Striders",
            slot = "feet",
            armor = 5.0,
            toughness = 3.0,
            knockback_resistance = 0.2,
            step_height_bonus = 0.6
        }
    },
    set_bonuses = {
        two_piece = {
            required_pieces = 2,
            bonus_max_health = 10.0,
            bonus_knockback_resistance = 0.25
        },
        four_piece = {
            required_pieces = 4,
            bonus_max_health = 24.0,
            bonus_attack_damage = 6.0,
            fire_resistance = true,
            quake_immunity = true
        }
    }
}

TitanClash.Weapons = {
    orca_sonic_rifle = {
        id = "titanclash:orca_sonic_rifle",
        display_name = "ORCA Sonic Rifle",
        texture = TitanClash.Assets.textures.orca_sonic_rifle,
        category = "ranged",
        damage = 16.0,
        range = 28.0,
        fire_rate = 1.2,
        sonic_stun_seconds = 1.5
    },
    tactical_pulse_rifle = {
        id = "titanclash:tactical_pulse_rifle",
        display_name = "Tactical Pulse Rifle",
        texture = TitanClash.Assets.textures.tactical_pulse_rifle,
        category = "ranged",
        damage = 12.5,
        range = 34.0,
        fire_rate = 4.5,
        burst_count = 3
    },
    apex_heavy_railgun = {
        id = "titanclash:apex_heavy_railgun",
        display_name = "APEX Heavy Railgun",
        texture = TitanClash.Assets.textures.apex_heavy_railgun,
        category = "heavy",
        damage = 55.0,
        range = 50.0,
        charge_time = 2.0,
        cooldown = 6.0,
        pierce_targets = 4
    },
    neural_kaiju_crown = {
        id = "titanclash:neural_kaiju_crown",
        display_name = "Neural Kaiju Crown",
        texture = TitanClash.Assets.textures.neural_kaiju_crown,
        category = "artifact",
        slot = "head",
        command_radius = 48.0,
        kaiju_sync_bonus = 0.25
    }
}

function TitanClash.CalculateSetBonus(equipped_count)
    local stats = {
        max_health = 0.0,
        attack_damage = 0.0,
        knockback_resistance = 0.0,
        fire_resistance = false,
        quake_immunity = false
    }

    if equipped_count >= TitanClash.KaijuGearSet.set_bonuses.two_piece.required_pieces then
        local two = TitanClash.KaijuGearSet.set_bonuses.two_piece
        stats.max_health = stats.max_health + two.bonus_max_health
        stats.knockback_resistance = stats.knockback_resistance + two.bonus_knockback_resistance
    end

    if equipped_count >= TitanClash.KaijuGearSet.set_bonuses.four_piece.required_pieces then
        local four = TitanClash.KaijuGearSet.set_bonuses.four_piece
        stats.max_health = stats.max_health + four.bonus_max_health
        stats.attack_damage = stats.attack_damage + four.bonus_attack_damage
        stats.fire_resistance = four.fire_resistance
        stats.quake_immunity = four.quake_immunity
    end

    return stats
end

function TitanClash.Init()
    local kaiju_ids = {}
    for k, v in pairs(TitanClash.Kaijus) do
        table.insert(kaiju_ids, v.id)
    end
    local custom_biome_ids = {}
    for biome_id, _ in pairs(TitanClash.CustomBiomes) do
        table.insert(custom_biome_ids, biome_id)
    end
    TitanClash.loaded = true
    return {
        mod_id = TitanClash.MOD_ID,
        version = TitanClash.VERSION,
        kaijus = kaiju_ids,
        custom_biomes = custom_biome_ids,
        combat_enabled = TitanClash.KaijuCombat.enabled
    }
end

TitanClash.Init()
return TitanClash
