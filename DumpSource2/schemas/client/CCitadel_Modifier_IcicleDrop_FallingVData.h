// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_IcicleDrop_FallingVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_SlowModifier;
	CEmbeddedSubclass< CCitadelModifier > m_ImmobilizeModifier;
	CEmbeddedSubclass< CCitadelModifierAura > m_IcePatchModifier;
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_WarningParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_WarningParticleFriendly;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_IcicleParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ImpactParticle;
	float32 m_flFallHeight; // = 600
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strImpactSound;
	CSoundEventName m_strFallingWarningSound;
};
