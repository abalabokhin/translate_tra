// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : FAMIL2.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FAMIL2~

IF ~  !IsGabber(FamiliarSummoner)
~ THEN BEGIN 0 // from:
  SAY #35217 /* ~The creature stares with open derision, sticking out its forked tongue rudely. It scoots off to <FAMILIAR_SUMMONER>. Obviously, it doesn't want to talk to you...~ */
  IF ~~ THEN DO ~MoveToObject(FamiliarSummoner)
~ EXIT
END

IF ~  IsGabber(FamiliarSummoner)
~ THEN BEGIN 1 // from:
  SAY #35218 /* ~The impish creature regards you suspiciously, wary of a kick or slap headed its way, before sidling a step or two closer. "Yeah, boss? You want something?"~ */
  IF ~  Alignment(FamiliarSummoner,MASK_LAWFUL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35244 /* ~Come here. You're going in my pack for now.~ */ GOTO 2
  IF ~  Range(LastTalkedToBy,3)
~ THEN REPLY #35245 /* ~Don't be so frightened of me, idiot. *pet the familiar*~ */ GOTO 3
  IF ~  Range(LastTalkedToBy,3)
~ THEN REPLY #35246 /* ~*slap it in the head*~ */ GOTO 21
  IF ~  Alignment(FamiliarSummoner,MASK_LCNEUTRAL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35247 /* ~Come here. You're going in my pack for now.~ */ GOTO 25
  IF ~  Alignment(FamiliarSummoner,MASK_CHAOTIC)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35248 /* ~Come here. You're going in my pack for now.~ */ GOTO 26
  IF ~~ THEN REPLY #35249 /* ~Do you have any advice for me, my familiar?~ */ GOTO 4
  IF ~~ THEN REPLY #35250 /* ~Are you all right, familiar? All is well?~ */ GOTO 13
  IF ~~ THEN REPLY #35251 /* ~Never mind. Just keep moving.~ */ GOTO 20
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0 21.0 22.0 23.0
  SAY #35219 /* ~"Oh, sure. Stick me in your smelly pack. Ever thought of putting some mint in there? Baaah..." Reluctantly, the imp crawls into your pack.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMIMP",FamiliarSummoner,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #35220 /* ~It seems disgusted as you pat it on the head. "Oh, now I'm a cute little bunny? Give me a break, boss." The imp darts away and does a heebie-jeebie dance.~ */
  IF ~  Alignment(FamiliarSummoner,MASK_LAWFUL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35252 /* ~Come here, then. Get in my pack.~ */ GOTO 2
  IF ~  Range(LastTalkedToBy,3)
~ THEN REPLY #35253 /* ~*slap it in the head*~ */ GOTO 21
  IF ~  Alignment(FamiliarSummoner,MASK_LCNEUTRAL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35254 /* ~Come here, then. Get in my pack.~ */ GOTO 25
  IF ~  Alignment(FamiliarSummoner,MASK_CHAOTIC)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35255 /* ~Come here, then. Get in my pack.~ */ GOTO 26
  IF ~~ THEN REPLY #35256 /* ~You wouldn't happen to have any advice, would you?~ */ GOTO 4
  IF ~~ THEN REPLY #35257 /* ~Is all well down there?~ */ GOTO 13
  IF ~~ THEN REPLY #35258 /* ~All right, let's just keep going.~ */ GOTO 20
END

IF ~~ THEN BEGIN 4 // from: 1.5 3.4 21.4 22.1 23.1
  SAY #35221 /* ~It looks at you incredulously, wondering if you are serious or if this is a prelude to a slap. "You want *me* to give *you* advice, boss? That's a first."~ */
  IF ~  Global("AR2000_visited","GLOBAL",0)
Global("Chapter","GLOBAL",0)
~ THEN GOTO 5
  IF ~  Global("AR2000_visited","GLOBAL",1)
Global("Chapter","GLOBAL",0)
~ THEN GOTO 6
  IF ~  Global("AR2100_visited","GLOBAL",1)
Global("Chapter","GLOBAL",1)
~ THEN GOTO 7
  IF ~  Global("Chapter","GLOBAL",2)
~ THEN GOTO 8
  IF ~  Global("Chapter","GLOBAL",3)
~ THEN GOTO 9
  IF ~  GlobalGT("Chapter","GLOBAL",3)
~ THEN GOTO 10
  IF ~  GlobalGT("Chapter","GLOBAL",3)
OR(6)
PartyHasItem("Marketh")
PartyHasItem("Krilag")
PartyHasItem("Maiden")
PartyHasItem("Malavon")
PartyHasItem("Joril")
PartyHasItem("Perdiem")
~ THEN GOTO 11
  IF ~  GlobalGT("Chapter","GLOBAL",3)
Global("ALL_KEYS","GLOBAL",6)
~ THEN GOTO 12
  IF ~  GlobalGT("Hjollder_Quest","GLOBAL",2)
!Global("HOW_COMPLETED","GLOBAL",1)
!Global("Exp_Pause","GLOBAL",1)
~ THEN GOTO 29
  IF ~  GlobalGT("Master_Quest","GLOBAL",0)
GlobalLT("Master_Quest","GLOBAL",7)
~ THEN GOTO 30
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #35222 /* ~The demon curses under its breath briefly. "Boss, that caravan may be our best bet to score some easy gold."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #35223 /* ~It looks around a few moments before turning back to you. "Yeah, I got advice. Get your tail outta here, or hadn't you figured that out? Sheesh, ye're dumb."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #35224 /* ~It rolls its eyes in an exaggerated fashion. "What? Now I'm your tourist guide? Do whatever you want, boss. Go kill a king or something, sheesh."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.3
  SAY #35225 /* ~"Do whatever you want, boss, but there's something big going down here."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.4
  SAY #35226 /* ~"Let's see... advice. Advice... advice. Oh, yeah, I know... STOP BUGGIN' ME! Yeah, that's the ticket..."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 4.5
  SAY #35227 /* ~The demon looks about. "What? Seems like a cheery enough place. Slaughter the locals, set yourself up as absolute ruler and tyrant. Works for me."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 4.6
  SAY #35227 /* ~The demon looks about. "What? Seems like a cheery enough place. Slaughter the locals, set yourself up as absolute ruler and tyrant. Works for me."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 4.7
  SAY #35229 /* ~It gives looks about and gives a quick shiver. "Yeah, I got advice right, boss. Stick your head between your legs an' kiss your butt goodbye."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 1.6 3.5 21.5 22.2 23.2
  SAY #35230 /* ~It looks at you suspiciously, its sulfur eyes squinting. "Hmph. Since when are you so interested in me, boss? Up 'til now, it's all been you, you, you."~ */
  IF ~  HPPercentLT(Myself,100)
!HPPercentLT(Myself,50)
~ THEN GOTO 14
  IF ~  HPPercentLT(Myself,50)
~ THEN GOTO 15
  IF ~  !HPPercentLT(Myself,100)
RandomNum(4,1)
~ THEN GOTO 16
  IF ~  !HPPercentLT(Myself,100)
RandomNum(4,2)
~ THEN GOTO 17
  IF ~  !HPPercentLT(Myself,100)
RandomNum(4,3)
~ THEN GOTO 18
  IF ~  !HPPercentLT(Myself,100)
RandomNum(4,4)
~ THEN GOTO 19
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #35231 /* ~"But if you're really concerned, you could get me some healing. I got scratches, you know... you wouldn't want me to die, would you? I'm too useful!"~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #35232 /* ~"But since you're asking, I could use healing. Ichor's running bad... you wouldn't want to send me back to the planes, would you? *That* would be a shame..."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.2
  SAY #35233 /* ~"But, hmmm, let me see. I'm kinda hungry. How about a puppy sandwich? A steak? A chicken sacrifice? C'mon, throw me a bone here, sheesh!"~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.3
  SAY #35234 /* ~"But since you asked, I think you should get more gold. I wanna sleep in a BIG bag of gold. I could swim in it... yeah, that's it, swim in the gold... yeah..."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 13.4
  SAY #35235 /* ~"But I would like to say that you run around too much. Here, there, back again... sheesh! Don't you ever stop awhile, set up shop? Gimme a break, boss!"~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 13.5
  SAY #35236 /* ~"But since you asked, I wanna register a complaint. Where's all *my* magical stuff? I want a big sword... and a bag of holding... and some wands, yeah, wands..."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 1.7 3.6 21.6 22.3 23.3
  SAY #35237 /* ~It looks ahead and sighs, scratching its rear luridly. "Oh, sure. Only, what, another fifty years of wanderin' around? Don't you ever settle down? Sheesh..."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from: 1.2 3.1
  SAY #35238 /* ~The imp reels from the blow. "HeeEEYY! Cripes! What wuz that for?! I did everything you told me to, boss! Sheesh! Some people..."~ */
  IF ~  Alignment(FamiliarSummoner,MASK_LAWFUL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35259 /* ~Come here, then. Get in my pack.~ */ GOTO 2
  IF ~  RandomNum(3,1)
~ THEN REPLY #35260 /* ~*slap it again*~ */ GOTO 22
  IF ~  RandomNum(3,2)
~ THEN REPLY #35261 /* ~*slap it again*~ */ GOTO 23
  IF ~  RandomNum(3,3)
~ THEN REPLY #35262 /* ~*slap it again*~ */ GOTO 24
  IF ~~ THEN REPLY #35263 /* ~You wouldn't happen to have any advice, would you?~ */ GOTO 4
  IF ~~ THEN REPLY #35264 /* ~Is all well down there?~ */ GOTO 13
  IF ~~ THEN REPLY #35265 /* ~All right, let's just keep going.~ */ GOTO 20
  IF ~  Alignment(FamiliarSummoner,MASK_LCNEUTRAL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35266 /* ~Come here, then. Get in my pack.~ */ GOTO 25
  IF ~  Alignment(FamiliarSummoner,MASK_CHAOTIC)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35267 /* ~Come here, then. Get in my pack.~ */ GOTO 26
END

IF ~~ THEN BEGIN 22 // from: 21.1
  SAY #35239 /* ~Another slap sends it to the floor, frantically covering its head. "Gaaah! Okay! You're the boss-<MANWOMAN>! YOU boss, ME just little follower! I get it!"~ */
  IF ~  Alignment(FamiliarSummoner,MASK_LAWFUL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35268 /* ~Come here, then. Get in my pack.~ */ GOTO 2
  IF ~~ THEN REPLY #35269 /* ~You wouldn't happen to have any advice, would you?~ */ GOTO 4
  IF ~~ THEN REPLY #35270 /* ~So... is all well down there?~ */ GOTO 13
  IF ~~ THEN REPLY #35271 /* ~All right, let's just keep going.~ */ GOTO 20
  IF ~  Alignment(FamiliarSummoner,MASK_LCNEUTRAL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35272 /* ~Come here, then. Get in my pack.~ */ GOTO 25
  IF ~  Alignment(FamiliarSummoner,MASK_CHAOTIC)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35273 /* ~Come here, then. Get in my pack.~ */ GOTO 26
END

IF ~~ THEN BEGIN 23 // from: 21.2
  SAY #35240 /* ~"Ow! Dammit, stop it! I'll do whatever you say, just stop slappin'!" It takes steps away, muttering something about "abusive codependent relationships" or similar.~ */
  IF ~  Alignment(FamiliarSummoner,MASK_LAWFUL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35274 /* ~Come here, then. Get in my pack.~ */ GOTO 2
  IF ~~ THEN REPLY #35275 /* ~You wouldn't happen to have any advice, would you?~ */ GOTO 4
  IF ~~ THEN REPLY #35276 /* ~So... is all well down there?~ */ GOTO 13
  IF ~~ THEN REPLY #35277 /* ~All right, let's just keep going.~ */ GOTO 20
  IF ~  Alignment(FamiliarSummoner,MASK_LCNEUTRAL)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35278 /* ~Come here, then. Get in my pack.~ */ GOTO 25
  IF ~  Alignment(FamiliarSummoner,MASK_CHAOTIC)
!InventoryFull(FamiliarSummoner)
~ THEN REPLY #35279 /* ~Come here, then. Get in my pack.~ */ GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 21.3
  SAY #35241 /* ~The imp darts away at the last second. "Nyah! Thhhppppfffttt! You couldn't hit the broad side of a barn! You suck!" It dashes away before a reprisal can come.~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,30)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 1.3 3.2 21.7 22.4 23.4
  SAY #35242 /* ~It rolls its eyes. "Oh, sure. Stick me in your smelly pack. Ever thought of sticking some mint in there? Baaah..." It reluctantly crawls in.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMDUST",FamiliarSummoner,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 1.4 3.3 21.8 22.5 23.5
  SAY #35243 /* ~It rolls its eyes. "Oh, sure. Stick me in your smelly pack. Ever thought of sticking some mint in there? Baaah..." It reluctantly crawls in.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
GiveItemCreate("FAMQUAS",FamiliarSummoner,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #40192 /* ~"Well, heck, I guess you just do what you're told, eh? Now, if you'd listened to me right off the bat, boss, you never would've gotten into this mess..."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #35228 /* ~"But you want my advice? I'd say you're screwed, boss. But that's just my opinion. You can go ahead and do whatever you want."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 4.8
  SAY #40192 /* ~"Well, heck, I guess you just do what you're told, eh? Now, if you'd listened to me right off the bat, boss, you never would've gotten into this mess..."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from: 4.9
  SAY #35228 /* ~"But you want my advice? I'd say you're screwed, boss. But that's just my opinion. You can go ahead and do whatever you want."~ */
  IF ~~ THEN EXIT
END
