// MHasKV3TransferPolymorphicClassname
class CCitadelHideoutInteractableModifierVData : public CCitadelModifierVData
{
	CUtlString m_strInteractLocString;
	EHideoutButtonInteractStyle m_nInteractStyle; // = "k_eHideoutUse"
	float32 m_flInteractDistance;
	CEmbeddedSubclass< CCitadelModifier > m_InteractModifier;
	// MPropertyDescription = "Apply the interact modifier to the prop instead of the player. Interaction is disabled while the prop still has it."
	bool m_bInteractModifierOnParent;
};
