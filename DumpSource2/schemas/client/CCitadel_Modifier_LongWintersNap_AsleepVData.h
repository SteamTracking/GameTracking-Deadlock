// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_LongWintersNap_AsleepVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_AsleepParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_WakeHealParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_SnoozeParticle;
	CSoundEventName m_strSnoozeSound;
};
