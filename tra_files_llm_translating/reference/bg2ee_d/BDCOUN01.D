// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDCOUN01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDCOUN01~

IF ~~ THEN BEGIN 0 // from:
  SAY #42041 /* ~Yes. Well. Despite what I might think about the rest of the play, I must admit that the performance of the lead actor... that wizard fellow... was really quite spectacular.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #42042 /* ~It is with talent like this that the city of Athkatla will continue to shine amongst other cultural centers in Faerûn.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #42043 /* ~As a result, I am awarding the gift of Azlaer's Harp to this actor... a fine instrument that will show the rest of the lands that Athkatla supports its artists.~ */
  IF ~  GlobalLT("playquality","GLOBAL",1)
~ THEN DO ~GiveItemCreate("misc3n",[PC],3,0,0)
~ GOTO 3
  IF ~  GlobalGT("playquality","GLOBAL",0)
GlobalLT("playquality","GLOBAL",10)
~ THEN DO ~GiveItemCreate("misc3n",[PC],3,0,0)
~ GOTO 4
  IF ~  GlobalGT("playquality","GLOBAL",9)
~ THEN DO ~GiveItemCreate("misc3n",[PC],3,0,0)
~ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0 8.0 9.0
  SAY #42044 /* ~The rest of the play was... fine, I suppose. If stilted... and a bit awkward. Considering the potential this playhouse has, however, I have decided to award it 1,000 gold to help improve their next production.~ */
  IF ~~ THEN DO ~SetGlobal("BardPlot1","GLOBAL",30)
AddexperienceParty(19500)
GiveGoldForce(1000)
StartCutSceneMode()
StartCutScene("Cut31u")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 8.1 9.1
  SAY #42045 /* ~The rest of the play was quite well done. I look forward to future productions from this playhouse and its members... and commend you for a daring first choice.~ */
  IF ~~ THEN DO ~AddexperienceParty(29500)
SetGlobal("BardPlot1","GLOBAL",30)
StartCutSceneMode()
StartCutScene("Cut31u")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2 8.2 9.2
  SAY #42046 /* ~The rest of the play was most excellent. I do not think I have seen "Sorcerer's Bane" performed quite this well... and I have seen it performed many times.~ */
  IF ~~ THEN DO ~AddexperienceParty(50000)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #42047 /* ~This playhouse is obviously an establishment of excellence and distinction... and I intend to recommend that it be named the official playhouse of Athkatla for next year.~ */
  IF ~~ THEN DO ~SetGlobal("officialplay","GLOBAL",1)
SetGlobal("BardPlot1","GLOBAL",25)
~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #42048 /* ~Bravo! Well done, actors, well done!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut31u")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #42049 /* ~Yes. Well. Despite what I might think about the rest of the play, I must say that the performance of the lead actor... that wizard fellow... has some potential. Excellent talent, if an uneven performance.~ */
  IF ~  GlobalLT("playquality","GLOBAL",1)
~ THEN GOTO 3
  IF ~  GlobalGT("playquality","GLOBAL",0)
GlobalLT("playquality","GLOBAL",10)
~ THEN GOTO 4
  IF ~  GlobalGT("playquality","GLOBAL",9)
~ THEN GOTO 5
END

IF ~~ THEN BEGIN 9 // from:
  SAY #42050 /* ~Yes. Well. Despite what I might think about the rest of the play, I must say that the performance of the lead actor... that wizard fellow... was quite awful. He really brought down the level of the play. *sigh*~ */
  IF ~  GlobalLT("playquality","GLOBAL",1)
~ THEN GOTO 3
  IF ~  GlobalGT("playquality","GLOBAL",0)
GlobalLT("playquality","GLOBAL",10)
~ THEN GOTO 4
  IF ~  GlobalGT("playquality","GLOBAL",9)
~ THEN GOTO 5
END
