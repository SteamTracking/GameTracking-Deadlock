// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_ChristmasCracker_ProcVData : public CCitadel_Modifier_BaseEventProcVData
{
	CEmbeddedSubclass< CCitadelModifier > m_AllyPullModifier;
	CEmbeddedSubclass< CCitadelModifier > m_PoppedModifier;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_PopParticle;
	CSoundEventName m_strPopSound;
	float32 m_flAllySearchInterval; // = 1
};
