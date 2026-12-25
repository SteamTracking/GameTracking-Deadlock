// MHasKV3TransferPolymorphicClassname
class CCitadelClientPickupVData : public CEntitySubclassVDataBase
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeCModel > > m_Model;
	float32 m_flModelScale; // = 1
	// MPropertyDescription = "Seconds the pickup takes to scale up to full size after it spawns."
	float32 m_flScaleInTime; // = 0.25
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_HoverParticle;
	// MPropertyDescription = "Sent to the hover particle on CP60, like regular pickups' m_Color."
	Color m_HoverColor; // = [ 255, 255, 255 ]
	// MPropertyDescription = "Played on the owner when the pickup finishes vacuuming into them."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_CollectParticle;
	// MPropertyDescription = "Overhead effect played on the owner after collecting, showing the pickup model like permanent buff pickups do."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_GainedParticle;
	Color m_GainedColor; // = [ 255, 255, 255 ]
	// MPropertyDescription = "Played to the owner when the pickup finishes vacuuming into them."
	CSoundEventName m_strCollectSound;
	// MPropertyStartGroup = "Motion"
	// MPropertyDescription = "Units above its spawn point that the pickup hovers."
	float32 m_flHoverHeight;
	// MPropertyDescription = "Seconds the pickup takes to rise from its spawn point up to m_flHoverHeight."
	float32 m_flRiseTime; // = 0.75
	// MPropertyDescription = "Seconds the pickup hovers before vacuuming in."
	float32 m_flHoverDuration; // = 1
	// MPropertyDescription = "Seconds the pickup takes to fly from its hover spot into the player."
	float32 m_flVacuumDuration; // = 0.35
	float32 m_flBobAmplitude; // = 3
	// MPropertyDescription = "Bobs per second while hovering."
	float32 m_flBobFrequency; // = 1.5
	// MPropertyDescription = "Degrees per second."
	float32 m_flSpinRate; // = 90
	// MPropertyStartGroup = "Fly To Entity"
	// MPropertyDescription = "If set and found, the pickup flies here after hovering instead of into the player. That entity is hidden for the owner until the pickup lands, then shown."
	CUtlString m_strFlyToEntityName;
	// MPropertyDescription = "Seconds the flight to the entity takes."
	float32 m_flFlyDuration; // = 1.25
	// MPropertyDescription = "How far above the higher end of the flight the arc peaks."
	float32 m_flFlyArcHeight; // = 48
	// MPropertyDescription = "Played at the entity when the pickup lands on it."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_LandParticle;
	// MPropertyDescription = "Played at the entity when the pickup lands on it."
	CSoundEventName m_strLandSound;
};
