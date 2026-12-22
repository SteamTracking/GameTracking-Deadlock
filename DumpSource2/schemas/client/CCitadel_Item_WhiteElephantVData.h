// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_WhiteElephantVData : public CitadelItemVData
{
	CSubclassName< 5 > m_GiftItem;
	CEmbeddedSubclass< CCitadelModifier > m_HoldingModifier;
	CEmbeddedSubclass< CCitadelModifier > m_TakenModifier;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_SwapParticle;
	CSoundEventName m_strSwapSound;
};
