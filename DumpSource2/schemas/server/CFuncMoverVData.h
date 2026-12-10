// MHasKV3TransferPolymorphicClassname
class CFuncMoverVData : public CEntitySubclassVDataBase
{
	// MPropertyFriendlyName = "Start Curve"
	// MPropertyDescription = "This curve represents how quickly the mover goes from its current speed to its max speed. Either from a dead stop or a change in its max speed."
	CPiecewiseCurve m_startCurve;
	// MPropertyFriendlyName = "Stop Curve"
	// MPropertyDescription = "This curve represents how quickly the mover goes from its current speed to stopped."
	CPiecewiseCurve m_stopCurve;
};
