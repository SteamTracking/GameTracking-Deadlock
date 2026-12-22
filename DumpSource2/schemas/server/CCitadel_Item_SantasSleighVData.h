// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_SantasSleighVData : public CitadelItemVData
{
	CEmbeddedSubclass< CCitadelModifier > m_RideModifier;
	CEmbeddedSubclass< CCitadelModifier > m_BarrierModifier;
	CSoundEventName m_strBoardSound;
	CSoundEventName m_strRideEndSound;
	bool m_bCarriesCaster; // = true
	int32 m_nReindeerCount; // = 3
	float32 m_flReindeerLeadDistance; // = 120
	float32 m_flReindeerSideSpacing; // = 70
	float32 m_flReindeerStepBack; // = 40
	float32 m_flClimbHeight; // = 50
	float32 m_flStepDownHeight; // = 50
	float32 m_flFloatDownRate; // = 15
	float32 m_flDistanceAboveGround; // = 15
	float32 m_flCornerSidestepStep; // = 8
	float32 m_flCornerSidestepBudget; // = 80
};
