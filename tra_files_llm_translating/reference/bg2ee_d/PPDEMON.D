// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPDEMON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPDEMON~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #44793 /* ~This path is to the core... the depths of your soul. Only through sacrifice can you achieve such insight.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #44794 /* ~Do you give of yourself that you will know yourself? Do you let go of what you are, that you might see from a distance?~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #44795 /* ~Choose what you will sacrifice to know yourself, to walk within. Give of your health, your mind, your wits, or your youth.~ */
  IF ~False()~ THEN REPLY #44796 /* ~I give of my skill, forgetting some of what I have learned.~ */ DO ~AddXPObject(Player1,-50000)~ GOTO 5
  IF ~~ THEN REPLY #44797 /* ~I give of my health, becoming less hardy.~ */ DO ~SetGlobal("Took","AR0028",1)~ GOTO 6
  IF ~~ THEN REPLY #44798 /* ~I give of my mind and my capacity to learn.~ */ DO ~SetGlobal("Took","AR0028",2)~ GOTO 7
  IF ~~ THEN REPLY #44799 /* ~I give of my wits and the wisdom I have learned.~ */ DO ~SetGlobal("Took","AR0028",3)~ GOTO 8
  IF ~~ THEN REPLY #44800 /* ~I give of my youth, sacrificing my agility of movement.~ */ DO ~SetGlobal("Took","AR0028",4)~ GOTO 9
  IF ~~ THEN REPLY #44827 /* ~I give nothing! You ask too much of me!~ */ GOTO 4
  IF ~~ THEN REPLY #44828 /* ~I will fight you! Stand aside!~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.6
  SAY #44829 /* ~I am but the guardian at the door, to stop you from stumbling within. To fight me is to fight yourself: fruitless. I will not be moved.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 2.5
  SAY #44830 /* ~Then the door holds fast, for you would do more damage stumbling through than any outside force another could muster.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #44831 /* ~Then you shall go back over territory you have already walked, the experience of the journey relived through loss. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 2.1
  SAY #44832 /* ~Then through your weakness you shall suffer, knowing yourself better for the effort you must extend.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 2.2
  SAY #44833 /* ~Then you shall become less clouded by facts, and be closer to the emotions of your soul. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 2.3
  SAY #44834 /* ~Then you shall come to know yourself through your mistakes, when you undoubtedly falter with foolishness. A fool can learn much that a scholar does not see.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 2.4
  SAY #44835 /* ~Then you shall come to know humility, and as the world speeds to pass you by, you shall know patience.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 5.0 6.0 7.0 8.0 9.0
  SAY #44836 /* ~You shall know more of yourself through what you have lost. A gesture of your intent within. Pass as you should, and do not fear what comes.~ */
  IF ~~ THEN DO ~SetGlobal("DoneTalking","LOCALS",1)
TriggerActivation("demondoor",TRUE)~ UNSOLVED_JOURNAL #23306 /* ~The transformation and the dream

I have encountered a door of some kind... which seems to me to be a chamber to somewhere further within my mind, or my soul. To pass it, I have had to sacrifice something of myself... I wonder if it shall be permanent.~ */ EXIT
END
