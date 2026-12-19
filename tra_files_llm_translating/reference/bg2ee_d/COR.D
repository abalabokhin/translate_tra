// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : COR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~COR~

IF ~Global("SaerkPlot","GLOBAL",1)
Global("TalkedCor","GLOBAL",0)
InPartyAllowDead("Anomen")
!Dead("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #7746 /* ~Well... heh heh heh heh... The prodigal son returns, heir to his mother's foolishness as always. Well, lemme ask you: How far have you roamed, son, running away from me?~ [COR02] */
  IF ~~ THEN DO ~SetGlobalTimer("AnomenKnight","GLOBAL",TEN_DAYS)
SetGlobal("TalkedCor","GLOBAL",1)~ EXTERN ~ANOMENJ~ 37
END

IF ~~ THEN BEGIN 1 // from:
  SAY #7749 /* ~Yet I was, and your father as well. Never forget that, boy! Your mother would still be alive if you children weren't such a handful. ~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 38
END

IF ~~ THEN BEGIN 2 // from:
  SAY #7750 /* ~You will listen to whatever I choose to tell you, Anomen. Respect your father, knightling. I am still the man of this family, and you will obey me!~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 39
END

IF ~~ THEN BEGIN 3 // from:
  SAY #7748 /* ~It took you long enough to get here. It wouldn't hurt you to come and see your father now and again.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 40
END

IF ~~ THEN BEGIN 4 // from:
  SAY #7751 /* ~Idiot boy! She's dead! Murdered by the Calishite fiends!~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 41
END

IF ~~ THEN BEGIN 5 // from:
  SAY #7752 /* ~How do you think? It was Saerk the Calishite. It was not enough for him to take my business; he had to take my Moira too.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 42
END

IF ~~ THEN BEGIN 6 // from: 49.0
  SAY #7753 /* ~For years, I embarrassed him amongst the merchants, undercut his prices, and stole his customers. When my business failed, he had a monopoly on the Calimshan shipping routes.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #7754 /* ~He would not be happy until I had nothing. By the end, Moira was all that I had, and now he's taken her too. ~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 43
END

IF ~~ THEN BEGIN 8 // from:
  SAY #7755 /* ~The guards left months ago. I had no money to pay them with. Soon I will lose my house as well. Saerk has taken all of it... all of your mother's and sister's things...~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 44
END

IF ~~ THEN BEGIN 9 // from:
  SAY #7756 /* ~I lost it because you abandoned your family. If you hadn't run away, Moira would still be alive. You should have been here to protect her! To save her from the brigands!~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 45
END

IF ~~ THEN BEGIN 10 // from:
  SAY #7757 /* ~You should have been here, Anomen. Never forget that! It is too late to save her, but your work is not yet finished, Anomen. ~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 46
END

IF ~~ THEN BEGIN 11 // from: 50.0
  SAY #7758 /* ~As for your friends, they would do well to help you, for Saerk the Calishite is a very wealthy man and his gold shall be their reward.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 47
END

IF ~~ THEN BEGIN 12 // from:
  SAY #7759 /* ~Go then. She was cleansed on the pyre, and her ashes are kept in an urn by the pool. It was the place that Moira loved most of all.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 48
END

IF ~!Name("Anomen",LastTalkedToBy)
Global("FollowAnomen","GLOBAL",1)
GlobalLT("AnomenDecide","GLOBAL",2)~ THEN BEGIN 13 // from:
  SAY #7760 /* ~You had best go with Anomen to his sister's memorial. It lies near the pool.~ */
  IF ~~ THEN EXIT
END

IF ~Global("AnomenDecide","GLOBAL",3)
~ THEN BEGIN 14 // from:
  SAY #8007 /* ~You have seen the lifeless ashes of your sister, Anomen. Let not this terrible act go unpunished! Gird thy heart with righteous anger and slay thy sister's murderer! ~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 60
END

IF ~~ THEN BEGIN 15 // from:
  SAY #8008 /* ~What do you mean to say, Anomen?~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 61
END

IF ~~ THEN BEGIN 16 // from:
  SAY #8009 /* ~The destruction of evil is never considered to be murder. Do not these knights that you seek to join take such missions themselves?~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 62
END

IF ~~ THEN BEGIN 17 // from:
  SAY #8010 /* ~You fool boy! The magistrate will do nothing. She is a pawn of Saerk!~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 63
END

IF ~~ THEN BEGIN 18 // from:
  SAY #8011 /* ~You dishonor Moira's memory! You would allow the killer of your sister to go free? You are despicable! You are an insect!~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 64
END

IF ~~ THEN BEGIN 19 // from:
  SAY #8012 /* ~How can you doubt such a thing, boy? Saerk is the killer!~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 65
END

IF ~~ THEN BEGIN 20 // from:
  SAY #8013 /* ~The proof lies in the fact that he has taken everything else from me! Killing Moira would complete my defeat.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 66
END

IF ~~ THEN BEGIN 21 // from:
  SAY #8014 /* ~Boy, you've fallen in with evil! Step back from the line and honor your family before it's too late.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 67
END

IF ~~ THEN BEGIN 22 // from:
  SAY #8015 /* ~Again I say, obey me, Anomen!~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 68
END

IF ~~ THEN BEGIN 23 // from:
  SAY #8016 /* ~If you step out that door, then you must never come within again.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 69
END

IF ~~ THEN BEGIN 24 // from:
  SAY #8017 /* ~Shut your mouth! If you leave now, you are forever banished from this place. You will be cast from this family and become a nameless dog, not fit to cower at my feet.~ [COR08] */
  IF ~~ THEN EXTERN ~ANOMENJ~ 70
END

IF ~~ THEN BEGIN 25 // from:
  SAY #8018 /* ~You are nothing, boy! Nothing!~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 71
END

IF ~!Name("Anomen",LastTalkedToBy)
Global("AnomenDecide","GLOBAL",4)
!Dead("Saerk")~ THEN BEGIN 26 // from:
  SAY #8027 /* ~Get out of my house, dogs! You have corrupted my son. I would spit in your face, but you aren't worth the effort.~ */
  IF ~~ THEN EXIT
END

IF ~Global("AnomenDecide","GLOBAL",2)
Global("KillSaerk","GLOBAL",0)
!Dead("Saerk")
~ THEN BEGIN 27 // from:
  SAY #8028 /* ~You have seen the grave of your sister, Anomen. Let this terrible act not go unpunished! Gird thy heart with righteous anger and slay thy sister's murderer!~ [COR06] */
  IF ~~ THEN EXTERN ~ANOMENJ~ 72
END

IF ~~ THEN BEGIN 28 // from:
  SAY #8029 /* ~The dog huddles in his mansion in the Bridge District, plotting further indignities for me. It is a huge house in the center, ill-gotten by the bastard, no doubt.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #34657 /* ~Anomen returns home after his sister's death

I have advised Anomen to take revenge on Saerk for the death of his sister. Saerk can be found in a large mansion in the center of the Bridge District.~ */ GOTO 51
END

IF ~~ THEN BEGIN 29 // from: 51.0
  SAY #8030 /* ~Return to me when you have accomplished your task. Your friends may keep what treasure they find within Saerk's house, and I shall honor their names forevermore.~ */
  IF ~~ THEN DO ~SetGlobal("KillSaerk","GLOBAL",1)
~ EXIT
END

IF ~Global("AnomenDecide","GLOBAL",2)
Global("KillSaerk","GLOBAL",1)
!Dead("saerk")~ THEN BEGIN 30 // from:
  SAY #8033 /* ~Have you done what you must do? Is Saerk dead?~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 74
END

IF ~~ THEN BEGIN 31 // from:
  SAY #8034 /* ~Excellent, my son. Return to me when you have accomplished your task. Your friends may keep what treasure they find within Saerk's house, and I shall honor their names forevermore.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("Saerk")
Global("BroughtSaerkNews","LOCALS",0)
!Global("AnomenCor","GLOBAL",3)~ THEN BEGIN 32 // from:
  SAY #8036 /* ~Have you done what you must do? Is Saerk dead?~ */
  IF ~~ THEN DO ~SetGlobal("BroughtSaerkNews","LOCALS",1)~ EXTERN ~ANOMENJ~ 75
END

IF ~~ THEN BEGIN 33 // from:
  SAY #8037 /* ~Oh, my son, my son! You have grown strong in your absence! Perhaps this knighthood you seek is the true path after all. I am proud. You have restored our honor and our fortune.~ [COR07] */
  IF ~~ THEN EXTERN ~ANOMENJ~ 76
END

IF ~~ THEN BEGIN 34 // from:
  SAY #8038 /* ~You did very well indeed, boy. Will you return to stay with me now?~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 77
END

IF ~~ THEN BEGIN 35 // from: 52.0
  SAY #8039 /* ~I must get going, son. My old employees must be found and reinstated. I shall send for you when things have been set aright, Anomen. Goodbye, son.~ */
  IF ~~ THEN DO ~EraseJournalEntry(4997)
EraseJournalEntry(7686)
EraseJournalEntry(34657)
EraseJournalEntry(34658)
EraseJournalEntry(34659)
SetGlobal("SaerkPlot","GLOBAL",2)
EscapeArea()
~ SOLVED_JOURNAL #7088 /* ~Anomen takes vengeance for his sister's murder

Anomen's father, Lord Cor, demanded revenge for the murder of his daughter. Anomen himself slaughtered Saerk's daughter, and Saerk was killed as well. The son, Yusef, escaped.
Lord Cor was overjoyed with the death of his rival, as it will restore his family's fortune. He left immediately for Calimshan. Anomen seems less than pleased.~ */ EXTERN ~ANOMENJ~ 78
END

IF ~Or(3)
!InPartyAllowDead("Anomen")
!See("Anomen")
Dead("Anomen")
Global("TalkedCor","GLOBAL",0)
!Global("AnomenCor","GLOBAL",3)~ THEN BEGIN 36 // from:
  SAY #31719 /* ~Who are you? Get out of my house!~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ EXIT
END

IF ~~ THEN BEGIN 37 // from:
  SAY #36086 /* ~I am no priest, my former son... you'll not see me bowing before any altars! Best be on your way before I get angry!~ [COR09] */
  IF ~~ THEN EXTERN ~BANOMEN~ 497
END

IF ~~ THEN BEGIN 38 // from:
  SAY #36088 /* ~You... you would kill me?! Bah! You're too weak to go through with such an act!~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 498
END

IF ~~ THEN BEGIN 39 // from:
  SAY #36114 /* ~Bah! I always knew you were too much of a pansy to go through with it! I was right to disown you as I did... weak and pathetic, you are, since a boy, even!~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 510
END

IF ~~ THEN BEGIN 40 // from:
  SAY #36116 /* ~You...?~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 511
END

IF ~~ THEN BEGIN 41 // from:
  SAY #36119 /* ~...aye... perhaps...~ */
  IF ~~ THEN DO ~EscapeArea()~ EXTERN ~BANOMEN~ 513
END

IF ~Dead("Anomen")
Global("AnomenCor","GLOBAL",3)~ THEN BEGIN 42 // from:
  SAY #36135 /* ~There... the fool is dead, and good riddance. I always knew he was weak, and now I've proved it.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenCor","GLOBAL",4)~ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #36136 /* ~You there... you are the harlot that Anomen adventured with, I see. What are your intentions, then?~ */
  IF ~~ THEN REPLY #36137 /* ~I intend to finish what Anomen started!~ */ GOTO 44
  IF ~~ THEN REPLY #36138 /* ~I will leave you, Lord Cor... but I want you to know that you destroyed a good man. I hope you can live with that.~ */ GOTO 45
  IF ~~ THEN REPLY #36139 /* ~I have no intentions toward you at all.~ */ GOTO 47
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #36140 /* ~And you'll die as pathetically as he did then!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 43.1
  SAY #36141 /* ~You may believe that, I suppose. But you're nothing but his wench, and I'd expect no better. I know my son, and he deserved what he got.~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,NEUTRAL)~ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #36143 /* ~Now get out.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 47 // from: 43.2
  SAY #36144 /* ~Then leave. I have a thriving business to attend to.~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,NEUTRAL)
EscapeArea()~ EXIT
END

IF ~Dead("Anomen")
Global("AnomenCor","GLOBAL",4)
!Allegiance(Myself,ENEMY)~ THEN BEGIN 48 // from:
  SAY #36146 /* ~I told you to leave. I expect you to do so at once.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 49 // from:
  SAY #37108 /* ~Do you understand nothing? He killed her because he could!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 50 // from:
  SAY #37109 /* ~She can be avenged, Anomen. You must kill Saerk and his son. It is the only way that Moira's spirit can be at rest.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 51 // from: 28.0
  SAY #37114 /* ~And here... I have procured a key for the place from one of his servants. Take it, Anomen. Go... go and avenge our Moira. Let justice be done.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 52 // from:
  SAY #37116 /* ~Perhaps it is for the best. With Saerk dead, I can once again resume my shipments to Calimshan.~ */
  IF ~~ THEN GOTO 35
END

IF ~Name("Anomen",LastTalkedToBy)
Global("AnomenDecide","GLOBAL",4)
!Dead("Saerk")~ THEN BEGIN 53 // from:
  SAY #58507 /* ~Out! Out! Until you do what is your duty, you are not my son! Get out of my house!~ */
  IF ~~ THEN EXIT
END

IF ~Or(2)
!InParty("Anomen")
!See("Anomen")
!Dead("Anomen")
GlobalGT("AnomenDecide","GLOBAL",0)~ THEN BEGIN 54 // from:
  SAY #58508 /* ~Speak to me when my son is amongst you. Otherwise, leave my home.~ */
  IF ~~ THEN EXIT
END

IF ~InPartyAllowDead("Anomen")
Dead("Anomen")
GlobalGT("TalkedCor","GLOBAL",0)~ THEN BEGIN 55 // from:
  SAY #58509 /* ~I'll not speak to one of my son's killers. Remove yourself from my home, cur.~ */
  IF ~~ THEN EXIT
END

IF ~!InPartyAllowDead("Anomen")
Dead("Anomen")
GlobalGT("TalkedCor","GLOBAL",0)~ THEN BEGIN 56 // from:
  SAY #62129 /* ~My... my son is dead and gone. You... you! THIS IS YOUR FAULT! YOURS!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~!Name("Anomen",LastTalkedToBy)~ THEN BEGIN 57 // from:
  SAY #62130 /* ~Away from me, <MANWOMAN>. You've no business with me.~ */
  IF ~~ THEN EXIT
END

IF ~Name("Anomen",LastTalkedToBy)~ THEN BEGIN 58 // from:
  SAY #62131 /* ~Leave, Anomen. I've nothing more to say to you.~ */
  IF ~~ THEN EXIT
END
