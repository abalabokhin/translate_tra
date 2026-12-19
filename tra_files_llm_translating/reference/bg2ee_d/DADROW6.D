// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW6~

IF ~Global("AmbientStartRun","AR2200",3)
!See("daelf")~ THEN BEGIN 0 // from:
  SAY #56825 /* ~Ho there! Have you seen the surface bitch? 'Tis fine sport, but she's quick on her feet.~ */
  IF ~~ THEN REPLY #56828 /* ~(Lie) She went that way.~ */ GOTO 1
  IF ~~ THEN REPLY #56829 /* ~(Truth) She went that way.~ */ GOTO 2
  IF ~~ THEN REPLY #56831 /* ~Why do you chase her?~ */ GOTO 3
  IF ~~ THEN REPLY #56832 /* ~I have seen no one.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #56833 /* ~Excellent. She'll taste pain soon!~ */
  IF ~~ THEN DO ~SetGlobal("AmbientStartRun","AR2200",15)~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.1
  SAY #56834 /* ~Excellent. She'll taste pain soon!~ */
  IF ~~ THEN DO ~SetGlobal("AmbientStartRun","AR2200",20)~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #56835 /* ~She was captured on a raid. I enjoy the chase before death. She may even believe that she has a chance. Hah!~ */
  IF ~~ THEN REPLY #56836 /* ~(Lie) Well then, she went that way.~ */ GOTO 1
  IF ~~ THEN REPLY #56837 /* ~(Truth) Well then, she went that way.~ */ GOTO 2
  IF ~~ THEN REPLY #56838 /* ~I have not seen her. Sorry.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #56842 /* ~What? She ran this way just a moment ago. Are you blind?~ */
  IF ~~ THEN REPLY #56843 /* ~I'm sorry. I've seen no one. ~ */ GOTO 5
  IF ~Gender(LastTalkedToBy,FEMALE)~ THEN REPLY #56844 /* ~Careful what you say, male!~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.2 4.0
  SAY #56845 /* ~Hmm. She WAS here. I don't know what game you play, but I refuse to listen to it any longer. Let's move!~ */
  IF ~~ THEN DO ~SetGlobal("AmbientStartRun","AR2200",20)~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #56848 /* ~Yes, of course. I'm very sorry, mistress. Now, if you'll excuse me, I've got a surface elf to flay.~ */
  IF ~~ THEN DO ~SetGlobal("AmbientStartRun","AR2200",20)~ EXIT
END

IF ~Global("AmbientStartRun","AR2200",3)
See("daelf")~ THEN BEGIN 7 // from:
  SAY #56988 /* ~There's the runaway. Thank you for keeping her from escaping!~ */
  IF ~~ THEN DO ~SetGlobal("AmbientStartRun","AR2200",10)~ EXIT
END
