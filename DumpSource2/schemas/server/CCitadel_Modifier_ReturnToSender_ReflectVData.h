// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_ReturnToSender_ReflectVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	float32 m_flMinReflectSoundInterval; // = 0.03
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ShooterHitParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ReflectParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strReflectSound;
};
