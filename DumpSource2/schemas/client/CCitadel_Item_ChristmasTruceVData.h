// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_ChristmasTruceVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_TruceModifier;
	CEmbeddedSubclass< CCitadelModifier > m_UnstoppableModifier;
	CEmbeddedSubclass< CCitadelModifier > m_ObjectiveModifier;
};
