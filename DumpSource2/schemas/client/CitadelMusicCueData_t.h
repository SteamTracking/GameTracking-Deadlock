class CitadelMusicCueData_t
{
	CSoundEventName m_strSoundEvent;
	EMusicState_t m_nDeferState; // = "EMusicState_Invalid"
	float32 m_flBpm; // = -1
	float32 m_flExitTimeSeconds; // = -1
	bool m_bInterruptStop; // = true
	bool m_bSetToNoneStateWhenFinished; // = true
	bool m_bResume;
	bool m_bSeekToRandomMarker;
	bool m_bDisableFirstSeek;
	CUtlVector< float32 > m_SyncTimes;
	float32 m_flSyncOffset;
	CUtlOrderedMap< CUtlString, CitadelMusicChord_t > m_Chords;
	CUtlVector< CUtlString > m_Arpeggiators;
};
