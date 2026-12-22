// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_SnowDay_FrozenVData : public CCitadelModifierVData
{
	float32 m_flArrivalRadiusScale; // = 0.75
	float32 m_flMinArrivalRadius; // = 150
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ArrivalParticle;
};
