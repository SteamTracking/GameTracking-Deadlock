// MHasKV3TransferPolymorphicClassname
class CCitadelHideoutInteractableModifierVData : public CCitadelModifierVData
{
	CUtlString m_strInteractLocString;
	EHideoutButtonInteractStyle m_nInteractStyle; // = "k_eHideoutUse"
	float32 m_flInteractDistance;
	CEmbeddedSubclass< CCitadelModifier > m_InteractModifier;
};
