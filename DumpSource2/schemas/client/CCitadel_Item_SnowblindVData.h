// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_SnowblindVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_WhiteoutModifier;
	CEmbeddedSubclass< CCitadelModifier > m_ImmunityModifier;
};
