// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_StarOfWonder_PillarVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_RevealModifier;
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_PillarParticle;
	float32 m_flBeamHeight; // = 1200
	// MPropertyStartGroup = "Gameplay"
	float32 m_flHalfHeight; // = 400
	float32 m_flFollowLagTime; // = 0.5
	float32 m_flFollowAccelTime; // = 1
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strPillarLoopSound;
};
