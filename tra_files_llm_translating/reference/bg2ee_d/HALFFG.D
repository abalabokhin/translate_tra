// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HALFFG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HALFFG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 12 11 10 9 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7861 /* ~Coprith chose well: Caution will win the day. I will endeavor to tell you what I know, but I did not have long to gather information.~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7872 /* ~Their only concern is my death, but I have nothing to offer for crimes I have not committed. There may be tracks from the scene, but they do not lead to me.~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7873 /* ~If that is how you feel, we will help you find this murderer.~ */ GOTO 2
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7874 /* ~It is not unheard of, but the attacks have me worried. It can only lead to greater evils; these people will eventually strike out as an animal cornered.~ */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7875 /* ~It is the duty of any druid to find this new leader and ascertain if this is for the best of nature. The attacks on the merchants only serve to alarm me.~ */ GOTO 4
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7876 /* ~You are honor-bound to the vows you made to the Order. The path you are considering is evil, Anomen... Do not take it.~ */ GOTO 5
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7877 /* ~So shall it be. We shall set things aright and rid this world of an evil man. Come, <CHARNAME>, I must return to my father.~ */ GOTO 6
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7878 /* ~I might succeed alone, but I would much rather have the backing of a group, one that will also benefit from my service. Are you up for the task?~ */ GOTO 7
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7879 /* ~If I kill you, the merchants might reward me anyway. Can you offer better?~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7862 /* ~Do you not think that the killing of Saerk could be considered a revenge murder by the Order?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7863 /* ~What if the merchants did send me? What's in it for me to save you?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7864 /* ~Saerk is no less evil than a ghoul or demon, and deserves what you will give him.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7865 /* ~I am called <GABBER>. What have you to offer me in exchange for freedom? ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7866 /* ~We should be going. Best that we do not test the patience of the local townsfolk.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7867 /* ~What has poisoned their opinions? Their leader is sensible enough.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.6
  SAY #7868 /* ~Perhaps it could, but would you be willing to let your sister's killer go free so that you can join the Order?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.7
  SAY #7869 /* ~I won't try to mislead you. It will most likely be seen as a crime by the Order.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~~ THEN BEGIN 9 // from:
  SAY #7870 /* ~What you say holds truth; yet, as my father says, I am honor-bound to find my sister's killer and take his life.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 10 // from:
  SAY #7871 /* ~As you would have it, though I would ask that you at least hear me out. Please, the seed can only hope to flourish if the rain and winds cooperate.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 11 // from:
  SAY #7880 /* ~I might have use for you. What is it you need? What has been happening here?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~~ THEN BEGIN 12 // from:
  SAY #9292 /* ~Escaped Clone~ */
  IF ~~ THEN EXIT
END
