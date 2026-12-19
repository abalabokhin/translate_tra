// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TELANO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TELANO~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18470 /* ~A complete miss!~ [HAERDA38] */
  IF ~~ THEN REPLY #18499 /* ~I thank you, <CHARNAME>, but part of me is gone. I... I will speak no more of this. This is behind me. I must go forward. Come, we have friends to avenge.~ */ GOTO 1
  IF ~~ THEN REPLY #18500 /* ~Dermin... I...~ */ GOTO 3
  IF ~~ THEN REPLY #18504 /* ~What are you saying, Jaheira? ~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18506 /* ~Jaheira, you cannot mean... Think this through.~ */
  IF ~~ THEN REPLY #18510 /* ~Don't forget to raise me... ah...~ [JANJAN14] */ GOTO 2
  IF ~~ THEN REPLY #18513 /* ~...hmm... I'd wager the turnip market's making a killing today...~ [JANJAN17] */ GOTO 10
  IF ~~ THEN REPLY #18516 /* ~Ah... I've had this little problem ever since I was a wee gnome. When it gets dark, everybody glows red. Frightens a child something fierce!~ [JANJAN20] */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18519 /* ~Jan Jansen, at yer service!~ [JANJAN22] */
  IF ~~ THEN REPLY #18547 /* ~Are you certain of this? I did not want to be a burden, Jaheira.~ */ GOTO 3
  IF ~~ THEN REPLY #18548 /* ~You have a place here, Jaheira, regardless of this mess. ~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.2 2.0 4.0 5.0 6.0 7.0
  SAY #18526 /* ~Got it.~ [JANJAN29] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 2.1
  SAY #18529 /* ~At once, Your Worship.~ [JANJAN31] */
  IF ~~ THEN REPLY #18530 /* ~I'll do it... for a turnip.~ [JANJAN32] */ GOTO 3
  IF ~~ THEN REPLY #18532 /* ~No... no... I do not think it is. You are advocating revenge without thought. You are not giving the balance its due. I... I have little choice here, I think.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #18534 /* ~Dermin... Dermin, I renounce my life as a Harper. ~ */
  IF ~~ THEN REPLY #18536 /* ~You are right, of course, and <PRO_HESHE> has proven it. No, I think it best if I return to tending the balance with my druidic brethren.~ */ GOTO 3
  IF ~~ THEN REPLY #18537 /* ~This is perhaps worse than if you actually were. I... I have no more desire to pursue this matter. Goodbye, Jaheira. This... this is a sad day.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #18538 /* ~That it is. <CHARNAME>, I know you will not upset the balance, but if you change, we will meet again. I will not be happy if you cheapen my choice here today.~ */
  IF ~~ THEN REPLY #18539 /* ~<CHARNAME>! We are overwhelmed!~ */ GOTO 3
  IF ~~ THEN REPLY #18540 /* ~This is a switch of some kind. Perhaps it will stop this lightning contraption from conjuring any more of these annoying little mephits.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #18541 /* ~The lightning machine stops once you have flicked the switch.~ */
  IF ~~ THEN REPLY #18542 /* ~Flicking this switch again will undoubtedly result in the machine restarting and its conjuring of more beasts. It wouldn't be wise to switch it back on.~ */ GOTO 3
  IF ~~ THEN REPLY #18543 /* ~Mephit Portal~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #18544 /* ~Mephit Portal~ */
  IF ~~ THEN REPLY #18545 /* ~So be it then. I will take your words to those that will listen. Do not expect your life to be peaceful with this choice.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #18546 /* ~It shall not be peaceful, but it is clearer than the course you are on. Goodbye, Dermin.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.1
  SAY #18549 /* ~Well, now that this bit of garbage is over, we can get back to what's important.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
