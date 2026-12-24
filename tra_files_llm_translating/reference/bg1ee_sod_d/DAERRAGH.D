// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DAERRAGH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DAERRAGH~

IF ~  GlobalGT("DAERRAGH","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #10965 /* ~Ах ты, тупица, тебе не стоило тревожить мою могилу. Было нелегко имитировать свою собственную смерть, и я не позволю, чтобы твое вмешательство всё испортило! Взгляни в лицо своей смерти и на адское пламя, которое идет вместе с ней!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
ForceSpell(Myself,DAERRAGH)
Enemy()
DialogueInterrupt(TRUE)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #11874 /* ~Никогда не делай так больше, или мой гнев будет воистину велик!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
