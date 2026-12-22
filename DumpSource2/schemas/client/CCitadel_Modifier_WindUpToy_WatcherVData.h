// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_WindUpToy_WatcherVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	// MPropertyStartGroup = "Gameplay"
	// MPropertyDescription = "How often (seconds) to check if the toy is done winding up"
	float32 m_flWindUpCheckInterval; // = 0.1
	// MPropertyDescription = "Max time the bonus stays on the ability it was used on (for channels and other long abilities)"
	float32 m_flMaxCastBonusTime; // = 25
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_WoundUpModifier;
	CEmbeddedSubclass< CCitadelModifier > m_CastBonusModifier;
};
