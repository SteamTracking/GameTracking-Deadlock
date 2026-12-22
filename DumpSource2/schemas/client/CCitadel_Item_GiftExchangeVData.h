// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_GiftExchangeVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_SwapParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_SwapTrailParticle;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_BarrierModifier;
	CEmbeddedSubclass< CCitadelModifier > m_MoveSpeedModifier;
	CEmbeddedSubclass< CCitadelModifier > m_TeleportCameraModifier;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strSwapSound;
};
