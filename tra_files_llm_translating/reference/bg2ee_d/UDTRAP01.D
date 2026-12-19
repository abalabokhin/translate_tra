// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDTRAP01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDTRAP01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #50510 /* ~Visions! More sights of my mind! Ha! I deny you! I know wherefore I remain!~ */
  IF ~Global("PlayerLooksLikeDrow","GLOBAL",1)
~ THEN GOTO 1
  IF ~Global("PlayerLooksLikeDrow","GLOBAL",0)
~ THEN GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #50513 /* ~And you, darkest of drow, why do I see thee in my head? Dreams of dark beauty? Or nightmares of shadow?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #50514 /* ~More people that wander my head? What is the point? I've seen as much time and again. Curse my stagnant brain for its patterns!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #50517 /* ~Whatever you be, I banish you! I will not be a slave to phantoms! I know wherefore I am!~ */
  IF ~~ THEN REPLY #50518 /* ~How long have you been trapped, man?~ */ GOTO 4
  IF ~~ THEN REPLY #50519 /* ~I have rescued you. Relax and be free.~ */ GOTO 5
  IF ~~ THEN REPLY #50520 /* ~I'll not listen to your raving after endangering myself rescuing you!~ */ GOTO 5
  IF ~~ THEN REPLY #50521 /* ~Calm yourself that we might discuss payment for your freedom.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #50524 /* ~Why does my own mind ask the length of its stay? Do I taunt myself now? Trapped I am, and this is naught but a figment! A dream!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.1 3.2 3.3
  SAY #50525 /* ~My own thoughts taunt me with freedom when I know I remain trapped! I have seen too many dreams of release to believe!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #50527 /* ~Back! Back to your hidden place in my head! BACK! I will not believe this lie!~ */
  IF ~~ THEN REPLY #50528 /* ~Do not make me harm you! I only wish to help!~ */ GOTO 7
  IF ~~ THEN REPLY #50529 /* ~You are confused... perhaps mad. Calm yourself or you will come to harm.~ */ GOTO 7
  IF ~~ THEN REPLY #50530 /* ~Bah! I'd just as soon kill you as listen to any more of this foolishness!~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1 6.2
  SAY #50532 /* ~Back! Your words are my own! I see nothing here but more illusions of freedom! Back! I will force you!~ */
  IF ~~ THEN DO ~Enemy()~ SOLVED_JOURNAL #57549 /* ~Victims of imprisonment?

I rescued a man from a strange trap, a crystal that imprisons people within. He was quite mad and was probably conscious during his stay in the enchantment. He must have been there quite some time.~ */ EXIT
END
