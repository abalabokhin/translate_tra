// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HOUSG1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HOUSG1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8116 /* ~No, thank you, but I have no need of you at the moment. Perhaps another time?~ */
  IF ~~ THEN EXTERN ~HOUSG2~ 0
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8117 /* ~All right, but do try to keep quiet. I need another back, not another voice.~ */
  IF ~~ THEN EXTERN ~HOUSG2~ 1
END

IF ~NumTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #8118 /* ~I have no need or desire to have you around. You are of no use to me.~ */
  IF ~~ THEN EXTERN ~HOUSG2~ 2
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8125 /* ~Step inside the hall. I shall speak with you when you are finished. Your party may accompany you if you wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9252 /* ~Many will not talk, Cernd. I do not enjoy this new role we take, but others do. Walk carefully.~ */
  IF ~~ THEN EXIT
END
