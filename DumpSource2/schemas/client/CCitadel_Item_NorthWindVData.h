// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_NorthWindVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Modifiers"
	// MPropertyDescription = "Runs the wind stream. Put on a thinker placed where the item was used, facing the owner's aim direction."
	CEmbeddedSubclass< CCitadelModifier > m_StreamModifier;
};
