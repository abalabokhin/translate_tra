// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CHIMP5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CHIMP5~

IF ~  OR(3)
Global("ScarKilled","GLOBAL",1)
Global("ScarKilled","GLOBAL",2)
Global("OpenDialogue","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #11340 /* ~Привет, <GIRLBOY>. Если ты здесь затем, чтобы увидеть герцога Эльтана, просто поднимись по лестнице, что рядом со мной. Он должен быть в своем кабинете.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
!Global("ScarKilled","GLOBAL",1)
!Global("ScarKilled","GLOBAL",2)
!Global("OpenDialogue","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #31079 /* ~Эй, <GIRLBOY>. Если ищешь герцога Эльтана, то тебе не повезло. У герцога полно дел, так что предлагаю тебе поговорить со Скаром.~ */
  IF ~~ THEN EXIT
END
