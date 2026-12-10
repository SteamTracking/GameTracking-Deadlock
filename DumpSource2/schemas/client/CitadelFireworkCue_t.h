class CitadelFireworkCue_t
{
	// MPropertyDescription = "Seconds after the show starts to launch this firework"
	float32 m_flTime;
	// MPropertyDescription = "Optional particle to launch at this cue"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_Particle;
	// MPropertyDescription = "Name of particle control point config to use for this firework"
	// MPropertySuppressField
	CUtlString m_strPreviewParticleEffectConfig;
	// MPropertyDescription = "Optional targetname of the entity (e.g. a prop_dynamic) to animate at this cue; wildcards allowed"
	CUtlString m_strAnimationTarget;
	// MPropertyDescription = "Animation sequence to play on the target"
	CUtlString m_strAnimationName;
	// MPropertyDescription = "Sound to play on the target"
	CSoundEventName m_strStartSoundEvent; // = "Seasonal.NyeCelebrate.Fireworks.Rand"
};
