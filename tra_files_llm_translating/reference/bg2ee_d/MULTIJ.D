// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MULTIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MULTIJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #43200 /* ~It has been a pleasure adventuring with you. Well met, and farewell.~ */
  IF ~~ THEN REPLY #74098 /* ~Please rejoin the party.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #74099 /* ~Bye.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 10 even though they appear after this state */
~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #43201 /* ~Goodnight, ladies; ladies, goodnight.~ */
  IF ~~ THEN REPLY #74100 /* ~Get back in the party.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #74101 /* ~Goodnight and goodbye.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43202 /* ~Alas, we must part ways. Until next time then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #43203 /* ~I regret that I must leave the party. It has been a joy to serve in your company.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #43204 /* ~Fine, cast me aside just because my player took a hike. Nice, real nice. Probably stripped me naked too.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #43205 /* ~Fare thee well, <CHARNAME>. It has been an honor serving in your company.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #43206 /* ~You'll miss me when I'm gone. You know that, don't you?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #43207 /* ~Fine, you just leave me here. I'll find someone else to do some serious gaming with. Wouldn't that just cheese you right off if I finished the game for you, eh?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #43208 /* ~I wish you safe travels. Hopefully, you can prevail against the odds set before you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #43209 /* ~Is this the end for me? I suppose it was inevitable. Very well. No tears, no regrets. Now get outta here, ya big lug.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  InParty(Myself)
~ THEN BEGIN 10 // from:
  SAY #62166 /* ~Why do you wish to waste my time with idle banter?~ */
  IF ~~ THEN EXIT
END
