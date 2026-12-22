// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_SnowDayVData : public CitadelItemVData
{
	float32 m_flCastParticleRadius; // = 400
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_CastParticle;
	CEmbeddedSubclass< CCitadelModifier > m_FrozenEnemyStructureModifier;
	CEmbeddedSubclass< CCitadelModifier > m_FrozenAlliedStructureModifier;
};
