// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_GhostOfChristmasYetToComeVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ProjectileImpactParticle;
	// MPropertyStartGroup = "Modifiers"
	// MPropertyDescription = "Put on the target. Kills them if they're in one of the chosen map quadrants when it expires."
	CEmbeddedSubclass< CCitadelModifier > m_DoomModifier;
	// MPropertyDescription = "Put on the caster so they also see the map quadrants pulse"
	CEmbeddedSubclass< CCitadelModifier > m_CasterVisionModifier;
};
