// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_NewYearsCountdown_CountdownVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_FireworksModifier;
	CEmbeddedSubclass< CCitadelModifier > m_SlowModifier;
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_FireworksBlastParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strCountdownSound;
	CSoundEventName m_strFireworkSound;
};
