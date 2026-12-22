// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_GiftOfTheMagiVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_GiftParticle;
	CSoundEventName m_strGiveSound;
	CSoundEventName m_strReturnedSound;
	CEmbeddedSubclass< CCitadelModifier > m_GivenModifier;
	CEmbeddedSubclass< CCitadelModifier > m_ReceivedModifier;
	CEmbeddedSubclass< CCitadelModifier > m_ReturnedNotificationModifier;
};
