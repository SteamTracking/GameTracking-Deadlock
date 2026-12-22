// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_SecretSantaVData : public CitadelItemVData
{
	EModTier_t m_eGiftTier; // = "EModTier_3"
	EModTier_t m_eReturnGiftTier; // = "EModTier_3"
	float32 m_flSantaCheckInterval; // = 1
	float32 m_flBotGiftDelay; // = 60
	float32 m_flDebtAnnouncementDuration; // = 6
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_DeliveryParticle;
	CEmbeddedSubclass< CCitadelModifier > m_GiftChoiceModifier;
	CEmbeddedSubclass< CCitadelModifier > m_DebtModifier;
	CEmbeddedSubclass< CCitadelModifier > m_GiftWaitingModifier;
	CEmbeddedSubclass< CCitadelModifier > m_ReturnGiftWaitingModifier;
	CEmbeddedSubclass< CCitadelModifier > m_GiftGivenModifier;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strDebtSound;
	CSoundEventName m_strGiftReceivedSound;
	CSoundEventName m_strGiftGivenSound;
};
