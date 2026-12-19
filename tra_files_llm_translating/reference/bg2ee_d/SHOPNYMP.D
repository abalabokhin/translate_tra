// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHOPNYMP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHOPNYMP~

IF ~~ THEN BEGIN 0 // from:
  SAY #2739 /* ~I shall not! I don't like the look of you! Leave at once!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2740 /* ~These little beasties keep coming in through the portals. Perhaps if the portals are destroyed, one could defeat the beasts that have already come through.~ */
  IF ~~ THEN REPLY #2741 /* ~Perhaps then Yoshimo's predicament won't seem so funny!~ */ GOTO 9
  IF ~~ THEN REPLY #2742 /* ~Stay calm, I was only trying to lighten the mood. How did you come to be here?~ */ GOTO 3
  IF ~~ THEN REPLY #2743 /* ~I'm leaving now. Good luck surviving this place.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2 3.1 8.1 9.2
  SAY #2744 /* ~You must be new to Amn, or at least Athkatla.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 8.0 9.1
  SAY #2745 /* ~As far as I know, I've never been to Amn. Do you think that we are in Athkatla?~ */
  IF ~~ THEN REPLY #2746 /* ~Your ego outdoes your accomplishments, it would seem. How did you come to be here?~ */ GOTO 7
  IF ~~ THEN REPLY #2747 /* ~At last, an admirer! I do not know a way to escape this place. Perhaps we could search for this exit together. ~ */ GOTO 2
  IF ~~ THEN REPLY #2748 /* ~Certainly, <PRO_LADYLORD> <CHARNAME>, as you wish.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2 8.2 9.0
  SAY #2749 /* ~As you say, my <LADYLORD>.~ */
  IF ~~ THEN JOURNAL #7163 /* ~Garren's child rescued

Though Firkraag remains alive, Garren Windspear was thankful for the safe return of his child. The dragon is likely done with me, at least for now, and hopefully he will leave Garren alone as well. Garren offered me lodgings at his cabin should I ever be in the Windspear Hills area again.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2750 /* ~What about you? Do you have a... a place to come home to?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #2751 /* ~If it was the former, this place could be anywhere. If it was the latter, then I don't imagine that I could have traveled very far without noticing.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.0
  SAY #2752 /* ~What do you propose to do now?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #2753 /* ~We shall! Welcome to my party!~ */
  IF ~~ THEN REPLY #2758 /* ~What aid do you need?~ */ GOTO 3
  IF ~~ THEN REPLY #2759 /* ~If you are ever in Athkatla and need some assistance, I reside at the Copper Coronet, an inn of some renown. First, however, a warning...~ */ GOTO 2
  IF ~~ THEN REPLY #2760 /* ~My faith is my home and... and by the will of Torm, I take it with me where I go...~ */ GOTO 4
END

IF ~~ THEN BEGIN 9 // from: 1.0
  SAY #2754 /* ~How do I know that you aren't some sort of fiend here to lull me into insensibility?~ */
  IF ~~ THEN REPLY #2755 /* ~What do you need to know?~ */ GOTO 4
  IF ~~ THEN REPLY #2756 /* ~I'm not sure if I should trust you. I will take my leave of you now.~ */ GOTO 3
  IF ~~ THEN REPLY #2757 /* ~How did you get here?~ */ GOTO 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #6392 /* ~A pity. I have little choice but to present your head to Mae'Var in the hopes it will advance my own situation. Farewell, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END
