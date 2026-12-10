// MHasKV3TransferPolymorphicClassname
class CCitadel_Hideout_BallVData : public CEntitySubclassVDataBase
{
	float32 m_flModelScale; // = 3
	// MPropertyDescription = "A bit of grace distance ontop of the player's capsule vs the ball radius, to make contact a little easier"
	float32 m_flBallTouchRadius; // = 7
	float32 m_flLateralDamping;
	float32 m_flForceMult; // = 10
	float32 m_flForceMultBullet; // = 50
	float32 m_flMaxDistanceAway; // = 3000
	float32 m_flDamagePositionOffset; // = 32
	CSoundEventName m_strKickSoundName;
	CSoundEventName m_strHeavyKickSoundName;
	CSoundEventName m_strGoalSoundName;
	// MPropertyStartGroup = "Ball Touch Force"
	// MPropertyDescription = "Always kick at least this much in the direction the player is facing."
	float32 m_flMinPlayerBallTouchForce; // = 10
	// MPropertyStartGroup = "Ball Light Melee Forces"
	// MPropertyDescription = "Same as above but when meleeing"
	float32 m_flMinPlayerLightMeleeForce; // = 20
	// MPropertyDescription = "Degrees pitch to launch the ball up"
	float32 m_flPlayerLightMeleeChipAngle; // = 75
	// MPropertyDescription = "Same as above but when heavy meleeing. Note you're at zero speed when delivering melee so this must be higher than you'd think"
	float32 m_flMinPlayerHeavyMeleeForce; // = 100
	// MPropertyDescription = "The player's speed in the direciton they are headed is multiplied by this."
	float32 m_flForceMultPlayer; // = 2
	// MPropertyDescription = "Proportion of player's speed inherited directly from the player."
	float32 m_flInheritPlayerSpeedMultiplier; // = 0.125
	// MPropertyDescription = "When > 0, then damage applies more physics impulses based on positions."
	float32 m_flVPhysicsForceMul;
	// MPropertyDescription = "Looking at your feet vs looking at the horizon creates a multiplier to the kick - aim up to lob/shoot, aim down to dribble."
	CPiecewiseCurve m_ForceVSCameraPitch;
	// MPropertyStartGroup = "Misc Juggle Minigame"
	// MPropertyDescription = "Hideout only. When off the ball never starts a juggle run, so none of the minigame below applies."
	bool m_bJuggleMinigame;
	// MPropertyDescription = "Keep the player on their feet by adding more of a degree of randomness the more the juggle count goes up."
	CPiecewiseCurve m_ConsecutiveJugglesVsRandomness;
	// MPropertyDescription = "Spin (deg/s) at full randomness, about cross( next adjustment, up ), so the ball shows which way the next juggle will drift. Negative flips it, 0 disables."
	float32 m_flJuggleTelegraphSpin; // = 720
	// MPropertyDescription = "The more difficult we get, the more random the gravity after each apex. So if this is 0.5, gravity multiplier will be random[1..1.5] when at max difficulty"
	float32 fl_MaxExtraGravityScale; // = 0.5
	// MPropertyDescription = "A juggle run counts as begun from this many juggles: the counter, apex effects and labels and the landing popup show from here, dropping it shatters the ball, and walking body touches stop voiding it (below this they void the run)."
	int32 m_nJugglesRequiredToBeginJuggleRun; // = 3
	// MPropertyDescription = "Played where the ball bounces off a player during a juggle run, to match the melee hit fx"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_JuggleBodyBounceParticle; // = "particles/abilities/melee_impact.vpcf"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_BallApexParticle;
	// MPropertyDescription = "Play a sound each time we reach an apex from Juggles Required To Begin Juggle Run on"
	CSoundEventName m_strBallApexSound;
	// MPropertyDescription = "Plays when the juggle run ends (the ball touches a ground surface). This is not the same as contact sounds. It's a gameplay event"
	CSoundEventName m_strJuggleRunEnded;
	// MPropertyDescription = "Played where a begun run (at least Juggles Required To Begin Juggle Run) lands with an explosion that deals no damage (below Explosion Damage From Juggles). Particle CP0: ball position. CP3 x: difficulty 0..1, y: number of juggles."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_JuggleRunEndParticle;
	// MPropertyDescription = "Dropping a begun run shatters the ball: it explodes, the juggler may say Sorry, and a spawner-owned ball breaks into its model's break pieces and the spawner makes a new one. Balls without a spawner explode but stay whole."
	CSoundEventName m_strShatterSound;
	float32 m_flShatterRemoveDelay; // = 0.5
	// MPropertyDescription = "Explosion radius by juggle count at the drop. Evaluated clamped."
	CPiecewiseCurve m_ExplosionRadiusVsJuggles;
	// MPropertyDescription = "Explosions from runs shorter than this still play their effects and sound at their radius, but deal no damage and knock nobody back."
	int32 m_nExplosionDamageFromJuggles; // = 10
	// MPropertyDescription = "Explosion pure damage by juggle count at a shattering drop, from Explosion Damage From Juggles on. Credited to the juggler and hits every hero in line of sight, juggler included. Evaluated clamped; 0 means no damage. Juggles Required To Begin Juggle Run decides when it explodes, and a radius of 0 means no explosion."
	CPiecewiseCurve m_ExplosionDamageVsJuggles;
	// MPropertyDescription = "Heroes whose collision box is within this fraction of the explosion radius take full damage. Beyond it damage eases down quadratically to Edge Damage Frac at the radius."
	float32 m_flExplosionFullDamageRadiusFrac; // = 0.15
	// MPropertyDescription = "Fraction of the explosion damage dealt at the edge of the radius."
	float32 m_flExplosionEdgeDamageFrac; // = 0.2
	// MPropertyDescription = "Seconds for the blast to reach the edge of its radius. Each hero is hit after ( distance / radius ) of this, like a shockwave."
	float32 m_flExplosionEdgeDelay; // = 0.125
	// MPropertyDescription = "Knockback speed by juggle count at the drop. Evaluated clamped. Every hero the blast damages, juggler and teammates included, is launched at this speed both upward and away from the blast."
	CPiecewiseCurve m_ExplosionKnockbackVsJuggles;
	// MPropertyDescription = "Particle CP0: ball position. CP1 x: explosion radius. CP3 x: difficulty 0..1, y: number of juggles, z: explosion damage. CP4: juggle tier color."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ExplosionParticle; // = "particles/weapon_fx/weapon_grenade_explosion.vpcf"
	CSoundEventName m_strExplosionSound; // = "Neutral.BarrelBomb.Wood.Explode"
	// MPropertyDescription = "Seconds after a begun run is dropped before the juggler says sorry. {actor}_Ping_Sorry_JuggleDrop's cooldown limits how often. Negative disables it."
	float32 m_flDropApologyDelay; // = 1.13
	// MPropertyDescription = "Praise and Careful lines come from the nearest other living hero within this distance of the juggler."
	float32 m_flWatcherRadius; // = 1500
	// MPropertyDescription = "When a run reaches this many juggles, the nearest watcher says Good Job (ping VO). 0 disables it."
	int32 m_nPraiseAtJuggles; // = 15
	// MPropertyDescription = "From this many juggles on, each apex may have the nearest other hero say Careful <juggler> after Careful Delay. The chance is Chance25 in the talker rules. 0 disables it."
	int32 m_nCarefulFromJuggles; // = 10
	float32 m_flCarefulDelay; // = 0.5
	// MPropertyDescription = "After a Careful actually plays, wait this long before trying again. Matches the ping system's 8s repeat skip."
	float32 m_flCarefulMinGap; // = 8
	// MPropertyDescription = "Seconds after the praise that the juggler may reply Thanks. The 25% roll is Chance25 on {actor}_Ping_Thank_You_JuggleReply."
	float32 m_flPraiseThanksDelay; // = 1.5
	// MPropertyStartGroup = "Visuals"
	// MPropertyDescription = "When a run hits one of these juggle counts, its particle plays on the ball and the previous one is killed immediately."
	CUtlVector< JuggleRaysThreshold_t > m_JuggleRaysThresholds;
	// MPropertyDescription = "Material attributes applied on spawn and whenever a juggle run ends."
	CUtlVector< JuggleBallRenderAttr_t > m_JuggleBallRenderAttributesReset;
	// MPropertyDescription = "Single float material attributes applied on spawn and whenever a juggle run ends."
	CUtlVector< JuggleBallRenderFloat_t > m_JuggleBallRenderFloatsReset;
	// MPropertyDescription = "Material group applied on spawn and whenever a juggle run ends."
	CModelMaterialGroupName m_ResetMaterialGroup;
	// MPropertyDescription = "Original CP3 value for particle glows"
	// MPropertyAttributeEditor = "VectorColor()"
	Vector m_vOriginalParticleColor; // = [ 0, 1, 0.431 ]
	// MPropertyDescription = "Model"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeCModel > > m_hModel;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_AmbientParticle;
};
