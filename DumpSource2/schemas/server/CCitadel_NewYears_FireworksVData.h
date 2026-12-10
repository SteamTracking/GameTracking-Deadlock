// MHasKV3TransferPolymorphicClassname
class CCitadel_NewYears_FireworksVData : public CEntitySubclassVDataBase
{
	// MPropertyDescription = "If checked, fireworks launch at the exact times listed in Choreography and the show ends after the last cue. Otherwise a random show is generated from Random Particles."
	bool m_bUseChoreography;
	// MPropertyStartGroup = "Random"
	// MPropertySuppressExpr = "m_bUseChoreography"
	// MPropertyDescription = "How long the fireworks go for"
	uint32 m_unShowDurationSeconds; // = 20
	// MPropertySuppressExpr = "m_bUseChoreography"
	// MPropertyDescription = "Minimum time between firework shots"
	float32 m_flFireworkIntervalMin; // = 2
	// MPropertySuppressExpr = "m_bUseChoreography"
	// MPropertyDescription = "Maximum time between firework shots"
	float32 m_flFireworkIntervalMax; // = 6
	// MPropertySuppressExpr = "m_bUseChoreography"
	// MPropertyDescription = "Each shot picks one of these at random"
	// MPropertyAutoExpandSelf
	CUtlVector< CitadelFireworkParticle_t > m_vecRandomParticles;
	// MPropertySuppressExpr = "m_bUseChoreography"
	// MPropertyDescription = "Name of particle control point config to use for the firework"
	CUtlString m_strPreviewParticleEffectConfig;
	// MPropertyStartGroup = "Choreography"
	// MPropertySuppressExpr = "m_bUseChoreography == false"
	// MPropertyAutoExpandSelf
	CUtlVector< CitadelFireworkCue_t > m_vecChoreography;
};
