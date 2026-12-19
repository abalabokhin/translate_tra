// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MAEGUY01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MAEGUY01~

IF ~!Dead("maevar")~ THEN BEGIN 0 // from:
  SAY #51351 /* ~Mercy, <SIRMAAM>! Mercy if you please!~ */
  IF ~~ THEN EXTERN ~MAEVAR~ 44
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51354 /* ~But Master Mae'Var, it has been a decade...~ */
  IF ~~ THEN EXTERN ~MAEVAR~ 45
END

IF ~~ THEN BEGIN 2 // from:
  SAY #51358 /* ~No, I... I shall remain quiet, master.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("maevar")
Global("TalkedToKamuza","GLOBAL",0)
Global("FreedKamuzu","GLOBAL",0)~ THEN BEGIN 3 // from:
  SAY #51360 /* ~My <LADYLORD>! You have done it! The tyrant is dead!~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToKamuza","GLOBAL",1)~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 8.0
  SAY #51362 /* ~For once a death in this hell is welcome! Please, will you release me? I have been imprisoned for ten years!~ */
  IF ~~ THEN REPLY #51365 /* ~Of course. You are free to go. ~ */ GOTO 5
  IF ~~ THEN REPLY #51367 /* ~Ten years? What did you do to deserve that?~ */ GOTO 6
  IF ~~ THEN REPLY #51368 /* ~It is not my business to release ruffians upon the general populace. Rot in your cage!~ */ GOTO 9
  IF ~~ THEN REPLY #51369 /* ~I must report Mae'Var's demise. I shall free you when I return.~ */ GOTO 11
END

IF ~~ THEN BEGIN 5 // from: 4.0 9.1 12.0
  SAY #51370 /* ~Thank you so much! Long have I waited and suffered. I am forever in your debt, good friend. I must leave now, for I can no longer stand the stench of this place.~ */
  IF ~~ THEN DO ~SetGlobal("FreedKamuzu","GLOBAL",1)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1 12.1
  SAY #51375 /* ~Nothing, <SIRMAAM>! I did nothing. That savage Mae'Var merely perceived that I had cast a look of contempt at him. He had his men capture me.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #51376 /* ~I was tortured here for ten years, my pleas of innocence laughed at. The monster said that I was to be an example. Mae'Var was not to be shown disrespect.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #51378 /* ~For a perceived slight was I imprisoned, but now my tormentor is dead.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 9 // from: 4.2 12.2
  SAY #51383 /* ~Please! Mercy <LADYLORD>!~ */
  IF ~~ THEN REPLY #51386 /* ~The answer is still no.~ */ GOTO 10
  IF ~~ THEN REPLY #51388 /* ~Very well. You are free to go.~ */ GOTO 5
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #51389 /* ~The nightmare continues... this hole shall be my death.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 4.3
  SAY #51390 /* ~But... if you must. Please hurry back! I cannot bear to live in this cage for much longer!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("maevar")
Global("TalkedToKamuza","GLOBAL",1)
Global("FreedKamuzu","GLOBAL",0)~ THEN BEGIN 12 // from:
  SAY #51391 /* ~Please, <SIRMAAM>! Will you release me now?~ */
  IF ~~ THEN REPLY #51392 /* ~Of course. You are free to go, friend.~ */ GOTO 5
  IF ~~ THEN REPLY #51393 /* ~Why are you imprisoned? What have you done?~ */ GOTO 6
  IF ~~ THEN REPLY #51394 /* ~I shall not release a criminal.~ */ GOTO 9
END

IF ~Global("FreedKamuzu","GLOBAL",2)
GlobalGT("AmaWaukeen","GLOBAL",0)~ THEN BEGIN 13 // from:
  SAY #51411 /* ~<CHARNAME>! It is me, Kamuzu, whom you freed from Mae'Var's prison. I must speak with you.~ */
  IF ~~ THEN REPLY #51413 /* ~What is it, old man?~ */ GOTO 15
  IF ~~ THEN REPLY #51414 /* ~This sounds urgent. What is it?~ */ GOTO 15
  IF ~~ THEN REPLY #51416 /* ~I have no time to speak with you at present.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.2
  SAY #51418 /* ~Your life may be in danger! Please listen to me!~ */
  IF ~~ THEN REPLY #51420 /* ~Very well. What is it?~ */ GOTO 15
  IF ~~ THEN REPLY #51422 /* ~You have nothing to say that would interest me. Begone!~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 13.0 13.1 14.0
  SAY #51425 /* ~That woman that was just here, I wouldn't trust her if I were you!~ */
  IF ~~ THEN REPLY #51426 /* ~Why is that?~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #51431 /* ~As you wish.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.0
  SAY #51432 /* ~I know her. I have seen her in the prison with Mae'Var. I think that they were lovers. She may be trying to kill you.~ */
  IF ~~ THEN REPLY #51433 /* ~That's ridiculous. She is a high-ranking Shadow Thief, and I shall trust her over you.~ */ GOTO 18
  IF ~~ THEN REPLY #51434 /* ~This is news indeed! I thank you, Kamuzu. I shall be careful.~ */ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #51437 /* ~Believe what you wish, but I have seen the woman with Mae'Var. I only wish to warn you. I shall leave you to your business.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #51438 /* ~It is the least that I could do. You have saved my life! Be careful, <CHARNAME>. She is not to be trusted! Farewell!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
