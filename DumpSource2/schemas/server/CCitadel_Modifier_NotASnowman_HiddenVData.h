// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_NotASnowman_HiddenVData : public CCitadelModifierVData
{
	CEmbeddedSubclass< CCitadelModifier > m_SpiritModifier;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_TeamSpotlightParticle;
	CitadelCameraOperationsSequence_t m_cameraSequenceMiddleSnowman;
	float32 m_flSnowmanCheckInterval; // = 0.05
	float32 m_flOwnerMovedDistance; // = 100
};
