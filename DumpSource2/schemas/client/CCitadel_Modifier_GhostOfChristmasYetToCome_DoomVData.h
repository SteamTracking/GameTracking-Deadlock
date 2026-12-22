// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_GhostOfChristmasYetToCome_DoomVData : public CCitadel_Modifier_GhostOfChristmasYetToCome_VisionVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_FateParticle;
	// MPropertyDescription = "Spawned on the doomed hero when WarningParticleTime seconds remain. Plays with endcap on ending."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_WarningParticle;
	float32 m_flWarningParticleTime; // = 10
	// MPropertyDescription = "Spawned on the doomed hero when FinalWarningParticleTime seconds remain. Plays its endcap on ending."
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_FinalWarningParticle;
	float32 m_flFinalWarningParticleTime; // = 3
	// MPropertyStartGroup = "Sounds"
	// MPropertyDescription = "Only the doomed hero hears this. FinalWarningTime should match the sound's length."
	CSoundEventName m_strFinalWarningSound;
	CSoundEventName m_strFateSound;
};
