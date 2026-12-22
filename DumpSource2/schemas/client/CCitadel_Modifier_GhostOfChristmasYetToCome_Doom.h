class CCitadel_Modifier_GhostOfChristmasYetToCome_Doom : public CCitadel_Modifier_GhostOfChristmasYetToCome_Vision
{
	ParticleIndex_t m_nDebuffFXIndex;
	ParticleIndex_t m_nWarningFXIndex;
	ParticleIndex_t m_nFinalWarningFXIndex;
	int32 m_nLastInKillzone;
	bool m_bWarningParticleCreated;
	bool m_bFinalWarningParticleCreated;
};
