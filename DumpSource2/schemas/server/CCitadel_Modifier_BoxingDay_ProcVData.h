// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_BoxingDay_ProcVData : public CCitadel_Modifier_BaseEventProcVData
{
	// MPropertyStartGroup = "Present"
	CSubclassName< 0 > m_sPresentProp;
	CSubclassName< 0 > m_sPresentBuffPickup;
	int32 m_nThrowDirectionAttempts; // = 10
	float32 m_flBehindVictimConeDegrees; // = 30
	int32 m_nTumblePitchFlips; // = 2
	int32 m_nTumbleRollFlips; // = 1
	float32 m_flGroundSearchDistance; // = 2000
	float32 m_flBrokenPresentRemoveDelay; // = 1
};
