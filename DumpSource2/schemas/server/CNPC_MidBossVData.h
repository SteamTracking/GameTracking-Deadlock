// MHasKV3TransferPolymorphicClassname
class CNPC_MidBossVData : public CAI_CitadelNPCVData
{
	int32 m_iStartingHealth; // = 6000
	int32 m_iHealthGainPerMinute; // = 325
	float32 m_flLowHealthSoundHealthFraction; // = 0.2
	float32 m_flLowHealthSoundHealthFractionLeading; // = 0.6
	float32 m_flLowHealthSoundHealthFractionTrailing; // = 0.1
	float32 m_flAggroDuration; // = 4
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_DyingSmallExplosion;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_DyingFinalExplosion;
	float32 m_flDyingDuration; // = 2
};
