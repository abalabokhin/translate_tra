// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRMER01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRMER01~

IF ~!Dead("cefald01")
Global("geniesgone","GLOBAL",0)
CheckStatGT(LastTalkedToBy,12,CHR)~ THEN BEGIN 0 // from:
  SAY #43340 /* ~Hmph. I dinna recognize ye... ye be a stranger here, I think, aye? Then ye're either daft t' come to a town reviled by nature or ye're an accomplice, one o' the two!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #43341 /* ~Either way, I've nae the goods to sell ye. I be a peddler without wares, thanks to the damnable djinn that have set themselves up outside the city gates.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #43342 /* ~If it be a sale ye're lookin' for, go an' speak t' them. Otherwise, begone from me sight.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
Global("geniesgone","GLOBAL",0)
CheckStatLT(LastTalkedToBy,13,CHR)~ THEN BEGIN 3 // from:
  SAY #43343 /* ~Wait... I dinna know ye. Where did ye be comin' from? Ye're in league with th' bleedin' druids, aren't ye?! A spy! Get away, ye blasted spy, 'fore I call the militia t' have ye arrested! Away!~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
Global("geniesgone","GLOBAL",1)
CheckStatGT(LastTalkedToBy,12,CHR)~ THEN BEGIN 4 // from:
  SAY #43344 /* ~Hmph. The guildmistress does be tellin' me that ye're th' folk responsible fer closin' down them blasted djinn. I still think ye're in league with th' druids, but I can make an exception this once.~ */
  IF ~~ THEN DO ~StartStore("trmer01",LastTalkedToBy())~ EXIT
END

IF ~!Dead("cefald01")
Global("geniesgone","GLOBAL",1)
CheckStatLT(LastTalkedToBy,13,CHR)~ THEN BEGIN 5 // from:
  SAY #43345 /* ~Bah! I care not that ye killed them bloody djinn! Ye're in league with th' druids, I say! Ye're what's sicced 'em beasties on us, I say! Away from my cart, you scoundrel!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 6 // from:
  SAY #43346 /* ~Hmm. Ye've done a fine thing, right as rain, helpin' us with them druids. T' think we might've killed 'em all, when it were only the one. Tch.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #43347 /* ~I'd be glad to open me peddlin' cart for ye and sell you what I can, but there be nothin' on the shelf an' then some. All the caravans comin' in are goin' to them blasted djinn outside the gate.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #43348 /* ~Either you pay their prices or ye has nothin', that's the way it be. Mayhap ye'll speak to Guildmistress Busya if ye wants to do somethin' about that.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 9 // from:
  SAY #43349 /* ~Ah! If it aren't the heroes o' the town, come to take advantage of me peddlin', no doubt. I be more'n pleased to sell ye what I can, now that me cart be full once again. A tip o' me hat to ye, <SIRMAAM>.~ */
  IF ~~ THEN DO ~StartStore("trmer01",LastTalkedToBy())~ EXIT
END
