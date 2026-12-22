// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_CandyCaneHookVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Modifiers"
	// MPropertyDescription = "Put on the caster when the cane latches. Pulls them to the latch point, hitting enemies along the way."
	CEmbeddedSubclass< CCitadelModifier > m_PullModifier;
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_HookParticle;
};
