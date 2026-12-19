// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRGYP01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRGYP01~

IF ~NumTimesTalkedToGT(0)
!Dead("cefald01")
RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #47046 /* ~The people here be very unfriendly to the Rom... We come only to find a home, and they fling stones at us and accuse us of bringing down the wrath of nature upon this town. They are crazy, I tell you!~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 1 // from:
  SAY #47047 /* ~Greetings to you, good <MANWOMAN>. You are welcome amongst our family of Rom, and I offer you whatever hospitality I may. My name is Mastav... Perhaps you wish to have your fortune told by my wife, yes?~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
!Dead("cefald01")
RandomNum(3,2)~ THEN BEGIN 2 // from:
  SAY #47048 /* ~Do not listen to what the people of this strange town might tell you. We have nothing to do with these attacks of animals. We are in as dire straits here as they!~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
!Dead("cefald01")
RandomNum(3,3)~ THEN BEGIN 3 // from:
  SAY #47049 /* ~We Rom were forced to flee from the deeper forests by the attacks of forest creatures. My brother was... killed... most horribly by a pack of wolves. They are directed by evil, I tell you... although I know not what.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
Dead("cefald01")
RandomNum(3,1)~ THEN BEGIN 4 // from:
  SAY #47050 /* ~The attacks from the animals have stopped, and the people have stopped their accusations. For once, we Rom are safe... We thank you for this, good <MANWOMAN>.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
Dead("cefald01")
RandomNum(3,2)~ THEN BEGIN 5 // from:
  SAY #47051 /* ~You are welcome in our tent, you who are a hero in this place. We will soon return to our forests, I think, now that the creatures do not attack us Rom any longer.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedToGT(0)
Dead("cefald01")
RandomNum(3,3)~ THEN BEGIN 6 // from:
  SAY #47052 /* ~Luck shines upon you, I think, and the Rom always welcome those who are favored by luck. If the gods smile upon you, they may smile upon us as well, eh?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #47218 /* ~You don't know anything, boy. You will regret leaving our people... just as we would be saddened by the loss of a strong lad like yourself.~ */
  IF ~~ THEN EXTERN ~TRGYP04~ 2
END

IF ~~ THEN BEGIN 8 // from:
  SAY #47221 /* ~Well, if you think life out there is so wonderful, boy, then perhaps you should go!~ */
  IF ~~ THEN EXTERN ~TRGYP04~ 3
END

IF ~~ THEN BEGIN 9 // from:
  SAY #47226 /* ~Don't speak to your mother in such a manner!~ */
  IF ~~ THEN EXTERN ~TRGYP04~ 6
END

IF ~~ THEN BEGIN 10 // from:
  SAY #47228 /* ~No! Enough, Jidek!~ */
  IF ~~ THEN EXTERN ~TRGYP02~ 24
END

IF ~~ THEN BEGIN 11 // from:
  SAY #47242 /* ~No! It is too dangerous for you, boy! I won't allow it!~ */
  IF ~~ THEN EXTERN ~TRGYP04~ 12
END

IF ~~ THEN BEGIN 12 // from:
  SAY #47244 /* ~*sigh* I suppose it was too much to hope for that you would stay. You have always been so full of curiosity, Jidek.~ */
  IF ~~ THEN EXTERN ~TRGYP02~ 28
END
