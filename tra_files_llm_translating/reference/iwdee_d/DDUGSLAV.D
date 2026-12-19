// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DDUGSLAV.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDUGSLAV~

IF ~  RandomNum(5,1)
GlobalLT("Get_Key","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #16907 /* ~I don't know who you are, but stay away from me!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
GlobalLT("Get_Key","GLOBAL",3)
~ THEN BEGIN 1 // from:
  SAY #16908 /* ~I'm tired, I'm hungry, and I see no end in sight.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
GlobalLT("Get_Key","GLOBAL",3)
~ THEN BEGIN 2 // from:
  SAY #16909 /* ~Forgive me, but I doubt I can help you. Please talk to Gareth.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
GlobalLT("Get_Key","GLOBAL",3)
~ THEN BEGIN 3 // from:
  SAY #16910 /* ~We are in need of aid. If you can help us, talk to Gareth.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
GlobalLT("Get_Key","GLOBAL",3)
~ THEN BEGIN 4 // from:
  SAY #16911 /* ~Leave me be. I have nothing to say.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,1)
Global("Get_Key","GLOBAL",3)
~ THEN BEGIN 5 // from:
  SAY #16912 /* ~I hear you are trying to help us? So, you don't work for the salamanders...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
Global("Get_Key","GLOBAL",3)
~ THEN BEGIN 6 // from:
  SAY #16913 /* ~May the gods bless your quest.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
Global("Get_Key","GLOBAL",3)
~ THEN BEGIN 7 // from:
  SAY #16914 /* ~Don't fail us. Our lives are in your hands.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
Global("Get_Key","GLOBAL",3)
~ THEN BEGIN 8 // from:
  SAY #16915 /* ~Hmm. You've taken quite a load upon your shoulders. I commend you for that.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
Global("Get_Key","GLOBAL",3)
~ THEN BEGIN 9 // from:
  SAY #16916 /* ~I've nothing to say until you can pull this off. Until then, farewell.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,1)
Global("Get_Key","GLOBAL",4)
~ THEN BEGIN 10 // from:
  SAY #16917 /* ~You did it! You have my eternal gratitude!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
Global("Get_Key","GLOBAL",4)
~ THEN BEGIN 11 // from:
  SAY #16918 /* ~I'm sorry I doubted you. You did it!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
Global("Get_Key","GLOBAL",4)
~ THEN BEGIN 12 // from:
  SAY #16919 /* ~I can never repay you for what you have done.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
Global("Get_Key","GLOBAL",4)
~ THEN BEGIN 13 // from:
  SAY #16920 /* ~You have earned my undying gratitude and respect. Thank you.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
Global("Get_Key","GLOBAL",4)
~ THEN BEGIN 14 // from:
  SAY #16921 /* ~I don't know how you did it, and I don't care. You did it and that's all that matters!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 15 // from:
  SAY #16922 /* ~This slave has nothing to say to you.~ */
  IF ~~ THEN EXIT
END
