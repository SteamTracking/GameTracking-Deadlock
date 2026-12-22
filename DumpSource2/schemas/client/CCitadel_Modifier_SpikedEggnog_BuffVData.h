// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_SpikedEggnog_BuffVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Stumble"
	// MPropertyDescription = "Stumble can't happen until this many seconds into the buff"
	float32 m_flStumbleEarliestTime; // = 2
	// MPropertyDescription = "Stumble has to happen at least this many seconds before the buff ends"
	float32 m_flStumbleLatestTimeBeforeEnd; // = 1
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strStumbleSound;
};
