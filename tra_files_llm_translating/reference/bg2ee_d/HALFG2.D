// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HALFG2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HALFG2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 10 9 8 7 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7810 /* ~We are a merchant town. If the attacks are stopped, it will be a return to business and profits. Many of the merchants would be grateful if such were to happen.~ */
  IF ~~ THEN REPLY #7819 /* ~Sling of Arvoreen +4~ */ GOTO 1
  IF ~~ THEN REPLY #7820 /* ~As you wish, though if you were to reconsider, I do not see an end to this situation coming any time soon.~ */ GOTO 4
  IF ~~ THEN REPLY #7821 /* ~Have you reconsidered? We could still use your help, even if some of the other citizens do not think so.~ */ GOTO 2
  IF ~~ THEN REPLY #7822 /* ~What exactly was the trouble again? Could you repeat what you said earlier?~ */ GOTO 5
  IF ~~ THEN REPLY #7823 /* ~Sling of Seeking +1~ */ GOTO 3
  IF ~~ THEN REPLY #7824 /* ~I will speak with this druid. Let me pass.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7811 /* ~That will suffice for now. I will speak with this druid.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #7812 /* ~That is no guarantee. Take up a collection or something; offer a real reward.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.4
  SAY #7813 /* ~There will be no donations; the people already think they have their culprit. Once they know the truth, they will be more generous. That is all I have to offer.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #7814 /* ~It is not enough. You will have to find the answers to your problems yourself.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3
  SAY #7815 /* ~That will have to suffice then. I will speak with this druid.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7816 /* ~~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~~ THEN BEGIN 7 // from:
  SAY #7817 /* ~Sling +2~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 8 // from:
  SAY #7818 /* ~Arla's Dragonbane +3~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #7826 /* ~See to it that you speak with the prisoner soon. The people are itching for a burning.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~~ THEN BEGIN 10 // from:
  SAY #9294 /* ~Duergar~ */
  IF ~~ THEN EXIT
END
