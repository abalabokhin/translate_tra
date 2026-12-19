// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : REEVOR3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~REEVOR3~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20525 /* ~RISE AND SHINE! Oh, I hope I didn't disturb ye. My, but ye're a bunch of sound sleepers. Did'nay hear the approach of us wee little bandits, and now look at the mess ye're in.~ */
  IF ~~ THEN DO ~ApplySpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT_LESSER)
~ EXIT
END
