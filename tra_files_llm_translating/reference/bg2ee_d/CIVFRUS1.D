// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CIVFRUS1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CIVFRUS1~

IF ~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #29697 /* ~I've been sent from one person to another for six weeks now! Does nobody actually do anything here?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #29698 /* ~All I want to do is find out why my little farm was taxed as a castle! It's outrageous! They have it listed as a castle, and that's it for them... they refuse to believe otherwise!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #29699 /* ~Everybody I go to here says that they can't help me. My farm is listed as a castle, and that's all there is to it. *sigh* Maybe I should ask them for an army and see if they give me one.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #29700 /* ~I even had a herald come and actually see my farm. He decided it would be too much work to change the mistake that has my farm listed as a castle... so he said that he saw a castle there and left!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #29701 /* ~If I don't see someone in charge soon, I'm going to have a most un-halfling-like bout of temper! Grrrr!~ */
  IF ~~ THEN EXIT
END
