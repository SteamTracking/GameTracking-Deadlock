// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_Mistletoe_LinkVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Gameplay"
	// MPropertyDescription = "How often (seconds) to check the partner is still alive, linked and in range"
	float32 m_flLinkCheckInterval; // = 0.1
	// MPropertyDescription = "Share overheal too (healing wasted because the hero was at full health)"
	bool m_bShareOverheal;
	// MPropertyStartGroup = "Visuals"
	// MPropertyDescription = "Tether shown while the two heroes are in range. CP0 and CP1 are the heroes."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_TetherParticle;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_MeetInTheMiddleModifier;
	CEmbeddedSubclass< CCitadelModifier > m_RescueModifier;
};
