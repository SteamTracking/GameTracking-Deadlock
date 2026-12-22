// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_SnowAngel_WatcherVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	// MPropertyStartGroup = "Modifiers"
	// MPropertyDescription = "Aura placed where the owner died"
	CEmbeddedSubclass< CCitadelModifierAura > m_AuraModifier;
	// MPropertyStartGroup = "Gameplay"
	// MPropertyDescription = "How far down to trace for ground to put the snow angel on"
	float32 m_flGroundSearchDistance; // = 2000
};
