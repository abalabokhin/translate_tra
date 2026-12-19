// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MONTAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MONTAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #229 /* ~Not at all, but I don't expect that to change any time soon, so you might as well continue.~ */
  IF ~~ THEN EXTERN ~XZAR~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #230 /* ~Positively entranced. Do continue.~ */
  IF ~~ THEN EXTERN ~XZAR~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #231 /* ~If time is short, perhaps it would be best if you just cut to the quick of things and tell me how I can help.~ */
  IF ~~ THEN EXTERN ~XZAR~ 9
END

IF ~~ THEN BEGIN 3 // from:
  SAY #232 /* ~Well, all of this really goes back to a most unfortunate satirical play which we produced while we were still in Sigil.~ */
  IF ~~ THEN EXTERN ~XZAR~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #233 /* ~Ah, the unfathomable connection between theater and interplanar travel... I'm sorry, but you have lost me entirely.~ */
  IF ~~ THEN EXTERN ~XZAR~ 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #234 /* ~What was so unfortunate about it?~ */
  IF ~~ THEN EXTERN ~XZAR~ 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #235 /* ~All this explanation is getting nowhere with me. Perhaps it would be better if you just told me how I can help.~ */
  IF ~~ THEN REPLY #249 /* ~When meat and land are pay, maybe we speak, but he stronger too, and worthy! We do and then we paid! You, kill you! Miss kill other guards, so enjoy kill you!~ */ EXTERN ~XZAR~ 10
  IF ~~ THEN REPLY #250 /* ~My life not in danger! My life good! Life of Rocksmash good! You life end here! Should leave like other guards with gold, but you stupid g'thunk!~ */ EXTERN ~XZAR~ 11
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #251 /* ~If you don't want to deal, I will have to kill you! If you value your life, you will hear me out! ~ */ EXTERN ~XZAR~ 12
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #252 /* ~Ahh, but maybe I can offer you more than this "Stronger." How will you know if you don't hear me out?~ */ EXTERN ~XZAR~ 13
END

IF ~~ THEN BEGIN 7 // from:
  SAY #236 /* ~ 'Twas only the Lady of Pain herself, mistress of all Sigil, who through her unplumbed whimsy sent us careening through a portal to emerge where we are now, in this place you know as Amn.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Montaron","GLOBAL",SIX_DAYS)
SetGlobalTimer("Xzar","GLOBAL",FOUR_DAYS)
SetGlobal("VisitNashkell","GLOBAL",1)
ActionOverride("Xzar",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #237 /* ~But the price upon your heads, is it not still there?~ */
  IF ~~ THEN DO ~ActionOverride("Xzar",MoveToPoint([4551.2374]))
ActionOverride("Xzar",EscapeArea())
MoveToPoint([4482.2375])
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #239 /* ~I never realized acting was so dangerous.~ */
  IF ~~ THEN DO ~ActionOverride("Xzar",MoveToPoint([4551.2374]))
ActionOverride("Xzar",EscapeArea())
MoveToPoint([4482.2375])
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #240 /* ~What a harrowing experience it must have been for all of you. Please, what can I do that might be helpful?~ */
  IF ~~ THEN DO ~SetGlobalTimer("Montaron","GLOBAL",NINE_DAYS)
SetGlobalTimer("Xzar","GLOBAL",SEVEN_DAYS)
SetGlobal("VisitNashkell","GLOBAL",1)
ActionOverride("Xzar",JoinParty())
JoinParty()
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 16 15 14 13 12 even though they appear after this state */
~True()
~ THEN BEGIN 11 // from:
  SAY #15437 /* ~Oh, ye is far too smart for me, me <PRO_LADYLORD>. I ha' nae wee ones. But me drunkard husband will beat me blue an' black if I return with nae a coin or two!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #0 ~Global("SpokeToXzar","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #15582 /* ~I'm looking for special equipment, perhaps something potent and magical. Do you have something like that?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #1 ~False()~ THEN BEGIN 13 // from:
  SAY #16059 /* ~Slaver Guard~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #2 ~False()~ THEN BEGIN 14 // from:
  SAY #16060 /* ~Thank you. Let me see what you have in stock now.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #3 ~False()~ THEN BEGIN 15 // from:
  SAY #16061 /* ~I'm looking for quality goods, perhaps magical items and such.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF WEIGHT #4 ~False()~ THEN BEGIN 16 // from:
  SAY #16062 /* ~Could you perhaps direct me to a temple or such where I might receive healing?~ */
  IF ~~ THEN DO ~~ EXIT
END
