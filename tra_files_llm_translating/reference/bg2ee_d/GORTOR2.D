// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GORTOR2.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GORTOR2~

IF ~Global("TorchLit2","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #63269 /* ~This torch is not lit. If you had some oil and a flint and tinder, you could ignite it.

What do you wish to do?~ */
  IF ~PartyHasItem("PLOT04f")
PartyHasItem("PLOT04b")
~ THEN REPLY #63275 /* ~Light the torch with the red oil.~ */ DO ~SetGlobal("TorchLit2","GLOBAL",1)
StaticPalette("PLT_RED","AMB_Flame02")
AmbientActivate("AMB_Flame02",TRUE)
PlaySound("am3017f0")
DestroySelf()
~ GOTO 6
  IF ~PartyHasItem("PLOT04f")
PartyHasItem("PLOT04a")
~ THEN REPLY #63276 /* ~Light the torch with the blue oil.~ */ DO ~SetGlobal("TorchLit2","GLOBAL",2)
StaticPalette("PLT_BLUE","AMB_Flame02")
AmbientActivate("AMB_Flame02",TRUE)
PlaySound("am3017f0")
DestroySelf()
~ GOTO 6
  IF ~PartyHasItem("PLOT04f")
PartyHasItem("PLOT04c")
~ THEN REPLY #63277 /* ~Light the torch with the purple oil.~ */ DO ~SetGlobal("TorchLit2","GLOBAL",3)
IncrementGlobal("Torches","GLOBAL",1)
StaticPalette("PLT_PURP","AMB_Flame02")
AmbientActivate("AMB_Flame02",TRUE)
PlaySound("am3017f0")
DestroySelf()
~ GOTO 6
  IF ~~ THEN REPLY #63278 /* ~Leave the torch for now.~ */ GOTO 4
END

IF ~Global("TorchLit2","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #63270 /* ~The torch burns with a red flame. If you wish, you could extinguish the flame.

What do you wish to do?~ */
  IF ~~ THEN REPLY #63279 /* ~Extinguish the flame.~ */ GOTO 5
  IF ~~ THEN REPLY #63280 /* ~Leave the torch for now.~ */ GOTO 4
END

IF ~Global("TorchLit2","GLOBAL",2)~ THEN BEGIN 2 // from:
  SAY #63271 /* ~The torch burns with a blue flame. If you wish, you could extinguish the flame.

What do you wish to do?~ */
  IF ~~ THEN REPLY #63281 /* ~Extinguish the flame.~ */ GOTO 5
  IF ~~ THEN REPLY #63282 /* ~Leave the torch for now.~ */ GOTO 4
END

IF ~Global("TorchLit2","GLOBAL",3)~ THEN BEGIN 3 // from:
  SAY #63272 /* ~The torch burns with a purple flame. If you wish, you could extinguish the flame.

What do you wish to do?~ */
  IF ~~ THEN REPLY #63283 /* ~Extinguish the flame.~ */ DO ~IncrementGlobal("Torches","GLOBAL",-1)~ GOTO 5
  IF ~~ THEN REPLY #63284 /* ~Leave the torch for now.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.1 2.1 3.1
  SAY #63273 /* ~You leave the torch as it is for now.~ */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0 2.0 3.0
  SAY #63274 /* ~You extinguish the flame.~ */
  IF ~~ THEN DO ~SetGlobal("TorchLit2","GLOBAL",0)
AmbientActivate("AMB_Flame02",FALSE)
PlaySound("am3017f2")
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.0 0.1 0.2
  SAY #72828 /* ~You light the torch.~ */
  IF ~~ THEN EXIT
END
