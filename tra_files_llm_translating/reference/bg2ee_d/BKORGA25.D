// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BKORGA25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BKORGA25~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
!Alignment("Anomen",LAWFUL_GOOD)
Global("ExpBkorgan1","LOCALS",0)~ THEN BEGIN 0 // from:
  SAY #68039 /* ~Ach—you there. Pretty boy. Aye, I mean ye, Anomen. Ye look a mite down today.~ [KORG2502] */
  IF ~~ THEN DO ~SetGlobal("ExpBkorgan1","LOCALS",1)~ EXTERN ~BANOME25~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #68041 /* ~Truly? I find that a mite surprisin'. With yer sister rotting in her grave and yer life's ambition to join the Order of the bleedin' Heart forever lost, I figured ye might just be somewhat surly.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #68043 /* ~Ach—that's what I'm here fer! To open old wounds and pour in a big bag o' salt!~ */
  IF ~~ THEN EXTERN ~BANOME25~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68045 /* ~ 'Twas merely a jest, my surly cleric. Since ye cannae take a joke, I'll leave ye be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #68061 /* ~Ach, the little bugger's probably just cold. I'll fire up a pot o' boilin' water to warm his wee bones, and ye just toss him right in. An' then it's hamster stew for everyone! ~ [KORG2515] */
  IF ~~ THEN EXTERN ~BMINSC25~ 5
END

IF WEIGHT #1 ~InParty("Valygar")
See("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
Global("ExpBkorgan2","LOCALS",0)~ THEN BEGIN 5 // from:
  SAY #68127 /* ~Ach, I be wonderin' if I might talk to ye, Valygar. Just to pass the time, ye know.~ [KORG2503] */
  IF ~~ THEN DO ~SetGlobal("ExpBkorgan2","LOCALS",1)~ EXTERN ~BVALYG25~ 0
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68132 /* ~Ye might be surprised, ranger. I understand ye killed yer family—we have that much in common. Aye, that we do.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 1
END

IF ~~ THEN BEGIN 7 // from:
  SAY #68135 /* ~ 'Twas inevitable. When me father died, there was barely enough inheritance to go around fer me and my three brothers. I had to protect my future, ye understand.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 2
END

IF ~~ THEN BEGIN 8 // from:
  SAY #68139 /* ~Dead is dead, and killing is killing, my lanky friend. Ye can sugarcoat it all ye want, but when we go to our family reunions, we both stand alone, aye?~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 3
END

IF ~~ THEN BEGIN 9 // from:
  SAY #68146 /* ~Hmph—fine, ye prissy. I'll leave ye alone. But when the fighting starts, ye'll be glad Korgan and his "sickness" are by yer side splittin' the skulls of yer enemies!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #68476 /* ~Escaped? Har har! Like a bleedin', puny fish escapes when it is thrown back into the stinkin' sea! Har har, ye're a card, Anomen!~ */
  IF ~~ THEN EXTERN ~BANOME25~ 52
END

IF WEIGHT #2 ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)
Global("ExpBkorgan3","LOCALS",0)~ THEN BEGIN 11 // from:
  SAY #68504 /* ~ 'Tis been far too long since our last battle. Jan, ye runty windbag, tell me a story to ward off the boredom... and if ye know what's good fer ye, it'll be about dwarves!~ [KORG2504] */
  IF ~~ THEN DO ~SetGlobal("ExpBkorgan3","LOCALS",1)~ EXTERN ~BJAN25~ 31
END

IF ~~ THEN BEGIN 12 // from:
  SAY #68506 /* ~Ah, gnome, ye know how to paint a lovely picture... such a beauty she must ha' been! ~ */
  IF ~~ THEN EXTERN ~BJAN25~ 32
END

IF ~~ THEN BEGIN 13 // from:
  SAY #68508 /* ~Ye're losin me, gnome... I don't want some weepy love story. I want killin' and death! Give me blood!~ */
  IF ~~ THEN EXTERN ~BJAN25~ 33
END

IF ~~ THEN BEGIN 14 // from:
  SAY #68511 /* ~All that gold got my attention, gnome, but the happy ending isn't doin' much fer me.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 35
END

IF ~~ THEN BEGIN 15 // from:
  SAY #68512 /* ~HAR! HAR! HAR! A great tale, gnome. Ye done yerself proud!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #68558 /* ~Watch yer step, gnome. If ye make me angry, I'll bury the head of me axe so far up yer backside yer breath'll smell like magic metal!~ [KORG2513] */
  IF ~~ THEN EXTERN ~BJAN25~ 43
END

IF ~~ THEN BEGIN 17 // from:
  SAY #68561 /* ~HAR! HAR! HAR! 'Tis a good thing ye know yer audience, gnome... me axe stays in my belt.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #68574 /* ~A man after me own black heart! Carry on, gnome... ye got me blood stirrin'!~ */
  IF ~~ THEN EXTERN ~BJAN25~ 44
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68722 /* ~I just be tryin' to come to a reckoning about yer nature, ye walkin' ghost.~ [KORG2516] */
  IF ~~ THEN EXTERN ~BSAREV25~ 23
END

IF ~~ THEN BEGIN 20 // from:
  SAY #68727 /* ~Ye're handy enough during a fight, but when I kill something, I want to know it's gonna stay dead. That's where I be havin' a problem with you.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 24
END

IF ~~ THEN BEGIN 21 // from:
  SAY #68730 /* ~Aye, that be true enough, I guess. Yer strange return to the land o' the livin' matters not. As long as ye be willing to throw yer blade into the mix, ye're not hurting our group none.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 25
END

IF WEIGHT #3 ~InParty("Imoen2")
See("Imoen2")
!StateCheck("Imoen2",STATE_SLEEPING)
Global("ExpBkorgan4","LOCALS",0)~ THEN BEGIN 22 // from:
  SAY #68731 /* ~Hmph! Imoen, ye're an o'erlame excuse fer a member o' this party, and I be tired of exertin' meself to protect ye! Next time, I let ye perish, screamin' like a ninny as ye does!~ [KORG2505] */
  IF ~~ THEN DO ~SetGlobal("ExpBkorgan4","LOCALS",1)~ EXTERN ~BIMOEN25~ 71
END

IF ~~ THEN BEGIN 23 // from:
  SAY #68733 /* ~Beer gut?! Why, ye stinkin' wench, how dare ye! Keep up with my keen axe as it flies towards yer head, more like! Though it'd be like splittin' a hair, skinny as ye are!~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 72
END

IF ~~ THEN BEGIN 24 // from:
  SAY #68735 /* ~An outrage! Ye're a canker on me backside, and the world would be best rid of ye! Loathsome mongrel she-dog!~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 73
END

IF ~~ THEN BEGIN 25 // from:
  SAY #68737 /* ~I've seen harlots wi' less open sores than ye, ye pimple-faced, whining guttersnipe!~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 74
END

IF ~~ THEN BEGIN 26 // from:
  SAY #68739 /* ~Gully dwarf? Har har! Ye knows how to hit low, ye does! Har har! Ye're a fine, fine lass, ye are, Imoen. That Gorion of yers would be proud!~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 75
END

IF WEIGHT #4 ~InParty("Sarevok")
See("Sarevok")
!StateCheck("Sarevok",STATE_SLEEPING)
Global("ExpBSarevok3","GLOBAL",1)~ THEN BEGIN 27 // from:
  SAY #68742 /* ~Ach, Sarevok! Ye're a bloody killin' machine, ye are!~ [KORG2506] */
  IF ~~ THEN DO ~SetGlobal("ExpBSarevok3","GLOBAL",2)~ EXTERN ~BSAREV25~ 26
END

IF ~~ THEN BEGIN 28 // from:
  SAY #68757 /* ~Aye, well said me armor-plated friend! Welcome back to the land of the living, where the chance to reap a gruesome slaughter lurks around every corner! Har har har!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #68758 /* ~Don't be turnin' all moral and weak on me, Sarevok! If ye're gonna get prissy about killin', we canna discuss this anymore!~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 29
END

IF ~~ THEN BEGIN 30 // from:
  SAY #68781 /* ~Bah! If that's yer new attitude, <CHARNAME> would have been better off leavin' you dead!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~InParty("Aerie")
See("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
Global("ExpBKorgan6","GLOBAL",0)~ THEN BEGIN 31 // from:
  SAY #68782 /* ~Aerie, ye wingless freak! Ye better spend some time practicing yer spells afore the next battle! I won't put up with any more of yer screw-ups!~ [KORG2507] */
  IF ~~ THEN DO ~SetGlobal("ExpBKorgan6","GLOBAL",1)~ EXTERN ~BAERIE25~ 75
END

IF ~~ THEN BEGIN 32 // from:
  SAY #68784 /* ~Aye, ye're never in the mood for nothin' but weepy sentimentality! Stop playin' adventurer and go back to yer cage in the circus! At least if people pay a copper or two to see yer gangly, misshapen form, ye might be worth somethin'!~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 76
END

IF ~~ THEN BEGIN 33 // from:
  SAY #68786 /* ~Ye're nothin' but a scrawny, whiny, stump-backed, miscastin' mage wannabe!~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 77
END

IF ~~ THEN BEGIN 34 // from:
  SAY #68788 /* ~Aye, that's what I been waitin' fer. You'll be blushin' fer a week when ye calm down and realize what ye've said, lassie! My work here is done—har har har!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 96 88 92 even though they appear after this state */
~Gender(Player1, FEMALE)
See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
Global("ExpBKorgan7","GLOBAL",0)~ THEN BEGIN 35 // from:
  SAY #68818 /* ~I have been resisting my urges far too long... I can hold off no longer.~ [KORG2508] */
  IF ~~ THEN REPLY #68821 /* ~What on earth are you talking about, Korgan?~ */ DO ~SetGlobal("ExpBKorgan7","GLOBAL",1)~ GOTO 36
  IF ~~ THEN REPLY #68822 /* ~Why do I get the feeling I don't want to hear this?~ */ DO ~SetGlobal("ExpBKorgan7","GLOBAL",1)~ GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0 35.1
  SAY #68823 /* ~Ye are a fine-lookin' <PRO_RACE>! Ach, ye have no beard to speak of, but I be a man of the world and able to look past such things. <CHARNAME>, yer beauty has overwhelmed me!~ */
  IF ~~ THEN REPLY #68825 /* ~Give it a rest, Korgan.~ */ GOTO 37
  IF ~~ THEN REPLY #68828 /* ~Sorry, axe-boy, you just aren't my type.~ */ GOTO 37
  IF ~~ THEN REPLY #68829 /* ~At last, Korgan! Now our feelings are out in the open, and our love can bloom!~ */ GOTO 41
END

IF ~~ THEN BEGIN 37 // from: 36.0 36.1
  SAY #68833 /* ~Ye cannae deny me yer love, <CHARNAME>! I be burstin' with desire!~ */
  IF ~~ THEN REPLY #68835 /* ~I... I... this has caught me a little off guard, Korgan.~ */ GOTO 38
  IF ~~ THEN REPLY #68836 /* ~Oh, Korgan! How long I've waited to hear you say that!~ */ GOTO 41
  IF ~~ THEN REPLY #68839 /* ~Forget it, you disgusting little dwarf! I wouldn't be interested in you if you were the last biped on the face of Faerûn!~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0 37.2 41.1
  SAY #68841 /* ~HAR! HAR! HAR! Relax, lassie! I be yankin' yer chain... so to speak. Ye should have seen yer face when I professed my "love"! HAR! HAR! HAR!~ */
  IF ~~ THEN REPLY #68844 /* ~You got me good, Korgan. You really had me going for a minute.~ */ GOTO 40
  IF ~~ THEN REPLY #68847 /* ~So you're saying I'm not attractive? Why not? Is there something wrong with me?~ */ GOTO 39
  IF ~~ THEN REPLY #68848 /* ~Korgan, you should think twice before toying with the emotions of the daughter of Bhaal.~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.1 38.2 41.0
  SAY #68851 /* ~No... uh... no offense intended, lassie. Ye are indeed a fine-lookin' woman, and mighty powerful too. A true catch, if I say so myself.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 38.0 39.0 42.0
  SAY #68857 /* ~Ach, ye know as well as I that it could never work out between us, lassie. It's that Bhaal taint of yours, ye understand. That immortal piece of yer soul. Ye be more than this dwarf could handle, and that's the truth.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from: 36.2 37.1
  SAY #68862 /* ~Eh? You actually feel... uh... well, let's not be too hasty, lassie.~ */
  IF ~~ THEN REPLY #68863 /* ~What's the matter, Korgan? Getting cold feet?~ */ GOTO 39
  IF ~~ THEN REPLY #68864 /* ~Wait... this is just a joke to you, isn't it? ~ */ GOTO 38
  IF ~~ THEN REPLY #68866 /* ~Relax, Korgan. I knew you were joking the whole time.~ */ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.2
  SAY #68868 /* ~Aye, 'twas but a jest. But ye turned the tables on me, <CHARNAME>. Ye got me good.~ */
  IF ~~ THEN GOTO 40
END

IF WEIGHT #10 /* Triggers after states #: 96 88 92 even though they appear after this state */
~InParty("Edwin")
See("Edwin")
!StateCheck("Edwin",STATE_SLEEPING)
Global("ExpBKorgan8","LOCALS",0)~ THEN BEGIN 43 // from:
  SAY #68888 /* ~It's been a grand fight, eh, mage? Can you better cap a life than with blood betwixt the toes and the flames o' Hell itself? Ha ha!~ [KORG2509] */
  IF ~~ THEN DO ~SetGlobal("ExpBKorgan8","LOCALS",1)~ EXTERN ~BEDWIN25~ 23
END

IF ~~ THEN BEGIN 44 // from:
  SAY #68889 /* ~The only time I stand downwind of a dark elf is when I'm looking to add to my collection of drow ears! But dannae worry, ye dark witch, yer time will come.~ [KORG2517] */
  IF ~~ THEN EXTERN ~BVICON25~ 8
END

IF ~~ THEN BEGIN 45 // from:
  SAY #68891 /* ~What? No stomach for the cleavings of me axe?~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 24
END

IF ~~ THEN BEGIN 46 // from:
  SAY #68892 /* ~Ye think yer healin' powers make ye indispensable, drow? I wonder, can ye raise yerself from the dead if I slit yer dusky throat?~ */
  IF ~~ THEN EXTERN ~BVICON25~ 11
END

IF ~~ THEN BEGIN 47 // from:
  SAY #68894 /* ~Bah! Mages! Ye'll blast away from your mother's window but catch yer scatter-willys at the thought of blood. It's called follow-through! Feh!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 48 // from:
  SAY #68898 /* ~This isn't over, wench!~ */
  IF ~~ THEN EXTERN ~BVICON25~ 13
END

IF WEIGHT #11 /* Triggers after states #: 96 88 92 even though they appear after this state */
~Global("ExpBKorgan9","LOCALS",0)~ THEN BEGIN 49 // from:
  SAY #68907 /* ~I be needin' to speak to ye about a matter of grave importance.~ [KORG2510] */
  IF ~~ THEN REPLY #68909 /* ~Okay, Korgan. What's on your mind?~ */ DO ~SetGlobal("ExpBKorgan9","LOCALS",1)~ GOTO 51
  IF ~~ THEN REPLY #68919 /* ~Now's not a really good time, Korgan.~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.1
  SAY #68921 /* ~Aye, as ye wish, <CHARNAME>. I'll leave ye alone.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from: 49.0
  SAY #68922 /* ~Yer blood is bringin' ye to a great destiny, <CHARNAME>. Have ye given much thought of how to use yer power once ye get it?~ */
  IF ~~ THEN REPLY #68923 /* ~No one seems to know for sure what my destiny is.~ */ GOTO 52
  IF ~~ THEN REPLY #68924 /* ~I've given it some thought, Korgan. Why do you ask?~ */ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0 51.1
  SAY #68927 /* ~I've been with ye a long time, <CHARNAME>... and I'll be around at the end to reap the rewards when you achieve yer destiny. Ye do plan on rewardin' those who stood by ye, right?~ */
  IF ~~ THEN REPLY #68928 /* ~My companions shall share in my good fortune... if that is what is in store for me.~ */ GOTO 53
  IF ~~ THEN REPLY #68929 /* ~As long as you remain useful, I'll let you nibble at the crumbs from my divine table.~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0 52.1
  SAY #68931 /* ~Aye, and so it should be. But more specifically, have ye given thought to what you will demand of yer followers? Living sacrifices are always good... blood and sufferin' and screamin' all around!~ */
  IF ~~ THEN REPLY #68933 /* ~That's horrible! I would never allow such horrors in my name!~ */ GOTO 54
  IF ~~ THEN REPLY #68934 /* ~Sacrifices... hmmm... my power would demand nothing less.~ */ GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0 53.1
  SAY #68935 /* ~And slaves... have ye given much thought to slaves, <CHARNAME>? They'll do yer biddin both in the bedroom and out. ~ */
  IF ~~ THEN REPLY #68937 /* ~Human bondage is an affront to justice! I will never condone slavery!~ */ GOTO 55
  IF ~~ THEN REPLY #68939 /* ~Slaves... I like your thinking, Korgan.~ */ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0 54.1
  SAY #68940 /* ~What about the wealth, <CHARNAME>? Can ye even imagine the wealth? Religion be a true cash cow. Tithes, donations, offerings... the gold will come in far faster than ye can count!~ */
  IF ~~ THEN REPLY #68943 /* ~Korgan, your greed and selfishness appalls me!~ */ GOTO 56
  IF ~~ THEN REPLY #68944 /* ~Sacrifices, wealth, slaves... I will surround myself with the trappings of power!~ */ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0 55.1
  SAY #68945 /* ~Ach... just so long as ye don't forget yer friends when ye get to the top, <CHARNAME>. Just so long as ye remember yer good buddy Korgan.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 /* Triggers after states #: 96 88 92 even though they appear after this state */
~InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
Global("KorganMazzy25","GLOBAL",0)~ THEN BEGIN 57 // from:
  SAY #69059 /* ~Ahh, Mazzy. We've traveled together, you an' I, fer such a length o' time. Ye know it's just a matter of time before we end up together, aye?~ [KORG2511] */
  IF ~~ THEN DO ~SetGlobal("KorganMazzy25","GLOBAL",1)~ EXTERN ~BMAZZY25~ 38
END

IF ~~ THEN BEGIN 58 // from:
  SAY #69063 /* ~Ye may deny it, lass, but I see the fire burnin' in yer eyes. Ahhh, it shall be a glorious thing indeed when ye gives into yer heart.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 39
END

IF ~~ THEN BEGIN 59 // from:
  SAY #69065 /* ~Eh? An' this be a bad thing? Who is this Patrick o' yers?~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 40
END

IF ~~ THEN BEGIN 60 // from:
  SAY #69068 /* ~Ach! I cannae be expected t' compete against a ghost, lass!~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 41
END

IF ~~ THEN BEGIN 61 // from:
  SAY #69071 /* ~He were a lucky man then, Mazzy, to have such a loyal lass as ye.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 42
END

IF ~~ THEN BEGIN 62 // from:
  SAY #69077 /* ~Aha! I knew ye'd give in to yer heart sooner or later! So, what's it to be, lass? A kiss an' a tickle now or later?~ [KORG2514] */
  IF ~~ THEN EXTERN ~BMAZZY25~ 44
END

IF ~~ THEN BEGIN 63 // from:
  SAY #69080 /* ~I bother because ye're a sweet thing, lass. Ye're a halfling of a like I've ne'er seen before, an' I kin afford to be persistent.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 45
END

IF ~~ THEN BEGIN 64 // from:
  SAY #69084 /* ~ 'Twas ye who brought th' subject up, Mazzy. There be truth in that, I think.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 46
END

IF ~~ THEN BEGIN 65 // from:
  SAY #69087 /* ~So... I suppose a tickle be out of th' question then, aye?~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 47
END

IF WEIGHT #13 /* Triggers after states #: 96 88 92 even though they appear after this state */
~InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
Global("KorganMazzy25","GLOBAL",2)~ THEN BEGIN 66 // from:
  SAY #69097 /* ~I've a small question for ye, lass, if ye'll be so kind not t' run off on me this time.~ [KORG2512] */
  IF ~~ THEN DO ~SetGlobal("KorganMazzy25","GLOBAL",3)~ EXTERN ~BMAZZY25~ 48
END

IF ~~ THEN BEGIN 67 // from:
  SAY #69099 /* ~Nay, nay, lass. It be just a small question.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 49
END

IF ~~ THEN BEGIN 68 // from:
  SAY #69101 /* ~I need to know, Mazzy. If it were not for this Patrick fellow ye mentioned... if ye did nae know th' man at all... would I even have a chance with ye?~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 50
END

IF ~~ THEN BEGIN 69 // from:
  SAY #69103 /* ~I be completely serious! I just have t' know! Just answer th' bloody question!~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 51
END

IF ~~ THEN BEGIN 70 // from:
  SAY #69106 /* ~Aye? Aye?~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 52
END

IF ~~ THEN BEGIN 71 // from:
  SAY #69108 /* ~Aye? Yes?~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 53
END

IF ~~ THEN BEGIN 72 // from:
  SAY #69110 /* ~YES! A-HA! She love me, she does! The bloody dwarf hasn't lost it! The girl be MINE!~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 54
END

IF ~~ THEN BEGIN 73 // from:
  SAY #69867 /* ~Huh—I thought ye flyin' elves hatched yer young from eggs! Ach—'tis too bad... I fancied an omelet this morning!~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 158
  IF ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)~ THEN EXTERN ~BJAN25~ 96
END

IF ~~ THEN BEGIN 74 // from:
  SAY #70157 /* ~Har, now! That's the way ye do it! Just don't let 'er swallow yer whole head there, <CHARNAME>! Har har!~ */
  IF ~~ THEN EXTERN ~BVICON25~ 154
END

IF ~~ THEN BEGIN 75 // from:
  SAY #101956 /* ~Seems t' me ye rely as much on yer fists as yer "intellect."~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 29
END

IF ~~ THEN BEGIN 76 // from:
  SAY #101958 /* ~Are ye suggestin' me axe is ineffective?~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 30
END

IF ~~ THEN BEGIN 77 // from:
  SAY #101960 /* ~Brutal's all I need it t' be. I says if it ain't broke, donnae be fixin' it.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 31
END

IF ~~ THEN BEGIN 78 // from:
  SAY #99755 /* ~Hah!~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 157
END

IF ~~ THEN BEGIN 79 // from:
  SAY #99757 /* ~He could've thrown 'im off the volcano.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 158
END

IF ~~ THEN BEGIN 80 // from:
  SAY #99759 /* ~None that I can see, but you asked what else he could do.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 5
END

IF ~~ THEN BEGIN 81 // from:
  SAY #99761 /* ~Got that right.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 159
END

IF ~~ THEN BEGIN 82 // from:
  SAY #99763 /* ~Meself, I'd settle for some guilty blood.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 6
END

IF ~~ THEN BEGIN 83 // from:
  SAY #99765 /* ~Yeah, but that's fer business. Where's the joy, I ask ye?~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 160
END

IF ~~ THEN BEGIN 84 // from:
  SAY #99767 /* ~Y'know what I love?~ */
  IF ~~ THEN EXTERN ~BDORN25~ 7
END

IF ~~ THEN BEGIN 85 // from:
  SAY #99769 /* ~Well, that too, but I was actually thinkin' of somethin' more in the tankard of ale area. Preferably served by a nice, jiggly bar wench.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 161
END

IF ~~ THEN BEGIN 86 // from:
  SAY #99773 /* ~I lack the ale and the bar wench.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 9
END

IF ~~ THEN BEGIN 87 // from:
  SAY #99776 /* ~Hah! I cannae wait!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 92 even though they appear after this state */
~  IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Dorn")
!AreaType(DUNGEON)
Global("OHD_korgan25","GLOBAL",0)
~ THEN BEGIN 88 // from:
  SAY #102065 /* ~But how can ye? With a woman, I can understand, but—it doesnae work!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_korgan25","GLOBAL",1)
~ EXTERN ~BDORN25~ 43
END

IF ~~ THEN BEGIN 89 // from:
  SAY #102067 /* ~But what do ye do with all the *hair*?~ */
  IF ~~ THEN EXTERN ~BDORN25~ 44
END

IF ~~ THEN BEGIN 90 // from:
  SAY #102069 /* ~ 'Tis true, a fine dwarven woman comes with a fine dwarven beard, but—~ */
  IF ~~ THEN EXTERN ~BDORN25~ 45
END

IF ~~ THEN BEGIN 91 // from:
  SAY #102071 /* ~Give me a buxom lass any day. I'll leave the men for ye.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
Global("OHH_korgan25","GLOBAL",0)
~ THEN BEGIN 92 // from:
  SAY #102205 /* ~I don't like ye, vampire.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_korgan25","GLOBAL",1)
~ EXTERN ~BHEXXA25~ 35
END

IF ~~ THEN BEGIN 93 // from:
  SAY #102207 /* ~However chummy ye be gettin' with th' others, there'll always be one here watchin' ye.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 36
END

IF ~~ THEN BEGIN 94 // from:
  SAY #102209 /* ~Ye fain even look at me funny an' I'll take t' sleepin' with a stake under me bedroll.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 37
END

IF ~~ THEN BEGIN 95 // from:
  SAY #88618 /* ~And well it be, ye nattering harpies! Another day of that rot and I'd have cut out yer tongues.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXA25~ 52
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~BJAN25~ 98
  IF ~  IfValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~BMAZZY25~ 77
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDORN25~ 70
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~BVALYG25~ 66
  IF ~  IfValidForPartyDialogue("SAREVOK")
~ THEN EXTERN ~BSAREV25~ 170
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~BHAERD25~ 72
  IF ~  IfValidForPartyDialogue("CERND")
~ THEN EXTERN ~BCERND25~ 60
  IF ~  IfValidForPartyDialogue("KELDORN")
~ THEN EXTERN ~BKELDO25~ 60
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~BANOME25~ 152
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~BAERIE25~ 174
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~BNALIA25~ 64
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~BMINSC25~ 63
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BVICON25~ 167
END

IF WEIGHT #8 ~  IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Neera")
CombatCounter(0)
See("Neera")
!AreaType(DUNGEON)
Global("OHN_korgan25","GLOBAL",0)
~ THEN BEGIN 96 // from:
  SAY #101860 /* ~What're ye mooning about, mage?~ */
  IF ~~ THEN DO ~SetGlobal("OHN_korgan25","GLOBAL",1)
~ EXTERN ~BNEERA25~ 79
END

IF ~~ THEN BEGIN 97 // from:
  SAY #101862 /* ~A dwarf knows moonin' when he sees it, and that, my girl, is some world-class mooning ye're doin'.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 80
END

IF ~~ THEN BEGIN 98 // from:
  SAY #101864 /* ~Ye wound me! There be plenty else I care about!~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 81
END

IF ~~ THEN BEGIN 99 // from:
  SAY #101866 /* ~By the gods, lass, d'ye think I dinnae have a heart?~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 82
END

IF ~~ THEN BEGIN 100 // from:
  SAY #101868 /* ~Har har! An' don't ye forget it!~ */
  IF ~~ THEN GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 100.0
  SAY #101869 /* ~Whatever ye're worryin' about, rip its heart out and drown it in booze. Works fer me.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 83
END

IF ~~ THEN BEGIN 102 // from:
  SAY #101871 /* ~Anytime, lass.~ */
  IF ~~ THEN EXIT
END
