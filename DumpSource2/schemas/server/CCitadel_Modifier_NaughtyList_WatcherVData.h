// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_NaughtyList_WatcherVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	// MPropertyStartGroup = "Gameplay"
	float32 m_flListRefreshInterval; // = 0.5
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_MarkModifier;
};
