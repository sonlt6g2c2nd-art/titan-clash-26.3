-- Titan Clash (MC 26.3) - Standalone Lua Script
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

TitanClash.GodzillaEvolved = {
    id = "titanclash:godzilla_evolved",
    display_name = "Godzilla Evolved",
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
            cooldown_ticks = 110,
            damage = 24.0,
            knockback = 1.4,
            beam_length = 34.0,
            beam_radius = 1.35,
            steps = 48,
            shake = { radius = 40.0, intensity = 0.7 }
        },
        shockwave = {
            max_range = 9.0,
            cooldown_ticks = 85,
            damage = 20.0,
            knockback = 1.8,
            ring_radius = 6.5,
            ring_points = 36,
            shake = { radius = 28.0, intensity = 0.85 }
        }
    }
}

TitanClash.Weapons = {
    orca_sonic_rifle = {
        id = "titanclash:orca_sonic_rifle",
        name = "Súng Sóng Âm ORCA",
        cooldown_ticks = 25,
        scan_radius = 64.0,
        beam = { length = 22.0, radius = 0.65, steps = 32 },
        ring = { distance = 6.0, radius = 3.2, points = 24 }
    },
    tactical_pulse_rifle = {
        id = "titanclash:tactical_pulse_rifle",
        name = "Súng Xung Chiến Thuật",
        cooldown_ticks = 10,
        damage = 22.0,
        knockback = 0.7,
        hit_distance = 16.0,
        hit_inflate = 4.5,
        beam = { length = 28.0, radius = 0.45, steps = 36 }
    },
    apex_heavy_railgun = {
        id = "titanclash:apex_heavy_railgun",
        name = "Pháo Hạng Nặng APEX",
        cooldown_ticks = 45,
        damage = 58.0,
        knockback = 1.8,
        impact_distance = 24.0,
        hit_inflate = 7.5,
        beam = { length = 42.0, radius = 1.15, steps = 54 },
        ring = { radius = 6.0, points = 32 },
        shake = { radius = 36.0, intensity = 0.9 }
    },
    neural_kaiju_crown = {
        id = "titanclash:neural_kaiju_crown",
        name = "Thiết Bị Điều Khiển Thần Kinh",
        cooldown_ticks = 35,
        scan_radius = 18.0,
        effect_duration_ticks = 120,
        slowness_amplifier = 2,
        weakness_amplifier = 1,
        rings = {
            { radius = 8.5, points = 40 },
            { radius = 4.5, points = 24 }
        },
        shake = { radius = 24.0, intensity = 0.45 }
    }
}

local function normalize_vec3(v)
    local len = math.sqrt(v.x * v.x + v.y * v.y + v.z * v.z)
    if len <= 1e-9 then
        return { x = 0.0, y = 0.0, z = 1.0 }
    end
    return { x = v.x / len, y = v.y / len, z = v.z / len }
end

function TitanClash.compute_shockwave_ring(center, radius, points)
    local particles = {}
    for i = 0, points - 1 do
        local angle = (2.0 * math.pi * i) / points
        local cos_a = math.cos(angle)
        local sin_a = math.sin(angle)
        table.insert(particles, {
            x = center.x + cos_a * radius,
            y = center.y + 0.35,
            z = center.z + sin_a * radius,
            vx = cos_a * 0.25,
            vy = 0.12,
            vz = sin_a * 0.25
        })
    end
    return particles
end

function TitanClash.compute_helix_beam(start_pos, dir, length, radius, steps)
    local unit = normalize_vec3(dir)
    local points = {}
    for s = 0, steps do
        local t = s / steps
        local dist = t * length
        local theta = t * math.pi * 10.0
        local ox = math.cos(theta) * radius
        local oy = math.sin(theta) * radius
        local bx = start_pos.x + unit.x * dist
        local by = start_pos.y + unit.y * dist
        local bz = start_pos.z + unit.z * dist
        table.insert(points, {
            primary = { x = bx + ox, y = by + oy, z = bz },
            secondary = { x = bx - ox * 0.5, y = by - oy * 0.5, z = bz }
        })
    end
    return points
end

function TitanClash.compute_camera_jitter(game_time, intensity)
    local yaw_jitter = math.sin(game_time * 1.7) * intensity * 4.5
    local pitch_jitter = math.cos(game_time * 2.1) * intensity * 3.5
    return yaw_jitter, pitch_jitter
end

function TitanClash.compute_knockback(source_pos, target_pos, strength)
    local dx = target_pos.x - source_pos.x
    local dz = target_pos.z - source_pos.z
    local len = math.sqrt(dx * dx + dz * dz)
    if len <= 1e-9 then
        return { x = 0.0, y = 0.45 * strength, z = 0.0 }
    end
    return {
        x = (dx / len) * strength,
        y = 0.45 * strength,
        z = (dz / len) * strength
    }
end

return TitanClash
