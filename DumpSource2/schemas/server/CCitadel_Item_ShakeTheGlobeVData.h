// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_ShakeTheGlobeVData : public CitadelItemVData
{
	float32 m_flMinTossDistance; // = 160
	float32 m_flMaxTossDistance; // = 400
	float32 m_flLandingNavSearchDistance; // = 120
	int32 m_nLandingSpotAttempts; // = 8
	float32 m_flMaxAirTime; // = 3
	float32 m_flTossParticleRadius; // = 160
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_TossParticle;
	CSoundEventName m_strTossSound;
	CEmbeddedSubclass< CCitadelModifier > m_AirborneModifier;
};
