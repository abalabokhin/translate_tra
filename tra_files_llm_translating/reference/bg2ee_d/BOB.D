// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOB~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18628 /* ~Shapechange: Iron Golem~ */
  IF ~~ THEN REPLY #18629 /* ~Aye, as you wish.~ [KELDOR27] */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18630 /* ~Shapechange: Giant Troll~ */
  IF ~~ THEN REPLY #18632 /* ~The girl they brought in, she's a cute one, isn't she?~ [CSCOW702] */ GOTO 2
  IF ~~ THEN REPLY #18633 /* ~I pledge my service, and my life if need be.~ [KELDOR29] */ GOTO 3
  IF ~~ THEN REPLY #18634 /* ~I do believe I'll have to practice some enchantment spells on that one.~ [CSCOW201] */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18635 /* ~For the good.~ [KELDOR30] */
  IF ~~ THEN JOURNAL #10928 /* ~Anomen's judgment

The time has come for Anomen's trial, to see whether he shall become a full knight of the Most Noble Order of the Radiant Heart. He must present himself at the Order's hall in the Temple District within the next two days.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #18636 /* ~Jaheira! You shouldn't be showin' your face around where it ain't safe. Not that you ain't safe in my sight, but...~ */
  IF ~~ THEN JOURNAL #10928 /* ~Anomen's judgment

The time has come for Anomen's trial, to see whether he shall become a full knight of the Most Noble Order of the Radiant Heart. He must present himself at the Order's hall in the Temple District within the next two days.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #18637 /* ~But... what? ~ */
  IF ~~ THEN JOURNAL #10929 /* ~The prophecy of Sekolah

The rebel leader has been killed and his heart given to the king of the sahuagin, who was quite pleased. He brought me to the entrance to the Underdark, which he says is my only way home, and rewarded me for the heart. High Priestess Senityili appeared after he left, angrily telling me that I have doomed the sahuagin to a slow death by killing the prince... obviously I was not the chosen of Sekolah, after all. Her mistake.~ */ EXIT
END
