// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_HideoutLookAtVData : public CCitadelModifierVData
{
	// MPropertyDescription = "Farthest player to look at"
	float32 m_flRange; // = 900
	// MPropertyDescription = "Players more than this many degrees off the prop's forward are ignored"
	float32 m_flMaxYaw; // = 105
	// MPropertyDescription = "Added to a player's EyePosition, which sits at the crown, to get the point to look at"
	float32 m_flTargetOffsetZ; // = -96
	// MPropertyStartGroup = "Head"
	float32 m_flHeadMaxPitchUp; // = 45
	float32 m_flHeadMaxPitchDown; // = 60
	// MPropertyDescription = "Seconds the head lags behind the eyes"
	float32 m_flHeadDelay; // = 0.5
	// MPropertyDescription = "Degrees the head still has to turn for head_tilt to reach 1"
	float32 m_flHeadTiltAngle; // = 45
	// MPropertyStartGroup = "Eyes"
	// MPropertyDescription = "Eye limits from the head's forward, clamped as an ellipse"
	float32 m_flEyeMaxYaw; // = 15
	float32 m_flEyeMaxPitchUp; // = 11
	float32 m_flEyeMaxPitchDown; // = 15
};
