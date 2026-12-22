// MHasKV3TransferPolymorphicClassname
class CCitadelClientPickupVData : public CEntitySubclassVDataBase
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeCModel > > m_Model;
	float32 m_flModelScale; // = 1
	// MPropertyDescription = "Seconds the pickup takes to scale up to full size after it spawns."
	float32 m_flScaleInTime; // = 0.25
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_HoverParticle;
	// MPropertyDescription = "Played on the owner when the pickup finishes vacuuming into them."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_CollectParticle;
	// MPropertyDescription = "Overhead effect played on the owner after collecting, showing the pickup model like permanent buff pickups do."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_GainedParticle;
	Color m_GainedColor; // = [ 255, 255, 255 ]
	// MPropertyDescription = "Played to the owner when the pickup finishes vacuuming into them."
	CSoundEventName m_strCollectSound;
	// MPropertyStartGroup = "Motion"
	// MPropertyDescription = "Seconds the pickup hovers before vacuuming in."
	float32 m_flHoverDuration; // = 1
	// MPropertyDescription = "Seconds the pickup takes to fly from its hover spot into the player."
	float32 m_flVacuumDuration; // = 0.35
	float32 m_flBobAmplitude; // = 3
	// MPropertyDescription = "Bobs per second while hovering."
	float32 m_flBobFrequency; // = 1.5
	// MPropertyDescription = "Degrees per second."
	float32 m_flSpinRate; // = 90
};
