class CCitadelHideoutInteractableProp : public C_DynamicProp, public IHideoutInteractable
{
	CEntityIOOutput m_OnStartTouch;
	CEntityIOOutput m_OnStartTouchAll;
	CEntityIOOutput m_OnEndTouch;
	CEntityIOOutput m_OnEndTouchAll;
	CEntityIOOutput m_OnInteracted;
	CUtlString m_strInteractLocString;
	EHideoutButtonInteractStyle m_eInteractStyle;
	EHideoutButtonAction m_eHideoutAction;
	CUtlString m_strAltInteractLocString;
	EHideoutButtonAction m_eAltHideoutAction;
	float32 m_flInteractDistance;
	CUtlString m_strInteractParticle;
	CUtlString m_strInspectTitle;
	CUtlString m_strInspectDescription;
	EHideoutButtonMusic m_eInteractMusic;
	CUtlString m_strWorldPanelEntity;
	CUtlString m_strOpacityCurveString;
	CUtlString m_strPositionStackName;
	CUtlString m_strPositionFieldName;
};
