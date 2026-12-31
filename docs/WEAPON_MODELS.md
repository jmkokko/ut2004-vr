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
| Bio-Rifle | `Weapons.BioRifle_1st` | 1.0 | Idle Fire AltFire PutDown Select | Partial: panels missing on the right side (seen in the headset) |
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

## In use

The five complete models are held in the hand (`bFirstPersonModels`, the `FPGuns` list in
[the configuration](CONFIGURATION.md)): Rocket Launcher, Minigun, Link Gun, Shield Gun and Ion Painter.
A copy of the first-person model plays the weapon's own animations (the raise and lower of a weapon switch
excepted) and the bones the game turns from code (the rocket barrel, the minigun's barrels and gear). It lies over
the hidden third-person model: its muzzle bone (`tip`, the Minigun's `Flash`, the Shield Gun's and Painter's
`Bone_Flash`) on the third-person muzzle, its forward along the barrel, scaled to the third-person model's bounding
sphere. Grip, aim, shots and recoil stay with the third-person model; behind view keeps it.

Debug: `bFPGunCompare` with `FPCompareYaw 90` and `FPCompareUp 30` shows both models side by side in front of you;
`VRFPGunSet "<scale> <along> <right> <up> [pitch yaw roll]"` changes the shown weapon's set live.

The partial models keep the third-person model, unless someone rebuilds their missing sides. The Translocator and
the Classic Sniper Rifle could be checked closer.
