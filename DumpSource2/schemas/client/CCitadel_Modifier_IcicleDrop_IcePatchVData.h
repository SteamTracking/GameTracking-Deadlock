// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_IcicleDrop_IcePatchVData : public CCitadelModifierAuraVData
{
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_IceParticle;
	int32 m_nIceParticleCount; // = 4
	float32 m_flIceParticleRadiusScale; // = 0.2
	float32 m_flMaxHeightDifference; // = 120
};
