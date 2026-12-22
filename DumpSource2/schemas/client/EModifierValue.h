enum EModifierValue : uint16_t
{
	MODIFIER_VALUE_MATERIAL_OVERRIDE = 0,
	// MPropertyFriendlyName = "ProcBuildupReceivedPercent"
	MODIFIER_VALUE_PROC_BUILDUP_RECEIVED_PERCENTAGE = 1,
	// MPropertyFriendlyName = "ProcBuildupAppliedPercent"
	MODIFIER_VALUE_PROC_BUILDUP_APPLIED_PERCENTAGE = 2,
	// MPropertyFriendlyName = "FrictionPercentage"
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_FRICTION_PERCENTAGE = 3,
	// MPropertyFriendlyName = "BaseVelocity"
	// MScriptDescription = "GetModifierBaseVelocity"
	MODIFIER_VALUE_BASE_VELOCITY = 4,
	// MPropertyFriendlyName = "MoveType"
	// MScriptDescription = "GetMoveTypeOverride"
	MODIFIER_VALUE_MOVE_TYPE_OVERRIDE = 5,
	// MPropertyFriendlyName = "TargetIdentifierOverride"
	// MScriptDescription = "GetTargetIdentifierOverride"
	MODIFIER_VALUE_TARGET_IDENTIFIER_OVERRIDE = 6,
	// MPropertyFriendlyName = "TargetIdentifierOverrideOrientation"
	// MScriptDescription = "GetTargetIdentifierOverrideOrientation"
	MODIFIER_VALUE_TARGET_IDENTIFIER_OVERRIDE_ORIENTATION = 7,
	MODIFIER_VALUE_INCOMING_DAMAGE_PERCENTAGE_CHANGE = 8,
	// MScriptDescription = "GetModifierGravityScale"
	MODIFIER_VALUE_GRAVITY_SCALE = 9,
	// MPropertyFriendlyName = "BodyGroupChoice"
	// MScriptDescription = "GetBodyGroupChoice"
	MODIFIER_VALUE_BODY_GROUP_CHOICE_OVERRIDE = 10,
	// MPropertyFriendlyName = "Vehicle Top Speed Scale Override"
	// MScriptDescription = "GetVehicleTopSpeedScale"
	MODIFIER_VALUE_VEHICLE_TOP_SPEED_SCALE = 11,
	MODIFIER_VALUE_OUTGOING_DAMAGE_PERCENTAGE_CHANGE = 12,
	// MModifierValueCacheEnabled_IgnoreParams
	// MScriptDescription = "GetAdditionalVelocity"
	MODIFIER_VALUE_ADDITIONAL_VELOCITY = 13,
	// MPropertyFriendlyName = "Movement Gait Override"
	// MScriptDescription = "GetMovementGaitOverride"
	MODIFIER_VALUE_MOVEMENT_GAIT_OVERRIDE = 14,
	// MPropertyFriendlyName = "Movement Gait Set Override"
	// MScriptDescription = "GetMovementGaitSetOverride"
	MODIFIER_VALUE_MOVEMENT_GAIT_SET_OVERRIDE = 15,
	// MPropertyFriendlyName = "Stance Override"
	// MScriptDescription = "GetStanceOverride"
	MODIFIER_VALUE_STANCE_OVERRIDE = 16,
	// MPropertyDescription = "Flat Melee Damage given from boons that will be scaled by all increases and multipliers"
	MODIFIER_VALUE_BASE_MELEE_DAMAGE_FROM_LEVEL = 17,
	// MPropertyDescription = "Flat Bullet Damage given from boons that will be scaled by all increases and multipliers"
	MODIFIER_VALUE_BASE_BULLET_DAMAGE_FROM_LEVEL = 18,
	// MPropertyDescription = "Flat Alt-fire Bullet Damage given from boons that will be scaled by all increases and multipliers"
	MODIFIER_VALUE_BASE_BULLET_DAMAGE_FROM_LEVEL_ALT_FIRE = 19,
	// MPropertyDescription = "Bullet and Melee damage increase"
	MODIFIER_VALUE_WEAPON_DAMAGE_INCREASE = 20,
	// MPropertyDescription = "Bullet damage increase"
	MODIFIER_VALUE_BULLET_DAMAGE_INCREASE = 21,
	// MPropertyDescription = "Melee Damage increase"
	MODIFIER_VALUE_MELEE_DAMAGE_INCREASE = 22,
	// MPropertyDescription = "Bullet and Melee Damage increase at close range"
	MODIFIER_VALUE_CLOSE_RANGE_WEAPON_DAMAGE_INCREASE = 23,
	// MPropertyDescription = "Bullet Damage increase at long range"
	MODIFIER_VALUE_LONG_RANGE_BULLET_DAMAGE_INCREASE = 24,
	// MPropertyDescription = "All damage multiplier, after increases"
	MODIFIER_VALUE_ALL_DAMAGE_MULTIPLIER = 25,
	// MPropertyDescription = "Bullet damage multiplier, after increases"
	MODIFIER_VALUE_BULLET_DAMAGE_MULTIPLIER = 26,
	// MPropertyDescription = "Melee damage multiplier, after increases"
	MODIFIER_VALUE_MELEE_DAMAGE_MULTIPLIER = 27,
	// MPropertyDescription = "Tech damage multiplier, after increases"
	MODIFIER_VALUE_TECH_DAMAGE_MULTIPLIER = 28,
	// MPropertyDescription = "Flat bullet damage that is added after all the scaling is done."
	MODIFIER_VALUE_FLAT_BULLET_DAMAGE_POST_SCALE = 29,
	// MPropertyDescription = "All damage amplification on the target"
	MODIFIER_VALUE_ALL_DAMAGE_TAKEN_INCREASE = 30,
	// MPropertyDescription = "Bullet damage amplification on the target"
	MODIFIER_VALUE_BULLET_DAMAGE_TAKEN_INCREASE = 31,
	// MPropertyDescription = "Tech damage amplification on the target"
	MODIFIER_VALUE_TECH_DAMAGE_TAKEN_INCREASE = 32,
	// MPropertyDescription = "Tech Resist (positive)"
	MODIFIER_VALUE_TECH_RESIST = 33,
	// MPropertyDescription = "Tech Resist Reductions (negative)"
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_TECH_RESIST_REDUCTION = 34,
	// MPropertyDescription = "Percent of the target's Spirit Resist that my spirit damage ignores"
	MODIFIER_VALUE_TECH_RESIST_PIERCING = 35,
	// MPropertyDescription = "Bullet Resist (positive)"
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BULLET_ARMOR_DAMAGE_RESIST = 36,
	// MPropertyDescription = "Bullet Resist Reductions (negative)"
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BULLET_AND_MELEE_RESIST_REDUCTION = 37,
	// MPropertyDescription = "Bullet resist against NPC"
	MODIFIER_VALUE_BULLET_RESIST_NON_HERO = 38,
	// MPropertyDescription = "Melee Resist (positive)"
	MODIFIER_VALUE_MELEE_RESIST = 39,
	// MPropertyDescription = "Melee Resist Reductions (negative)"
	MODIFIER_VALUE_MELEE_RESIST_REDUCTION = 40,
	// MPropertyDescription = "Percent of incoming Bullet/Melee/Spirit Resist Reductions ignored (0-100)"
	MODIFIER_VALUE_RESIST_REDUCTION_RESISTANCE = 41,
	// MPropertyDescription = "% damage reduction post armor, between 0 and -100, with -100 being 100% reduction"
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_ABILITY_DAMAGE_REDUCTION_PERCENT = 42,
	// MPropertyDescription = "% damage reduction post armor, between 0 and -100, with -100 being 100% reduction"
	MODIFIER_VALUE_BULLET_DAMAGE_REDUCTION_PERCENT = 43,
	// MPropertyDescription = "Reduces all damage taken"
	MODIFIER_VALUE_ALL_DAMAGE_TAKEN_REDUCTION = 44,
	// MPropertyDescription = "Scale the crit Multiplier"
	MODIFIER_VALUE_CRIT_DAMAGE_RECEIVED_SCALE = 45,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_HEALTH_MAX = 46,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_MAX_HEALTH_OVERRIDE = 47,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_HEALTH_MAX_PERCENT = 48,
	// MPropertyDescription = "% on Base Health (Hero Base + Level up) not items"
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BASE_HEALTH_PERCENT = 49,
	// MPropertyDescription = "Base Health Increase from Level ups"
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BASE_HEALTH_FROM_LEVEL = 50,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BONUS_MAX_HEALTH_NO_SCALE = 51,
	MODIFIER_VALUE_HEALTH_REGEN_PER_SECOND = 52,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_HEALTH_REGEN_PER_SECOND_PERCENT = 53,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_REGEN_MAX_HEALTH_PERCENT_PER_SECOND = 54,
	// MPropertyDescription = "Health regen applied to us from an external source (ie. not intrinsic health regen)"
	MODIFIER_VALUE_EXTERNAL_HEALTH_REGEN_PER_SECOND = 55,
	// MPropertyDescription = "Regen that cannot be reduced by anti heal sources (IE Fountain)"
	MODIFIER_VALUE_EXTERNAL_REGEN_NO_REDUCTION = 56,
	MODIFIER_VALUE_EXTERNAL_HEALTH_REGEN_LOOP_SOUND_OVERRIDE = 57,
	MODIFIER_VALUE_OUT_OF_COMBAT_HEALTH_REGEN = 58,
	MODIFIER_VALUE_BARRIER_AMP_CAST_PERCENT = 59,
	MODIFIER_VALUE_BARRIER_AMP_RECEIVE_PERCENT = 60,
	MODIFIER_VALUE_HEAL_AMP_CAST_PERCENT = 61,
	MODIFIER_VALUE_HEAL_AMP_RECEIVE_PERCENT = 62,
	MODIFIER_VALUE_HEAL_AMP_REGEN_PERCENT = 63,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_AMMO_CLIP_SIZE = 64,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_AMMO_CLIP_SIZE_PERCENT = 65,
	MODIFIER_VALUE_AMMO_CLIP_SIZE_OVERRIDE = 66,
	MODIFIER_VALUE_RELOAD_SPEED = 67,
	MODIFIER_VALUE_RELOAD_SPEED_CONSTANT = 68,
	// MPropertyDescription = "Limit on how fast you can move (walking/sprinting/whatever)"
	// MModifierValueCacheEnabled_InvalidateOnTick
	MODIFIER_VALUE_MOVE_SPEED_LIMIT = 69,
	// MPropertyDescription = "Default walking speed (non-sprint)"
	MODIFIER_VALUE_MOVEMENT_SPEED_MAX = 70,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_MOVEMENT_SPEED_MAX_PERCENT = 71,
	// MPropertyDescription = "Raises the cap that move speed bonuses diminish toward, in units"
	MODIFIER_VALUE_MOVEMENT_SPEED_BONUS_CAP_INCREASE = 72,
	MODIFIER_VALUE_MOVEMENT_SPEED_WHILE_ZOOMED_PENALTY_REDUCTION_PERCENT = 73,
	MODIFIER_VALUE_MOVEMENT_SPEED_WHILE_SHOOTING_PENALTY_REDUCTION_PERCENT = 74,
	// MPropertyDescription = "what abilities should use to slow enemies"
	MODIFIER_VALUE_MOVEMENT_SPEED_SLOW_PERCENT = 75,
	// MPropertyDescription = "Abilities that weaken ground dash distance"
	MODIFIER_VALUE_MOVEMENT_GROUND_DASH_REDUCTION_PERCENT = 76,
	// MPropertyDescription = "Abilities that boost ground dash distance"
	MODIFIER_VALUE_MOVEMENT_GROUND_DASH_INCREASE_PERCENT = 77,
	MODIFIER_VALUE_AIR_MOVE_DISTANCE_INCREASE_PERCENT = 78,
	// MPropertyDescription = "Scale Slide speed (alters friction) to get more distance"
	MODIFIER_VALUE_MOVEMENT_SLIDE_DISTANCE_SCALE = 79,
	// MPropertyDescription = "Scale Slide Turn"
	MODIFIER_VALUE_MOVEMENT_SLIDE_TURN_SCALE = 80,
	// MPropertyDescription = "called when a player initiates a slide. Takes the first string returned as a vfx replacement"
	MODIFIER_VALUE_SLIDE_EFFECT_REPLACEMENT = 81,
	// MPropertyDescription = "Weaken the effect of Slows"
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_MOVEMENT_SLOW_RESISTANCE = 82,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BONUS_ATTACK_RANGE = 83,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BONUS_ATTACK_RANGE_PERCENT = 84,
	MODIFIER_VALUE_ZOOM_INCREASE_PERCENT = 85,
	MODIFIER_VALUE_ZOOM_POSITION = 86,
	MODIFIER_VALUE_WEAPON_RECOIL_REDUCTION_PERCENT = 87,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_SPRINT_SPEED_BONUS = 88,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_SPRINT_SPEED_MAX_PERCENT = 89,
	// MPropertyDescription = "Flat bonus to the max move speed while crouched on the ground"
	MODIFIER_VALUE_CROUCH_SPEED_BONUS = 90,
	// MPropertyDescription = "how long the player has been sprinting"
	MODIFIER_VALUE_SPRINT_DURATION = 91,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_SPRINT_ACCELERATION = 92,
	MODIFIER_VALUE_DISPLAY_SPEED_CURRENT = 93,
	MODIFIER_VALUE_DISPLAY_SPEED_MAX = 94,
	MODIFIER_VALUE_AVOID_SPELL = 95,
	// MPropertyDescription = "the stat version of fire rate adjustment"
	MODIFIER_VALUE_FIRE_RATE = 96,
	// MPropertyDescription = "the stat version of negative fire rate"
	MODIFIER_VALUE_FIRE_RATE_SLOW = 97,
	// MPropertyDescription = "Percent of incoming Fire Rate reductions ignored (0-100)"
	MODIFIER_VALUE_FIRE_RATE_SLOW_RESISTANCE = 98,
	// MPropertyDescription = "Percentage scale on the base fire rate, applied before fire rate bonuses (25 is 1.25x, -25 is 0.75x)"
	MODIFIER_VALUE_CYCLE_TIME_PERCENTAGE = 99,
	MODIFIER_VALUE_SPREAD_SCALE = 100,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_CYCLE_TIME = 101,
	MODIFIER_VALUE_AMMO_COST_REDUCTION = 102,
	MODIFIER_VALUE_STATUS_RESISTANCE = 103,
	// MModifierValueCacheEnabled
	MODIFIER_VALUE_COOLDOWN_REDUCTION_PERCENTAGE = 104,
	MODIFIER_VALUE_COOLDOWN_MAX_TIME = 105,
	MODIFIER_VALUE_COOLDOWN_BETWEEN_CHARGE_REDUCTION_PERCENTAGE = 106,
	MODIFIER_VALUE_COOLDOWN_STOPPED = 107,
	MODIFIER_VALUE_IGNORE_COOLDOWN = 108,
	// MModifierValueCacheEnabled
	MODIFIER_VALUE_ITEM_COOLDOWN_REDUCTION_PERCENTAGE = 109,
	// MModifierValueCacheEnabled
	MODIFIER_VALUE_ULTIMATE_COOLDOWN_REDUCTION_PERCENTAGE = 110,
	MODIFIER_VALUE_BONUS_ABILITY_CHARGES = 111,
	MODIFIER_VALUE_BONUS_ABILITY_DURATION_PERCENTAGE = 112,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_ENABLE_CHARGES = 113,
	MODIFIER_VALUE_MELEEATTACK_SPEED = 114,
	MODIFIER_VALUE_MELEE_TRAVEL_DISTANCE_PERCENTAGE = 115,
	MODIFIER_VALUE_PARRY_COOLDOWN_REDUCTION_FIXED = 116,
	MODIFIER_VALUE_FIREARM_ACCURACY_PERCENTAGE = 117,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_TURN_SIDEMOVE_PERCENTAGE = 118,
	MODIFIER_VALUE_CHARGE_SPEED = 119,
	MODIFIER_VALUE_TELEPORT_COOLDOWN_REDUCTION_PERCENT = 120,
	MODIFIER_VALUE_FALL_SPEED_MAX = 121,
	MODIFIER_VALUE_AIR_SPEED_MAX = 122,
	MODIFIER_VALUE_BULLET_EVASION = 123,
	MODIFIER_VALUE_PARRY_PIERCE = 124,
	MODIFIER_VALUE_BULLET_SHIELD_HEALTH = 125,
	MODIFIER_VALUE_BULLET_SHIELD_HEALTH_MAX = 126,
	MODIFIER_VALUE_BULLET_SHIELD_DAMAGE_PERCENT = 127,
	// MPropertyDescription = "Bonus percent damage my spirit damage deals to barriers/shields"
	MODIFIER_VALUE_TECH_SHIELD_DAMAGE_PERCENT = 128,
	MODIFIER_VALUE_BARRIER_HEALTH = 129,
	MODIFIER_VALUE_BONUS_CRIT_DAMAGE_PERCENT = 130,
	MODIFIER_VALUE_WEAPON_CRIT_CHANCE_PERCENT = 131,
	MODIFIER_VALUE_BONUS_WEAPON_DAMAGE_CLOSE_RANGE_MAX_RANGE = 132,
	MODIFIER_VALUE_BONUS_BULLET_DAMAGE_LONG_RANGE_MIN_RANGE = 133,
	MODIFIER_VALUE_TECH_RANGE_ADDITIVE = 134,
	MODIFIER_VALUE_TECH_RANGE_PERCENT = 135,
	MODIFIER_VALUE_TECH_RANGE_CLAMP = 136,
	MODIFIER_VALUE_TECH_RADIUS_ADDITIVE = 137,
	MODIFIER_VALUE_TECH_RADIUS_PERCENT = 138,
	MODIFIER_VALUE_TURN_ANGLE_PER_SECOND_MAX = 139,
	MODIFIER_VALUE_BONUS_JUMP_VERTICAL_SPEED_PERCENT = 140,
	MODIFIER_VALUE_AIR_JUMPS = 141,
	MODIFIER_VALUE_FREE_AIR_JUMPS = 142,
	MODIFIER_VALUE_DOWN_DASH_SPEED_PERCENT = 143,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_ZIP_LINE_SPEED_ADDITIVE = 144,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_ZIP_LINE_SPEED_PERCENTAGE = 145,
	MODIFIER_VALUE_CLIMB_ROPE_SPEED_PERCENTAGE = 146,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_GROUND_FRICTION_PERCENTAGE = 147,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_GROUND_ACCELERATION_PERCENTAGE = 148,
	MODIFIER_VALUE_INVISIBILITY_LEVEL = 149,
	MODIFIER_VALUE_CLOAK_FACTOR = 150,
	MODIFIER_VALUE_CLOAK_DESAT_FACTOR = 151,
	MODIFIER_VALUE_PARTICLE_TINT_OVERRIDE = 152,
	MODIFIER_VALUE_PARTICLE_DESAT_OVERRIDE = 153,
	MODIFIER_VALUE_DIMENSION_TYPE = 154,
	MODIFIER_VALUE_GAMEPLAY_TIME_SCALE_ADDITIVE = 155,
	MODIFIER_VALUE_GAMEPLAY_TIME_SCALE_PERCENT = 156,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_ANIMATION_TIME_SCALE_ADDITIVE = 157,
	MODIFIER_VALUE_ANIMATION_TIME_SCALE_PERCENT = 158,
	// MPropertyDescription = "If this is set higher than 1, we skip frame when animating for the entity"
	MODIFIER_VALUE_ANIMATION_FRAME_SKIP_RATE = 159,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_MOVEMENT_TIME_SCALE_ADDITIVE = 160,
	MODIFIER_VALUE_MOVEMENT_TIME_SCALE_PERCENT = 161,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_RUSH_MOVEMENT_TIME_SCALE_PERCENT = 162,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_PARTICLE_TIME_SCALE_ADDITIVE = 163,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_PARTICLE_TIME_SCALE_PERCENT = 164,
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_STAMINA = 165,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_STAMINA_REGEN_PER_SECOND_ADDITIVE = 166,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_STAMINA_REGEN_PER_SECOND_PERCENTAGE = 167,
	MODIFIER_VALUE_WEAPON_POWER = 168,
	MODIFIER_VALUE_ARMOR_POWER = 169,
	// MModifierValueCacheEnabled_InvalidateOnTick
	MODIFIER_VALUE_TECH_POWER = 170,
	// MModifierValueCacheEnabled_InvalidateOnTick
	MODIFIER_VALUE_TECH_POWER_PERCENT = 171,
	// MModifierValueCacheEnabled_InvalidateOnTick
	MODIFIER_VALUE_STOLEN_TECH_POWER = 172,
	MODIFIER_VALUE_WEAPON_POWER_PERCENT = 173,
	// MPropertyDescription = "Change air control by this percentage"
	MODIFIER_VALUE_AIR_CONTROL_PERCENT = 174,
	// MPropertyDescription = "How much more potential air acceleration to add"
	MODIFIER_VALUE_AIR_CONTROL_ACCEL_PERCENT = 175,
	// MPropertyDescription = "Adjust ability-spawned projectile speeds"
	MODIFIER_VALUE_ABILITY_PROJECTILE_SPEED_PERCENT = 176,
	// MPropertyDescription = "Adjust bullet projectile speeds"
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BONUS_BULLET_SPEED_PERCENT = 177,
	MODIFIER_VALUE_BASE_BULLET_SPEED_OVERRIDE = 178,
	// MPropertyDescription = "called when a bullet is shot.  Return the name of a sound to play"
	MODIFIER_VALUE_BULLET_SHOOT_SOUND = 179,
	// MPropertyDescription = "called when a bullet is shot.  Return the name of a sound to play for friendlies"
	MODIFIER_VALUE_BULLET_SHOOT_SOUND_FRIENDLY = 180,
	// MPropertyDescription = "called when a bullet is shot.  Return the name of a sound to play for enemies"
	MODIFIER_VALUE_BULLET_SHOOT_SOUND_ENEMY = 181,
	// MPropertyDescription = "Whiz Replacement sound"
	MODIFIER_VALUE_BULLET_SHOOT_SOUND_WHIZ = 182,
	// MPropertyDescription = "Whiz Left to right replacement sound"
	MODIFIER_VALUE_BULLET_SHOOT_SOUND_WHIZ_LEFT_TO_RIGHT = 183,
	// MPropertyDescription = "Whiz Right to left replacement"
	MODIFIER_VALUE_BULLET_SHOOT_SOUND_WHIZ_RIGHT_TO_LEFT = 184,
	// MPropertyDescription = "called when a player fires their gun. Takes the first string returned as a tracer replacement"
	MODIFIER_VALUE_TRACER_REPLACEMENT = 185,
	// MPropertyDescription = "called when a tracer for a gun is created on the client.  Return the name of a tracer to have it show up on top of the regular tracer"
	MODIFIER_VALUE_TRACER_ADDITIONAL = 186,
	// MPropertySuppressEnumerator
	// MPropertyDescription = "override owner's camera target with this entity"
	MODIFIER_VALUE_CAMERA_TARGET_OVERRIDE = 187,
	// MPropertySuppressEnumerator
	// MPropertyDescription = "A world-space position to apply to the root bone of the entity"
	MODIFIER_VALUE_VISUAL_ORIGIN_OVERRIDE = 188,
	// MPropertySuppressEnumerator
	// MPropertyDescription = "World-space rotation applied to the rendered model only, about the entity's world space center. The entity itself is never pitched or rolled"
	MODIFIER_VALUE_MODEL_RENDER_ROTATION = 189,
	// MPropertyDescription = "Set a value to override spectating Speed (So we don't have to network the whole ent we're spectating)"
	MODIFIER_VALUE_SPECTATING_SPEED_OVERRIDE = 190,
	MODIFIER_VALUE_WEAPON_DAMAGE_TO_NPC_INCREASE = 191,
	MODIFIER_VALUE_AIR_DRAG = 192,
	MODIFIER_VALUE_FALLING_DRAG = 193,
	// MPropertyDescription = "Ability damage against me heals the attacker"
	MODIFIER_VALUE_TECH_DAMAGE_TAKEN_HEALS_ATTACKER = 194,
	// MPropertyDescription = "Bullet damage against me heals the attacker"
	MODIFIER_VALUE_BULLET_DAMAGE_TAKEN_HEALS_ATTACKER = 195,
	// MPropertyDescription = "Tech damage I deal heals me"
	MODIFIER_VALUE_TECH_LIFESTEAL = 196,
	// MPropertyDescription = "Bullet damage I deal heals me"
	MODIFIER_VALUE_BULLET_LIFESTEAL = 197,
	// MPropertyDescription = "If set, overrides the attacker on all bullets fired"
	MODIFIER_VALUE_OVERRIDE_BULLET_ATTACKER = 198,
	// MPropertyDescription = "Override the sound we play when a melee attack hits an enemy"
	MODIFIER_VALUE_OVERRIDE_MELEE_HIT_SOUND = 199,
	// MPropertyDescription = "Override the sound we play when a melee attack hits nothing"
	MODIFIER_VALUE_OVERRIDE_MELEE_MISS_SOUND = 200,
	MODIFIER_VALUE_IMBUED_BONUS_DAMAGE = 201,
	MODIFIER_VALUE_IMBUED_BONUS_DURATION = 202,
	MODIFIER_VALUE_INTRA_BURST_SHOT_CYCLE_TIME_OVERRIDE = 203,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BONUS_BURST_SHOT_PERCENT = 204,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BONUS_BURST_SHOT_CONSTANT = 205,
	MODIFIER_VALUE_SPIN_UP_RATE_OVERRIDE = 206,
	MODIFIER_VALUE_SPIN_UP_DECAY_OVERRIDE = 207,
	MODIFIER_VALUE_SPIN_UP_MAX_CYCLE_TIME_OVERRIDE = 208,
	MODIFIER_VALUE_SPIN_UP_MAX_BURST_FIRE_COOLDOWN_OVERRIDE = 209,
	MODIFIER_VALUE_SPIN_UP_CURRENT_SPIN_RATE_OVERRIDE = 210,
	MODIFIER_VALUE_SPIN_UP_SOUND_OVERRIDE = 211,
	MODIFIER_VALUE_SPIN_DOWN_SOUND_OVERRIDE = 212,
	MODIFIER_VALUE_SPIN_LOOP_SOUND_OVERRIDE = 213,
	MODIFIER_VALUE_BONUS_CHANNEL_TIME_PERCENTAGE = 214,
	MODIFIER_VALUE_ABILITY_RESOURCE_MAX_ADDITIVE = 215,
	MODIFIER_VALUE_ABILITY_RESOURCE_REGEN_PER_SECOND_ADDITIVE = 216,
	MODIFIER_VALUE_ABILITY_RESOURCE_REGEN_PER_SECOND_PERCENTAGE = 217,
	MODIFIER_VALUE_PENDING_INCOMING_DAMAGE = 218,
	MODIFIER_VALUE_PENDING_INCOMING_HEAL = 219,
	MODIFIER_VALUE_CAMERA_WOBBLE_INTENSITY = 220,
	MODIFIER_VALUE_CAMERA_WOBBLE_SPEED = 221,
	MODIFIER_VALUE_RESPAWN_TIME_ADDITIVE = 222,
	MODIFIER_VALUE_RESPAWN_TIME_PERCENTAGE = 223,
	MODIFIER_VALUE_RESPAWN_RAMP_TIME_REDUCTION_PERCENT = 224,
	MODIFIER_VALUE_BOON_COUNT = 225,
	MODIFIER_VALUE_FOOTSTEP_ADDITIONAL = 226,
	MODIFIER_VALUE_FOOTSTEP_OVERRIDE = 227,
	MODIFIER_VALUE_MODEL_SCALE = 228,
	MODIFIER_VALUE_MODEL_CHANGE = 229,
	MODIFIER_VALUE_MODEL_SWAP = 230,
	// MPropertyDescription = "Effectiveness stats are base stats on heroes that give them innate bonus or deficiencies when getting certain stats from the shop"
	MODIFIER_VALUE_HERO_BULLET_LIFESTEAL_EFFECTIVENESS = 231,
	// MPropertyDescription = "Effectiveness stats are base stats on heroes that give them innate bonus or deficiencies when getting certain stats from the shop"
	MODIFIER_VALUE_HERO_SPIRIT_LIFESTEAL_EFFECTIVENESS = 232,
	// MPropertyDescription = "Override Parry FX"
	MODIFIER_VALUE_PARRY_FX_OVERRIDE = 233,
	// MPropertyDescription = "Switch the view to a named entity in the map"
	MODIFIER_VALUE_CAMERA_ENTITY_OVERRIDE = 234,
	MODIFIER_VALUE_CAMERA_LEVEL = 235,
	MODIFIER_VALUE_VISION_RADIUS = 236,
	MODIFIER_VALUE_MINIMAP_POSITION_OVERRIDE = 237,
	MODIFIER_VALUE_MINIMAP_CSS_CLASS = 238,
	MODIFIER_VALUE_HERO_CARD_OVERRIDE = 239,
	// MPropertyDescription = "When specified, self casts will be treated as casts on another target"
	MODIFIER_VALUE_SELFCAST_TARGET_OVERRIDE = 240,
	MODIFIER_VALUE_HERO_ATTACH_PARENT = 241,
	MODIFIER_VALUE_DOORWAY_MINIMAP_RANGE = 242,
	MODIFIER_VALUE_MATERIAL_SWAP = 243,
	MODIFIER_VALUE_MINIMAP_ZOOM = 244,
	MODIFIER_VALUE_PARRY_STUN_TIME_BONUS = 245,
	MODIFIER_VALUE_PARRY_COOLDOWN_REDUCTION_PERCENT = 246,
	MODIFIER_VALUE_AIR_DASH_DISTANCE_INCREASE_PERCENT = 247,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_BONUS_MELEE_RANGE = 248,
	// MModifierValueCacheEnabled_IgnoreParams
	MODIFIER_VALUE_JUMP_CHARGE_UP_TIME = 249,
	MODIFIER_VALUE_RATKING_ARMOR_HEALTH = 250,
	MODIFIER_VALUE_RATKING_ARMOR_HEALTH_MAX = 251,
	MODIFIER_VALUE_RATKING_NIBBLE_STACKS = 252,
	// MPropertySuppressEnumerator
	// MPropertyDescription = "A local-space position for offset for Weapon Obstruction Test"
	MODIFIER_VALUE_WEAPON_OBSTRUCTION_ORIGIN_OVERRIDE = 253,
	// MPropertyDescription = "Percentage scale on ability and item cast delay speed (25 casts 1.25x faster, -25 casts 0.75x as fast)"
	MODIFIER_VALUE_ABILITY_CAST_SPEED_PERCENT = 254,
	// MPropertyDescription = "Percentage of incoming damage whose health loss is deferred; the hit still counts as full damage for events, procs and interrupts"
	MODIFIER_VALUE_DEFERRED_DAMAGE_PERCENT = 255,
	// MPropertyDescription = "Percent reduction to knockback, knock-up and pull forces from enemies"
	MODIFIER_VALUE_DISPLACEMENT_RESISTANCE = 256,
	// MPropertyDescription = "Percent increase to the pickup drop chance of breakable props broken by the parent (30 = 1.3x)"
	MODIFIER_VALUE_BREAKABLE_PROP_DROP_CHANCE_PERCENT = 257,
	// MPropertyDescription = "Max time in seconds a parry can be held. Highest value wins, 0 = normal parry."
	MODIFIER_VALUE_PARRY_MAX_HOLD_TIME = 258,
	// MPropertyDescription = "Spirit Power per point of Weapon Damage. Replaces the parent's Spirit Power when above 0. Highest value wins."
	MODIFIER_VALUE_TECH_POWER_PER_WEAPON_DAMAGE = 259,
	MODIFIER_VALUE_SCREEN_WHITEOUT_REDUCTION_PERCENT = 260,
	// MPropertyDescription = "Percent of the grip lost on low friction ground (ice) that is restored. 100 = normal ground."
	// MModifierValueCacheEnabled_InvalidateOnTick_IgnoreParams
	MODIFIER_VALUE_LOW_FRICTION_GROUND_TRACTION_PERCENT = 261,
	// MPropertyDescription = "Nonzero when this unit cannot sell the item passed as the ability."
	MODIFIER_VALUE_ITEM_SELL_BLOCKED = 262,
	MODIFIER_VALUE_SLIPPERY_GROUND_PERCENT = 263,
	MODIFIER_VALUE_HEAL_REDUCTION_RESISTANCE = 264,
	// MPropertySuppressEnumerator
	MODIFIER_VALUE_COUNT = 265,
	// MPropertySuppressEnumerator
	MODIFIER_VALUE_INVALID = 65535,
};
