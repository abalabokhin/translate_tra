// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TEST2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TEST2~

IF ~HPGT(myself,25)
~ THEN BEGIN 0 // from:
  SAY #8848 /* ~Then he smiled a warm inviting smile. He mentioned that his younger son, Jiscanan, was busy making a feast to burst the first button, and that I was invited.~ */
  IF ~~ THEN REPLY #8845 /* ~My neighbor was Roran Midfallow, a stout, sunburned farmer. We spoke often, and I allowed the male to bring me supplies that I needed but could not acquire.~ */ GOTO 1
  IF ~~ THEN REPLY #8846 /* ~Go on, Viconia. Please.~ */ GOTO 2
  IF ~HPGT(myself, 127)~ THEN REPLY #8847 /* ~You don't need to continue your story... I think I can see where this is heading. Come, let us go.~ */ EXIT
END

IF ~True()~ THEN BEGIN 1 // from: 0.0
  SAY #8849 /* ~Some creatures are immune to certain magic and weapons. Be sure to read the battle text in the dialogue window.~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 2 // from: 0.1
  SAY #8850 /* ~I had grown weak in my trust. They chortled as I lost consciousness, saying how easy it had been and congratulating each other on a fine... a fine catch.~ */
  IF ~~ THEN DO ~Attack(NearestEnemyOf(Myself))~ EXIT
END
