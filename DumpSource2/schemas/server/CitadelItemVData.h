// MHasKV3TransferPolymorphicClassname
class CitadelItemVData : public CitadelAbilityVData
{
	EModTier_t m_iItemTier; // = "EModTier_Invalid"
	int32 m_nShopPriceOverride; // = -1
	bool m_bWarnIfNoAffectedAbilities;
	bool m_bShowTextDescription; // = true
	EShopFilters_t m_eDisableShopFilters;
	EShopFilters_t m_eAdditionalShopFilters;
	EShopFilters_t m_eGeneratedShopFilters;
	EAbilityRequirements_t m_eAbilityRequirements;
	CPanoramaImageName m_strShopIconLarge;
	CUtlString m_strLocSearchString;
	// MPropertyFriendlyName = "Shop Data"
	int32 m_nShopVersion;
	CUtlString m_strDisableItemTarget;
	CUtlString m_strOverrideDisplayNameLocToken;
	// MPropertyFriendlyName = "Disabled for bots"
	bool m_bDisabledForBots;
	// MPropertyFriendlyName = "Allow Item Stacking"
	bool m_bAllowItemStacking; // = true
	bool m_bNotPurchasable;
	// MPropertyFriendlyName = "Corrupted Item"
	CorruptedItemInfo_t m_CorruptedItemInfo;
	EModTier_t m_eChristmasBrokerTier; // = "EModTier_Invalid"
	bool m_bChristmasBrokerUnfinished;
	bool m_bChristmasBrokerDisabledInStreetBrawl;
	bool m_bChristmasBrokerOfferedToOnePlayerPerTeam;
	bool m_bChristmasBrokerOfferedToTrailingTeamOnly;
	float32 m_flChristmasBrokerOfferWeight; // = 1
	CUtlVector< CSubclassName< 5 > > m_vecComponentItems;
	// MPropertyCustomFGDType = "vdata_choice:scripts/heroes.vdata"
	CUtlVector< CUtlString > m_vecDisabledOnHeroes;
};
