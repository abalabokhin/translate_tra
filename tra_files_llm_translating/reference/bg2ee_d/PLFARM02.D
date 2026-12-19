// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLFARM02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLFARM02~

IF ~Global("PaladinPlot","GLOBAL",8)~ THEN BEGIN 0 // from:
  SAY #37591 /* ~Who are you? Who dares interrupt our meeting? This is a private discussion for the lord of this land and his advisers.~ */
  IF ~~ THEN EXTERN ~PLMETR01~ 0
END

IF ~Global("PaladinPlot","GLOBAL",10)~ THEN BEGIN 1 // from:
  SAY #37614 /* ~Ahh, but you have proven reasonable yourself in responding to my concerns. I am content to aid you in this. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #37615 /* ~I can verify much of what the baron says, and I would concur in his recommendation that the settlement be ousted off his lands, such that they might be returned to their natural splendor.~ */
  IF ~~ THEN REPLY #37616 /* ~So you agree with him? Then I see no need for further inquiries. I will oust these squatters.~ */ EXTERN ~PLMETR01~ 12
  IF ~~ THEN REPLY #37617 /* ~Perhaps it would be better if I spoke with someone a little less biased.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #37618 /* ~I assure you, I have the best interests of the land at heart. I am thinking of the larger picture.~ */
  IF ~~ THEN EXTERN ~PLMETR01~ 8
END

IF ~~ THEN BEGIN 4 // from:
  SAY #37636 /* ~It would appear so, though they are more armed for battle than debate. ~ */
  IF ~~ THEN EXTERN ~PLMETR01~ 14
END

IF ~~ THEN BEGIN 5 // from:
  SAY #37639 /* ~It is better than the slow death to wilderness that cultivating the soil brings. My former brethren will not think so, but that is their loss.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #37645 /* ~I expected more diplomacy from a member of the Order, though the result is to my liking. It is better the baron have his wild lands, rather than the farmers slowly bleeding the soil to death.~ */
  IF ~~ THEN DO ~SetGlobal("PaladinPlot","GLOBAL",10)~ UNSOLVED_JOURNAL #55562 /* ~Paladin stronghold duties: Baron not what he seems?

The baron is well pleased with the bloody measures I have taken. I am not so sure, however, that the baron has accurately represented himself. Just now, his aid called the "squatters" simple farmers. Still, we have the baron's favor now.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #37658 /* ~I... I don't know. Metrich, is what <PRO_HESHE> says true? Have you been attacking their homes? This was to be as peaceful as possible.~ */
  IF ~~ THEN EXTERN ~PLMETR01~ 21
END

IF ~~ THEN BEGIN 8 // from:
  SAY #37660 /* ~The state of the land is important, but I did not agree to this. ~ */
  IF ~~ THEN EXTERN ~PLFARM01~ 2
END

IF ~~ THEN BEGIN 9 // from:
  SAY #37666 /* ~I begin to think you are not such a good steward for the lands after all.~ */
  IF ~~ THEN EXTERN ~PLMETR01~ 24
END

IF ~Global("PaladinPlot","GLOBAL",11)~ THEN BEGIN 10 // from:
  SAY #61431 /* ~The land must be returned to its natural state... it is far better than allowing the farmers to continue bleeding the soil until its end. I just... never wanted violence, is all.~ */
  IF ~~ THEN EXIT
END

IF ~Global("PaladinPlot","GLOBAL",9)~ THEN BEGIN 11 // from:
  SAY #61432 /* ~I know the baron is not a good man... but those farmers will destroy the wilderness heedlessly. Good or no, the baron is in the right, I think.~ */
  IF ~~ THEN EXIT
END
