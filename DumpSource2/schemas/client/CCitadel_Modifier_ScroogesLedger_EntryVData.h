// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_ScroogesLedger_EntryVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Gameplay"
	// MPropertyDescription = "Soul sources that don't count as income and are skipped"
	CUtlVector< ECurrencySource > m_vecIgnoredSources;
};
