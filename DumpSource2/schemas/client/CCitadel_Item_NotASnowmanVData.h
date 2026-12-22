// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_NotASnowmanVData : public CitadelItemVData
{
	CSubclassName< 0 > m_sSnowmanProp;
	CSoundEventName m_strBuildSound;
	CEmbeddedSubclass< CCitadelModifier > m_HiddenModifier;
	CEmbeddedSubclass< CCitadelModifier > m_OccupiedModifier;
	float32 m_flWallClearance; // = 40
	float32 m_flGroundSearchDistance; // = 2000
	float32 m_flExitInputDelay; // = 0.25
	float32 m_flExitCastTime; // = 0.4
	float32 m_flEnterCameraPitch;
};
