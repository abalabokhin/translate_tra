// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SEVDRU01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SEVDRU01~

IF ~!Dead("sevbar01")
NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #47485 /* ~Hello, hello! Welcome to... ah... what time is it? It's <DAYNIGHTALL>? Then welcome to the <DAYNIGHTALL> showing of the talents of Alatelo De Bonito!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47487 /* ~A rousing wave of indifference from the crowd yet again. Ah well, if I let such things bother me, I would have given up the stage years ago...~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #47489 /* ~...as per the wishes of most of my audience, unfortunately. At least the occasional dwarf applauds. Well, doesn't swear and leave, anyway.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #47492 /* ~(Hmm... let's see...) A tale of familial woe to tantalize your tears and tempt your time and interest... *ahem*~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #47493 /* ~"Raised of spells and casting well, but always wanting better,
To sing of knights and days of yore, to leave the robes that... that fetter!
A wizard prone to song and prose, though oft accused of failing,
I shall sing despite the odds..."~ */
  IF ~~ THEN EXTERN ~SEVBAR01~ 18
END

IF ~~ THEN BEGIN 5 // from:
  SAY #47497 /* ~Well finished, Missus Patricia. You've a fine ear for rhyme, though... I would hope you'd be more supporting of your own employees...~ */
  IF ~~ THEN EXTERN ~SEVBAR01~ 19
END

IF ~~ THEN BEGIN 6 // from:
  SAY #47499 /* ~*sigh* Very well, Missus Patricia. Thank you for your indulgence thus far.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("sevbar01")
NumTimesTalkedToGT(0)~ THEN BEGIN 7 // from:
  SAY #47502 /* ~I would regale you with songs of daring, my <LADYLORD>, but I fear the room is a touch hostile towards mages that encroach into bardic territory.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("sevbar01")~ THEN BEGIN 8 // from:
  SAY #47503 /* ~*sigh* With Missus Patricia gone, I imagine reaction to my rhythmic efforts will become ever more violent. Pity the poor mage that would sing with bards.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
