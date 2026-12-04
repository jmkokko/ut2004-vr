//=============================================================================
// VRMeshView: debug display of a weapon's first-person model (VRMeshView command), to see which models are
// complete from every side and could be held in VR.
//=============================================================================
class VRMeshView extends Actor;

defaultproperties
{
	DrawType=DT_Mesh
	bHidden=false
	bUnlit=false
	AmbientGlow=96
	bCollideActors=false
	bBlockActors=false
	bBlockPlayers=false
	bProjTarget=false
	bAcceptsProjectors=false
	bShadowCast=false
	RemoteRole=ROLE_None
	Physics=PHYS_None
	bMovable=true
	bAlwaysTick=true
}
