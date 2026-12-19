// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRSKIN05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRSKIN05~

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)
Global("tannerexposed","GLOBAL",1)
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #44509 /* ~Please! My <PRO_LADYLORD>! May I... may I speak to you?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #44510 /* ~My name is Jenia, and I come to you on behalf of my son, Tiris. He... he is very frightened, my <PRO_LADYLORD>. Too frightened to even leave our home!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #44511 /* ~Please! You... you are such a hero of this town. I beg of you to come and speak to him! To see what has frightened him so and perhaps help him!~ */
  IF ~~ THEN REPLY #44512 /* ~I will help him if I can. Where is he?~ */ GOTO 3
  IF ~~ THEN REPLY #44513 /* ~I do not have time to help him right now... perhaps later.~ */ GOTO 5
  IF ~~ THEN REPLY #44514 /* ~I have no desire to coddle frightened children. Leave me alone.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #44515 /* ~Oh, thank the gods that you are so merciful! Tiris is at our home, the one just north of the Alibakkar estate.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 5.0 8.0
  SAY #44516 /* ~Please come as soon as you are able to! I so despair seeing him like this!~ */
  IF ~~ THEN DO ~SetGlobal("tannerplot2","GLOBAL",1)
EscapeAreaMove("AR2006",376,406,14)
~ UNSOLVED_JOURNAL #6996 /* ~Helping Tiris in Trademeet

I have been approached by a woman named Jenia, who claims that her son, Tiris, desperately needs my help. If I am to help him, I should go to their house, just north of the Alibakkar estate.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #44517 /* ~Oh, I did not mean to impose on you, my <PRO_LADYLORD>, truly I did not! It is just that... I do not know who else to turn to. He will not speak to the militia, the poor boy...~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #44518 /* ~If only it were such a simple manner, my <PRO_LADYLORD>. But Tiris is not normally like this... I fear something dreadful has happened to him, but he refuses to go to the militia.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #44519 /* ~I had... I had thought that, since you were such a great hero, that you might come and see what is wrong. But I cannot force you to, of course.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #44520 /* ~I beg of you to change your mind! If... if you do, please come to our home... it is the one directly north of the Alibakkar estate.~ */
  IF ~~ THEN GOTO 4
END

IF ~Global("tannerplot2","GLOBAL",1)
Global("tirisjob","GLOBAL",0)
Global("tirisrefused","GLOBAL",0)~ THEN BEGIN 9 // from:
  SAY #44521 /* ~Oh, thank you for coming, my <LADYLORD>, thank you! Please speak to Tiris... find out what is wrong with him! Maybe you can help!~ */
  IF ~~ THEN EXIT
END

IF ~//Global("tannerplot2","GLOBAL",1)
Global("tirisjob","GLOBAL",0)
Global("tirisrefused","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #44602 /* ~I... overheard you talking to Tiris a little. Please, my <LADYLORD>... please reconsider your refusal to help! I know we are poor and have nothing to offer, but we beg you to help our son!~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("tannerplot2","GLOBAL",0)
GlobalLT("tannerplot2","GLOBAL",4)
Global("tirisjob","GLOBAL",1)
!Global("tirisrefused","GLOBAL",1)~ THEN BEGIN 11 // from:
  SAY #44603 /* ~You are very kind to help my son. I overheard you talking... a little. Please, my <LADYLORD>, do what you can. Just knowing a hero like yourself is helping us makes me feel much better.~ */
  IF ~~ THEN EXIT
END

IF ~Global("tannerplot2","GLOBAL",4)~ THEN BEGIN 12 // from:
  SAY #44760 /* ~Raissa... she came here to speak to Tiris. And... and she was so odd, acting so unlike her normal self. Tiris noticed it too, but he was too happy to see her...~ */
  IF ~~ THEN EXTERN ~TRSKIN04~ 6
END

IF ~~ THEN BEGIN 13 // from: 15.0
  SAY #44762 /* ~He... h-he isn't coming back, is he? *sob* Oh, something terrible has happened! Something's gone wrong, I just know it!~ */
  IF ~~ THEN EXTERN ~TRSKIN04~ 7
END

IF ~Global("tannerplot2","GLOBAL",5)~ THEN BEGIN 14 // from:
  SAY #44765 /* ~Raissa came back, and she was overjoyed! She told us everything that happened... You are a marvel, my <LADYLORD>, a true hero for having saved them!~ */
  IF ~~ THEN EXTERN ~TRSKIN04~ 8
END

IF ~Global("tannerplot2","GLOBAL",6)~ THEN BEGIN 15 // from:
  SAY #44767 /* ~Tiris... he went to find Raissa, didn't he?~ */
  IF ~~ THEN GOTO 13
END
