# First-person weapon models: can they be held in VR?

UT2004VR holds each gun's **third-person model** (the one other players see): complete from every side and with a
real handle, but nearly without animation. The **first-person models** have the animations (firing, reloading,
spinning barrels) but were built for a fixed camera, so some leave out the faces you never see in 2D. Held in the
hand in VR, those would show holes.

Assessed 2026-12-04 with the `VRMeshView <weapon class> <yaw> <pitch> [anim]` console command (a weapon's
first-person model in front of your eyes, turned to any angle), photographed from behind, both sides, the front,
above and below in the simulated headset (OldUnreal 3374 lab install). The views are low-resolution eye dumps:
"complete" means no missing sides were visible, not a polygon-level check. No model showed the player's arm or
hand.

| Weapon | First-person model | Scale | Animations | Verdict |
|---|---|---|---|---|
| Shield Gun | `Weapons.ShieldGun_1st` | 0.4 | Idle Fire Charge PutDown Select | **Complete** |
| Bio-Rifle | `Weapons.BioRifle_1st` | 1.0 | Idle Fire AltFire PutDown Select | **Complete** |
| Link Gun | `NewWeapons2004.FatLinkGun` | 1.0 | Idle Fire AltFire PutDown Select | **Complete** |
| Minigun | `Weapons.Minigun_1st` | 0.4 | Idle Fire FireLoop PutDown Select (+ barrels spun by code) | **Complete** |
| Rocket Launcher | `Weapons.RocketLauncher_1st` | 1.0 | Idle Fire AltFire Pickup PutDown (+ barrel turned by code) | **Complete** |
| Ion Painter | `Weapons.Painter_1st` | 1.0 | Idle Fire PutDown Select | **Complete** |
| Translocator | `NewWeapons2004.NewTranslauncher_1st` | 0.8 | Idle Fire PutDown Select | Mostly complete (thin front) |
| Classic Sniper Rifle | `SniperAnims.SniperRifle_1st` | 0.48 | Idle Pickup PutDown | Mostly complete (check the front closer) |
| Assault Rifle | `NewWeapons2004.AssaultRifle` | 0.8 | Idle Fire AltFire PutDown Select | Partial: right side and front missing |
| Shock Rifle | `NewWeapons2004.ShockRifle` | 0.7 | Idle Fire AltFire Pickup PutDown | Partial: right side missing |
| Flak Cannon | `Weapons.Flak_1st` | 1.0 | Idle Fire AltFire Pickup PutDown | Partial: right side and front missing |
| Lightning Gun | `Weapons.Sniper_1st` | 0.4 | Idle Fire Pickup PutDown | Partial: right side missing |
| Redeemer | `Weapons.Redeemer_1st` | 1.2 | Idle Fire Pickup PutDown | Partial: right side and front missing |
| AVRiL | `ONSWeapons-A.AVRiL_1st` | 1.0 | Idle Fire Reload PutDown Select | Partial: right side and front missing |
| Grenade Launcher | `ONSWeapons-A.GrenadeLauncher_1st` | 1.0 | Idle Fire PutDown Select | Partial: right side and front missing |
| Mine Layer | `ONSWeapons-A.MineLayer_1st` | 1.0 | Idle Fire PutDown Select | Partial: front missing |

## What it would take

For the complete models, a per-weapon option to hold the first-person model instead:
1. **Grip and scale:** measure each model like the third-person ones (bounding sphere, `tip` bone) and scale it to
   real size (first-person models are about 1.7x too big), with its own grip offsets.
2. **Animations:** play Idle / Fire / AltFire / Select / PutDown from the weapon's fire modes, as UT does for
   the 2D view, and keep the code-driven bones (Minigun barrels, rocket barrel). First-person animations may
   move the gun toward the camera (recoil, raise); those may need damping in the hand.
3. **Fallback:** the partial models keep the third-person model, unless someone rebuilds their missing sides.

The Minigun (spinning barrels), Rocket Launcher, Link Gun and Bio-Rifle would show the difference best.
