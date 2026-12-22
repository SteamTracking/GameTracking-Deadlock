// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_CharityKettleVData : public CitadelItemVData
{
	int32 m_nPoorestRecipientChoices; // = 2
	CEmbeddedSubclass< CCitadelModifier > m_RecipientChoiceModifier;
	// MPropertyStartGroup = "Donations"
	// MPropertyDescription = "Soul sources the kettle takes a cut of"
	CUtlVector< ECurrencySource > m_vecDonationSources;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strDonationSound;
};
