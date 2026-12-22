// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_ScroogesLedger_ProcVData : public CCitadel_Modifier_BaseEventProcVData
{
	CEmbeddedSubclass< CCitadel_Modifier_Base_Buildup > m_BuildUpModifier;
	CEmbeddedSubclass< CCitadelModifier > m_LedgerModifier;
	float32 m_flLedgerRefreshInterval; // = 0.5
};
