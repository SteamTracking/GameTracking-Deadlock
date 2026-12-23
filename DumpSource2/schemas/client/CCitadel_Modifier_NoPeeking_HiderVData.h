// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_NoPeeking_HiderVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	CSubclassName< 0 > m_sPresentProp;
	CEmbeddedSubclass< CCitadelModifier > m_HidingModifier;
	CEmbeddedSubclass< CCitadelModifier > m_PresentHiddenModifier;
	float32 m_flHideCheckInterval; // = 0.1
	float32 m_flMapWidthMinPercent; // = 20
	float32 m_flMapWidthMaxPercent; // = 80
	float32 m_flMapHeightMinPercent; // = 38
	float32 m_flMapHeightMaxPercent; // = 62
	int32 m_nZoneAttempts; // = 20
	float32 m_flZoneNavSearchDistance; // = 2000
	float32 m_flMaxHidingSpeed; // = 40
	float32 m_flPresentDropDistance; // = 60
	float32 m_flTunnelEntranceDistance; // = 315
	float32 m_flGroundSearchDistance; // = 2000
	float32 m_flTakenPresentRemoveDelay; // = 1
	float32 m_flReadyHighlightDuration; // = 14
	int32 m_nReadyHighlightPulses; // = 10
	float32 m_flHoverHighlightLingerTime; // = 4
	float32 m_flHighlightStrength; // = 0.6
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ZoneRingParticle;
	float32 m_flZoneRingShowDistance; // = 1181.1
	float32 m_flZoneRingFadeDistance; // = 393.7
	float32 m_flZoneRingAlpha; // = 0.6
	float32 m_flZoneRingHeightTolerance; // = 64
	CSoundEventName m_strZoneReadySound;
	CSoundEventName m_strPresentHiddenSound;
	CSoundEventName m_strPresentTakenSound;
	CSoundEventName m_strPresentClaimedSound;
};
