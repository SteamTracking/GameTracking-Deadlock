// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_RollingSnowballVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_BurstParticle;
	// MPropertyDescription = "Radius of the projectile model at scale 1, used to scale the model to the snowball's current size"
	float32 m_flSnowballModelRadius; // = 7
	// MPropertyStartGroup = "Gameplay"
	CEmbeddedSubclass< CCitadelModifier > m_SlowModifier;
	// MPropertyDescription = "Horizontal knockback speed applied to enemies the snowball hits"
	float32 m_flKnockAwaySpeed; // = 250
	// MPropertyDescription = "Max step height the snowball can roll up or down while staying grounded"
	float32 m_flClimbHeight; // = 30
	// MPropertyDescription = "Fall acceleration after the snowball rolls off a ledge"
	float32 m_flFloatDownRate; // = 20
	// MPropertyDescription = "Cap on the height used for ground and wall traces (normally the snowball's radius). Keeps big snowballs from getting stuck on overhangs or climbing onto roofs."
	float32 m_flMaxGroundTestHeight; // = 100
};
