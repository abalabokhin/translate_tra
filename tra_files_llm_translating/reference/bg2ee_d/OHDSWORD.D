// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDSWORD.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDSWORD~

IF ~  !IfValidForPartyDialogue("hexxat")
Global("OHD_dorninitial","OH5500",2)
~ THEN BEGIN 0 // from:
  SAY #89667 /* ~If you'd see your name removed from the Scroll of Retribution, you must find the Pavilion of Righteous Wrath. Try not to be killed too quickly while you do so—I want to savor this.~ */
  IF ~~ THEN REPLY #89671 /* ~Lead the way, Dorn.~ */ DO ~SetGlobal("OHD_dorninitial","OH5500",3)
~ EXTERN ~DORN25J~ 88
  IF ~~ THEN REPLY #89672 /* ~Why not? I'm sure a place embodying the divine concept of righteousness will welcome us with open arms.~ */ DO ~SetGlobal("OHD_dorninitial","OH5500",3)
~ EXTERN ~DORN25J~ 89
  IF ~~ THEN REPLY #89673 /* ~Let's be quick about it.~ */ DO ~SetGlobal("OHD_dorninitial","OH5500",3)
~ EXTERN ~DORN25J~ 90
END

IF ~~ THEN BEGIN 1 // from:
  SAY #89667 /* ~If you'd see your name removed from the Scroll of Retribution, you must find the Pavilion of Righteous Wrath. Try not to be killed too quickly while you do so—I want to savor this.~ */
  IF ~~ THEN REPLY #89671 /* ~Lead the way, Dorn.~ */ DO ~SetGlobal("OHD_dorninitial","OH5500",3)
~ EXTERN ~DORN25J~ 88
  IF ~~ THEN REPLY #89672 /* ~Why not? I'm sure a place embodying the divine concept of righteousness will welcome us with open arms.~ */ DO ~SetGlobal("OHD_dorninitial","OH5500",3)
~ EXTERN ~DORN25J~ 89
  IF ~~ THEN REPLY #89673 /* ~Let's be quick about it.~ */ DO ~SetGlobal("OHD_dorninitial","OH5500",3)
~ EXTERN ~DORN25J~ 90
END

IF ~~ THEN BEGIN 2 // from:
  SAY #93023 /* ~Without me, you'd have no powers at all, you brutish lout. You don't understand, do you?~ */
  IF ~~ THEN EXTERN ~DORN25J~ 100
END

IF ~~ THEN BEGIN 3 // from:
  SAY #93024 /* ~You are nothing now. Nothing.~ */
  IF ~~ THEN EXTERN ~DORN25J~ 101
END

IF ~~ THEN BEGIN 4 // from:
  SAY #93025 /* ~Rewarded with a squalid death. Wait and see, <PRO_RACE>, wait and see.~ */
  IF ~~ THEN DO ~ActionOverride("dorn",RemovePaladinHood())
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #93011 /* ~Without me, you have no powers at all. You really don't understand, do you?~ [OH93011] */
  IF ~~ THEN EXTERN ~DORN25J~ 110
END

IF ~~ THEN BEGIN 6 // from:
  SAY #93012 /* ~If not a blackguard, then what? Nothing but a half-orc wielding a sword of power he never earned.~ [OH93012] */
  IF ~~ THEN EXTERN ~DORN25J~ 111
END

IF ~~ THEN BEGIN 7 // from:
  SAY #93013 /* ~You are joking, of course. What rewards have you to give, Dorn Il-Khan? You have nothing to offer anyone anymore. Nothing but what I offer you.~ [OH93013] */
  IF ~~ THEN EXTERN ~DORN25J~ 115
END

IF ~~ THEN BEGIN 8 // from:
  SAY #89624 /* ~Hah! Congratulations, Dorn. You have what you always wanted. Your name truly is written in the heavens. A pity it means your doom.~ [OH89624] */
  IF ~~ THEN EXTERN ~OHDPLANJ~ 9
END

IF ~~ THEN BEGIN 9 // from:
  SAY #89625 /* ~The gods have taken notice of you, Dorn. They would see you annihilated.~ [OH89625] */
  IF ~~ THEN EXTERN ~OHDPLANJ~ 9
END

IF ~~ THEN BEGIN 10 // from:
  SAY #89634 /* ~Dorn is correct. The scroll can be found in Lunia's Pavilion of Righteous Justice. You have a feather from a planetar's wing. You can open a portal there any time you wish.~ */
  IF ~  Global("summaz","oh5400",1)
~ THEN EXTERN ~DORN25J~ 152
  IF ~  Global("summur","oh5400",1)
~ THEN EXTERN ~DORN25J~ 153
END

IF ~~ THEN BEGIN 11 // from:
  SAY #89637 /* ~You would not last a minute in the heavenly spheres, half-orc. And your destruction would please me greatly. You have a feather from a planetar's wing. You can open a portal there any time you wish.~ */
  IF ~~ THEN REPLY #89651 /* ~What are you suggesting, here, Dorn?~ */ EXTERN ~DORN25J~ 157
  IF ~~ THEN REPLY #89653 /* ~Isn't Lunia the exact place we should be avoiding at all costs?~ */ EXTERN ~DORN25J~ 158
  IF ~~ THEN REPLY #89654 /* ~You suggest we attack the home of the gods?~ */ EXTERN ~DORN25J~ 154
END

IF ~~ THEN BEGIN 12 // from:
  SAY #90106 /* ~You should have used me instead of some weakling divine blade. Through the tree's roots, I could corrupt all of Lunia.~ */
  IF ~~ THEN EXTERN ~DORN25J~ 184
END
