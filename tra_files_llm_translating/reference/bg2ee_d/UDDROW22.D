// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW22.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW22~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #52759 /* ~Is there something in particular you need, <MALEFEMALE>? A mug of black mead, perhaps? Or have you found a partner to retire to the lust chambers with?~ */
  IF ~~ THEN REPLY #52765 /* ~I'd like to see what services you have.~ */ GOTO 1
  IF ~~ THEN REPLY #52766 /* ~Lust chambers?~ */ GOTO 2
  IF ~~ THEN REPLY #52767 /* ~Could I ask you some questions?~ */ GOTO 6
  IF ~~ THEN REPLY #52768 /* ~No, I'll be going.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.0 6.1
  SAY #52769 /* ~As you say, beds and spirits, that is what I am here for.~ */
  IF ~~ THEN DO ~StartStore("uddrow22",LastTalkedToBy())~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 6.0
  SAY #52770 /* ~Do not speak insipidly, fool. This is a place for drow recreation as any other is. Drow who find each other arousing may retire to the chambers for oiled massages or whatever else they please.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #52773 /* ~Failing that, there are the pits for fighting and the slave explosion runes... for those whose stomachs are not too weak and pale. There are also many drow telling tales and stories here... a custom of the city.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #52774 /* ~But I am sure you do not need me to guide you about... you have eyes, as I can well see. Now... is there something else you need?~ */
  IF ~~ THEN REPLY #52775 /* ~I'd like to see what services you have.~ */ GOTO 1
  IF ~~ THEN REPLY #52777 /* ~Could I ask you some questions?~ */ GOTO 6
  IF ~~ THEN REPLY #52778 /* ~No, I'll be going, then.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 0.3 4.2 6.2
  SAY #52776 /* ~Fine. I have plenty of other things to do.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.2 4.1
  SAY #52779 /* ~No, you may not. I am not here to answer questions, I am here to serve you. You have questions? Find the storytellers... perhaps they can humor you, <MALEFEMALE>.~ */
  IF ~~ THEN REPLY #52780 /* ~What did you say about the "lust chambers"?~ */ GOTO 2
  IF ~~ THEN REPLY #52781 /* ~Let me see your services, then.~ */ GOTO 1
  IF ~~ THEN REPLY #52782 /* ~I'll go, then.~ */ GOTO 5
END
