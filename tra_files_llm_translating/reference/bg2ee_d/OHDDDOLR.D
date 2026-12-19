// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDDDOLR.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDDDOLR~

IF ~~ THEN BEGIN 0 // from: 5.0 5.2
  SAY #92120 /* ~You will answer for your crimes. Your presence in this place is an affront to Tyr.~ [OH92120] */
  IF ~~ THEN GOTO 4
  IF ~  Dead("OHDNAIMA")
~ THEN GOTO 3
  IF ~  OR(2)
GlobalGT("OHD_playerkillstree","OH5500",3)
Global("OHD_dornkillstree","OH5500",3)
~ THEN GOTO 2
  IF ~  Dead("OHDBOLL")
~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #92121 /* ~You murdered Bollard Firejaw.~ [OH92121] */
  IF ~~ THEN GOTO 4
  IF ~  Dead("OHDNAIMA")
~ THEN GOTO 3
  IF ~  OR(2)
GlobalGT("OHD_playerkillstree","OH5500",3)
Global("OHD_dornkillstree","OH5500",3)
~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.2
  SAY #92122 /* ~You corrupted the Silver Tree of Life.~ [OH92122] */
  IF ~~ THEN GOTO 4
  IF ~  Dead("OHDNAIMA")
~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1 2.1
  SAY #92123 /* ~You slew the scribe Naiman Alore and countless others at the Pavilion of Righteousness.~ [OH92123] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.0 1.0 2.0 3.0
  SAY #92124 /* ~How do you defend yourself, <PRO_RACE>? Can you defend yourself?~ [OH92124] */
  IF ~~ THEN REPLY #92155 /* ~When you put it that way, not really.~ */ DO ~ActionOverride("OHDDDOLR",Enemy())
ActionOverride("OHDDIXTH",Enemy())
~ EXIT
  IF ~  IfValidForPartyDialogue("neera")
!IfValidForPartyDialogue("viconia")
!IfValidForPartyDialogue("edwin")
~ THEN REPLY #92156 /* ~Come and see, dragon.~ */ EXTERN ~NEERA25J~ 9
  IF ~  IfValidForPartyDialogue("viconia")
!IfValidForPartyDialogue("edwin")
~ THEN REPLY #92156 /* ~Come and see, dragon.~ */ EXTERN ~VICON25J~ 49
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN REPLY #92156 /* ~Come and see, dragon.~ */ EXTERN ~EDWIN25J~ 15
  IF ~  !IfValidForPartyDialogue("edwin")
!IfValidForPartyDialogue("viconia")
!IfValidForPartyDialogue("neera")
~ THEN REPLY #92156 /* ~Come and see, dragon.~ */ DO ~ActionOverride("OHDDDOLR",Enemy())
ActionOverride("OHDDIXTH",Enemy())
~ EXIT
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #92158 /* ~The <PRO_SONDAUGHTER> of Bhaal doesn't answer to you, dragon.~ */ EXTERN ~OHDDIXTH~ 2
END

IF ~  Global("OHD_silver","OH5500",3)
!IfValidForPartyDialogue("dorn")
~ THEN BEGIN 5 // from:
  SAY #92183 /* ~So! It is you who would defile this holy realm.~ */
  IF ~~ THEN REPLY #92165 /* ~You heard the dragons. Stand aside.~ */ DO ~SetGlobal("OHD_silver","OH5500",4)
SetGlobalTimer("OHD_finaltimer","OH5500",600)
~ GOTO 0
  IF ~~ THEN REPLY #92196 /* ~Me? No, no, I don't think so. You've mistaken me for someone else.~ */ DO ~SetGlobal("OHD_silver","OH5500",4)
SetGlobalTimer("OHD_finaltimer","OH5500",600)
~ EXTERN ~OHDDIXTH~ 1
  IF ~~ THEN REPLY #92197 /* ~And you are the fools who think you can stop me.~ */ DO ~SetGlobal("OHD_silver","OH5500",4)
SetGlobalTimer("OHD_finaltimer","OH5500",600)
~ GOTO 0
END

IF ~~ THEN BEGIN 6 // from:
  SAY #92126 /* ~You're wrong, Ixthezzys. Truth dies in their mouth.~ [OH92126] */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 3
END

IF ~~ THEN BEGIN 7 // from:
  SAY #92128 /* ~Then it's fortunate we are not gods.~ [OH92128] */
  IF ~~ THEN REPLY #92160 /* ~No. You just represent one.~ */ EXTERN ~OHDDIXTH~ 4
  IF ~~ THEN REPLY #92162 /* ~Do you seriously want to cross Ao?~ */ EXTERN ~OHDDIXTH~ 4
  IF ~~ THEN REPLY #92163 /* ~You think so? Gods might have survived this encounter.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from:
  SAY #92132 /* ~Ugh! Get out of my sight, Bhaalspawn. And pray you never meet me without my better half to stay my holy flame.~ [OH92132] */
  IF ~~ THEN DO ~SetGlobal("OHD_silver","OH5500",5)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.2
  SAY #92194 /* ~Death to the defiler!~ */
  IF ~~ THEN DO ~ActionOverride("OHDDIXTH",Enemy())
Enemy()
~ EXIT
END

IF ~  Global("OHD_silver","OH5500",1)
~ THEN BEGIN 10 // from:
  SAY #92102 /* ~Baldwin! Take the others and seal the portals. Lunia's invaders shall not escape our judgment.~ [OH92102] */
  IF ~~ THEN EXTERN ~OHDBALD~ 7
END

IF ~~ THEN BEGIN 11 // from:
  SAY #92104 /* ~Closing the portals is but a precaution. Ixthezzys and I have no intention of allowing the blasphemers to reach them.~ [OH92104] */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 5
END

IF ~~ THEN BEGIN 12 // from: 17.0 17.2
  SAY #92120 /* ~You will answer for your crimes. Your presence in this place is an affront to Tyr.~ [OH92120] */
  IF ~~ THEN GOTO 16
  IF ~  Dead("OHDNAIMA")
~ THEN GOTO 15
  IF ~  OR(2)
GlobalGT("OHD_playerkillstree","OH5500",3)
Global("OHD_dornkillstree","OH5500",3)
~ THEN GOTO 14
  IF ~  Dead("OHDBOLL")
~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.3
  SAY #92121 /* ~You murdered Bollard Firejaw.~ [OH92121] */
  IF ~~ THEN GOTO 16
  IF ~  Dead("OHDNAIMA")
~ THEN GOTO 15
  IF ~  OR(2)
GlobalGT("OHD_playerkillstree","OH5500",3)
Global("OHD_dornkillstree","OH5500",3)
~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 12.2 13.2
  SAY #92122 /* ~You corrupted the Silver Tree of Life.~ [OH92122] */
  IF ~~ THEN GOTO 16
  IF ~  Dead("OHDNAIMA")
~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 12.1 13.1 14.1
  SAY #92123 /* ~You slew the scribe Naiman Alore and countless others at the Pavilion of Righteousness.~ [OH92123] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 12.0 13.0 14.0 15.0
  SAY #92124 /* ~How do you defend yourself, <PRO_RACE>? Can you defend yourself?~ [OH92124] */
  IF ~~ THEN REPLY #92155 /* ~When you put it that way, not really.~ */ DO ~ActionOverride("OHDDDOLR",Enemy())
ActionOverride("OHDDIXTH",Enemy())
~ EXIT
  IF ~~ THEN REPLY #92156 /* ~Come and see, dragon.~ */ DO ~ActionOverride("OHDDDOLR",Enemy())
ActionOverride("OHDDIXTH",Enemy())
~ EXIT
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #92158 /* ~The <PRO_SONDAUGHTER> of Bhaal doesn't answer to you, dragon.~ */ EXTERN ~OHDDIXTH~ 8
END

IF ~  Global("OHD_silver","OH5500",3)
IfValidForPartyDialogue("dorn")
~ THEN BEGIN 17 // from:
  SAY #92106 /* ~So! These are the intruders that would defile this holy realm.~ [OH92106] */
  IF ~~ THEN REPLY #92140 /* ~We're mostly done with the defiling. Currently, our goal is to exit this holy realm.~ */ DO ~SetGlobal("OHD_silver","OH5500",4)
SetGlobalTimer("OHD_finaltimer","OH5500",450)
~ GOTO 12
  IF ~~ THEN REPLY #92141 /* ~Us? No, no, I don't think so. You've mistaken us for someone else.~ */ DO ~SetGlobal("OHD_silver","OH5500",4)
SetGlobalTimer("OHD_finaltimer","OH5500",450)
~ EXTERN ~OHDDIXTH~ 7
  IF ~~ THEN REPLY #92142 /* ~And you are the fools who think you can stop us.~ */ DO ~SetGlobal("OHD_silver","OH5500",4)
SetGlobalTimer("OHD_finaltimer","OH5500",450)
~ GOTO 12
  IF ~  CheckStatLT(Player1,16,DEX)
~ THEN DO ~SetGlobal("OHD_silver","OH5500",4)
SetGlobalTimer("OHD_finaltimer","OH5500",450)
~ EXTERN ~DORN25J~ 139
END

IF ~~ THEN BEGIN 18 // from:
  SAY #92126 /* ~You're wrong, Ixthezzys. Truth dies in their mouth.~ [OH92126] */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 9
END

IF ~~ THEN BEGIN 19 // from:
  SAY #92128 /* ~Then it's fortunate we are not gods.~ [OH92128] */
  IF ~~ THEN REPLY #92160 /* ~No. You just represent one.~ */ EXTERN ~OHDDIXTH~ 10
  IF ~~ THEN REPLY #92162 /* ~Do you seriously want to cross Ao?~ */ EXTERN ~OHDDIXTH~ 10
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",1)
~ THEN REPLY #92163 /* ~You think so? Gods might have survived this encounter.~ */ EXTERN ~DORN25J~ 142
  IF ~  Global("OHD_azothet_patron","GLOBAL",1)
~ THEN REPLY #92163 /* ~You think so? Gods might have survived this encounter.~ */ EXTERN ~DORN25J~ 143
END

IF ~~ THEN BEGIN 20 // from:
  SAY #92132 /* ~Ugh! Get out of my sight, Bhaalspawn. And pray you never meet me without my better half to stay my holy flame.~ [OH92132] */
  IF ~~ THEN DO ~SetGlobal("OHD_silver","OH5500",5)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #92139 /* ~Death to the defilers!~ [OH92139] */
  IF ~~ THEN DO ~ActionOverride("OHDDIXTH",Enemy())
Enemy()
~ EXIT
END
