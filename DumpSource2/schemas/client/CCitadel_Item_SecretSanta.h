class CCitadel_Item_SecretSanta : public CCitadel_Item
{
	CHandle< CCitadelPlayerController > m_hSecretSanta;
	CUtlStringToken m_unGiftItemID;
	bool m_bGiftWaitingForActiveSlot;
};
