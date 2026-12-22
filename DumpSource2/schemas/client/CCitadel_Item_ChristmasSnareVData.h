// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_ChristmasSnareVData : public CitadelItemVData
{
	float32 m_flTangleBehindConeAngle; // = 145
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ImpactParticle;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_TetherModifier;
	CEmbeddedSubclass< CCitadelModifier > m_TangledTogetherModifier;
	CEmbeddedSubclass< CCitadelModifier > m_GravityModifier;
};
