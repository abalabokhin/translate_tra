// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRGHELL.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRGHELL~

IF ~~ THEN BEGIN 0 // from:
  SAY #78476 /* ~You were my teacher and my friend, Rasaad, but I'll not be swayed by any more of your lies.~ [OH78476] */
  IF ~~ THEN EXTERN ~RASAADJ~ 408
END

IF ~~ THEN BEGIN 1 // from:
  SAY #78499 /* ~Our evidence? Our evidence is scrawled on the wall of our temple, in the blood of those he murdered.~ [OH78499] */
  IF ~~ THEN EXTERN ~RASAADJ~ 412
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 270
END

IF ~~ THEN BEGIN 2 // from:
  SAY #78521 /* ~You would know what he's accused of, <PRO_RACE>? Then I will tell you.~ [OH78521] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #78529 /* ~I thought I knew him once too, <PRO_RACE>. I discovered I was wrong, to my horror and eternal regret.~ [OH78529] */
  IF ~~ THEN REPLY #78530 /* ~Very well. Explain to me how you have come to accuse Rasaad—Rasaad, of all people—of such base crimes.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.0
  SAY #78531 /* ~We were sent on an errand for Schaal, high priest of the Athkatla Sun Soul temple. We returned to find Schaal and all our brothers and sisters slaughtered.~ [OH78531] */
  IF ~~ THEN EXTERN ~RASAADJ~ 417
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORNJ~ 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #78570 /* ~What about you, Rasaad? What do you believe?~ [OH78570] */
  IF ~~ THEN EXTERN ~RASAADJ~ 438
END

IF ~~ THEN BEGIN 6 // from:
  SAY #78588 /* ~We'll go now, Rasaad. May you find good fortune down whatever road you travel.~ [OH78588] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 30
END

IF ~~ THEN BEGIN 7 // from:
  SAY #78695 /* ~Truly? But the heretics are sworn to destroy Dark Moon and Sun Soul alike.~ [OH78695] */
  IF ~~ THEN REPLY #78696 /* ~I said the same, but believe me: Rasaad is steadfast in his belief that Alorgoth and Darathon are one and the same.~ */ EXTERN ~OHRSAHAN~ 16
  IF ~~ THEN REPLY #78697 /* ~Technically, I think it's the other way around. But I'm not going to start splitting hairs—especially when doing so will likely lead to splitting skulls.~ */ EXTERN ~OHRSSCAR~ 50
  IF ~~ THEN REPLY #78698 /* ~You misunderstand their goals. They don't want to see you destroyed—they want you to join them.~ */ EXTERN ~OHRSSCAR~ 48
END

IF ~~ THEN BEGIN 8 // from:
  SAY #78715 /* ~We've made a mistake, Sixscar.~ [OH78715] */
  IF ~~ THEN EXTERN ~OHRTREYA~ 10
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 273
END

IF ~~ THEN BEGIN 9 // from:
  SAY #78742 /* ~Farewell, Rasaad.~ [OH78742] */
  IF ~~ THEN EXTERN ~OHRTREYA~ 11
END

IF ~~ THEN BEGIN 10 // from:
  SAY #78815 /* ~Farewell, Rasaad.~ [OH78815] */
  IF ~~ THEN EXTERN ~OHRTREYA~ 12
END

IF ~  Global("OHR_TEARS_OUTCOME","GLOBAL",3)
Global("OHR_TEARS_TALK","OH4010",1)
!Dead("ohrtreya")
~ THEN BEGIN 11 // from:
  SAY #78823 /* ~Damn it all, Rasaad! When will this madness end?~ [OH78823] */
  IF ~~ THEN REPLY #78824 /* ~Your friend asks a good question, Rasaad. When will you realize the folly of the path you're on and return to Selûne's light?~ */ DO ~SetGlobal("OHR_TEARS_TALK","OH4010",2)
~ EXTERN ~RASAADJ~ 476
  IF ~~ THEN REPLY #78825 /* ~It will end when Rasaad has taken control of the Twofold Trust.~ */ DO ~SetGlobal("OHR_TEARS_TALK","OH4010",2)
~ GOTO 14
  IF ~~ THEN REPLY #78826 /* ~It ends with Alorgoth's death.~ */ DO ~SetGlobal("OHR_TEARS_TALK","OH4010",2)
~ GOTO 15
END

IF ~~ THEN BEGIN 12 // from:
  SAY #78831 /* ~Her grief overwhelms her, Rasaad. She'll regret her words once she calms down.~ [OH78831] */
  IF ~~ THEN EXTERN ~RASAADJ~ 478
END

IF ~~ THEN BEGIN 13 // from: 15.2 22.0 23.1 23.2 25.0
  SAY #78833 /* ~Farewell, Rasaad. Wherever your current path leads, let Selûne's light guide you. You may have turned your back on the Sun Soul order, but the goddess will never turn on you.~ [OH78833] */
  IF ~~ THEN DO ~ActionOverride("OHRSAHAN",EscapeArea())
EscapeArea()
~ EXTERN ~RASAADJ~ 448
END

IF ~~ THEN BEGIN 14 // from: 11.1
  SAY #78834 /* ~You don't just turn your back on the Sun Soul, you would lead its enemies against us?~ [OH78834] */
  IF ~~ THEN EXTERN ~RASAADJ~ 479
END

IF ~~ THEN BEGIN 15 // from: 11.2
  SAY #78840 /* ~What does Alorgoth have to do with the Twofold Heretics?~ [OH78840] */
  IF ~~ THEN REPLY #78841 /* ~Alorgoth leads the heretics, or so Rasaad believes?~ */ GOTO 16
  IF ~~ THEN REPLY #78842 /* ~It's a long story. Far too long to get into here.~ */ EXTERN ~OHRTREYA~ 14
  IF ~~ THEN REPLY #78843 /* ~Nothing but this: They will both be destroyed at Rasaad's hand.~ */ GOTO 13
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #78844 /* ~Rasaad? Is this true?~ [OH78844] */
  IF ~~ THEN EXTERN ~RASAADJ~ 757
END

IF ~~ THEN BEGIN 17 // from:
  SAY #78846 /* ~I fear you have been broken by your brother's loss. The heretics and the Sharrans are at each other's throats. Alorgoth has ordered the Twofold's extermination. If he has anything to do with the Trust, it will be to destroy it, nothing else.~ [OH78846] */
  IF ~~ THEN EXTERN ~RASAADJ~ 476
END

IF ~  Global("OHR_TEARS_OUTCOME","GLOBAL",3)
Global("OHR_TEARS_TALK","OH4010",1)
Dead("ohrtreya")
~ THEN BEGIN 18 // from:
  SAY #86696 /* ~Damn it all, Rasaad! When will this madness end?~ [OH86696] */
  IF ~~ THEN REPLY #86698 /* ~Your friend asks a good question, Rasaad. When will you realize the folly of the path you're on and return to Selûne's light?~ */ DO ~SetGlobal("OHR_TEARS_TALK","OH4010",2)
~ EXTERN ~RASAADJ~ 480
  IF ~~ THEN REPLY #86699 /* ~It will end when Rasaad has taken control of the Twofold Trust.~ */ DO ~SetGlobal("OHR_TEARS_TALK","OH4010",2)
~ GOTO 21
  IF ~~ THEN REPLY #86700 /* ~It ends with Alorgoth's death.~ */ DO ~SetGlobal("OHR_TEARS_TALK","OH4010",2)
~ GOTO 23
END

IF ~~ THEN BEGIN 19 // from:
  SAY #86703 /* ~If you don't care about your own soul, consider what you're doing to the order.~ [OH86703] */
  IF ~~ THEN EXTERN ~RASAADJ~ 481
END

IF ~~ THEN BEGIN 20 // from:
  SAY #86705 /* ~Go with the Moonmaiden's grace, then. May she smile upon you.~ [OH86705] */
  IF ~~ THEN EXTERN ~RASAADJ~ 482
END

IF ~~ THEN BEGIN 21 // from: 18.1
  SAY #86708 /* ~You don't just turn your back on the Sun Soul, you would lead its enemies against us?~ [OH86708] */
  IF ~~ THEN EXTERN ~RASAADJ~ 483
END

IF ~~ THEN BEGIN 22 // from:
  SAY #86715 /* ~What they say is heresy. Do not listen to their lies.~ [OH86715] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 23 // from: 18.2
  SAY #86716 /* ~Alorgoth? What does he have to do with the Twofold Heretics?~ [OH86716] */
  IF ~~ THEN REPLY #86717 /* ~Alorgoth leads the heretics, or so Rasaad believes?~ */ GOTO 24
  IF ~~ THEN REPLY #86718 /* ~It's a long story. Far too long to get into here.~ */ GOTO 13
  IF ~~ THEN REPLY #86720 /* ~Nothing but this: They will both be destroyed at Rasaad's hand.~ */ GOTO 13
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #86721 /* ~Rasaad? Is this true?~ [OH86721] */
  IF ~~ THEN EXTERN ~RASAADJ~ 484
END

IF ~~ THEN BEGIN 25 // from:
  SAY #86724 /* ~You have been broken by your brother's loss. The heretics and the Sharrans are at each other's throats. Alorgoth has ordered the Twofold's extermination. If he has anything to do with the Trust, it will be to destroy it, nothing else.~ [OH86724] */
  IF ~~ THEN GOTO 13
END
