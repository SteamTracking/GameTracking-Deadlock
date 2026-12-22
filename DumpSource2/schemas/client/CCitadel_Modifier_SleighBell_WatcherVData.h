// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_SleighBell_WatcherVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_BellModifier;
	CEmbeddedSubclass< CCitadelModifier > m_MarkModifier;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strProcSound;
};
