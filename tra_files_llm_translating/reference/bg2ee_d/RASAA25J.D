// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RASAA25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RASAA25J~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #84771 /* ~I've come too far to turn back now, <CHARNAME>. I understand your decision and respect it. But I will do what I must, with or without you. Farewell.~ [OH84771] */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 241 even though they appear after this state */
~  Global("RasaadToBLovetalks","GLOBAL",2)
~ THEN BEGIN 1 // from:
  SAY #97781 /* ~You seem weary, <CHARNAME>.~ */
  IF ~~ THEN REPLY #97782 /* ~We're in the midst of a war. Forgive me if I look a little worn.~ */ DO ~IncrementGlobal("RasaadToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("RasaadToBLovetalksTimer","GLOBAL",5400)
~ GOTO 2
  IF ~~ THEN REPLY #97783 /* ~So do you.~ */ DO ~IncrementGlobal("RasaadToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("RasaadToBLovetalksTimer","GLOBAL",5400)
~ GOTO 4
  IF ~~ THEN REPLY #97784 /* ~What do you want? ~ */ DO ~IncrementGlobal("RasaadToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("RasaadToBLovetalksTimer","GLOBAL",5400)
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #97785 /* ~I meant no offense, <CHARNAME>.~ */
  IF ~~ THEN REPLY #97786 /* ~I'm sorry, Rasaad. I shouldn't snap at you. I AM tired.~ */ GOTO 4
  IF ~~ THEN REPLY #97787 /* ~What you meant is of little consequence. It's what you did that matters.~ */ GOTO 3
  IF ~~ THEN REPLY #97788 /* ~Just leave me alone.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.2 2.1
  SAY #97789 /* ~I do not want to argue, <CHARNAME>. ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.0 2.2 3.0
  SAY #97790 /* ~I'm concerned about you. ~ */
  IF ~~ THEN REPLY #97791 /* ~Your concerns are no longer any concern of mine.~ */ GOTO 5
  IF ~~ THEN REPLY #97792 /* ~I'm fine. You've nothing to worry about.~ */ GOTO 7
  IF ~~ THEN REPLY #97793 /* ~And what about you? ~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #97794 /* ~We may not be—together, but that does not mean...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #97795 /* ~It doesn't mean I no longer care.~ */
  IF ~~ THEN REPLY #97796 /* ~You are cruel, monk. ~ */ GOTO 9
  IF ~~ THEN REPLY #97797 /* ~I know. I'm sorry. I'm okay, Rasaad. Really.~ */ GOTO 7
  IF ~~ THEN REPLY #97798 /* ~Then you'll just have to suffer in silence. ~ */ GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 4.1 6.1
  SAY #97799 /* ~I hear you crying out in the night. The nightmares have returned, haven't they?~ */
  IF ~~ THEN REPLY #97800 /* ~For something to return, it must first actually stop.~ */ GOTO 12
  IF ~~ THEN REPLY #97801 /* ~That's no concern of yours.~ */ GOTO 13
  IF ~~ THEN REPLY #97802 /* ~Leave me be before I say something I'll regret.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 4.2
  SAY #97803 /* ~What about me?~ */
  IF ~~ THEN REPLY #97804 /* ~You seem intent on killing yourself with the way you throw yourself into battle.~ */ GOTO 14
  IF ~~ THEN REPLY #97805 /* ~I'm not the only one having trouble sleeping. ~ */ GOTO 15
  IF ~~ THEN REPLY #97806 /* ~Forget it. Just leave me be, Rasaad.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 6.0 11.0 12.1 12.2 13.0 16.0 20.0
  SAY #97807 /* ~I just wanted to make sure you were all right.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 19.0
  SAY #97808 /* ~I should not have said anything. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.2 7.2 8.2
  SAY #97809 /* ~Very well.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 12 // from: 7.0 17.0
  SAY #97810 /* ~You never told me.~ */
  IF ~~ THEN REPLY #97811 /* ~What was I supposed to say, "Oh and by the way I'm still having horrifying nightmares about murdering people?"~ */ GOTO 16
  IF ~~ THEN REPLY #97812 /* ~Why would I? You've made it very clear you've your own burdens to bear.~ */ GOTO 9
  IF ~~ THEN REPLY #97813 /* ~No. I didn't.~ */ GOTO 9
END

IF ~~ THEN BEGIN 13 // from: 7.1 17.2
  SAY #97814 /* ~Fair enough.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 14 // from: 8.0
  SAY #97815 /* ~No more than you. ~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 8.1
  SAY #97816 /* ~Then you admit you are having trouble.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 12.0
  SAY #97817 /* ~You could have said something.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 17 // from: 14.0 15.0
  SAY #97818 /* ~The nightmares. They've returned, haven't they?~ */
  IF ~~ THEN REPLY #97819 /* ~For something to return, it must first actually stop.~ */ GOTO 12
  IF ~~ THEN REPLY #97820 /* ~They have. And worse than before.~ */ GOTO 18
  IF ~~ THEN REPLY #97821 /* ~That's no business of yours.~ */ GOTO 13
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #97822 /* ~If I could help you, you know I would.~ */
  IF ~~ THEN REPLY #97823 /* ~The only thing I want from you you refuse to give me.~ */ GOTO 19
  IF ~~ THEN REPLY #97824 /* ~I know. Thank you. I appreciate it.~ */ EXIT
  IF ~~ THEN REPLY #97825 /* ~Your sympathy means little to me at this point.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #97826 /* ~I am sorry, <CHARNAME>.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 20 // from: 18.2
  SAY #97827 /* ~This is not easy for me, <CHARNAME>. I... ~ */
  IF ~~ THEN GOTO 9
END

IF WEIGHT #2 /* Triggers after states #: 241 even though they appear after this state */
~  Global("RasaadToBLovetalks","GLOBAL",4)
~ THEN BEGIN 21 // from:
  SAY #97828 /* ~Remind me again why you wanted to visit the Hells, <CHARNAME>?~ */
  IF ~~ THEN REPLY #97829 /* ~I know I told you to lighten up, Rasaad. I tell you now I was wrong. PLEASE stop trying to make jokes.~ */ DO ~IncrementGlobal("RasaadToBLovetalks","GLOBAL",1)
~ GOTO 22
  IF ~~ THEN REPLY #97830 /* ~I know you're trying, Rasaad, but please don't. This is hard enough as it is.~ */ DO ~IncrementGlobal("RasaadToBLovetalks","GLOBAL",1)
~ GOTO 23
  IF ~~ THEN REPLY #97831 /* ~Why do you continue to speak to me, monk? You've nothing to say I care to hear.~ */ DO ~IncrementGlobal("RasaadToBLovetalks","GLOBAL",1)
~ GOTO 24
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #97832 /* ~Humor continues to elude me. This is perhaps not the best time for it.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 23 // from: 21.1
  SAY #97833 /* ~It is hard for both of us.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 21.2 23.0
  SAY #97834 /* ~Please, just... listen.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 22.0 24.0
  SAY #97835 /* ~Things are... strained between us. And that is my fault.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #97836 /* ~I wish things were simpler. I miss how things were on the Sword Coast.~ */
  IF ~~ THEN REPLY #97837 /* ~Things are only as complicated as you insist on making them.~ */ GOTO 28
  IF ~~ THEN REPLY #97838 /* ~Things change, and life moves on. This is what we've got.~ */ GOTO 27
  IF ~~ THEN REPLY #97839 /* ~Deal with it. I have.~ */ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 26.1
  SAY #97840 /* ~I know. Selûne forgive me, but I know, and I am awful to ask this of you, but I... I must.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 26.0 26.2 27.0
  SAY #97841 /* ~Have patience with me, I beg you. Do not close yourself off to me.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #97842 /* ~I need your support. You are my anchor, <CHARNAME>. The pillar that holds me strong.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #97843 /* ~Without you, I am lost.~ */
  IF ~~ THEN REPLY #97844 /* ~You know I'd do anything for you. ~ */ GOTO 34
  IF ~~ THEN REPLY #97845 /* ~You were the one who closed that door. Not I.~ */ GOTO 31
  IF ~~ THEN REPLY #97846 /* ~You are a shadow of the man you once were. Whatever I once saw in you, it's gone now.~ */ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 30.1
  SAY #97847 /* ~You owe me nothing, <CHARNAME>. I do not deny it. But...~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 30.2 34.2 39.2
  SAY #97848 /* ~For what it is worth... I am sorry.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #97849 /* ~I will not bother you again.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from: 30.0 31.0
  SAY #97850 /* ~I am not strong enough, <CHARNAME>. Not strong enough without you.~ */
  IF ~~ THEN REPLY #97851 /* ~Then be with me, you idiot. We can do this together.~ */ GOTO 35
  IF ~~ THEN REPLY #97852 /* ~What do you want from me? ~ */ GOTO 38
  IF ~~ THEN REPLY #97853 /* ~You are pathetic. Begone.~ */ GOTO 32
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #97854 /* ~And what if I die, or lose myself to vengeance? What then?~ */
  IF ~~ THEN REPLY #97855 /* ~Do you think it would hurt me any less if we were not together?~ */ GOTO 36
  IF ~~ THEN REPLY #97856 /* ~Look at yourself, Rasaad. It's not like you can get MORE consumed with vengeance than you are already, can you?~ */ GOTO 36
  IF ~~ THEN REPLY #97857 /* ~Then I'd deal with it, as I've dealt with the other people I loved and lost.~ */ GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0 35.1 35.2
  SAY #97858 /* ~I do not know. I know nothing, it seems.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 37 // from:
  SAY #97859 /* ~Perhaps.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 34.1 36.0 37.0
  SAY #97860 /* ~Just—stay with me awhile. We do not have to talk.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #97861 /* ~Please.~ */
  IF ~~ THEN REPLY #97862 /* ~Whatever you need.~ */ GOTO 40
  IF ~~ THEN REPLY #97863 /* ~This once. But don't ask again until you've decided what's more important: me or your revenge.~ */ GOTO 40
  IF ~~ THEN REPLY #97864 /* ~You chose to be alone, Rasaad. Now you will deal with the consequences.~ */ GOTO 32
END

IF ~~ THEN BEGIN 40 // from: 39.0 39.1
  SAY #97865 /* ~Thank you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 241 even though they appear after this state */
~  Global("RasaadToBLovetalks","GLOBAL",6)
~ THEN BEGIN 41 // from:
  SAY #97866 /* ~<CHARNAME>, I know I have not been at my best of late...~ */
  IF ~~ THEN REPLY #97867 /* ~You've had a lot on your mind.~ */ DO ~IncrementGlobal("RasaadToBLovetalks","GLOBAL",1)
~ GOTO 43
  IF ~~ THEN REPLY #97868 /* ~We've endured much these last weeks.~ */ DO ~IncrementGlobal("RasaadToBLovetalks","GLOBAL",1)
~ GOTO 43
  IF ~~ THEN REPLY #97869 /* ~You're still trying to talk to me. Why are you doing that?~ */ DO ~IncrementGlobal("RasaadToBLovetalks","GLOBAL",1)
~ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.2
  SAY #97870 /* ~Wait. ~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 41.0 41.1 42.0
  SAY #97871 /* ~Since we escaped the Plane of Shadow, something has weighed heavy on my mind. I can ignore it no longer.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #97872 /* ~You have stood by me through so much. Been there for me when no one else has. ~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #97873 /* ~Alorgoth has paid for his crimes, and still you are here. And I...~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #97874 /* ~I have done you a terrible wrong.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #97875 /* ~I love you. I understand if you would not have me back, but if there is love left in your heart for me... will you be mine once more?~ */
  IF ~~ THEN REPLY #97876 /* ~I never stopped being yours. Come here.~ */ GOTO 48
  IF ~~ THEN REPLY #97877 /* ~You had your chance, monk. And you blew it.~ */ GOTO 49
  IF ~~ THEN REPLY #97878 /* ~No. I'm sorry, Rasaad, but... no. I can't.~ */ GOTO 51
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #97879 /* ~Selûne's light, you have no idea how happy you have made me.~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 49 // from: 47.1
  SAY #97880 /* ~I know. I've no one to blame but myself.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0 51.0
  SAY #97881 /* ~Thank you, <CHARNAME>, for everything. I will treasure the time we shared.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from: 47.2
  SAY #97882 /* ~I am disappointed, but I cannot say I'm surprised. I've no one to blame but myself.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 52 // from: 48.0
  SAY #97883 /* ~I love you. ~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #98352 /* ~I love you...~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #97884 /* ~I love you!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_saradush","GLOBAL",1)
~ THEN BEGIN 55 // from:
  SAY #97885 /* ~I could not sleep. ~ */
  IF ~~ THEN DO ~IncrementGlobal("OHR_saradush","GLOBAL",1)
RealSetGlobalTimer("RasaadToBLovetalksTimer","GLOBAL",5400)
~ GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #97886 /* ~The destruction wrought by Yaga-Shura and his army is beyond comprehension.~ */
  IF ~~ THEN REPLY #97887 /* ~I know what you mean. So many people, just... gone. ~ */ GOTO 59
  IF ~~ THEN REPLY #97888 /* ~Will you be all right?~ */ GOTO 58
  IF ~~ THEN REPLY #97889 /* ~They were Bhaalspawn. One way or another, they were going to die.~ */ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.2
  SAY #97890 /* ~Not all of them. And if you are any example, not all Bhaalspawn willingly accept their evil heritage.~ */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 58 // from: 56.1
  SAY #97891 /* ~I do not know.~ */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 56.0 57.0 58.0
  SAY #97892 /* ~I have been taught to seek the light in all things, but it is hard to find anything positive in such a tragedy.~ */
  IF ~~ THEN REPLY #97893 /* ~At times like these, we must make our own light.~ */ GOTO 60
  IF ~~ THEN REPLY #97894 /* ~We live in a dark world.~ */ GOTO 64
  IF ~~ THEN REPLY #97895 /* ~Spare me your melodramatic proclamations. This is war.~ */ GOTO 61
END

IF ~~ THEN BEGIN 60 // from: 59.0
  SAY #97896 /* ~And if we have no light left?~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 61 // from: 59.2
  SAY #97897 /* ~How can you say that? Innocent people died at the hands of a monster, and you say "this is war"? Are you truly so heartless?~ */
  IF ~~ THEN REPLY #97898 /* ~Not heartless. Realistic.~ */ GOTO 62
  IF ~~ THEN REPLY #97899 /* ~This IS war, Rasaad. What other choice do I have?~ */ GOTO 62
  IF ~~ THEN REPLY #97900 /* ~Yes, it's awful. But there's little point in dwelling on it.~ */ GOTO 63
END

IF ~~ THEN BEGIN 62 // from: 61.0 61.1
  SAY #97901 /* ~Perhaps you're right.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 63 // from: 61.2
  SAY #97902 /* ~It would be inhuman not to consider it.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 59.1 60.0 62.0 63.0
  SAY #97903 /* ~Could it be that Shar's doctrine holds some sliver of truth? Is everything ultimately doomed to ruin? Seeing Saradush... What was once a certainty is certain no longer. ~ */
  IF ~~ THEN REPLY #97904 /* ~Everything ends. That is life.~ */ GOTO 65
  IF ~~ THEN REPLY #97905 /* ~Saradush has fallen, but it will rise and thrive again. Life goes on.~ */ GOTO 66
  IF ~~ THEN REPLY #97906 /* ~Is this what you've come to, Rasaad? Shar's teachings are now worthy of consideration?~ */ GOTO 67
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #97907 /* ~Everything ends, but it need not end so... forcefully.~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 66 // from: 64.1
  SAY #97908 /* ~Perhaps. Or perhaps it will fall into shadow, untouched by mortal hands until the land reclaims it. ~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 67 // from: 64.2
  SAY #97909 /* ~I am no longer the ignorant boy who accepted everything he's told at face value.~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 65.0 66.0 67.0
  SAY #97910 /* ~This is not just a war for survival, is it? If the Bhaalspawn defeat us... death will come for more than a few hundred. Many more.~ */
  IF ~~ THEN REPLY #97911 /* ~The destruction wrought upon Toril will be without end if the forces of light are defeated.~ */ GOTO 69
  IF ~~ THEN REPLY #97912 /* ~I'm not so selfish that I'd bring you into this just to ensure my own survival.~ */ GOTO 70
  IF ~~ THEN REPLY #97913 /* ~I'll settle for surviving. If we save the world while fighting for our lives, so be it.~ */ GOTO 71
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #97914 /* ~Then we cannot let it happen.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 70 // from: 68.1
  SAY #97915 /* ~I hadn't realized the scale of what you were attempting. ~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 71 // from: 68.2
  SAY #97916 /* ~There are still times I cannot tell if you are serious or not, <CHARNAME>.~ */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #97917 /* ~In truth, I had not realized the enormity of our quest. I see it now.~ */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 69.0 70.0 72.0
  SAY #97918 /* ~We MUST win. For the sake of all that is pure and good.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 74 // from:
  SAY #98362 /* ~Any sacrifice is worth it to avenge Gamaz.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 75 // from:
  SAY #98363 /* ~I will do what I must. Whatever becomes of me, I have no regrets.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 76 // from:
  SAY #97306 /* ~So, you would stand shoulder to shoulder with the Moonmaiden? An incredible opportunity, I admit... but a frightening one.~ [OH97306] */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 76.0
  SAY #97307 /* ~We have spent enough time together that I believe I have some understanding of your character, <CHARNAME>.~ [OH97307] */
  IF ~~ THEN GOTO 80
  IF ~  OR(7)
ReputationGT(Player1,14)
Alignment(Player1,CHAOTIC_GOOD)
Alignment(Player1,NEUTRAL_GOOD)
Alignment(Player1,LAWFUL_GOOD)
Alignment(Player1,CHAOTIC_NEUTRAL)
Alignment(Player1,NEUTRAL)
Alignment(Player1,LAWFUL_NEUTRAL)
~ THEN GOTO 79
  IF ~  OR(4)
ReputationLT(Player1,8)
Alignment(Player1,CHAOTIC_EVIL)
Alignment(Player1,NEUTRAL_EVIL)
Alignment(Player1,LAWFUL_EVIL)
~ THEN GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 77.2
  SAY #97308 /* ~I fear what would happen if you took your place among the gods, but I will not stand in your way.~ [OH97308] */
  IF ~~ THEN GOTO 80
  IF ~  OR(7)
ReputationGT(Player1,14)
Alignment(Player1,CHAOTIC_GOOD)
Alignment(Player1,NEUTRAL_GOOD)
Alignment(Player1,LAWFUL_GOOD)
Alignment(Player1,CHAOTIC_NEUTRAL)
Alignment(Player1,NEUTRAL)
Alignment(Player1,LAWFUL_NEUTRAL)
~ THEN GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 77.1 78.1
  SAY #97309 /* ~The gods should sing praises to see you join their ranks—you will be a force of good, of balance. ~ [OH97309] */
  IF ~~ THEN GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 77.0 78.0 79.0
  SAY #97310 /* ~But do not forget us when you ascend, <CHARNAME>. Regardless of what has happened in the past, I am and shall be your friend.~ [OH97310] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialog("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 1
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 3
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 0
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 0
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 0
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 2
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 0
END

IF ~~ THEN BEGIN 81 // from:
  SAY #97311 /* ~Can this be real? Do you truly stand at the precipice of godhood?~ [OH97311] */
  IF ~~ THEN GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 81.0
  SAY #97312 /* ~<CHARNAME>, before you decide... I must tell you something.~ [OH97312] */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #97313 /* ~Your fate is your own, and I will not try to push you in one direction or another. But—I must be truthful. I cannot hide my feelings. I love you, <CHARNAME>. You are my moon, my stars, my sun. Please, <CHARNAME>, stay with me. Please do not become a god.~ [OH97313] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialog("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 1
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 3
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 0
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 0
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 0
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 2
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 0
END

IF ~~ THEN BEGIN 84 // from:
  SAY #100199 /* ~You would leave me, <CHARNAME>? Aye. Of course you would—you must. You have guided me through darkness; how many more could you help as a god? My selfish heart wants you to stay with me, but I know this is what you must do. ~ */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 11
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 20
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 18
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 20
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 18
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 18
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 4
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 6
END

IF ~~ THEN BEGIN 85 // from:
  SAY #100200 /* ~You spurn godhood, <CHARNAME>? You would remain with me? I—I do not know what to say...~ */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 85.0
  SAY #100201 /* ~Know this, though: Each day, and every day we are together, I will do everything in my power to earn the honor you have given me.~ */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 12
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 21
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 19
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 21
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 19
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 19
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 5
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 7
END

IF ~~ THEN BEGIN 87 // from:
  SAY #99029 /* ~She would never hurt me. ~ */
  IF ~~ THEN EXTERN ~HGWRA01~ 24
END

IF WEIGHT #5 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_wraith","GLOBAL",1)
~ THEN BEGIN 88 // from:
  SAY #99030 /* ~Father?!~ */
  IF ~~ THEN EXTERN ~OHRDAD~ 0
END

IF ~~ THEN BEGIN 89 // from:
  SAY #99031 /* ~But you... you are dead. I saw the pit fighter—~ */
  IF ~~ THEN EXTERN ~OHRDAD~ 1
END

IF ~~ THEN BEGIN 90 // from:
  SAY #99032 /* ~What?~ */
  IF ~~ THEN EXTERN ~OHRDAD~ 2
END

IF ~~ THEN BEGIN 91 // from:
  SAY #99033 /* ~I was a child; I—I did what I could—~ */
  IF ~~ THEN EXTERN ~OHRDAD~ 3
END

IF ~~ THEN BEGIN 92 // from:
  SAY #99035 /* ~No, it is not true; I—~ */
  IF ~~ THEN EXTERN ~OHRDAD~ 5
END

IF ~~ THEN BEGIN 93 // from:
  SAY #99036 /* ~How can you say this to me?~ */
  IF ~~ THEN EXTERN ~OHRDAD~ 6
END

IF ~~ THEN BEGIN 94 // from:
  SAY #99037 /* ~Please, Father, please—I did what I could!~ */
  IF ~~ THEN EXTERN ~OHRDAD~ 7
END

IF WEIGHT #6 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_SH_AMBUSH_TALK","LOCALS",1)
~ THEN BEGIN 95 // from:
  SAY #82101 /* ~These assassins were clearly here to kill me. Alorgoth won't be satisfied until the last of my order is dead.~ [OH82101] */
  IF ~~ THEN REPLY #82102 /* ~Let's hope he goes unsatisfied for a good, long time.~ */ DO ~SetGlobal("OHR_SH_AMBUSH_TALK","LOCALS",2)
~ GOTO 105
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #82104 /* ~Alorgoth's polluted the world for too long. When are you going to finish him?~ */ DO ~SetGlobal("OHR_SH_AMBUSH_TALK","LOCALS",2)
~ EXTERN ~VICON25J~ 44
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #82104 /* ~Alorgoth's polluted the world for too long. When are you going to finish him?~ */ DO ~SetGlobal("OHR_SH_AMBUSH_TALK","LOCALS",2)
~ GOTO 100
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #82105 /* ~You or Alorgoth, Rasaad. One of you's got to go.~ */ DO ~SetGlobal("OHR_SH_AMBUSH_TALK","LOCALS",2)
~ EXTERN ~VICON25J~ 44
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #82105 /* ~You or Alorgoth, Rasaad. One of you's got to go.~ */ DO ~SetGlobal("OHR_SH_AMBUSH_TALK","LOCALS",2)
~ GOTO 99
END

IF ~~ THEN BEGIN 96 // from:
  SAY #82107 /* ~You know I cannot stop until Alorgoth is dead.~ [OH82107] */
  IF ~~ THEN REPLY #82108 /* ~I know it. And when he falls, I will be standing next to you.~ */ EXTERN ~VICON25J~ 45
  IF ~~ THEN REPLY #82110 /* ~I know—as you must know that I'll not part willingly with Viconia.~ */ GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.1
  SAY #82112 /* ~Then I guess this is where we part ways. Farewell, old friend.~ [OH82112] */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 98 // from:
  SAY #82113 /* ~I thought to cut the Sharran snake's head off during our last assault on the Dark Moon.~ [OH82113] */
  IF ~~ THEN REPLY #82114 /* ~He can't evade you forever.~ */ GOTO 106
  IF ~~ THEN REPLY #82115 /* ~And nearly lost your own as a result.~ */ GOTO 101
END

IF ~~ THEN BEGIN 99 // from: 95.4
  SAY #82116 /* ~I know this all too well. Check their fallen bodies; we may yet find some clues as to his location.~ [OH82116] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 100 // from: 95.2
  SAY #82117 /* ~As soon as I can find him. I thought to cut the Sharran snake's head off during our last assault on the Dark Moon.~ [OH82117] */
  IF ~~ THEN REPLY #82118 /* ~He can't evade you forever.~ */ GOTO 106
  IF ~~ THEN REPLY #82119 /* ~And nearly lost your own as a result.~ */ GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 98.1 100.1
  SAY #82120 /* ~Would that I had. Better that than watching my brothers and sisters fall all around me.~ [OH82120] */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 102 // from: 101.0
  SAY #82121 /* ~I had no place leading those people. Now their blood is on my hands.~ [OH82121] */
  IF ~~ THEN REPLY #82122 /* ~You can't think that way, my friend. They followed you willingly. They knew the risks.~ */ GOTO 103
  IF ~~ THEN REPLY #82123 /* ~Alorgoth is the one with bloody hands, Rasaad. Never forget who is truly responsible for this Twofold nightmare.~ */ GOTO 104
  IF ~~ THEN REPLY #82124 /* ~You led them to noble deaths, fighting for a worthy cause. There are worse ways to die, and worse reasons to do so.~ */ GOTO 103
END

IF ~~ THEN BEGIN 103 // from: 102.0 102.2
  SAY #82125 /* ~I wish I could be as sanguine about their loss as you are, <CHARNAME>. But I fear they'll haunt me the rest of my days. Check their belongings; perhaps we will learn more of their plans.~ [OH82125] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 104 // from: 102.1
  SAY #82126 /* ~You say that as though I could. These fallen warriors may have some information yet hidden on their person.~ [OH82126] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 105 // from: 95.0
  SAY #82127 /* ~For as long as he lives. Which, gods willing, will not be long at all. Here, let us check the bodies for how we may hasten his demise.~ [OH82127] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 106 // from: 98.0 100.0
  SAY #82128 /* ~I pray you are right, <CHARNAME>. After all that has happened, it is hard to hold on to hope that I shall avenge my brother. The pockets of these fallen warriors may yield some clues as to my next step.~ [OH82128] */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_CHASM","OH4220",1)
~ THEN BEGIN 107 // from:
  SAY #83015 /* ~Alorgoth is near. I can feel him.~ [OH83015] */
  IF ~~ THEN REPLY #83016 /* ~There's no way across here. We have to go back.~ */ GOTO 108
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #83017 /* ~I'm feeling a lot of things, but mostly uneasy. Do mines usually glow purple?~ */ EXTERN ~KORGA25J~ 16
  IF ~  !IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #83017 /* ~I'm feeling a lot of things, but mostly uneasy. Do mines usually glow purple?~ */ GOTO 109
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN REPLY #83018 /* ~Unless you've sprouted wings, he might as well be in Waterdeep.~ */ EXTERN ~AERIE25J~ 35
  IF ~  !IfValidForPartyDialogue("AERIE")
~ THEN REPLY #83018 /* ~Unless you've sprouted wings, he might as well be in Waterdeep.~ */ GOTO 111
END

IF ~~ THEN BEGIN 108 // from: 107.0
  SAY #83019 /* ~I'm with you, <CHARNAME>.~ [OH83019] */
  IF ~~ THEN GOTO 111
END

IF ~~ THEN BEGIN 109 // from: 107.2
  SAY #83021 /* ~There's no way across here. We must go back.~ [OH83021] */
  IF ~~ THEN DO ~SetGlobal("OHR_CHASM","OH4220",2)
AddJournalEntry(93976,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 110 // from:
  SAY #83023 /* ~What is gone is gone, Aerie. Best not to dwell upon it.~ [OH83023] */
  IF ~~ THEN GOTO 111
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 0
END

IF ~~ THEN BEGIN 111 // from: 107.4 108.0 110.0
  SAY #83025 /* ~There must be a way to reach Alorgoth. We need to go back.~ [OH83025] */
  IF ~~ THEN DO ~SetGlobal("OHR_CHASM","OH4220",2)
AddJournalEntry(93976,INFO)
~ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 241 even though they appear after this state */
~  Range("OHRAKUDA",40)
Global("OHR_FINALE","GLOBAL",0)
~ THEN BEGIN 112 // from:
  SAY #83028 /* ~Alorgoth is here. I'm certain of it.~ [OH83028] */
  IF ~~ THEN EXTERN ~OHRAKUDA~ 0
END

IF ~~ THEN BEGIN 113 // from:
  SAY #83038 /* ~Die, lackey!~ [OH83038] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 114 // from:
  SAY #83040 /* ~Your master dies this day!~ [OH83040] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",2)
~ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_FINALE","GLOBAL",5)
~ THEN BEGIN 115 // from:
  SAY #83042 /* ~Hear me, dwarves of Deepstone! Alorgoth has wronged us all! It's time for him to pay the price!~ [OH83042] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",6)
AddJournalEntry(93978,INFO)
~ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 241 even though they appear after this state */
~  AreaCheck("OH4220")
Global("OHR_FINALE","GLOBAL",8)
~ THEN BEGIN 116 // from:
  SAY #83043 /* ~Alorgoth! Face me, coward!~ [OH83043] */
  IF ~~ THEN EXTERN ~OHRALOR2~ 0
END

IF ~~ THEN BEGIN 117 // from:
  SAY #83045 /* ~You know my name, fiend!~ [OH83045] */
  IF ~~ THEN REPLY #83046 /* ~He's provoking you, Rasaad. Don't succumb to rage.~ */ EXTERN ~OHRALOR2~ 2
  IF ~~ THEN REPLY #83047 /* ~You play the fool well, Alorgoth! Or maybe you're NOT playing...~ */ EXTERN ~OHRALOR2~ 4
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83048 /* ~And now he'll know our vengeance!~ */ EXTERN ~OHRSHG01~ 0
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83048 /* ~And now he'll know our vengeance!~ */ EXTERN ~OHRALOR2~ 1
END

IF ~~ THEN BEGIN 118 // from:
  SAY #83052 /* ~You killed my brother!~ [OH83052] */
  IF ~~ THEN EXTERN ~OHRALOR2~ 3
END

IF ~~ THEN BEGIN 119 // from:
  SAY #83054 /* ~His name was Gamaz, and he will be avenged!~ [OH83054] */
  IF ~~ THEN EXTERN ~OHRALOR2~ 1
  IF ~  !Dead("OHRSHG01")
~ THEN EXTERN ~OHRSHG01~ 0
END

IF ~~ THEN BEGIN 120 // from:
  SAY #83061 /* ~Damn you, Alorgoth—~ [OH83061] */
  IF ~~ THEN EXTERN ~OHRALOR2~ 7
END

IF ~~ THEN BEGIN 121 // from:
  SAY #83080 /* ~Explain it to me, Alorgoth. Explain the Trust, and then I'll kill you.~ [OH83080] */
  IF ~~ THEN EXTERN ~OHRALOR2~ 15
END

IF ~~ THEN BEGIN 122 // from:
  SAY #83093 /* ~I should have killed him long before that.~ [OH83093] */
  IF ~~ THEN EXTERN ~OHRALOR2~ 1
  IF ~  !Dead("OHRSHG01")
~ THEN EXTERN ~OHRSHG01~ 0
END

IF WEIGHT #11 /* Triggers after states #: 241 even though they appear after this state */
~  AreaCheck("OH4220")
Global("OHR_FINALE","GLOBAL",10)
~ THEN BEGIN 123 // from:
  SAY #83095 /* ~NO! You won't escape me, Alorgoth! I won't allow it!~ [OH83095] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",11)
~ EXIT
END

IF WEIGHT #12 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_FINALE","GLOBAL",11)
~ THEN BEGIN 124 // from:
  SAY #83096 /* ~I know not what lies on the other side of that portal, but I've come too far to turn back now. It's been an honor to walk at your side, <CHARNAME>. Farewell.~ [OH83096] */
  IF ~~ THEN REPLY #83097 /* ~You won't get rid of me that easily, Rasaad.~ */ GOTO 125
  IF ~~ THEN REPLY #83099 /* ~May Selûne guide and keep you.~ */ GOTO 127
  IF ~~ THEN REPLY #83100 /* ~I would see Alorgoth die with my own eyes, Rasaad.~ */ GOTO 125
END

IF ~~ THEN BEGIN 125 // from: 124.0 124.2
  SAY #83101 /* ~I cannot ask you to join me where I am going.~ [OH83101] */
  IF ~~ THEN REPLY #83102 /* ~You don't need to.~ */ GOTO 126
  IF ~~ THEN REPLY #83103 /* ~Don't let me beg you to come along.~ */ GOTO 126
  IF ~~ THEN REPLY #83104 /* ~You cannot stop me from going where I will.~ */ GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 125.0 125.1 125.2
  SAY #83105 /* ~Together then, into the realm of shadows.~ [OH83105] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",12)
AddJournalEntry(93980,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 127 // from: 124.1
  SAY #83106 /* ~Remember me to my brothers and sisters, <CHARNAME>.~ [OH83106] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",13)
EraseJournalEntry(94024)
EraseJournalEntry(94025)
EraseJournalEntry(93946)
EraseJournalEntry(93943)
AddJournalEntry(93979,QUEST_DONE)
~ EXIT
END

IF WEIGHT #13 /* Triggers after states #: 241 even though they appear after this state */
~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",15)
~ THEN BEGIN 128 // from:
  SAY #83123 /* ~Alorgoth! You cannot escape!~ [OH83123] */
  IF ~~ THEN EXTERN ~OHRALOR2~ 24
END

IF ~~ THEN BEGIN 129 // from:
  SAY #83128 /* ~No more words! Gamaz's vengeance is at hand!~ [OH83128] */
  IF ~~ THEN EXTERN ~OHRALOR2~ 26
END

IF ~~ THEN BEGIN 130 // from:
  SAY #83129 /* ~I think I am possessed of a madness—a madness that will end with your life, dark one!~ [OH83129] */
  IF ~~ THEN EXTERN ~OHRALOR2~ 26
END

IF WEIGHT #14 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_FINALE","GLOBAL",16)
Global("OHR_CUT","OH4230",1)
~ THEN BEGIN 131 // from:
  SAY #83133 /* ~A hundred dragons won't save you from me, Alorgoth!~ [OH83133] */
  IF ~~ THEN EXTERN ~OHRYXTRA~ 1
END

IF WEIGHT #15 /* Triggers after states #: 241 even though they appear after this state */
~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",17)
~ THEN BEGIN 132 // from:
  SAY #83142 /* ~Your dragon is dead, Alorgoth! You will join her soon!~ [OH83142] */
  IF ~~ THEN REPLY #83143 /* ~We can't stay here, Rasaad! The entire area's about to collapse.~ */ GOTO 133
  IF ~~ THEN REPLY #83144 /* ~We'll all join her soon if we don't get out of here!~ */ GOTO 134
  IF ~~ THEN REPLY #83145 /* ~Rasaad! Forget vengeance a moment and think about your own survival! We must flee!~ */ GOTO 135
  IF ~~ THEN REPLY #83146 /* ~I'm getting out of here before it's too late. Join me.~ */ GOTO 135
END

IF ~~ THEN BEGIN 133 // from: 132.0
  SAY #83147 /* ~Let it! Alorgoth and I will both be buried here!~ [OH83147] */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
SetGlobal("OHR_FINALE","GLOBAL",18)
~ EXIT
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~HAERD25J~ 16
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 17
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~AERIE25J~ 36
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~JAN25J~ 20
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~VALYG25J~ 24
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEI25J~ 47
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 1
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORN25J~ 0
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSC25J~ 14
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 1
END

IF ~~ THEN BEGIN 134 // from: 132.1
  SAY #83148 /* ~I'll leave when Alorgoth lies dead at my feet!~ [OH83148] */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
SetGlobal("OHR_FINALE","GLOBAL",18)
~ EXIT
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~HAERD25J~ 16
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 17
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~AERIE25J~ 36
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~JAN25J~ 20
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~VALYG25J~ 24
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEI25J~ 47
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 1
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORN25J~ 0
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSC25J~ 14
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 1
END

IF ~~ THEN BEGIN 135 // from: 132.2 132.3
  SAY #83149 /* ~You go, <CHARNAME>! I must see this through to the end.~ [OH83149] */
  IF ~~ THEN REPLY #83150 /* ~Don't be a fool! The end doesn't have to be as bitter as you're making it.~ */ GOTO 136
  IF ~~ THEN REPLY #83151 /* ~Can't you see it through to the end from outside of this place?~ */ GOTO 136
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~HEXXA25J~ 1
  IF ~  !IfValidForPartyDialogue("HEXXAT")
IfValidForPartyDialogue("MINSC")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~MINSC25J~ 14
  IF ~  !IfValidForPartyDialogue("HEXXAT")
!IfValidForPartyDialogue("MINSC")
IfValidForPartyDialogue("DORN")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~DORN25J~ 0
  IF ~  !IfValidForPartyDialogue("HEXXAT")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("DORN")
IfValidForPartyDialogue("NEERA")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~NEERA25J~ 1
  IF ~  !IfValidForPartyDialogue("HEXXAT")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("DORN")
!IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~JAHEI25J~ 47
  IF ~  !IfValidForPartyDialogue("HEXXAT")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("DORN")
!IfValidForPartyDialogue("NEERA")
!IfValidForPartyDialogue("JAHEIRA")
IfValidForPartyDialogue("VALYGAR")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~VALYG25J~ 24
  IF ~  !IfValidForPartyDialogue("HEXXAT")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("DORN")
!IfValidForPartyDialogue("NEERA")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("VALYGAR")
IfValidForPartyDialogue("JAN")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~JAN25J~ 20
  IF ~  !IfValidForPartyDialogue("HEXXAT")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("DORN")
!IfValidForPartyDialogue("NEERA")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("JAN")
IfValidForPartyDialogue("AERIE")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~AERIE25J~ 36
  IF ~  !IfValidForPartyDialogue("HEXXAT")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("DORN")
!IfValidForPartyDialogue("NEERA")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("JAN")
!IfValidForPartyDialogue("AERIE")
IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~KORGA25J~ 17
  IF ~  !IfValidForPartyDialogue("HEXXAT")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("DORN")
!IfValidForPartyDialogue("NEERA")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("JAN")
!IfValidForPartyDialogue("AERIE")
!IfValidForPartyDialogue("KORGAN")
IfValidForPartyDialogue("HAERDALIS")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ EXTERN ~HAERD25J~ 16
  IF ~  !IfValidForPartyDialogue("HEXXAT")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("DORN")
!IfValidForPartyDialogue("NEERA")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("VALYGAR")
!IfValidForPartyDialogue("JAN")
!IfValidForPartyDialogue("AERIE")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("HAERDALIS")
~ THEN REPLY #83152 /* ~Good luck, Rasaad. I hope it's all worth it.~ */ DO ~SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
SetGlobal("OHR_FINALE","GLOBAL",18)
~ EXIT
END

IF ~~ THEN BEGIN 136 // from: 135.0 135.1
  SAY #83153 /* ~I cannot turn back now! I will not, not when I'm so close. Go now, while there's still time!~ [OH83153] */
  IF ~~ THEN DO ~SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
SetGlobal("OHR_FINALE","GLOBAL",18)
~ EXIT
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~HAERD25J~ 16
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 17
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~AERIE25J~ 36
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~JAN25J~ 20
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~VALYG25J~ 24
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEI25J~ 47
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 1
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORN25J~ 0
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSC25J~ 14
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 1
END

IF WEIGHT #16 /* Triggers after states #: 241 even though they appear after this state */
~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",18)
~ THEN BEGIN 137 // from:
  SAY #83180 /* ~Gamaz will be avenged!~ [OH83180] */
  IF ~~ THEN REPLY #83189 /* ~Would your brother truly see you die to avenge him? Because that's what will happen if we remain here. You're ready to die, I know—but are you strong enough to live?~ */ GOTO 146
  IF ~~ THEN REPLY #83197 /* ~You cannot defeat Alorgoth—not here, not now! He's too powerful. We must retreat and wait for another day.~ */ GOTO 144
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN REPLY #83219 /* ~I'll not die for a dead man, Rasaad, or a man who wishes himself dead. Stay here if you must, but I will not.~ */ GOTO 146
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN REPLY #83219 /* ~I'll not die for a dead man, Rasaad, or a man who wishes himself dead. Stay here if you must, but I will not.~ */ GOTO 152
END

IF ~~ THEN BEGIN 138 // from:
  SAY #83184 /* ~I'll gladly die if Alorgoth does the same!~ [OH83184] */
  IF ~~ THEN REPLY #83185 /* ~Is that what Gamaz would want?~ */ GOTO 139
  IF ~  Gender(Player1,FEMALE)
OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN REPLY #83186 /* ~Would you gladly see me dead?~ */ GOTO 144
  IF ~  OR(3)
!Gender(Player1,FEMALE)
Global("RasaadRomanceActive","GLOBAL",0)
Global("RasaadRomanceActive","GLOBAL",3)
~ THEN REPLY #83186 /* ~Would you gladly see me dead?~ */ GOTO 145
  IF ~~ THEN REPLY #83187 /* ~Then let's make sure he does.~ */ DO ~SetGlobal("OHR_FINALE","GLOBAL",19)
~ EXIT
END

IF ~~ THEN BEGIN 139 // from: 138.0
  SAY #83188 /* ~What—? What are you suggesting, <CHARNAME>?~ [OH83188] */
  IF ~~ THEN REPLY #83189 /* ~Would your brother truly see you die to avenge him? Because that's what will happen if we remain here. You're ready to die, I know—but are you strong enough to live?~ */ GOTO 140
  IF ~~ THEN REPLY #83190 /* ~I'm suggesting I want to live, and I'd like you to live, too!~ */ GOTO 140
  IF ~~ THEN REPLY #83191 /* ~Your brother is dead, Rasaad. I'd not join him.~ */ GOTO 148
END

IF ~~ THEN BEGIN 140 // from: 139.0 139.1
  SAY #83192 /* ~What have I to live for if not this?~ [OH83192] */
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",1)
~ THEN REPLY #83193 /* ~The Sun Soul order needs you!~ */ GOTO 141
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",0)
~ THEN REPLY #83194 /* ~The Twofold Trust must be rebuilt! You're the only man who can do it!~ */ GOTO 142
  IF ~~ THEN REPLY #83195 /* ~Do it for Gamaz. I know he'd rather you live than Alorgoth die.~ */ GOTO 143
  IF ~  Gender(Player1,FEMALE)
OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN REPLY #83196 /* ~If you can't live for yourself, then do it for me. I need you, Rasaad.~ */ GOTO 146
  IF ~~ THEN REPLY #83197 /* ~You cannot defeat Alorgoth—not here, not now! He's too powerful. We must retreat and wait for another day.~ */ GOTO 143
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #83198 /* ~I've never known you to be a coward, Rasaad. Find a reason to live or don't. I cannot force you to see this my way.~ */ GOTO 146
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #83198 /* ~I've never known you to be a coward, Rasaad. Find a reason to live or don't. I cannot force you to see this my way.~ */ GOTO 143
END

IF ~~ THEN BEGIN 141 // from: 140.0
  SAY #83199 /* ~There is no place for me in the Sun Soul order—or anywhere else! Not while Alorgoth lives.~ [OH83199] */
  IF ~~ THEN GOTO 143
END

IF ~~ THEN BEGIN 142 // from: 140.1
  SAY #83200 /* ~The Twofold was only ever a shadow, a shadow cast by Alorgoth. I cannot rebuild what was never real, but I can avenge those who died for it.~ [OH83200] */
  IF ~~ THEN GOTO 143
END

IF ~~ THEN BEGIN 143 // from: 140.2 140.4 140.6 141.0 142.0 145.2
  SAY #83201 /* ~I'll not turn back, not now, not when I'm so close. But there's no reason for you to join me. Go now, before it's too late.~ [OH83201] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #83202 /* ~We both live or we both die, Rasaad. I'll not leave you alone in the darkness.~ */ GOTO 146
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #83202 /* ~We both live or we both die, Rasaad. I'll not leave you alone in the darkness.~ */ GOTO 147
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",1)
~ THEN REPLY #83203 /* ~May Selûne guide your hand, my friend.~ */ GOTO 150
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",0)
~ THEN REPLY #83204 /* ~Kill him four times, Rasaad. Once each for you, your goddess, me, and Gamaz. I pray we shall meet again.~ */ GOTO 149
  IF ~~ THEN REPLY #83205 /* ~You're a fool, Rasaad. A noble fool, but a fool nonetheless.~ */ GOTO 152
END

IF ~~ THEN BEGIN 144 // from: 137.1 138.1
  SAY #83206 /* ~No, never! Leave this place now, before it's too late!~ [OH83206] */
  IF ~~ THEN REPLY #83207 /* ~We both live or we both die, Rasaad. I'll not leave you alone in the darkness.~ */ GOTO 146
  IF ~~ THEN REPLY #102862 /* ~Damn it, Rasaad! Dying in the darkness? Do you think this would make Gamaz happy? Come with me from this place, now, before it's too late!~ */ GOTO 146
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",1)
~ THEN REPLY #83203 /* ~May Selûne guide your hand, my friend.~ */ GOTO 150
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",0)
~ THEN REPLY #83204 /* ~Kill him four times, Rasaad. Once each for you, your goddess, me, and Gamaz. I pray we shall meet again.~ */ GOTO 149
  IF ~~ THEN REPLY #83205 /* ~You're a fool, Rasaad. A noble fool, but a fool nonetheless.~ */ GOTO 153
END

IF ~~ THEN BEGIN 145 // from: 138.2
  SAY #83211 /* ~Not gladly, no.~ [OH83211] */
  IF ~~ THEN REPLY #83212 /* ~I understand.~ */ GOTO 147
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #83213 /* ~Your concern for my welfare is touching. Come on, we need to get out of here now!~ */ GOTO 146
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #83213 /* ~Your concern for my welfare is touching. Come on, we need to get out of here now!~ */ GOTO 143
  IF ~~ THEN REPLY #83214 /* ~Some sacrifices must be made to achieve our objectives—but I'll not be one of yours. Farewell, Rasaad.~ */ GOTO 153
END

IF ~~ THEN BEGIN 146 // from: 137.0 137.2 140.3 140.5 143.0 144.0 144.1 145.1 148.0
  SAY #83215 /* ~Very well, <CHARNAME>. You win. I'll go with you.~ [OH83215] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",20)
~ EXIT
END

IF ~~ THEN BEGIN 147 // from: 143.1 145.0 148.1
  SAY #83216 /* ~Then join me in ending this fiend!~ [OH83216] */
  IF ~~ THEN REPLY #83217 /* ~Together!~ */ DO ~SetGlobal("OHR_FINALE","GLOBAL",19)
~ EXTERN ~OHRALOR2~ 29
  IF ~~ THEN REPLY #83218 /* ~I was afraid you'd say that.~ */ DO ~SetGlobal("OHR_FINALE","GLOBAL",19)
~ EXTERN ~OHRALOR2~ 29
  IF ~~ THEN REPLY #83219 /* ~I'll not die for a dead man, Rasaad, or a man who wishes himself dead. Stay here if you must, but I will not.~ */ GOTO 151
END

IF ~~ THEN BEGIN 148 // from: 139.2
  SAY #83220 /* ~Then go, before it's too late!~ [OH83220] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #83202 /* ~We both live or we both die, Rasaad. I'll not leave you alone in the darkness.~ */ GOTO 146
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #83202 /* ~We both live or we both die, Rasaad. I'll not leave you alone in the darkness.~ */ GOTO 147
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",1)
~ THEN REPLY #83203 /* ~May Selûne guide your hand, my friend.~ */ GOTO 150
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",0)
~ THEN REPLY #83204 /* ~Kill him four times, Rasaad. Once each for you, your goddess, me, and Gamaz. I pray we shall meet again.~ */ GOTO 149
  IF ~~ THEN REPLY #83205 /* ~You're a fool, Rasaad. A noble fool, but a fool nonetheless.~ */ GOTO 152
END

IF ~~ THEN BEGIN 149 // from: 143.3 144.3 148.3
  SAY #83225 /* ~Once will be enough for me. Go!~ [OH83225] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",21)
~ EXIT
END

IF ~~ THEN BEGIN 150 // from: 143.2 144.2 148.2
  SAY #83226 /* ~May her light guide you in all things, <CHARNAME>. Now go!~ [OH83226] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",21)
~ EXIT
END

IF ~~ THEN BEGIN 151 // from: 147.2
  SAY #83227 /* ~I understand, my friend. Go now, while there's still time.~ [OH83227] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",21)
~ EXIT
END

IF ~~ THEN BEGIN 152 // from: 137.3 143.4 148.4
  SAY #83228 /* ~I am sorry to disappoint you, my friend. Now I beg you, please go!~ [OH83228] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",21)
~ EXIT
END

IF ~~ THEN BEGIN 153 // from: 144.4 145.3
  SAY #83229 /* ~Time runs short, <CHARNAME>. Go now!~ [OH83229] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",21)
~ EXIT
END

IF WEIGHT #17 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_FINALE","GLOBAL",22)
~ THEN BEGIN 154 // from:
  SAY #83231 /* ~Gamaz! I'll join you soon, and I'll not come alone!~ [OH83231] */
  IF ~~ THEN EXTERN ~OHRSHAD2~ 0
END

IF WEIGHT #18 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_FINALE","GLOBAL",25)
~ THEN BEGIN 155 // from:
  SAY #83260 /* ~It is over.~ [OH83260] */
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN REPLY #83262 /* ~I'm glad to hear you say so.~ */ EXTERN ~VALYG25J~ 25
  IF ~  !IfValidForPartyDialogue("VALYGAR")
~ THEN REPLY #83262 /* ~I'm glad to hear you say so.~ */ GOTO 156
  IF ~~ THEN REPLY #83263 /* ~There was a distinct note of finality to events, wasn't there?~ */ GOTO 156
  IF ~~ THEN REPLY #83265 /* ~As over as it's like to get, at any rate.~ */ GOTO 156
END

IF ~~ THEN BEGIN 156 // from: 155.1 155.2 155.3
  SAY #83267 /* ~I may not have slain Alorgoth myself, but I believe he is paying the price for his deeds even now.~ [OH83267] */
  IF ~~ THEN REPLY #83268 /* ~From the looks of things, he'll be paying it for a long time to come. Hopefully, anyway.~ */ GOTO 157
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #83269 /* ~We'll not see him again. Though I kind of wish we would, if only so I could see what those shadow creatures did to him.~ */ EXTERN ~DORN25J~ 2
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #83269 /* ~We'll not see him again. Though I kind of wish we would, if only so I could see what those shadow creatures did to him.~ */ GOTO 157
  IF ~~ THEN REPLY #83271 /* ~The creatures of the Shadow Plane did not seem well pleased with him.~ */ GOTO 157
END

IF ~~ THEN BEGIN 157 // from: 156.0 156.2 156.3
  SAY #83276 /* ~Indeed.~ [OH83276] */
  IF ~~ THEN REPLY #83277 /* ~So what will you do with yourself now?~ */ GOTO 158
END

IF ~~ THEN BEGIN 158 // from: 157.0
  SAY #83278 /* ~Now that I have had my vengeance... I feel nothing. The loss of Gamaz, my brothers and sisters... the hurt is still there. You ask me what I'll do with myself... In truth, I do not know.~ [OH83278] */
  IF ~~ THEN REPLY #83279 /* ~If you need some time to yourself, I'll understand.~ */ GOTO 160
  IF ~~ THEN REPLY #83280 /* ~Stick with me, Rasaad. I'm sure we'll think of something.~ */ GOTO 159
  IF ~~ THEN REPLY #83281 /* ~I suggest you drink something stronger than anything we've ever faced, and keep drinking it until something occurs to you.~ */ GOTO 160
END

IF ~~ THEN BEGIN 159 // from: 158.1
  SAY #83282 /* ~You usually do, <CHARNAME>. You usually do.~ [OH83282] */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93985,QUEST_DONE)
~ EXIT
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93988,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 160 // from: 158.0 158.2
  SAY #83283 /* ~I do not think it would be good for me to be on my own right now.~ [OH83283] */
  IF ~~ THEN REPLY #83284 /* ~I had hoped you'd stay with me.~ */ GOTO 162
  IF ~~ THEN REPLY #83285 /* ~Then continue on with me. I'll always be able to find a use for a man of your skills.~ */ GOTO 161
  IF ~~ THEN REPLY #83286 /* ~You'll always have your goddess.~ */ GOTO 164
END

IF ~~ THEN BEGIN 161 // from: 160.1
  SAY #83287 /* ~Thank you, <CHARNAME>. I've lost much these past few years, but with you, I have the strength to carry on. The closest thing I have to a home now is at your side.~ [OH83287] */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93985,QUEST_DONE)
~ EXIT
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93988,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 162 // from: 160.0 164.0
  SAY #83288 /* ~You'd still have me? Even after all the chaos, the bloodshed...?~ [OH83288] */
  IF ~~ THEN REPLY #83289 /* ~We lead chaotic and bloody lives. It's not easy to find someone who understands that, harder still to keep them.~ */ GOTO 163
  IF ~  Gender(Player1,FEMALE)
OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN REPLY #83290 /* ~What's a little chaos and bloodshed among friends?~ */ GOTO 163
  IF ~  OR(3)
Gender(Player1,MALE)
Global("RasaadRomanceActive","GLOBAL",0)
Global("RasaadRomanceActive","GLOBAL",3)
~ THEN REPLY #83290 /* ~What's a little chaos and bloodshed among friends?~ */ GOTO 171
  IF ~~ THEN REPLY #83292 /* ~As long as I'm helping create the chaos and the blood shed belongs to someone else—why wouldn't I?~ */ GOTO 170
END

IF ~~ THEN BEGIN 163 // from: 162.0 162.1 165.0
  SAY #83293 /* ~You should never have said that, <CHARNAME>. Now you'll never be rid of me...~ [OH83293] */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93985,QUEST_DONE)
~ EXIT
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93988,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 164 // from: 160.2
  SAY #83295 /* ~But after all that's happened... will she have me?~ [OH83295] */
  IF ~~ THEN REPLY #83296 /* ~I would.~ */ GOTO 162
  IF ~  Gender(Player1,FEMALE)
OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN REPLY #83297 /* ~Can't hurt to ask her. And if she doesn't answer...? Take that as a "yes."~ */ GOTO 165
  IF ~  OR(3)
Gender(Player1,MALE)
Global("RasaadRomanceActive","GLOBAL",0)
Global("RasaadRomanceActive","GLOBAL",3)
~ THEN REPLY #83297 /* ~Can't hurt to ask her. And if she doesn't answer...? Take that as a "yes."~ */ GOTO 167
  IF ~~ THEN REPLY #83298 /* ~If she doesn't, find another.~ */ GOTO 169
END

IF ~~ THEN BEGIN 165 // from: 164.1
  SAY #83300 /* ~And you, <CHARNAME>? If I asked whether you would have me, and you didn't answer?~ [OH83300] */
  IF ~~ THEN REPLY #83301 /* ~That you could definitely take as a "yes."~ */ GOTO 163
  IF ~~ THEN REPLY #83303 /* ~Then ask again. I probably didn't hear you.~ */ GOTO 166
  IF ~~ THEN REPLY #83304 /* ~Some questions you're better off not asking.~ */ GOTO 168
END

IF ~~ THEN BEGIN 166 // from: 165.1
  SAY #83306 /* ~One of these days, I'll do that. See if I don't.~ [OH83306] */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93985,QUEST_DONE)
~ EXIT
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93988,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 167 // from: 164.2
  SAY #83307 /* ~I will do as you suggest, <CHARNAME>. You haven't always steered me in the direction I wanted to go, but you always managed to take me where I needed to be.~ [OH83307] */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93985,QUEST_DONE)
~ EXIT
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93988,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 168 // from: 165.2
  SAY #83309 /* ~Indeed. Some endings—like today's—can be endured. And some are better off avoided.~ [OH83309] */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93985,QUEST_DONE)
~ EXIT
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93988,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 169 // from: 164.3
  SAY #83310 /* ~I'll pretend I didn't hear that, <CHARNAME>—and pray that she didn't, either.~ [OH83310] */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93985,QUEST_DONE)
~ EXIT
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93988,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 170 // from: 162.3
  SAY #83312 /* ~I could answer that question, and perhaps someday I will. For now, though, I believe I'll stay silent and simply enjoy your company.~ [OH83312] */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93985,QUEST_DONE)
~ EXIT
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93988,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 171 // from: 162.2
  SAY #83313 /* ~Someday, <CHARNAME>, you and I are going to need to sit down and discuss your definition of "little."~ [OH83313] */
  IF ~  OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93985,QUEST_DONE)
~ EXIT
  IF ~  !Global("RasaadRomanceActive","GLOBAL",1)
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",26)
AddexperienceParty(20000)
AddJournalEntry(93988,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 172 // from:
  SAY #85123 /* ~I am concerned, <CHARNAME>.~ [OH85123] */
  IF ~~ THEN REPLY #85124 /* ~Concerned, Rasaad? About what?~ */ GOTO 178
  IF ~~ THEN REPLY #85125 /* ~All things considered, I can't say I blame you.~ */ GOTO 173
  IF ~~ THEN REPLY #85126 /* ~Would that this surprised me.~ */ GOTO 173
END

IF ~~ THEN BEGIN 173 // from: 172.1 172.2 178.0
  SAY #85127 /* ~The direction you are headed is fraught with danger—not just physically, but morally.~ [OH85127] */
  IF ~~ THEN REPLY #85128 /* ~I know you're right. I'll do what I can to steer myself in a less... unsavory direction.~ */ GOTO 177
  IF ~~ THEN REPLY #85129 /* ~I'm primarily concerned about the physical.~ */ GOTO 174
  IF ~~ THEN REPLY #85130 /* ~You are troubled by the morality of my actions?~ */ GOTO 176
END

IF ~~ THEN BEGIN 174 // from: 173.1
  SAY #85131 /* ~I know it, and that is why I wish to caution you. I cannot countenance some of the things I have witnessed in your company.~ [OH85131] */
  IF ~~ THEN REPLY #85132 /* ~You are a moral anchor in these troubled times, my friend. I will do what I can to make things more comfortable for you going forward.~ */ GOTO 177
  IF ~~ THEN REPLY #85133 /* ~You're not the only one having difficulty, Rasaad. I'll do what I can to ensure things get better going forward.~ */ GOTO 177
  IF ~~ THEN REPLY #85134 /* ~If you've a problem with it, perhaps it would be best if you left my company.~ */ GOTO 175
END

IF ~~ THEN BEGIN 175 // from: 174.2 176.2
  SAY #85135 /* ~If that is your wish, I shall abide by it. Fare thee well, <CHARNAME>.~ [OH85135] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 176 // from: 173.2
  SAY #85136 /* ~I cannot countenance some of the things I have witnessed in your company.~ [OH85136] */
  IF ~~ THEN REPLY #85137 /* ~I am truly sorry to hear that. I can make no promises, but I will see what I can do to ensure your comfort going forward—if not with events themselves, at least with my response to them.~ */ GOTO 177
  IF ~~ THEN REPLY #85138 /* ~Things have been pretty grim of late. I cannot promise they'll get better, but I will do what I can to improve things.~ */ GOTO 177
  IF ~~ THEN REPLY #85139 /* ~If you've a problem with it, perhaps it would be best if you left my company.~ */ GOTO 175
END

IF ~~ THEN BEGIN 177 // from: 173.0 174.0 174.1 176.0 176.1
  SAY #85140 /* ~I can ask for no more. Thank you, <CHARNAME>.~ [OH85140] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 178 // from: 172.0
  SAY #85141 /* ~The path you're on of late worries me.~ [OH85141] */
  IF ~~ THEN GOTO 173
END

IF ~~ THEN BEGIN 179 // from:
  SAY #85142 /* ~I must have words with you, <CHARNAME>.~ [OH85142] */
  IF ~~ THEN REPLY #85143 /* ~Of course, Rasaad. What can I do for you?~ */ GOTO 180
  IF ~~ THEN REPLY #85144 /* ~Must you? Really?~ */ GOTO 183
  IF ~~ THEN REPLY #85145 /* ~Sounds serious.~ */ GOTO 181
END

IF ~~ THEN BEGIN 180 // from: 179.0
  SAY #85146 /* ~You can alter course, drastically and immediately.~ [OH85146] */
  IF ~~ THEN REPLY #85147 /* ~What are you suggesting?~ */ GOTO 181
  IF ~~ THEN REPLY #85148 /* ~Why would I want to do that?~ */ GOTO 181
  IF ~~ THEN REPLY #85149 /* ~I shan't be doing that.~ */ GOTO 184
END

IF ~~ THEN BEGIN 181 // from: 179.2 180.0 180.1 183.0
  SAY #85150 /* ~The path I walk is more than dark enough as it is. Bloodshed and chaos seem unavoidable in your company.~ [OH85150] */
  IF ~~ THEN REPLY #85151 /* ~It has been a rough several years. I wish I could promise you things would change, but...~ */ GOTO 184
  IF ~~ THEN REPLY #85152 /* ~Really? You think I'M the one attracting chaos and bloodshed?~ */ GOTO 185
  IF ~~ THEN REPLY #85153 /* ~I'm hardly the only one whose wake is littered with carnage and destruction, Rasaad.~ */ GOTO 182
END

IF ~~ THEN BEGIN 182 // from: 181.2
  SAY #85154 /* ~Nevertheless, <CHARNAME>, this is where we must part ways.~ [OH85154] */
  IF ~~ THEN REPLY #85155 /* ~If that is your wish. Farewell, Rasaad yn Bashir.~ */ EXIT
  IF ~~ THEN REPLY #85156 /* ~I am sorry to hear it... and now I'm over it. Have a good life, Rasaad.~ */ EXIT
  IF ~~ THEN REPLY #85157 /* ~Go then. I've no use for mewling babes who cry at the first sight of blood.~ */ EXIT
END

IF ~~ THEN BEGIN 183 // from: 179.1
  SAY #85158 /* ~I fear you've left me with little choice.~ [OH85158] */
  IF ~~ THEN GOTO 181
END

IF ~~ THEN BEGIN 184 // from: 180.2 181.0
  SAY #85159 /* ~I feared as much. This is where we must part ways.~ [OH85159] */
  IF ~~ THEN REPLY #85160 /* ~If that is your wish. Farewell, Rasaad yn Bashir.~ */ EXIT
  IF ~~ THEN REPLY #85161 /* ~I am sorry to hear it... and now I'm over it. Have a good life, Rasaad.~ */ EXIT
  IF ~~ THEN REPLY #85162 /* ~Go then. I've no use for mewling babes who cry at the first sight of blood.~ */ EXIT
END

IF ~~ THEN BEGIN 185 // from: 181.1
  SAY #85163 /* ~I fear so. Fare thee well, <CHARNAME>.~ [OH85163] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 186 // from:
  SAY #84875 /* ~Alorgoth! He's here.~ [OH84875] */
  IF ~~ THEN EXTERN ~OHRBRAIT~ 3
END

IF ~~ THEN BEGIN 187 // from:
  SAY #84886 /* ~Die for your dread master!~ [OH84886] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 188 // from:
  SAY #84913 /* ~You die for shadows, mercenary!~ [OH84913] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 189 // from:
  SAY #84929 /* ~Truly, <CHARNAME>. Even I know better than to answer such a question thus.~ [OH84929] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 190 // from:
  SAY #84718 /* ~Stop toying with the man, <CHARNAME>. We've serious matters to attend to.~ [OH84718] */
  IF ~~ THEN DO ~ActionOverride("ohrtallu",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 191 // from:
  SAY #84745 /* ~We've no time for pleasantries. Please, forgive me.~ [OH84745] */
  IF ~~ THEN DO ~ActionOverride("ohrtallu",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 192 // from:
  SAY #82789 /* ~Die as my brother died, Dark Moon worm!~ [OH82789] */
  IF ~~ THEN EXTERN ~OHRSHANI~ 4
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 20
END

IF ~~ THEN BEGIN 193 // from:
  SAY #82716 /* ~For my fallen brethren!~ [OH82716] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 5
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSC25J~ 15
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORN25J~ 3
END

IF ~~ THEN BEGIN 194 // from:
  SAY #82906 /* ~Look at this, <CHARNAME>. Is there no end to the degradations Alorgoth will see his victims endure?~ [OH82906] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 195 // from:
  SAY #82940 /* ~The Dark Moon shall fall, as surely as you're about to!~ [OH82940] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 196 // from:
  SAY #82778 /* ~Where is Alorgoth, dog?~ [OH82778] */
  IF ~~ THEN EXTERN ~OHRSEPHO~ 1
END

IF ~~ THEN BEGIN 197 // from:
  SAY #82699 /* ~Die as your master will die, dog!~ [OH82699] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 198 // from:
  SAY #82678 /* ~And I am Rasaad yn Bashir.~ [OH82678] */
  IF ~~ THEN EXTERN ~OHRSBG~ 1
END

IF ~~ THEN BEGIN 199 // from:
  SAY #82681 /* ~Pray to Shar, minion of Alorgoth. But do it quickly, for you've precious little time left.~ [OH82681] */
  IF ~~ THEN DO ~SetGlobal("ohr_attack_bridge","oh4200",1)
~ EXIT
END

IF ~~ THEN BEGIN 200 // from:
  SAY #82682 /* ~My name is Rasaad yn Bashir.~ [OH82682] */
  IF ~~ THEN EXTERN ~OHRSBG~ 1
END

IF ~~ THEN BEGIN 201 // from:
  SAY #82137 /* ~We cannot turn back now, <CHARNAME>. Yonder mountain holds my last hope of tracking Alorgoth.~ [OH82137] */
  IF ~~ THEN EXTERN ~OHRROLF~ 2
END

IF ~~ THEN BEGIN 202 // from:
  SAY #82556 /* ~This is for my fallen brethren!~ [OH82556] */
  IF ~~ THEN EXTERN ~OHRRAZVA~ 1
END

IF ~~ THEN BEGIN 203 // from:
  SAY #82566 /* ~You'll rue the day you encountered my hands, Sharran!~ [OH82566] */
  IF ~~ THEN EXTERN ~OHRRAZVA~ 1
END

IF ~~ THEN BEGIN 204 // from:
  SAY #82567 /* ~Die for your Dark Moon, villain!~ [OH82567] */
  IF ~~ THEN EXTERN ~OHRRAZVA~ 5
END

IF ~~ THEN BEGIN 205 // from:
  SAY #82568 /* ~<CHARNAME>, no! We can't just leave...~ [OH82568] */
  IF ~~ THEN EXTERN ~OHRRAZVA~ 4
END

IF ~~ THEN BEGIN 206 // from:
  SAY #82578 /* ~<CHARNAME>, no. We cannot abandon the dwarves.~ [OH82578] */
  IF ~~ THEN EXTERN ~OHRRAZVA~ 11
END

IF ~~ THEN BEGIN 207 // from:
  SAY #82901 /* ~Die, dogs!~ [OH82901] */
  IF ~~ THEN EXTERN ~OHRSHM9~ 0
  IF ~  Dead("OHRSHM9")
~ THEN DO ~SetGlobalTimer("OHR_TOB_SHRN_ALARM_DELAY","LOCALS",18)
Shout(151)
ActionOverride("OHROVS9",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 208 // from:
  SAY #82672 /* ~Die, worshipper of the Dark Moon!~ [OH82672] */
  IF ~~ THEN EXTERN ~OHROVS2~ 2
END

IF ~~ THEN BEGIN 209 // from:
  SAY #82969 /* ~Fall as your master will fall!~ [OH82969] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM_2","OH4220",1)
SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 210 // from:
  SAY #82995 /* ~We should not have let the overseers go. That mercy will come back to haunt us.~ [OH82995] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 22
END

IF ~~ THEN BEGIN 211 // from:
  SAY #83006 /* ~We seek Alorgoth. Do you know where he is?~ [OH83006] */
  IF ~~ THEN EXTERN ~OHRHALDO~ 2
END

IF ~~ THEN BEGIN 212 // from:
  SAY #82840 /* ~Listen to those screams, <CHARNAME>. What sort of hell does Alorgoth force these people to endure?~ [OH82840] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 213 // from:
  SAY #82846 /* ~Die, torturer!~ [OH82846] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(93963,INFO)
PlaySound("ALARM1")
~ EXIT
END

IF WEIGHT #19 /* Triggers after states #: 241 even though they appear after this state */
~  Global("OHR_TORTURE_TALK","LOCALS",1)
~ THEN BEGIN 214 // from:
  SAY #82862 /* ~The dwarf is dead. Another life crushed beneath Alorgoth's heel. We must end this, <CHARNAME>.~ [OH82862] */
  IF ~~ THEN DO ~SetGlobal("OHR_TORTURE_TALK","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 215 // from:
  SAY #82283 /* ~What has happened here?~ [OH82283] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 10
END

IF ~~ THEN BEGIN 216 // from:
  SAY #82288 /* ~Some Sharrans are going to become very well acquainted with my knuckles. Soon.~ [OH82288] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 29
END

IF ~~ THEN BEGIN 217 // from:
  SAY #82293 /* ~You know full well why we are here, <CHARNAME>. Meems, tell us what you know about the Sharrans' activities.~ [OH82293] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 20
END

IF ~~ THEN BEGIN 218 // from:
  SAY #82439 /* ~These people need our help, <CHARNAME>. Have we sunk to the point of extortion?~ [OH82439] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 64
END

IF ~~ THEN BEGIN 219 // from:
  SAY #82441 /* ~Alorgoth and his servants will pay for their crimes.~ [OH82441] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 71
END

IF ~~ THEN BEGIN 220 // from:
  SAY #82455 /* ~Whatever Alorgoth is up to in there, we've got to put an end to it!~ [OH82455] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 79
END

IF ~~ THEN BEGIN 221 // from:
  SAY #82456 /* ~Such evil cannot go unchallenged.~ [OH82456] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 78
END

IF ~~ THEN BEGIN 222 // from:
  SAY #82478 /* ~<CHARNAME>, no. We cannot abandon these people in their hour of need.~ [OH82478] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 70
END

IF ~~ THEN BEGIN 223 // from:
  SAY #82499 /* ~At last, the chance to avenge my fallen brethren is at hand.~ [OH82499] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 94
END

IF ~~ THEN BEGIN 224 // from:
  SAY #82500 /* ~Ignore my friend, Meems. It amuses <PRO_HIMHER> to dwell on the bleak.~ [OH82500] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 94
END

IF ~~ THEN BEGIN 225 // from:
  SAY #84623 /* ~One step closer to Alorgoth...~ [OH84623] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 226 // from:
  SAY #84688 /* ~Soon. Very soon.~ [OH84688] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 129
END

IF ~~ THEN BEGIN 227 // from:
  SAY #82905 /* ~ALORGOTH! Your end is at hand!~ [OH82905] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 228 // from:
  SAY #82189 /* ~<CHARNAME>, no! This may be my last chance to find Alorgoth.~ [OH82189] */
  IF ~~ THEN EXTERN ~OHRLEMP~ 20
END

IF ~~ THEN BEGIN 229 // from:
  SAY #82191 /* ~In more ways than one. He killed my brother.~ [OH82191] */
  IF ~~ THEN EXTERN ~OHRLEMP~ 21
END

IF ~~ THEN BEGIN 230 // from:
  SAY #82748 /* ~We need everyone we can get if we're to drive the Sharrans out of Deepstone.~ [OH82748] */
  IF ~~ THEN EXTERN ~OHRKILLI~ 6
END

IF ~~ THEN BEGIN 231 // from:
  SAY #82730 /* ~Don't listen to them. <CHARNAME> wouldn't be here if they didn't believe we could triumph over Alorgoth and his minions.~ [OH82730] */
  IF ~~ THEN EXTERN ~OHRKILLI~ 0
END

IF ~~ THEN BEGIN 232 // from:
  SAY #82731 /* ~The minions of the Dark Moon will pay for what they've done here.~ [OH82731] */
  IF ~~ THEN EXTERN ~OHRKILLI~ 0
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 24
END

IF ~~ THEN BEGIN 233 // from:
  SAY #82812 /* ~You'll feel my wrath first, Sharran!~ [OH82812] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 234 // from:
  SAY #84864 /* ~And they are not alone.~ [OH84864] */
  IF ~~ THEN EXTERN ~OHRDANYS~ 1
END

IF ~~ THEN BEGIN 235 // from:
  SAY #84868 /* ~And you honor me, my friend.~ [OH84868] */
  IF ~~ THEN EXTERN ~OHRDANYS~ 1
END

IF ~~ THEN BEGIN 236 // from:
  SAY #82603 /* ~Not so far as you may think.~ [OH82603] */
  IF ~~ THEN EXTERN ~OHRCUDDY~ 20
END

IF ~~ THEN BEGIN 237 // from:
  SAY #82616 /* ~Catching Alorgoth off-guard is worth the risk.~ [OH82616] */
  IF ~~ THEN EXTERN ~OHRCUDDY~ 25
END

IF ~~ THEN BEGIN 238 // from:
  SAY #82621 /* ~Alorgoth would rather stab you in the back than in the heart.~ [OH82621] */
  IF ~~ THEN EXTERN ~OHRCUDDY~ 25
END

IF ~~ THEN BEGIN 239 // from:
  SAY #98908 /* ~I yield.~ */
  IF ~~ THEN EXTERN ~SAREV25J~ 17
END

IF ~~ THEN BEGIN 240 // from: 243.0
  SAY #98910 /* ~Never!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_sarevok25","GLOBAL",2)
~ EXIT
END

IF WEIGHT #0 ~  !Global("OHR_sarevok25","GLOBAL",0)
!Global("OHR_sarevok25","GLOBAL",4)
Dead("sarevok")
~ THEN BEGIN 241 // from:
  SAY #98912 /* ~I did not want this to happen, <CHARNAME>. But I could not let his insults go unanswered.~ */
  IF ~~ THEN REPLY #98913 /* ~You did the right thing.~ */ DO ~SetGlobal("OHR_sarevok25","GLOBAL",4)
JoinParty()
~ EXIT
  IF ~  AreaCheck("AR4500")
~ THEN REPLY #98914 /* ~This is intolerable. Back to the pocket plane with you.~ */ DO ~SetLeavePartyDialogueFile()
SetGlobal("OHR_sarevok25","GLOBAL",4)
SetGlobal("OHR_KickedOut","LOCALS",1)
MoveToPointNoInterrupt([2260.1239])
Face(SWW)
~ EXIT
  IF ~  !AreaCheck("AR4500")
!AreaCheck("AR4000")
!AreaCheck("AR6200")
~ THEN REPLY #98914 /* ~This is intolerable. Back to the pocket plane with you.~ */ DO ~SetLeavePartyDialogueFile()
SetGlobal("OHR_sarevok25","GLOBAL",4)
SetGlobal("OHR_KickedOut","LOCALS",1)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[2260.1239],SWW)
~ EXIT
  IF ~~ THEN REPLY #98915 /* ~I'll see you dead for this, monk.~ */ GOTO 242
END

IF ~~ THEN BEGIN 242 // from: 241.3
  SAY #98916 /* ~Then this is how it must be!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_sarevok25","GLOBAL",4)
Enemy()
ChangeAIScript("CMONK20B",CLASS)
~ EXIT
END

IF ~~ THEN BEGIN 243 // from:
  SAY #98920 /* ~I'll not yield to you, Sarevok.~ */
  IF ~~ THEN GOTO 240
END

IF WEIGHT #20 ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 244 // from:
  SAY #92227 /* ~It was a harrowing experience—and a humbling one.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYG25J~ 27
  IF ~  IfValidForPartyDialogue("nalia")
~ THEN EXTERN ~NALIA25J~ 14
  IF ~  IfValidForPartyDialogue("mazzy")
~ THEN EXTERN ~MAZZY25J~ 13
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGA25J~ 26
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 18
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~JAHEI25J~ 49
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN EXTERN ~EDWIN25J~ 14
  IF ~  IfValidForPartyDialogue("cernd")
~ THEN EXTERN ~CERND25J~ 9
  IF ~  IfValidForPartyDialogue("aerie")
~ THEN EXTERN ~AERIE25J~ 37
  IF ~  IfValidForPartyDialogue("imoen2")
~ THEN EXTERN ~IMOEN25J~ 37
END

IF WEIGHT #21 ~  Global("OHH_hexxatdeadcomments","GLOBAL",1)
~ THEN BEGIN 245 // from:
  SAY #86291 /* ~She died as she lived, always following her own path. We should all have such clarity of vision and purpose.~ [OH86291] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatdeadcomments","GLOBAL",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORN25J~ 223
END

IF ~~ THEN BEGIN 246 // from:
  SAY #102318 /* ~It seems love wins out after all.~ */
  IF ~True()~ THEN EXTERN ~HGNYA01~ 30
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 7
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 18
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 7
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 13
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 315
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 42
END

IF ~~ THEN BEGIN 247 // from:
  SAY #102318 /* ~It seems love wins out after all.~ */
  IF ~True()~ THEN EXTERN ~HGNYA01~ 30
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 7
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 18
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 7
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 13
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 316
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 43
END

IF ~~ THEN BEGIN 248 // from:
  SAY #102323 /* ~What next? Shall I invite Alorgoth to join me on my quest?~ */
  IF ~True()~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~KELDO25J~ 5
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~HAERD25J~ 6
  IF ~IsValidForPartyDialog("Jaheira")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~JAHEI25J~ 30
  IF ~IsValidForPartyDialog("Valygar")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~VALYG25J~ 15
END

IF ~~ THEN BEGIN 249 // from:
  SAY #102323 /* ~What next? Shall I invite Alorgoth to join me on my quest?~ */
  IF ~True()~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~KELDO25J~ 5
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~HAERD25J~ 6
  IF ~IsValidForPartyDialog("Jaheira")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~JAHEI25J~ 30
  IF ~IsValidForPartyDialog("Valygar")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~VALYG25J~ 15
END

IF ~~ THEN BEGIN 250 // from:
  SAY #102323 /* ~What next? Shall I invite Alorgoth to join me on my quest?~ */
  IF ~True()~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~KELDO25J~ 5
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~HAERD25J~ 6
  IF ~IsValidForPartyDialog("Jaheira")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~JAHEI25J~ 30
  IF ~IsValidForPartyDialog("Valygar")~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~VALYG25J~ 15
END

IF ~~ THEN BEGIN 251 // from:
  SAY #102386 /* ~Is there no way to resolve this amicably, Balthazar?~ */
  IF ~~ THEN EXTERN ~BALTH~ 32
END
