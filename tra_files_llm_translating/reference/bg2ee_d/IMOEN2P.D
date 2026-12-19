// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IMOEN2P.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IMOEN2P~

IF ~Global("KickedOut","LOCALS",1)
Gender(Player1,MALE)~ THEN BEGIN 0 // from:
  SAY #49241 /* ~It's good to see you again, little brother. Ha ha! I rather enjoy calling you that. So... you ready to go? I'd prefer to travel with you, if I could.~ [IMOEN77A] */
  IF ~~ THEN REPLY #49270 /* ~I would be happy to have you join me.~ */ GOTO 2
  IF ~~ THEN REPLY #49271 /* ~I have no need of you at present.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 6.1
  SAY #49272 /* ~Very well. I'll be around here until you change your mind. I know you will.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 4.1 6.0 7.1
  SAY #49273 /* ~Good, let's go.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()~ EXIT
END

IF ~HappinessLT(Myself,-290)
~ THEN BEGIN 3 // from:
  SAY #49275 /* ~All right, fine. If that's the way you wanna be, go ahead and be pigheaded. I'll be at that bar... the Copper Coronet... you can find me there, I suppose, if you ever want to.~ [IMOEN78] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("ar0406",504,1493,0)~ EXIT
END

IF ~Gender(Player1,MALE)
~ THEN BEGIN 4 // from:
  SAY #49276 /* ~All right, no problem here, little brother. You sure you want me to go?~ [IMOEN79A] */
  IF ~~ THEN REPLY #49277 /* ~I think it best.~ */ GOTO 5
  IF ~~ THEN REPLY #49279 /* ~No, stay with me.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 4.0 7.0
  SAY #49280 /* ~If that's what you want. I'll try and find my way to the Copper Coronet, but we'd be better off together.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("ar0406",504,1493,0)~ EXIT
END

IF ~Global("KickedOut","LOCALS",1)
Gender(Player1,FEMALE)~ THEN BEGIN 6 // from:
  SAY #61451 /* ~It's good to see you again, little sister. Ha ha! I rather enjoy calling you that. So, you ready to go? I'd prefer to travel with you, if I could.~ [IMOEN77B] */
  IF ~~ THEN REPLY #61453 /* ~I would be happy to have you join me.~ */ GOTO 2
  IF ~~ THEN REPLY #61454 /* ~I have no need of you at present.~ */ GOTO 1
END

IF ~Gender(Player1,FEMALE)
~ THEN BEGIN 7 // from:
  SAY #61452 /* ~All right, no problem here, little sister. You sure you want me to go?~ [IMOEN79B] */
  IF ~~ THEN REPLY #61455 /* ~I think it best.~ */ GOTO 5
  IF ~~ THEN REPLY #61456 /* ~No, stay with me.~ */ GOTO 2
END
