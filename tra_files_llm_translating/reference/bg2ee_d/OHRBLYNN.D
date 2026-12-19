// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRBLYNN.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRBLYNN~

IF ~  Global("ohr_animal_fight","oh4100",0)
~ THEN BEGIN 0 // from:
  SAY #79159 /* ~What's your problem, Horvat? ~ */
  IF ~~ THEN EXTERN ~OHRHORVA~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #79165 /* ~Hah! The Sun Soul's tongue stabs like a sword.~ */
  IF ~~ THEN EXTERN ~OHRSLARA~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #79167 /* ~Then give her a sacrifice, Lara. Jolstead!~ */
  IF ~~ THEN EXTERN ~OHRJOLST~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #79169 /* ~Let's see how Sun Soul disciplines hold up against a wildcat's... lack of discipline.~ */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
ClearAllActions()
MoveViewPoint([3385.3045],INSTANT)
FadeToColor([10.0],0)
SmallWait(5)
ActionOverride("ohrslara",JumpToPoint([3480.3045]))
ActionOverride("ohrleop",JumpToPoint([3340.3045]))
ActionOverride("ohrslara",MoveToPoint([3390.3045]))
GiveItemCreate("minhp1","ohrslara",1,0,0)
ActionOverride("ohrslara",FillSlot(SLOT_RING_LEFT))
Wait(1)
ActionOverride("ohrslara",FaceObject("ohrleop"))
ActionOverride("ohrleop",FaceObject("ohrslara"))
FadeFromColor([10.0],0)
SmallWait(5)
SetGlobal("ohr_animal_fight","oh4100",1)
ActionOverride("ohrslara",Attack("ohrleop"))
ActionOverride("ohrleop",Attack("ohrslara"))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #79173 /* ~More than satisfied with you, Sister Lara. Let us see how your fellows do.~ */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("ohr_animal_fight","oh4100",2)
ClearAllActions()
ActionOverride("ohrslara",MoveToPointNoInterrupt([2890.2795]))
ActionOverride("ohrslara",Face(S))
Wait(1)
FadeToColor([10.0],0)
SmallWait(5)
ActionOverride("ohrwolf",JumpToPoint([3295.2940]))
ActionOverride("ohrwolf",MoveToPoint([3285.3000]))
ActionOverride("ohrdog",JumpToPoint([3510.2985]))
ActionOverride("ohrdog",MoveToPoint([3440.3000]))
ActionOverride("ohrhorva",JumpToPoint([3345.3115]))
ActionOverride("ohrcoren",JumpToPoint([3450.3090]))
GiveItemCreate("minhp1","ohrcoren",1,0,0)
GiveItemCreate("minhp1","ohrhorva",1,0,0)
ActionOverride("ohrcoren",FillSlot(SLOT_RING_LEFT))
ActionOverride("ohrhorva",FillSlot(SLOT_RING_LEFT))
ActionOverride("ohrcoren",ApplySpellRES("autohit",Myself))
ActionOverride("ohrhorva",ApplySpellRES("autohit",Myself))
Wait(1)
ActionOverride("ohrhorva",FaceObject("ohrwolf"))
ActionOverride("ohrwolf",FaceObject("ohrhorva"))
ActionOverride("ohrcoren",FaceObject("ohrdog"))
ActionOverride("ohrdog",FaceObject("ohrcoren"))
FadeFromColor([10.0],0)
SmallWait(5)
SetGlobal("ohr_animal_fight","oh4100",3)
SetGlobalTimer("ohr_animal_timer","oh4100",6)
ActionOverride("ohrcoren",ForceSpellRES("spdm105",Myself))
ActionOverride("ohrhorva",ForceSpellRES("spcl238",Myself))
ActionOverride("ohrdog",Attack("ohrcoren"))
ActionOverride("ohrcoren",Attack("ohrdog"))
ActionOverride("ohrwolf",Attack("ohrhorva"))
ActionOverride("ohrhorva",Attack("ohrwolf"))
~ EXIT
END

IF ~  RandomNum(5,1)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 5 // from:
  SAY #95145 /* ~Be vigilant. The Dark Moon has eyes and ears everywhere.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 6 // from:
  SAY #95146 /* ~A pity that so many cannot see past the folly of their ways, refusing to bathe in the glory of the Twofold Goddess.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 7 // from:
  SAY #95147 /* ~The former Sun Soul disciples among us still have so much to learn. Their... convictions do not sway easily.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 8 // from:
  SAY #95149 /* ~These former Sun Soul monks... their combat training is pitiful. What use is someone that cannot take a simple beating?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
GlobalLT("OHR_PLOT","GLOBAL",6)
~ THEN BEGIN 9 // from:
  SAY #95155 /* ~All these people, milling about. New faces every day. I don't like it. We were safer in the shadows.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,1)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 10 // from:
  SAY #95151 /* ~The Trust prevails over its enemies!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 11 // from:
  SAY #95152 /* ~Misguided faith has spelled their defeat.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 12 // from:
  SAY #95153 /* ~Together we have stood strong. Perhaps there is a truth to be gleaned from this.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
GlobalGT("OHR_PLOT","GLOBAL",5)
~ THEN BEGIN 13 // from:
  SAY #95154 /* ~How long before another attack comes, and then another? We must be vigilant.~ */
  IF ~~ THEN EXIT
END
