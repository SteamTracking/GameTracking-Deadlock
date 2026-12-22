// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_YuleLog_AuraVData : public CCitadelModifierAuraVData
{
	// MPropertyStartGroup = "Visuals"
	// MPropertyDescription = "Fire particle on the log"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_FireParticle;
	// MPropertyDescription = "Ring at the edge of the warm area. CP1 = ( radius, 1, 1 )"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_AreaParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strPlacedSound;
};
