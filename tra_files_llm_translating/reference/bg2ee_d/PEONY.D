// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PEONY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PEONY~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #9206 /* ~Why, Lord Keldorn! It has been well over a month since last I saw your face.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedPeony","LOCALS",1)~ EXTERN ~KELDORJ~ 13
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9210 /* ~Oh certainly, Lord Keldorn. Lady Maria is—is in her chambers. I... I will fetch her for you.~ */
  IF ~~ THEN EXTERN ~KELDORJ~ 14
END

IF WEIGHT #0 ~Global("KeldornEstate","GLOBAL",0)
OR(2)
!InParty("Keldorn")
!See("keldorn")~ THEN BEGIN 2 // from:
  SAY #30174 /* ~I am sorry, <SIRMAAM>, but are you expected?~ */
  IF ~~ THEN REPLY #30176 /* ~Who lives here?~ */ GOTO 3
  IF ~~ THEN REPLY #30177 /* ~Er... yes, I am, actually.~ */ GOTO 4
  IF ~~ THEN REPLY #30181 /* ~No, I was just looking around.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #30182 /* ~This is the abode of Lord Keldorn and his family, <SIRMAAM>. I take it you are... not expected, then?~ */
  IF ~Global("SpokeToKeldorn","GLOBAL",0)
~ THEN REPLY #30184 /* ~Lord Keldorn? Who is he?~ */ GOTO 6
  IF ~Global("SpokeToKeldorn","GLOBAL",1)
~ THEN REPLY #30185 /* ~I know this Lord Keldorn you speak of, but I was not aware he lived here.~ */ GOTO 7
  IF ~~ THEN REPLY #30187 /* ~I know Keldorn... if it's all the same to you, I shall wait for him here.~ */ GOTO 8
  IF ~~ THEN REPLY #30189 /* ~Yes, Lord Keldorn is expecting me, actually.~ */ GOTO 4
  IF ~~ THEN REPLY #30190 /* ~No, I was just looking around.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.3
  SAY #30191 /* ~Is that so? Well, I do not recognize you, and I find it highly unlikely that the Lady Maria knows of you. Please leave the estate at once, <PRO_SIRMAAM>... I'll not have strangers poking about.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2 3.4
  SAY #30192 /* ~This is a private home, <SIRMAAM>, and I'm sure you shall understand our hesitation at allowing strangers to poke about. Please leave at once.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #30193 /* ~*sigh* Lord Keldorn is a knight of the Order of the Radiant Heart, <SIRMAAM>. As I do not recognize you, I shall assume you are a stranger. Please leave at once!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.1
  SAY #30195 /* ~Well, now you know, don't you? I do not recognize you, however, and I am sure the Lady Maria is not awaiting your company, so please leave at once.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.2
  SAY #30196 /* ~It is not all the same to me, <PRO_SIRMAAM>. I do not recognize you, and the lord rarely comes by his home these days. I shall have to ask you to leave presently.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #30200 /* ~Welcome back to Lord Keldorn's estate, my <LADYLORD> <GABBER>.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~GlobalLT("Maria","GLOBAL",4)
GlobalGT("Maria","GLOBAL",0)
OR(2)
!InParty("Keldorn")
!See("keldorn")~ THEN BEGIN 10 // from:
  SAY #30226 /* ~Oh my... this business between Lord Keldorn and Lady Maria is just terrible! You may come in, my <PRO_LADYLORD>, but I would ask that you not disturb the Lady.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Global("Maria","GLOBAL",4)
!InParty("Keldorn")
~ THEN BEGIN 11 // from:
  SAY #30231 /* ~A sad, sad state of affairs, my <PRO_LADYLORD>. Lady Maria is imprisoned, and the children are understandably upset... I beg that you do not disturb them.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~Global("KeldornLeave","GLOBAL",5)
GlobalTimerNotExpired("KeldornLeave","GLOBAL")
~ THEN BEGIN 12 // from:
  SAY #30232 /* ~A joyous greeting to you, my <LADYLORD>. I am afraid that Lord Keldorn has not returned yet from his travels with the Lady Maria and his children. You are welcome to come in, however.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~Global("KeldornLeave","GLOBAL",5)
GlobalTimerExpired("KeldornLeave","GLOBAL")
~ THEN BEGIN 13 // from:
  SAY #30235 /* ~A joyous greeting to you, my <PRO_LADYLORD>. Lord Keldorn has returned to us and is awaiting your presence upstairs.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~Global("KeldornLeave","GLOBAL",6)
~ THEN BEGIN 14 // from:
  SAY #30237 /* ~Greetings again, my <PRO_LADYLORD>. I am afraid Lord Keldorn has taken his family on a trip. You are certainly still welcome here.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~Global("Maria","GLOBAL",5)
!Dead("Maria")
!InParty("Keldorn")
~ THEN BEGIN 15 // from:
  SAY #30239 /* ~Greetings to you, my <PRO_LADYLORD>. Lord Keldorn is not with you? Lady Maria is in her room if you wish to speak to her.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 18 17 even though they appear after this state */
~True()
~ THEN BEGIN 16 // from:
  SAY #30241 /* ~Welcome, my <LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 ~Dead("Keldorn")
~ THEN BEGIN 17 // from:
  SAY #30243 /* ~I am sorry, my <LADYLORD>. The master of this house is dead... I shall have to ask you to leave.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~False()~ THEN BEGIN 18 // from:
  SAY #30245 /* ~Thieves! We have thieves in the house! GUARDS!~ */
  IF ~~ THEN EXIT
END
