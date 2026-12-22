// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_LetterToSantaVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Gameplay"
	// MPropertyDescription = "Tier of items the owner can wish for"
	EModTier_t m_eWishTier; // = "EModTier_5"
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_DeliveryParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strDeliverySound;
	// MPropertyStartGroup = "Modifiers"
	// MPropertyDescription = "Stays on the owner until they pick a wish"
	CEmbeddedSubclass< CCitadelModifier > m_WishModifier;
	// MPropertyDescription = "Put on the owner after they pick a wish. The item is delivered when it expires."
	CEmbeddedSubclass< CCitadelModifier > m_DeliveryModifier;
};
