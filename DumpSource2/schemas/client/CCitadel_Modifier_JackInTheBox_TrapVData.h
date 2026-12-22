// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_JackInTheBox_TrapVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_RevealModifier;
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_SpringParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_RadiusRingParticle;
	float32 m_flRadiusRingAlpha; // = 0.15
	// MPropertyStartGroup = "Gameplay"
	float32 m_flScanInterval; // = 0.1
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strArmedSound;
	CSoundEventName m_strWindUpSound;
	CSoundEventName m_strSpringSound;
};
