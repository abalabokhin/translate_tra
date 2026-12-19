// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NEERA25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NEERA25A~

IF ~  Global("OHN_NeeraSummoned","GLOBAL",1)
Global("NeeraRomanceActive","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #89603 /* ~So, the elf queen's suggestion to go talk to her ancestors' stone heads landed you here, eh? I knew she had it in for you. But hey, thanks for dragging me into the Abyss with you. And we aren't even married.~ [OH89603] */
  IF ~~ THEN DO ~SetGlobal("OHN_NeeraSummoned","GLOBAL",2)
~ GOTO 2
END

IF ~  Global("OHN_NeeraSummoned","GLOBAL",1)
!Global("NeeraRomanceActive","GLOBAL",2)
~ THEN BEGIN 1 // from:
  SAY #89604 /* ~Whoa! That wasn't a wild surge... Oh, it's you! It's been a while... Last I heard, you were still with the elves. Hm! Thought you'd escape the whole Bhaalspawn thing by planes-hopping, huh? No? Uh-oh.~ [OH89604] */
  IF ~~ THEN DO ~SetGlobal("OHN_NeeraSummoned","GLOBAL",2)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #89605 /* ~If I'm here, I suppose this means the time for rest and relaxation is over?~ [OH89605] */
  IF ~~ THEN REPLY #89606 /* ~Indeed. I am glad to see you again, Neera. Our greatest quest awaits.~ */ GOTO 5
  IF ~~ THEN REPLY #89607 /* ~Perhaps. Who knows what the grim future holds? But yeah, I'm afraid rest and relaxation aren't looking likely.~ */ GOTO 6
  IF ~~ THEN REPLY #89608 /* ~You are right. These are bloody days, and I swear by my divine essence they will grow even bloodier as the end nears.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #89609 /* ~Practicing your acceptance speech already, Bhaal Junior?~ [OH89609] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 5.0 6.0
  SAY #89610 /* ~Okay, okay. I see you're very serious about this whole child-of-a-god thing. I'll put on my serious face. It's pretty convincing.~ [OH89610] */
  IF ~~ THEN REPLY #89611 /* ~Thank you. I'm glad you're by my side again, Neera.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #89612 /* ~Wait here, Neera. I'll come back for you soon.~ */ DO ~MoveToPointNoInterrupt([2172.1168])
Face(SW)
~ EXIT
  IF ~~ THEN REPLY #89613 /* ~It better be. Come along now.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #89614 /* ~YOUR greatest quest, maybe. I still want to bring about world peace and become Neeralax, rainbow-haired goddess of wild magic.~ [OH89614] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 2.1
  SAY #89615 /* ~Ooh, ooh, I do! Fights, monsters, treasure, and walking. Seems reasonable, right?~ */
  IF ~~ THEN GOTO 4
END

IF ~  Global("OHN_NeeraSummoned","GLOBAL",2)
~ THEN BEGIN 7 // from:
  SAY #89619 /* ~Oh good, you're back! Do you want me to join you after all? Hint: The answer is "yes!"~ [OH89619] */
  IF ~~ THEN REPLY #89620 /* ~Thanks for the hint. Yes!~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #89621 /* ~Sorry, Neera. Wait here for now.~ */ EXIT
END
