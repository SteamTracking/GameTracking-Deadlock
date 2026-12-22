// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_ShakeTheGlobe_AirborneVData : public CCitadelModifierVData
{
	int32 m_nJoltCount; // = 4
	float32 m_flJoltScatter; // = 150
	float32 m_flJoltMinHeight; // = 90
	float32 m_flJoltMaxHeight; // = 240
	float32 m_flMaxJoltSpeed; // = 2400
	float32 m_flMinTumbleSpeed; // = 270
	float32 m_flMaxTumbleSpeed; // = 540
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_LandParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_AllyLandParticle;
	CSoundEventName m_strEnemyLandSound;
	CSoundEventName m_strAllyLandSound;
	CEmbeddedSubclass< CCitadelModifier > m_SlowModifier;
	CEmbeddedSubclass< CCitadelModifier > m_HasteModifier;
};
