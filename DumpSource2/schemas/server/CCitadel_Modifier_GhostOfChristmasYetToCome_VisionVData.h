// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_GhostOfChristmasYetToCome_VisionVData : public CCitadelModifierVData
{
	// MPropertyStartGroup = "Minimap"
	// MPropertyDescription = "Pulse the map quadrants in the enemy color instead of the friendly color"
	bool m_bHostilePulse;
	// MPropertyDescription = "Time between minimap pulses during the final warning (seconds)"
	float32 m_flFinalWarningPulseInterval; // = 0.5
	float32 m_flPulseStrength; // = 0.6
	float32 m_flHoverPulseStrength; // = 1
	float32 m_flHoverCheckInterval; // = 0.1
	float32 m_flPulseFadeTime; // = 1.5
};
