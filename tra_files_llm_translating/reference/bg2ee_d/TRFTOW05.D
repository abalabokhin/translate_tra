// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRFTOW05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRFTOW05~

IF ~!Dead("cefald01")
InParty("Cernd")
See("Cernd")~ THEN BEGIN 0 // from:
  SAY #45161 /* ~ 'Tis the killer druid! And he has brought allies this time! Run for your lives!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,90)~ EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 1 // from:
  SAY #45162 /* ~Went and took care of that druid problem, eh? That simple, is it? How do we know you weren't behind the whole thing?! Hmph. You must think we're such simple folk, I suppose.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #45163 /* ~I hear the druids don't even have a leader yet. For all your heroics, this could just as easily happen again, couldn't it? And those genies are still outside... you haven't saved anyone, believe me.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatLT(LastTalkedToBy,13,CHR)~ THEN BEGIN 3 // from:
  SAY #45164 /* ~Back, cretin! I'll have nothing to do with your like!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,45)~ EXIT
END

IF ~!Dead("cefald01")
OR(2)
!InParty("Cernd")
!See("Cernd")
CheckStatGT(LastTalkedToBy,12,CHR)~ THEN BEGIN 4 // from:
  SAY #45165 /* ~Stand away from me... how do I know you're not working with those druids? You're out to kill us all, I bet. Hmph. Strangers should just stay away, I think.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 5 // from:
  SAY #45166 /* ~I... suppose you're all right. Although I still think you could have planned all of this just to look like a hero, you know.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")
Global("geniesgone","GLOBAL",1)~ THEN BEGIN 6 // from:
  SAY #45167 /* ~At least those genies are gone. Now maybe my husband's money doesn't have to go to waste on every little thing. And you think you've got it hard, I suppose? Hmph.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,1)
Dead("cefald01")~ THEN BEGIN 7 // from:
  SAY #45168 /* ~Hmph. So the druids are quiet now. I think they should still be killed for everything they did anyway. Do you know how many people died here?!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
Dead("cefald01")~ THEN BEGIN 8 // from:
  SAY #45169 /* ~Oh, go away. We're a town without a goddess, with Waukeen dead. Trademeet will fall apart sooner or later, mark my words.~ */
  IF ~~ THEN EXIT
END
