// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHCPT02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHCPT02~

IF ~~ THEN BEGIN 0 // from:
  SAY #46258 /* ~Vass, ss'uri! Vass! Illuryssallya mer temas vur pasynar ssaraii!~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46267 /* ~Vass mae'nyarlu, sya ss'uri muss rylliaren!~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 3
END

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #46271 /* ~So can it understand me now, High Priestess? It must be able to understand! The king awaits!~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #46276 /* ~So... it understands, High Priestess? Is... is it dangerous to us? Shall we be forced to collar it?~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #46280 /* ~High Priestess, we must take the surface beings before the king! He commands it!~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 8
END

IF ~~ THEN BEGIN 5 // from:
  SAY #46282 /* ~No... no, that must not be allowed...~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 9
END

IF ~~ THEN BEGIN 6 // from:
  SAY #46322 /* ~Most sacred Senityili, the most exalted one will wait no longer! We must bring the surface beings to him quickly lest we be punished!~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 26
END

IF ~~ THEN BEGIN 7 // from:
  SAY #46339 /* ~At once, most sacred one! I shall also bring the equipment collected from the sunken ship. If they pass the test, they may have any of the things that I've found.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut41t")
~ UNSOLVED_JOURNAL #6467 /* ~The prophecy of Sekolah

Taken down into a city far below the ocean surface by the sahuagin, I was greeted by High Priestess Senityili of the shark god Sekolah and told that I was intended for some higher purpose that Sekolah had foretold in a prophecy. I do not know what is in store for me, but I am now being taken to the sahuagin king.~ */ EXIT
END

IF ~Global("sahkngjob","GLOBAL",1)
Global("senityilijob","GLOBAL",0)
Global("senityilirefused","GLOBAL",0)~ THEN BEGIN 8 // from:
  SAY #46740 /* ~The most sacred Senityili would wish to speak with you as soon as you can, surface creature. I ask that you seek her out.~ */
  IF ~~ THEN EXIT
END

IF ~Global("sahkngjob","GLOBAL",1)
Global("senityilijob","GLOBAL",0)
Global("senityilirefused","GLOBAL",1)~ THEN BEGIN 9 // from:
  SAY #46741 /* ~I pray to Sekolah that your strange surface mind changes soon. The most sacred Senityili only seeks the salvation of our people.~ */
  IF ~~ THEN EXIT
END

IF ~Global("sahkngjob","GLOBAL",1)
Global("senityilijob","GLOBAL",1)
Global("senityilirefused","GLOBAL",0)~ THEN BEGIN 10 // from:
  SAY #46742 /* ~You have the orb? I hope that your meeting with the rebel leader goes well. May Sekolah guard your back.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("sahpr1")
!Global("senityilijob","GLOBAL",2)~ THEN BEGIN 11 // from:
  SAY #46743 /* ~The most sacred priestess of the temple, Senityili, has been sacrificed to the Shark-Father. Alas, I hope that does not herald the end of my people as well.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("sahpr1")
Global("senityilijob","GLOBAL",2)~ THEN BEGIN 12 // from:
  SAY #46744 /* ~The most sacred Senityili is dead, but she has been proven right. You are the chosen of Sekolah's prophecy. May fortune follow you, <RACE>.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("sahpr1")
Global("senityilijob","GLOBAL",2)~ THEN BEGIN 13 // from:
  SAY #61967 /* ~You are the chosen of Sekolah's prophecy. May fortune follow you, <RACE>.~ */
  IF ~~ THEN EXIT
END
