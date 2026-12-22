// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_Peppermint_ProcVData : public CCitadel_Modifier_BaseEventProcVData
{
	CEmbeddedSubclass< CCitadelModifier > m_StaminaStolenModifier;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strStealSound;
};
