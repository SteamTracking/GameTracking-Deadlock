// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_SnowAngel_AuraVData : public CCitadelModifierAuraVData
{
	// MPropertyStartGroup = "Visuals"
	// MPropertyDescription = "Ring at the edge of the healing area. CP1 = ( radius, 1, 1 )"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_AreaParticle;
	// MPropertyDescription = "Ambient snow in the healing area. CP1 = ( radius, 1, 1 )"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_SnowParticle;
	// MPropertyDescription = "Plays once when the snow angel appears"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_AppearParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_RadiusRingParticle;
	float32 m_flRadiusRingAlpha; // = 0.15
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strAppearSound;
};
