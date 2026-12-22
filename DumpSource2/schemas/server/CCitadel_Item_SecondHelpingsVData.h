// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_SecondHelpingsVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_KillParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strKillSound;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_ProcNotificationModifier;
	CEmbeddedSubclass< CCitadelModifier > m_AtTheTableModifier;
};
