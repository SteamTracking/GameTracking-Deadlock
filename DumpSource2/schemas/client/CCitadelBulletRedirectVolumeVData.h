// MHasKV3TransferPolymorphicClassname
class CCitadelBulletRedirectVolumeVData : public CEntitySubclassVDataBase
{
	bool m_bRedirectAlongForward;
	float32 m_flRedirectSpreadAngle;
	float32 m_flRedirectChance; // = 1
	bool m_bRedirectBulletsInside;
	bool m_bRedirectFriendlyBullets; // = true
	bool m_bRedirectProjectiles; // = true
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_RedirectParticle;
};
