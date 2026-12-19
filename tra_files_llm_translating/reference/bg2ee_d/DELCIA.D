// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DELCIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DELCIA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 33 32 31 30 17 even though they appear after this state */
~NumTimesTalkedTo(0)
OR(4)
!InPartyAllowDead("Nalia")
Dead("Nalia")
StateCheck("Nalia",STATE_SLEEPING)
!See("Nalia")
~ THEN BEGIN 0 // from:
  SAY #24492 /* ~Oh! 'Tis like a nightmare. Yet more hooligans tracking their filth through the halls! I told your commander you'll get no more from me than condemnation. Marching into a home like this...~ [DELCIA02] */
  IF ~CheckStatGT(LastTalkedToBy,16,CHR)
~ THEN REPLY #24506 /* ~You are the lady of the house? I have come on behalf of your daughter.~ */ GOTO 34
  IF ~CheckStatLT(LastTalkedToBy,17,CHR)
~ THEN REPLY #24507 /* ~You are the lady of the house? I have come on behalf of your daughter.~ */ GOTO 36
  IF ~~ THEN REPLY #24508 /* ~Shut your mouth. I'm here to rescue you, and I don't need backtalk. Nalia sent me.~ */ GOTO 37
  IF ~~ THEN REPLY #24509 /* ~Please keep quiet, m'lady. There are those about that would do us harm.~ */ GOTO 38
  IF ~~ THEN REPLY #24511 /* ~You are at my mercy... this is a fine home... I will enjoy taking its treasures.~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 34.0
  SAY #24502 /* ~I daresay I have tried to wean Nalia off such charities, but I have failed. Why else would such as you be here? You sound like a noble, but you are obviously more adept at arms than societal graces.~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Valygar")~ THEN GOTO 35
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 235
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 290
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYGARJ~ 96
END

IF ~~ THEN BEGIN 2 // from: 35.0
  SAY #24503 /* ~Please do be quick about it; I am catching an alarming sniffle and could do with a warm fire. If I catch my death, I'll have the hide of the peasant in charge of the heat.~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Edwin")
!Dead("Nalia")~ THEN REPLY #24545 /* ~Of course, milady. Nalia awaits you outside. Simply leave the way I came.~ */ GOTO 10
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Edwin")~ THEN REPLY #24546 /* ~If it were not for the efforts of your servants, you would be dead even now.~ */ GOTO 39
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Edwin")~ THEN REPLY #24547 /* ~Quite so! The little rotters should know their place well. Dock their wages if they live.~ */ GOTO 12
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Edwin")~ THEN REPLY #24549 /* ~I'm having second thoughts about effecting your release. I find your attitude... distasteful.~ */ GOTO 13
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 234
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 504
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Jan")~ THEN EXTERN ~JANJ~ 173
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWINJ~ 139
END

IF ~~ THEN BEGIN 3 // from: 36.0
  SAY #24504 /* ~I should not like to see her die of some virulent contagion after coddling peasantry like yourselves. Not that she listens to me, as your presence here illustrates.~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Valygar")~ THEN GOTO 35
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 235
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 290
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYGARJ~ 96
END

IF ~~ THEN BEGIN 4 // from: 37.0
  SAY #24526 /* ~I suppose such actions are the only means of raising your status, but I still want your tromping about in these halls kept to a minimum. Delousing will interfere with my social schedule. ~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Valygar")~ THEN GOTO 5
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 235
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 290
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYGARJ~ 96
END

IF ~~ THEN BEGIN 5 // from: 4.0 8.0
  SAY #24527 /* ~Consorting with people like you will kill Nalia, like it did her mother. Some plague rewarded her charity with fever, and still I cannot put a stop to it.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 6 // from: 38.0
  SAY #24528 /* ~Obviously, those filthy creatures have swung the doors wide to any common traveler. You do look somewhat different than the fiends that entrapped me.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #24529 /* ~Nalia sent you, didn't she? Only she would know where to get such ruffians. Consorting with servants will leave her dead like her softhearted mother, earning a virulent fever for her charitable excesses. ~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Valygar")~ THEN GOTO 35
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 235
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 290
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYGARJ~ 96
END

IF ~~ THEN BEGIN 8 // from: 0.4
  SAY #24541 /* ~I suppose I should expect nothing less. Your lack of breeding is apparent in your close-set eyes. Loot as you will, but you will not get the satisfaction of a fearful response from me. ~ */
  IF ~~ THEN REPLY #24542 /* ~Perhaps I will loot as I please, but I have a task as well. I am here on Nalia's behalf.~ */ GOTO 5
  IF ~!Alignment(LastTalkedToBy,MASK_GOOD)~ THEN REPLY #24543 /* ~I think you should be afraid. I do not keep baggage for no purpose. Prepare to die. ~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1 11.2 14.2
  SAY #24544 /* ~Do as you will. I will not lose my dignity just because you threaten my life. Indeed, I would rather die than lose respect for myself. Frankly, I don't know how you peasants stand it.~ */
  IF ~~ THEN DO ~ActionOverride("kpsold01",SetNumTimesTalkedTo(1))
ActionOverride("kpsold01",Enemy())
ReputationInc(-4)
Enemy()
RunAwayFrom([PC],150)
Kill(Myself)~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 2.0
  SAY #24551 /* ~Well, I can fault her for her acquaintances, but at least she is not here to dirty herself with... ugh... combat. Thank you for the assistance. Please, try not to touch me as I pass.~ */
  IF ~~ THEN DO ~SetGlobal("DelceaMove","GLOBAL",1)
ActionOverride("kpsold01",EscapeArea())
SetGlobal("DelciaLeave","GLOBAL",1)
EscapeAreaMove("AR1300",768,3310,8)
~ GOTO 41
END

IF ~~ THEN BEGIN 11 // from: 39.0
  SAY #24552 /* ~Be thankful you do not manage such creatures; they are impossible. What am I saying? You will NEVER need to worry about that. Just don't have the blood for it.~ */
  IF ~~ THEN REPLY #24564 /* ~I'm just going to stand here in stunned silence for a moment.~ */ GOTO 15
  IF ~~ THEN REPLY #24565 /* ~As you would have it, milady. You are free to go.~ */ GOTO 12
  IF ~~ THEN REPLY #24566 /* ~I should take revenge for the commoners. Yes, I think it is time for you to die.~ */ GOTO 9
END

IF ~~ THEN BEGIN 12 // from: 2.2 11.1 14.1
  SAY #24553 /* ~Well, nicely voiced for someone of dubious breeding. Perhaps... no, one must remember one's station. I will find Nalia. At least she stayed out of the... ugh... combat.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 13 // from: 2.3
  SAY #24554 /* ~Do you now? Perhaps you are unsure where your place is? Below mine, and while your current actions may place my life in your hands, they certainly do not elevate you above your true station. ~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 14 // from: 40.0
  SAY #24568 /* ~I am not evil, nor am I your enemy. I am simply your better, and the better of those that serve me. Now stand aside and let me pass. I've languished here quite long enough.~ */
  IF ~~ THEN REPLY #24570 /* ~I'm just going to stand here in stunned silence for a moment.~ */ GOTO 15
  IF ~~ THEN REPLY #24571 /* ~As you say, milady. You are free of this place.~ */ GOTO 12
  IF ~!Alignment(LastTalkedToBy,MASK_GOOD)~ THEN REPLY #24572 /* ~You are no less a villain than those I've come to fight. You will die here today!~ */ GOTO 9
END

IF ~~ THEN BEGIN 15 // from: 11.0 14.0
  SAY #24575 /* ~Try to contain the drooling when your jaw goes slack like that. This is the way out? I shall find Nalia; at least she did not partake in the indignity of combat.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 16 // from: 41.0
  SAY #24576 /* ~I doubt he will say a word. He's as soft as Nalia at times, but he does not lower himself to dealing with his lessers. Do rescue him, will you? It is your duty, I believe.~ */
  IF ~!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Yoshimo")~ THEN DO ~SetGlobal("DelceaMove","GLOBAL",1)
ActionOverride("kpsold01",EscapeArea())
SetGlobal("DelciaLeave","GLOBAL",1)
EscapeAreaMove("AR1300",768,3310,8)
~ UNSOLVED_JOURNAL #7262 /* ~The de'Arnise keep has been invaded

Nalia's aunt, Lady Delcia, has been rescued. She has gone to leave the keep on her own, now that I have cleared the path. The fact that she has left is... ah... something of a blessing.~ */ EXIT
  IF ~IsValidForPartyDialog("Mazzy")~ THEN DO ~SetGlobal("DelceaMove","GLOBAL",1)
ActionOverride("kpsold01",EscapeArea())
SetGlobal("DelciaLeave","GLOBAL",1)
EscapeAreaMove("AR1300",768,3310,8)~ UNSOLVED_JOURNAL #7262 /* ~The de'Arnise keep has been invaded

Nalia's aunt, Lady Delcia, has been rescued. She has gone to leave the keep on her own, now that I have cleared the path. The fact that she has left is... ah... something of a blessing.~ */ EXTERN ~MAZZYJ~ 187
  IF ~!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("DelceaMove","GLOBAL",1)
ActionOverride("kpsold01",EscapeArea())
SetGlobal("DelciaLeave","GLOBAL",1)
EscapeAreaMove("AR1300",768,3310,8)~ UNSOLVED_JOURNAL #7262 /* ~The de'Arnise keep has been invaded

Nalia's aunt, Lady Delcia, has been rescued. She has gone to leave the keep on her own, now that I have cleared the path. The fact that she has left is... ah... something of a blessing.~ */ EXTERN ~VICONIJ~ 169
  IF ~!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Korgan")~ THEN DO ~SetGlobal("DelceaMove","GLOBAL",1)
ActionOverride("kpsold01",EscapeArea())
SetGlobal("DelciaLeave","GLOBAL",1)
EscapeAreaMove("AR1300",768,3310,8)~ JOURNAL #7262 /* ~The de'Arnise keep has been invaded

Nalia's aunt, Lady Delcia, has been rescued. She has gone to leave the keep on her own, now that I have cleared the path. The fact that she has left is... ah... something of a blessing.~ */ EXTERN ~KORGANJ~ 169
  IF ~!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Yoshimo")~ THEN DO ~SetGlobal("DelceaMove","GLOBAL",1)
ActionOverride("kpsold01",EscapeArea())
SetGlobal("DelciaLeave","GLOBAL",1)
EscapeAreaMove("AR1300",768,3310,8)~ UNSOLVED_JOURNAL #7262 /* ~The de'Arnise keep has been invaded

Nalia's aunt, Lady Delcia, has been rescued. She has gone to leave the keep on her own, now that I have cleared the path. The fact that she has left is... ah... something of a blessing.~ */ EXTERN ~YOSHJ~ 96
END

IF WEIGHT #0 ~NumTimesTalkedTo(0)
InPartyAllowDead("Nalia")
See("Nalia")
!Dead("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
~ THEN BEGIN 17 // from:
  SAY #24582 /* ~Oh! 'Tis like a nightmare. Yet more hooligans tracking their filth through the halls! We shall have to vacation for a tenday while the whole building is deloused. ~ [DELCIA02] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 18 // from:
  SAY #24598 /* ~Nalia? Oh, my dear, what have you brought home with you this time? I have told you about consorting with such creatures. You will only end up like your mother.~ [DELCIA06] */
  IF ~~ THEN EXTERN ~NALIAJ~ 18
END

IF ~~ THEN BEGIN 19 // from:
  SAY #24601 /* ~It bears repeating, my dear. She would slum as you do, offering charity to those beneath her, and her reward was a pestilence that took her life.~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 20 // from:
  SAY #24604 /* ~My dear Nalia, I wouldn't turn down the chance to live another day, but living another day as... one of them... You soil yourself dealing with your lessers.~ */
  IF ~~ THEN REPLY #24605 /* ~Milady, we should save such discussion for another TIME. Let's move on. NOW. ~ */ EXTERN ~NALIAJ~ 24
  IF ~~ THEN REPLY #24606 /* ~The measure of a person is the quality of their life and how they live it, not how they are judged.~ */ EXTERN ~NALIAJ~ 21
  IF ~~ THEN REPLY #24607 /* ~Lessers? Many a servant has undoubtedly fought to help here today!~ */ EXTERN ~NALIAJ~ 20
END

IF ~~ THEN BEGIN 21 // from: 45.0
  SAY #24610 /* ~What am I saying? You will NEVER need to worry about being in a position such as I hold. Simply don't have the blood for it. ~ */
  IF ~~ THEN REPLY #24611 /* ~I'm just going to stand here in stunned silence for a moment.~ */ EXTERN ~NALIAJ~ 23
  IF ~~ THEN REPLY #24612 /* ~Nalia, I think we should let your aunt get to safety while we MOVE ON. Now. Please.~ */ EXTERN ~NALIAJ~ 24
  IF ~~ THEN REPLY #24613 /* ~Perhaps I should leave you to the trolls. Perhaps I shouldn't wait for them to kill you.~ */ EXTERN ~NALIAJ~ 22
END

IF ~~ THEN BEGIN 22 // from: 46.0
  SAY #24616 /* ~I merely wish that people respect the borders that fate has placed them within. I meant no disrespect other than that which you are already due.~ */
  IF ~~ THEN REPLY #24637 /* ~I'm just going to stand here in stunned silence for a moment.~ */ EXTERN ~NALIAJ~ 23
  IF ~~ THEN REPLY #24638 /* ~Fine... errr... milady. Nalia, should we not be moving on? NOW would be nice.~ */ EXTERN ~NALIAJ~ 24
  IF ~~ THEN REPLY #24639 /* ~I am the one with your life in my hands. Perhaps I should not wait for the trolls to kill you.~ */ EXTERN ~NALIAJ~ 22
END

IF ~~ THEN BEGIN 23 // from:
  SAY #24641 /* ~Try to contain the drooling from your slack jaw—it's bad for the floor. Coming, Nalia? I suppose not. Go where your "friends" bid; I will wait where it is safe.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 24 // from:
  SAY #24642 /* ~As you wish. Do try to stay clean, Nalia, and try not to get killed. I shall wait where it is safe, and we shall talk again. For now go with your... "friends."~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 25 // from:
  SAY #24644 /* ~Do you see, child? See how they react? Do not presume they think like us just because you pity them. Come, my dear, we should run from this place before we are harmed, by "friend" or by foe.~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 25
END

IF ~~ THEN BEGIN 26 // from:
  SAY #24645 /* ~You needn't whisper, dear, but do try to refrain from talking behind my back with the help, will you? It does not do them good to see their betters maligned. ~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 27 // from:
  SAY #40023 /* ~I most certainly will NOT stay here! You cannot expect me to spend another minute in this place with these... these... ruffians!~ */
  IF ~InParty("Nalia")
!Dead("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
See("Nalia")
~ THEN EXTERN ~NALIAJ~ 180
  IF ~!InParty("Nalia")
!Dead("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
See("Nalia")
~ THEN EXTERN ~NALIA~ 78
  IF ~OR(3)
Dead("Nalia")
StateCheck("Nalia",STATE_SLEEPING)
!See("Nalia")
~ THEN GOTO 29
END

IF ~~ THEN BEGIN 28 // from:
  SAY #40033 /* ~That may be so, dear niece, but that does not mean <PRO_HESHE> possesses any noble blood to rule this land. I would sooner see an acceptably noble Roenall rule here than this... this... imposter!~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 27.2 28.0
  SAY #40035 /* ~Do not think you truly rule here, <CHARNAME>. Proper noble hands will return. I consider my home to be no better off than when it was occupied by the trolls.~ */
  IF ~OR(2)
Dead("Nalia")
StateCheck("Nalia",STATE_SLEEPING)~ THEN DO ~EscapeArea()~ EXTERN ~KPDOMO01~ 20
  IF ~InParty("Nalia")
!Dead("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
~ THEN DO ~EscapeArea()~ EXTERN ~NALIAJ~ 181
  IF ~!InParty("Nalia")
!Dead("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
~ THEN DO ~EscapeArea()
~ EXTERN ~NALIA~ 80
END

IF WEIGHT #1 ~!Dead("Torgal")
GlobalGT("DelciaLeave","GLOBAL",0)
~ THEN BEGIN 30 // from:
  SAY #40935 /* ~Please! I've had enough of your unbathed posturing for one lifetime. Leave me be!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Dead("Torgal")
Dead("Nalia")
InPartyAllowDead("Nalia")
~ THEN BEGIN 31 // from:
  SAY #40938 /* ~Idiot! There lies my niece, stone dead by your incompetence! Take her to a temple and have her raised, you fool! With her father dead, this family needs its heir!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #23489 /* ~The de'Arnise keep has been invaded

With both Lord de'Arnise and Nalia dead, none of her family are left to carry on the keep... and without one of them alive, killing TorGal and routing his forces was a pointless victory. Fortunately, Nalia's body remains in my possession and I have been asked to raise her as soon as possible.~ */ EXIT
END

IF WEIGHT #3 ~Dead("Torgal")
!Name("Nalia",LastTalkedToBy)
~ THEN BEGIN 32 // from:
  SAY #40942 /* ~So, you did manage to stumble your way into victory. Expect no reward beyond what you've undoubtedly stolen from my home. The sooner you're away from here, the better. ~ [DELCIA07] */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~Dead("Torgal")
Name("Nalia",LastTalkedToBy)
~ THEN BEGIN 33 // from:
  SAY #40944 /* ~Well done, Nalia. These boorish peasants you've found quite outdid themselves with an unexpected level of competence. Now get rid of them!~ [DELCIA08] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from: 0.0
  SAY #41493 /* ~My daughter? You mean young Nalia? She is my niece. Her mother passed when Nalia was but two seasons. Caught some pestilence from those peasants she so loved to coddle. ~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 35 // from: 1.0 3.0 5.0 7.0 48.0
  SAY #41494 /* ~Oh well, those that beg cannot afford to be choosy. At least, that is the phrase as I have heard it. Shall we get to the business of a rescue? I assume that is what you are here for. ~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 36 // from: 0.1
  SAY #41496 /* ~I fear your attempt at eloquence masks a simple mind. No doubt you refer to Nalia, my niece. She might seek your company... that is my constant fear. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 37 // from: 0.2
  SAY #41497 /* ~Such manners only serve to illustrate what I already knew by the smell of you. You are filthy peasantry, come to ingratiate yourselves by rescuing your betters. ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 38 // from: 0.3
  SAY #41499 /* ~Please keep quiet?! Such insolence could only come from a lout of the lower classes. Who let you in here? A silly question on my part, I suppose. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 39 // from: 2.1
  SAY #41504 /* ~It is their lot to serve, and it is my lot to be served by them. Those that did not strive to protect this place will be docked wages for their laziness. ~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 40 // from: 13.0
  SAY #41511 /* ~Your role is to rescue such as me and to be thankful for the opportunity. Or do you intend to save only those that fit your ideal? I was not aware that heroes were allowed to be so choosy.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 41 // from: 10.0 12.0 15.0 23.0 24.0 47.0
  SAY #41512 /* ~And if you would, Lord de'Arnise is still at the mercy of the beasts below. He is Nalia's father, and I believe they are trying to get him to reveal something about a cache of gold. ~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 42 // from: 17.0
  SAY #41513 /* ~I'll tell you the same as your leader: You'll get no more from me than condemnation. Marching into a home as though you belong... what is the world coming to?~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 17
END

IF ~~ THEN BEGIN 43 // from: 19.0
  SAY #41514 /* ~Do try to keep the dignity of your station above such things, will you? Ahh, my words are for naught, or you would not be here at all. What dregs have you brought to our home this time?~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 19
END

IF ~~ THEN BEGIN 44 // from:
  SAY #41521 /* ~Of course they did, and that is their duty. Am I to extend extra gratitude for a task that should be relished? It is their lot to serve, and it is my lot to remain above them and be served. ~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #41522 /* ~Those that do not extend such a service should be docked wages for their laziness. Thank your stars that you are not in a position of power over such creatures. They are simply impossible to manage.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 46 // from:
  SAY #41528 /* ~Of course you measure worth that way; you have no choice. Realize, however, that your scale is within the larger truth: Some are born to rule, others to follow.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 47 // from: 26.0
  SAY #41541 /* ~Enough chatter. I shall wait in a safer place. Coming, Nalia? No, I don't suppose you are. We will discuss this at a later time. Do as your... "friends" wish for now, but try to keep clean.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 48 // from:
  SAY #56531 /* ~Nevertheless, your choice of companions shows dubious breeding. You should know the dictates of station, or perhaps you are dressed-up peasantry, like so many?~ */
  IF ~~ THEN GOTO 35
END
