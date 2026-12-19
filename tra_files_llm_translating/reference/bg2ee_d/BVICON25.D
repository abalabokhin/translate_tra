// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BVICON25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BVICON25~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #68577 /* ~Such as an overwhelming desire to crush the skull of overinquisitive iblith? Why, yes... the urge comes and goes.~ [VICO2520] */
  IF ~~ THEN EXTERN ~BCERND25~ 47
END

IF ~~ THEN BEGIN 1 // from:
  SAY #68579 /* ~I have lost my resistance to handsome males, druid. Has anyone told you how manly you are? Come closer, Cernd... let us explore this thought further.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 48
END

IF ~~ THEN BEGIN 2 // from:
  SAY #68581 /* ~I know all manner of secrets related to biology, jaluk.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 49
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68583 /* ~Coward.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 50
END

IF WEIGHT #9 /* Triggers after states #: 164 149 125 110 97 83 66 54 38 even though they appear after this state */
~InParty("HaerDalis")
See("HaerDalis")
!StateCheck("HaerDalis",STATE_SLEEPING)
Global("ExpBviconia1","LOCALS",0)~ THEN BEGIN 4 // from:
  SAY #68602 /* ~I feel your eyes roving over me, tiefling. Do you see something you desire?~ [VICO2512] */
  IF ~~ THEN DO ~SetGlobal("ExpBviconia1","LOCALS",1)~ EXTERN ~BHAERD25~ 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #68603 /* ~No doubt, my smooth-tongued bard. Yet I chose to put my talents to a greater purpose.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68605 /* ~In drow society, we have no use for the theater. We act and dissemble to advance our station. An unconvincing performance ends not with boos and catcalls, but with slow and painful death.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 9
END

IF WEIGHT #10 /* Triggers after states #: 164 149 125 110 97 83 66 54 38 even though they appear after this state */
~InParty("Korgan")
See("Korgan")
!StateCheck("Korgan",STATE_SLEEPING)
Global("ExpBviconia2","LOCALS",0)~ THEN BEGIN 7 // from:
  SAY #68871 /* ~By the grace of Shar, what is that foul stench? *gag* Korgan, could you not have the decency to stand downwind of me?~ [VICO2513] */
  IF ~~ THEN DO ~SetGlobal("ExpBviconia2","LOCALS",1)~ EXTERN ~BKORGA25~ 44
END

IF ~~ THEN BEGIN 8 // from:
  SAY #68876 /* ~Toss your idle threats elsewhere, hargluk. I tolerate your presence for the same reason my kin tolerate your kind in the Underdark... you are a useful servant. But servants are easy to replace.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 46
END

IF ~~ THEN BEGIN 9 // from:
  SAY #68878 /* ~And I, Edwin, have grown no more appreciative of the sound of your voice since the day I first encountered its nasal whine.~ [VICO2519] */
  IF ~~ THEN EXTERN ~BEDWIN25~ 22
END

IF ~~ THEN BEGIN 10 // from:
  SAY #68885 /* ~Walk away, Edwin, I am in no mood for you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #68895 /* ~And why have you not already done so, Korgan? Like all your kind, you lack the courage to act when you fear the consequences of failure. That is why the drow use your kin as slaves.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #68899 /* ~Ah... the wind has shifted. I now have no reason to continue this discussion, dwarf.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 48
END

IF ~~ THEN BEGIN 13 // from:
  SAY #68900 /* ~Yes, Korgan... it is.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 164 149 125 110 97 83 66 54 38 even though they appear after this state */
~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)
Global("ExpBviconia3","LOCALS",0)~ THEN BEGIN 14 // from:
  SAY #68949 /* ~Jan. While I would be tempted to let the situation play itself out, perhaps it is best if I warn you now.~ [VICO2514] */
  IF ~~ THEN DO ~SetGlobal("ExpBviconia3","LOCALS",1)~ EXTERN ~BJAN25~ 77
END

IF ~~ THEN BEGIN 15 // from:
  SAY #68952 /* ~You have a venomous spider on your neck. A lovely creature, known to cause an agonizing, bloodcurdling death within moments of injecting its nerve poison.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 78
END

IF ~~ THEN BEGIN 16 // from:
  SAY #68960 /* ~Oh, look. There it goes down the back of your shirt.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 79
END

IF ~~ THEN BEGIN 17 // from:
  SAY #68967 /* ~I wouldn't squirm about so much, you foolish jaluk. You're likely to anger it, and I have no spells that can counteract its particular poison.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 80
END

IF ~~ THEN BEGIN 18 // from:
  SAY #68970 /* ~Did I not try to tell you? No doubt it is sinking its fangs into your gamey flesh as we speak.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 81
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68973 /* ~Ha ha! Sometimes life has its little rewards. Even for the drow.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 83
END

IF ~~ THEN BEGIN 20 // from:
  SAY #68975 /* ~All right, now I'm leaving.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 /* Triggers after states #: 164 149 125 110 97 83 66 54 38 even though they appear after this state */
~InParty("Sarevok")
See("Sarevok")
!StateCheck("Sarevok",STATE_SLEEPING)
Global("ExpBviconia3","LOCALS",0)~ THEN BEGIN 21 // from:
  SAY #69091 /* ~Sarevok, may I share a whispered word with you?~ [VICO2515] */
  IF ~~ THEN DO ~SetGlobal("ExpBviconia3","LOCALS",1)~ EXTERN ~BSAREV25~ 59
END

IF ~~ THEN BEGIN 22 // from:
  SAY #69093 /* ~I miss the customs of my homeland, like the breaking in of new pleasure slaves. The largest and strongest were the hardest to break, but they were the most rewarding. Sarevok, I find your great size... intriguing.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 60
END

IF ~~ THEN BEGIN 23 // from:
  SAY #69095 /* ~That does not repulse me as you might imagine. We drow are ever eager to broaden our... experiences.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 61
END

IF ~~ THEN BEGIN 24 // from:
  SAY #69126 /* ~Cowards everywhere I turn! If you find your courage, Sarevok, seek me out. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 /* Triggers after states #: 164 149 125 110 97 83 66 54 38 even though they appear after this state */
~InParty("Imoen2")
See("Imoen2")
!StateCheck("Imoen2",STATE_SLEEPING)
Global("ExpBviconia5","LOCALS",0)~ THEN BEGIN 25 // from:
  SAY #69196 /* ~I am curious over something, Imoen. Your sibling saved you from imprisonment and restored your soul. Yet for all this, you have never shown proper gratitude. Why is that?~ [VICO2516] */
  IF ~~ THEN DO ~SetGlobal("ExpBviconia5","LOCALS",1)~ EXTERN ~BIMOEN25~ 105
END

IF ~~ THEN BEGIN 26 // from:
  SAY #69198 /* ~You owe <CHARNAME> your entire being. You should, at the very least, act as <PRO_HISHER> personal slave. Cater to <PRO_HISHER> every whim.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 106
END

IF ~~ THEN BEGIN 27 // from:
  SAY #69200 /* ~Your common parent is a god. This hardly counts towards any sort of common genetic bond, and it's even less of a reason to shirk what you owe <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 107
END

IF ~~ THEN BEGIN 28 // from:
  SAY #69203 /* ~Well, that would be a start.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 109
END

IF ~~ THEN BEGIN 29 // from:
  SAY #69205 /* ~I... I would. I love <PRO_HIMHER>, and you know this weakness of mine exists. Perhaps it is good that we have... something... in common, no? But enough of your mewling... let us be off.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #69206 /* ~I... that was not the question, elg'caress. I support <CHARNAME> and always have, and I will not have you question me. Let us be off.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #14 /* Triggers after states #: 164 149 125 110 97 83 66 54 38 even though they appear after this state */
~InParty("Sarevok")
See("Sarevok")
!StateCheck("Sarevok",STATE_SLEEPING)
Global("ExpBviconia5","LOCALS",0)~ THEN BEGIN 31 // from:
  SAY #69235 /* ~Sarevok, have you had the opportunity to consider my earlier offer? Untold pleasures await you if you would but submit to me.~ [VICO2517] */
  IF ~~ THEN DO ~SetGlobal("ExpBviconia5","LOCALS",1)~ EXTERN ~BSAREV25~ 80
END

IF ~~ THEN BEGIN 32 // from:
  SAY #69238 /* ~A pity your manhood is so lacking. I am a cruel mistress, but my slaves always found their subjugation to be most satisfying to their own physical desires as well.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 81
END

IF ~~ THEN BEGIN 33 // from:
  SAY #69239 /* ~Then you are of no further interest to me, rivvil... though I suspect your dreams will be filled with dark imaginings of the hedonistic pleasures you have denied yourself. But even your dreams will be but a pale shadow of my true decadence.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 82
END

IF WEIGHT #15 /* Triggers after states #: 164 149 125 110 97 83 66 54 38 even though they appear after this state */
~InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
Global("ExpBviconia6","LOCALS",0)~ THEN BEGIN 34 // from:
  SAY #69240 /* ~Minsc, I am finding myself unable to deny your effectiveness in battle.~ [VICO2518] */
  IF ~~ THEN DO ~SetGlobal("ExpBviconia6","LOCALS",1)~ EXTERN ~BMINSC25~ 38
END

IF ~~ THEN BEGIN 35 // from:
  SAY #69242 /* ~Oh, it was, and your response is the reason for my query. Just how old is Boo?~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 39
END

IF ~~ THEN BEGIN 36 // from:
  SAY #69244 /* ~So he has exceeded the normal lifespan of a normal rodent of his type?~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 40
END

IF ~~ THEN BEGIN 37 // from:
  SAY #69247 /* ~Perhaps he bears examining. Some form of exploratory dissection. It was an art in my homeland.~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 41
END

IF WEIGHT #0 ~Global("ViconiaRomanceActive","GLOBAL",2)
Global("ExpLoveTalk","LOCALS",2)
~ THEN BEGIN 38 // from:
  SAY #69546 /* ~I was foolish and naive, a waela jalil. I should have left when I had the chance.~ [VICO2502] */
  IF ~~ THEN REPLY #69550 /* ~What are you talking about?~ */ GOTO 39
  IF ~~ THEN REPLY #69551 /* ~What's the problem now, Viconia?~ */ GOTO 39
  IF ~~ THEN REPLY #69552 /* ~Are you not happy here?~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0 38.1 38.2
  SAY #69553 /* ~I speak of my attempt to leave your presence when I realized our... attraction... bode only ill for the future. I allowed you to convince me to stay when I knew better.~ */
  IF ~~ THEN REPLY #69554 /* ~I needed you, Viconia. And I still do.~ */ GOTO 40
  IF ~~ THEN REPLY #69555 /* ~You have changed your mind on staying?~ */ GOTO 41
  IF ~~ THEN REPLY #69556 /* ~You're free to go if you like, Viconia.~ */ GOTO 43
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #69557 /* ~Perhaps you can make use of me, but I truly doubt you are so weak as to actually need me, <CHARNAME>. You may have an attachment, but that is all.~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 39.1 40.0
  SAY #69559 /* ~Before we descended into Hell, I spoke to you of my... continued feelings, of my doubt that a future between us was impossible. I said that perhaps we could speak of this again once you had regained your soul.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #69561 /* ~And you have... Irenicus is dead, and you are whole once again. But your quest is never truly over, is it? Your future is constantly in question, and so would ours be. Perhaps it is time for me to leave.~ */
  IF ~~ THEN REPLY #69564 /* ~Why do you want to go now, of all times?~ */ GOTO 44
  IF ~~ THEN REPLY #69566 /* ~If that's what you truly want to do, then I can't stop you.~ */ GOTO 44
  IF ~~ THEN REPLY #69567 /* ~No, don't go, Viconia. I love you too much to lose you forever.~ */ GOTO 46
  IF ~~ THEN REPLY #69568 /* ~Fine. Abandon me. Good riddance.~ */ GOTO 47
END

IF ~~ THEN BEGIN 43 // from: 39.2
  SAY #69570 /* ~Perhaps I should... if you've no objection, of course.~ */
  IF ~~ THEN REPLY #69574 /* ~Why are you bringing this up?~ */ GOTO 44
  IF ~~ THEN REPLY #69575 /* ~Yes, fine, go.~ */ GOTO 47
END

IF ~~ THEN BEGIN 44 // from: 42.0 42.1 43.0 47.1
  SAY #69594 /* ~I am finding it... increasingly difficult to travel by your side, <CHARNAME>, and still remember the reasons that we are not together. I yearn to touch you, even if I should not.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0 46.0
  SAY #69603 /* ~This is a weakness within me. A weakness that may get us both killed. So I should leave now, as I said.~ */
  IF ~~ THEN REPLY #69610 /* ~I don't think it's a weakness, Viconia.~ */ GOTO 48
  IF ~~ THEN REPLY #69611 /* ~I feel the same way, and I don't want you to leave.~ */ GOTO 48
  IF ~~ THEN REPLY #69612 /* ~I disagree. I want us to be together again.~ */ GOTO 48
  IF ~~ THEN REPLY #69613 /* ~Fine, then. Go, if that's what you want.~ */ GOTO 49
END

IF ~~ THEN BEGIN 46 // from: 42.2 47.0
  SAY #69615 /* ~That maudlin expression is exactly the reason why I should go. The longer I travel with you, the harder it is to remember the reasons why we cannot be together... as it seems I am the only one who can.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 47 // from: 42.3 43.1
  SAY #69616 /* ~Are you sure, abbil? This is your last opportunity to object.~ */
  IF ~~ THEN REPLY #69617 /* ~Of course I object! I love you, and I want you to stay!~ */ GOTO 46
  IF ~~ THEN REPLY #69618 /* ~Why do you want to leave, anyway?~ */ GOTO 44
  IF ~~ THEN REPLY #69622 /* ~Just give me your stuff, and you can go.~ */ GOTO 50
  IF ~~ THEN REPLY #69623 /* ~No, no. If this is what you want, then go.~ */ GOTO 49
END

IF ~~ THEN BEGIN 48 // from: 45.0 45.1 45.2
  SAY #69625 /* ~Of course you would say this. Tell me, then, <CHARNAME>... what purpose would be served by the two of us reuniting? I have made all my arguments to you already.~ */
  IF ~~ THEN REPLY #69628 /* ~But if you still love me, then your arguments aren't enough.~ */ GOTO 51
  IF ~~ THEN REPLY #69629 /* ~Neither of us can control the future, Viconia. But we can control the now.~ */ GOTO 51
  IF ~~ THEN REPLY #69630 /* ~Why not just do something that pleases you for once despite the consequences?~ */ GOTO 51
  IF ~~ THEN REPLY #69632 /* ~I don't know. I can't refute your arguments, Viconia.~ */ GOTO 49
  IF ~~ THEN REPLY #69633 /* ~I guess nothing would be served. Perhaps you should go after all.~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 45.3 47.3 48.3 48.4 52.2
  SAY #69638 /* ~Then there is nothing more to be said, my ssinssrigg. I wish you well in your destiny. If we are fortunate... perhaps we shall meet again.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
LeaveParty()
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 50 // from: 47.2
  SAY #69640 /* ~I have earned what I carry, and I shall take it with me. I wish you well in your future, my ssinssrigg. Perhaps we shall meet again; who knows?~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
LeaveParty()
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 51 // from: 48.0 48.1 48.2
  SAY #69645 /* ~*sigh* Then... despite the idiocy of doing so, I... I would wish to be with you again, <CHARNAME>. I miss you. I miss being close to you and feeling your flesh against mine.~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #69649 /* ~Let us throw caution to the wind, then, if that is what you wish. You are no ordinary <PRO_MANWOMAN>, <CHARNAME>... and I will bear the consequences if you will.~ */
  IF ~~ THEN REPLY #69656 /* ~I would like that.~ */ GOTO 53
  IF ~~ THEN REPLY #69657 /* ~You are no ordinary woman, Viconia... by far. And I would love for us to be together again.~ */ GOTO 53
  IF ~~ THEN REPLY #69660 /* ~No. No, I think you were right the first time. This won't work out.~ */ GOTO 49
END

IF ~~ THEN BEGIN 53 // from: 52.0 52.1
  SAY #69661 /* ~Then let us continue on the journey towards your destiny, my mrann d'ssinss. It will be good for us to be together again, striving as one against your enemies!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("ViconiaRomanceActive","GLOBAL",2)
Global("ExpLoveTalk","LOCALS",4)~ THEN BEGIN 54 // from:
  SAY #69669 /* ~I... was not aware that the sight of my brother would... have this effect upon me. I am ashamed that I showed such weakness! What a mooning, useless cow I have become!~ [VICO2503] */
  IF ~~ THEN REPLY #69715 /* ~Don't be so hard on yourself, Viconia.~ */ GOTO 55
  IF ~~ THEN REPLY #69716 /* ~We can't all be so strong all the time.~ */ GOTO 55
  IF ~~ THEN REPLY #69717 /* ~I'm pretty surprised at that myself.~ */ GOTO 56
  IF ~~ THEN REPLY #69718 /* ~I agree. You should have seen through that wraith's attack.~ */ GOTO 56
END

IF ~~ THEN BEGIN 55 // from: 54.0 54.1
  SAY #69721 /* ~Do not coddle me! I should have seen through that blatant attack!~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 54.2 54.3 55.0
  SAY #69727 /* ~I should have known better than to open myself up like this once again! I have become soft because of you, and now we are paying the price!~ */
  IF ~~ THEN REPLY #69729 /* ~We survived, didn't we? No harm done.~ */ GOTO 57
  IF ~~ THEN REPLY #69730 /* ~I, for one, am glad to see your feelings.~ */ GOTO 57
  IF ~~ THEN REPLY #69731 /* ~Why are you acting like this?~ */ GOTO 57
  IF ~~ THEN REPLY #69732 /* ~That's true. You should have been stronger than this.~ */ GOTO 58
END

IF ~~ THEN BEGIN 57 // from: 56.0 56.1 56.2 58.2
  SAY #69733 /* ~I am no simpering <PRO_RACE> female, <CHARNAME>. I have no built-in desire to shower my feelings upon my partner. I am strong because I am drow... because I am steel, honed to the sharpest of blades.~ */
  IF ~~ THEN REPLY #69745 /* ~You don't have to be strong by yourself, Viconia... that's why I'm here.~ */ GOTO 59
  IF ~~ THEN REPLY #69746 /* ~Your reaction to your brother isn't a form of weakness, Viconia.~ */ GOTO 60
  IF ~~ THEN REPLY #69748 /* ~Relax already. You did nothing wrong.~ */ GOTO 60
  IF ~~ THEN REPLY #69749 /* ~Well, I would prefer that you be useful to me. That's more important.~ */ GOTO 61
END

IF ~~ THEN BEGIN 58 // from: 56.3
  SAY #69738 /* ~You speak the truth. This ends now. I shall leave you, since I am of no further use.~ */
  IF ~~ THEN REPLY #69739 /* ~No, stay with me! I need your skills still.~ */ GOTO 62
  IF ~~ THEN REPLY #69740 /* ~If that's what you want to do, I can't stop you.~ */ GOTO 63
  IF ~~ THEN REPLY #69741 /* ~Why are you talking like this? What's wrong, exactly?~ */ GOTO 57
END

IF ~~ THEN BEGIN 59 // from: 57.0
  SAY #69750 /* ~I have never had to rely on others. Nor have I ever wished to.~ */
  IF ~~ THEN REPLY #69751 /* ~Well, maybe it's time to start if this is going to work out between us.~ */ GOTO 64
  IF ~~ THEN REPLY #69752 /* ~Then I guess there's no point in continuing, is there?~ */ GOTO 61
END

IF ~~ THEN BEGIN 60 // from: 57.1 57.2
  SAY #69753 /* ~It was... so difficult to see my brother again. I have not forgotten how he saved my life. I have not forgotten the closeness we shared. To think that he has suffered because of me...~ */
  IF ~~ THEN REPLY #69769 /* ~But that wasn't the truth! Any more than Gorion was.~ */ GOTO 64
  IF ~~ THEN REPLY #69771 /* ~Get over it, Viconia. It's pointless to dwell on this.~ */ GOTO 64
END

IF ~~ THEN BEGIN 61 // from: 57.3 59.1
  SAY #69772 /* ~Then we end the cause of this weakness. Our relationship, such as it is, is nothing but a hindrance.~ */
  IF ~~ THEN REPLY #69774 /* ~Fine. That works for me.~ */ GOTO 62
  IF ~~ THEN REPLY #69776 /* ~That's not necessary, Viconia. You don't have to get through this by yourself... that's what I'm here for.~ */ GOTO 64
END

IF ~~ THEN BEGIN 62 // from: 58.0 61.0
  SAY #69779 /* ~I shall stay, then... but only to battle at your side, abbil. Let us journey on.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)~ EXIT
END

IF ~~ THEN BEGIN 63 // from: 58.1
  SAY #69781 /* ~Then farewell, my ssinssrigg. I wish you success in your quest.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
LeaveParty()
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 64 // from: 59.0 60.0 60.1 61.1
  SAY #69785 /* ~Perhaps. Perhaps you speak the truth. I did confess to you that I know little of true closeness with others, did I not? I will need you to show me the way in this.~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #69786 /* ~Let us move on, then. Remaining here churns my stomach.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Global("ViconiaRomanceActive","GLOBAL",2)
Global("ExpLoveTalk","LOCALS",6)~ THEN BEGIN 66 // from:
  SAY #69791 /* ~I have been thinking about us, my mrann d'ssinss. Perhaps thinking too much. Dwelling on such things leads only to headaches and confusion, don't you agree?~ [VICO2504] */
  IF ~~ THEN REPLY #69793 /* ~I suppose so.~ */ GOTO 67
  IF ~~ THEN REPLY #69794 /* ~Absolutely. Good to see you've come around.~ */ GOTO 67
  IF ~~ THEN REPLY #69795 /* ~Not really... it's important to think these things through.~ */ GOTO 68
END

IF ~~ THEN BEGIN 67 // from: 66.0 66.1
  SAY #69848 /* ~I suppose you must have enough to muse over without me adding to your problems, even though I do so enjoy seeing you fume occasionally.~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 68 // from: 66.2
  SAY #69850 /* ~Then with all you have to think about, I am surprised you do not just curl into a little ball and contemplate things for a year or so. Ha! What a pretty sight that would make, no?~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 67.0 68.0
  SAY #69851 /* ~Since you have stopped us for the evening, then, perhaps the time has come to resume our physical relationship. I have... missed you, <CHARNAME>. And this, at least, is an arena I feel comfortable in.~ */
  IF ~~ THEN REPLY #69852 /* ~You won't hear me complaining.~ */ DO ~SetGlobal("SleptViconia3","GLOBAL",1)~ GOTO 73
  IF ~~ THEN REPLY #69853 /* ~Are you sure, Viconia?~ */ GOTO 70
  IF ~~ THEN REPLY #69854 /* ~It's about time. I was wondering how long this would take.~ */ DO ~SetGlobal("SleptViconia3","GLOBAL",1)~ GOTO 72
  IF ~~ THEN REPLY #69855 /* ~No, I don't think the time is right for this yet.~ */ GOTO 74
END

IF ~~ THEN BEGIN 70 // from: 69.1
  SAY #69861 /* ~What do you mean, "am I sure"? You know that physical intimacy does not carry the emotional baggage for me as it might for you or other surfacers.~ */
  IF ~~ THEN REPLY #69863 /* ~All right, then. Just making sure.~ */ DO ~SetGlobal("SleptViconia3","GLOBAL",1)~ GOTO 73
  IF ~~ THEN REPLY #69864 /* ~Sounds good to me, then.~ */ DO ~SetGlobal("SleptViconia3","GLOBAL",1)~ GOTO 72
  IF ~~ THEN REPLY #69865 /* ~That's just it, though... perhaps the time isn't right just yet.~ */ GOTO 74
END

IF ~~ THEN BEGIN 71 // from:
  SAY #69862 /* ~So the wingless one is pregnant? I thought she was merely becoming fat.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 155
  IF ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)~ THEN EXTERN ~BJAN25~ 95
  IF ~InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)~ THEN EXTERN ~BKELDO25~ 55
  IF ~InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)~ THEN EXTERN ~BANOME25~ 62
END

IF ~~ THEN BEGIN 72 // from: 69.2 70.1
  SAY #69866 /* ~Mmmm, yes, you have always shown enthusiasm for this part of our relationship. Let's see if you can translate that into a level of exertion that will please me, my mrann d'ssinss...~ */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 73 // from: 69.0 70.0 74.0
  SAY #69871 /* ~Good. I did not think this would be a problem, jaluk. To my people, the act of intimacy is a source only of pleasure and not cluttered with associated affections as it is elsewhere.~ */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 74 // from: 69.3 70.2
  SAY #69873 /* ~Now you confuse me, jaluk. I am tired, and I lie here willing to become intimate with you, as you so often desire, and yet you choose to pull away. Why?~ */
  IF ~~ THEN REPLY #69876 /* ~I've changed my mind. Forget what I said.~ */ DO ~SetGlobal("SleptViconia3","GLOBAL",1)~ GOTO 73
  IF ~~ THEN REPLY #69878 /* ~I don't think you're ready to resume that part of our relationship, Viconia.~ */ GOTO 75
  IF ~~ THEN REPLY #69880 /* ~I think we'd be doing it for the wrong reasons.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 75
  IF ~~ THEN REPLY #69881 /* ~If we're going to lie together again, Viconia, I want it to be right.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 75
  IF ~~ THEN REPLY #69882 /* ~Because I'm tired and not up for your acrobatics, Viconia.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 76
  IF ~~ THEN REPLY #69883 /* ~Forget it. I'm not going to get into some long discussion with you about it.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 76
END

IF ~~ THEN BEGIN 75 // from: 74.1 74.2 74.3
  SAY #69884 /* ~*sigh* Very well, I will not argue with you, wael, even if I do not fully understand. If I did not know you better, I would swear you were more fickle than an over-pampered housecat.~ */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 76 // from: 74.4 74.5
  SAY #69885 /* ~Fine. Do as you wish, iblith. I have little enough desire to argue with you, even if occasionally you are more infuriating than a kobold slave.~ */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 72.0 73.0 75.0 76.0
  SAY #69886 /* ~I do have... one question... that I would desire an answer to first, <CHARNAME>.~ */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 77.0
  SAY #69887 /* ~Why do you continue to pursue me? I am a drow. I have treated you poorly and am unfamiliar with your ways. You continue to claim interest in me despite the fact that I am no creature to love.~ */
  IF ~~ THEN REPLY #69888 /* ~I think you're wrong. You're the perfect creature to love.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 79
  IF ~~ THEN REPLY #69891 /* ~You're beautiful and sensuous... why wouldn't I desire you?~ */ GOTO 80
  IF ~~ THEN REPLY #69889 /* ~I'm not in love with a drow, I'm in love with you, Viconia.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 79
  IF ~~ THEN REPLY #69892 /* ~The sex is great, even if you are a bit harsh at times. I don't mind you at all.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 80
  IF ~~ THEN REPLY #69890 /* ~I obviously think much more of you than you do of yourself.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 79
  IF ~~ THEN REPLY #69893 /* ~It isn't as bad as you claim, Viconia. You aren't so terrible.~ */ GOTO 80
  IF ~Global("SleptViconia3","GLOBAL",1)~ THEN REPLY #69895 /* ~I'm not interested in discussing it.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 81
  IF ~Global("SleptViconia3","GLOBAL",0)~ THEN REPLY #69894 /* ~I'm not interested in discussing it.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 82
END

IF ~~ THEN BEGIN 79 // from: 78.0 78.2 78.4
  SAY #69898 /* ~Hmm. An interesting answer, jaluk. You are full of them, it seems.~ */
  IF ~Global("SleptViconia3","GLOBAL",1)~ THEN GOTO 81
  IF ~Global("SleptViconia3","GLOBAL",0)~ THEN GOTO 82
END

IF ~~ THEN BEGIN 80 // from: 78.1 78.3 78.5
  SAY #69899 /* ~Ah. I should have known you would say that, jaluk. I suppose I should not have bothered with the question.~ */
  IF ~Global("SleptViconia3","GLOBAL",1)~ THEN GOTO 81
  IF ~Global("SleptViconia3","GLOBAL",0)~ THEN GOTO 82
END

IF ~~ THEN BEGIN 81 // from: 78.6 79.0 80.0
  SAY #69900 /* ~Very well, then. Let us get our coupling completed then, shall we? I still wish to get a decent hour's sleep once my dear ssinssrigg has been satisfied.~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 82 // from: 78.7 79.1 80.1
  SAY #69901 /* ~Sleep alone then, <CHARNAME>, as it seems you desire to. I swear I shall never understand you.~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF WEIGHT #3 ~Global("ViconiaRomanceActive","GLOBAL",2)
Global("ExpLoveTalk","LOCALS",8)~ THEN BEGIN 83 // from:
  SAY #69902 /* ~Mm? What? What is it, jaluk? Why do you persist in glaring at me?!~ [VICO2505] */
  IF ~~ THEN REPLY #69903 /* ~Don't snap at me, you're the one who's been doing all the glaring.~ */ GOTO 85
  IF ~~ THEN REPLY #69904 /* ~Knock off the games, Viconia. I haven't the time.~ */ GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 83.1 85.2 85.3 88.0 88.1
  SAY #69905 /* ~Fine. Wallow in silence then, you moody bastard, since everything is always about you.~ */
  IF ~~ THEN DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ EXIT
END

IF ~~ THEN BEGIN 85 // from: 83.0
  SAY #69906 /* ~I... suppose perhaps that is true. I have been... mulling over a question.~ */
  IF ~~ THEN REPLY #69907 /* ~Go ahead and ask.~ */ GOTO 86
  IF ~~ THEN REPLY #69908 /* ~Ask your question, then, before you drive me nuts.~ */ GOTO 86
  IF ~~ THEN REPLY #69910 /* ~I haven't the time for questions, Viconia. Let's just keep going.~ */ GOTO 84
  IF ~~ THEN REPLY #69911 /* ~I've had enough of your questions to last me a lifetime.~ */ DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)~ GOTO 84
END

IF ~~ THEN BEGIN 86 // from: 85.0 85.1
  SAY #69915 /* ~Very well. You... have the blood of your sire, Bhaal, running in your veins. You told me once that he was the god of murder in your pantheon before he perished, correct?~ */
  IF ~~ THEN REPLY #69916 /* ~That's right.~ */ GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 86.0
  SAY #69917 /* ~It is equally obvious that the power of this Bhaal is becoming greater within you. I have one question that interests me, then. What is it you feel... when you kill? Does it feel good?~ */
  IF ~~ THEN REPLY #69920 /* ~I'm not going to dignify that with an answer!~ */ GOTO 88
  IF ~~ THEN REPLY #69921 /* ~No. I kill because I have to, and nothing will ever change that.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 89
  IF ~~ THEN REPLY #69923 /* ~I feel awful every time I'm forced to, actually.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 89
  IF ~~ THEN REPLY #69924 /* ~Part of me enjoys it, perhaps, but I deny that part of me.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 89
  IF ~~ THEN REPLY #69925 /* ~It does feel good, yes, although I take no pride in that.~ */ GOTO 90
  IF ~~ THEN REPLY #69926 /* ~Absolutely. I live for the kill... you should know that by now.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 89
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #69927 /* ~Why not? It is a fair enough question. I deserve an answer, jaluk!~ */
  IF ~~ THEN REPLY #69928 /* ~Forget it! I'm not talking about it!~ */ GOTO 84
  IF ~~ THEN REPLY #69929 /* ~I'm not a male you can boss around, Viconia. And I refuse to answer this.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 84
  IF ~~ THEN REPLY #69930 /* ~Fine! The answer is no, I hate the killing! Is that what you wanted to hear?!~ */ GOTO 89
  IF ~~ THEN REPLY #69931 /* ~Fine! The answer is yes, I love the killing! Is that what you wanted to hear?!~ */ GOTO 90
END

IF ~~ THEN BEGIN 89 // from: 87.1 87.2 87.3 87.5 88.2
  SAY #69932 /* ~So you hear the call within your heart, telling you that the kill is pleasing. But of course you would have the power to deny it, you being <CHARNAME> and all.~ */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 90 // from: 87.4 88.3
  SAY #69935 /* ~An honest enough answer, if a more unsettling one. You hear the siren call of your blood within your heart, yes? And the great <CHARNAME> does not hesitate to step up and answer it.~ */
  IF ~GlobalLT("ViconiaChange","GLOBAL",2)~ THEN GOTO 91
  IF ~GlobalGT("ViconiaChange","GLOBAL",1)~ THEN GOTO 92
END

IF ~~ THEN BEGIN 91 // from: 90.0
  SAY #69936 /* ~I suppose that this is a good thing. Were you a weakling who approached <PRO_HISHER> power like a sniveling child, I could never have respect for you. This is good to know.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 92 // from: 89.0 90.1
  SAY #69937 /* ~I think through all the beings that I have killed, and I do not think I have ever felt remorse for any of them. Why should I? They deserved what they received, were in my way, or were simply weak.~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #69938 /* ~Only once has the lure of my blood ever failed me, and it puzzles me still to this day. The... human child that I refused to sacrifice to Lolth's gluttony. The one I spared, losing me in the Spider Queen's sight forever.~ */
  IF ~~ THEN GOTO 94
END

IF ~~ THEN BEGIN 94 // from: 93.0
  SAY #69939 /* ~That one still confuses me, <CHARNAME>. Where was my drow ruthlessness then? Was I simply weak, and that is why I am here now?~ */
  IF ~~ THEN REPLY #69943 /* ~It certainly didn't help you, that's true.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 95
  IF ~~ THEN REPLY #69945 /* ~You did what you thought was right for once. I'm proud of you.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 96
  IF ~Alignment(Player1,MASK_EVIL)
GlobalLT("ViconiaChange","GLOBAL",0)~ THEN REPLY #69947 /* ~Obviously you were weak. Now let's get going.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 95
  IF ~Alignment(Player1,MASK_GOOD)
GlobalGT("ViconiaChange","GLOBAL",-1)~ THEN REPLY #69948 /* ~I would like to think that's a sign there's a spark of good in you after all.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 96
  IF ~~ THEN REPLY #69942 /* ~I don't know. You'll have to decide that for yourself.~ */ GOTO 95
  IF ~~ THEN REPLY #69944 /* ~Everyone is allowed a moment of weakness, Viconia.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 95
  IF ~~ THEN REPLY #69946 /* ~Evil for its own sake is not an accomplishment, Viconia.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 96
END

IF ~~ THEN BEGIN 95 // from: 94.0 94.2 94.4 94.5
  SAY #69949 /* ~I suppose you are correct. Let us move on, then, so I may think more on this.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 96 // from: 94.1 94.3 94.6
  SAY #69950 /* ~An... enlightened viewpoint, <CHARNAME>. One I am not sure I share. But... perhaps it is time I give the matter some thought. Let us just continue on for now.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~Global("ViconiaRomanceActive","GLOBAL",2)
Global("ExpLoveTalk","LOCALS",10)~ THEN BEGIN 97 // from:
  SAY #69951 /* ~Ahhh, I had forgotten such scenes of carnage! And to know that such destruction has been wrought by one who solely sought to seek you out is a glorious tribute to your power!~ [VICO2506] */
  IF ~~ THEN GOTO 98
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #69952 /* ~Think of it, <CHARNAME>... a whole town of rivvin destroyed simply to get to you! Ha ha ha! If anything spoke of your destiny as a being to be feared, this is it!~ */
  IF ~~ THEN GOTO 99
END

IF ~~ THEN BEGIN 99 // from: 98.0
  SAY #69953 /* ~By Shar, you must seek an unholy vengeance for this! You must smite all your enemies so that your name will be shouted across the realms, <CHARNAME>! Your destiny has arrived!~ */
  IF ~~ THEN REPLY #69954 /* ~It is all rather impressive, isn't it?~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-1)~ GOTO 100
  IF ~~ THEN REPLY #69955 /* ~I agree! Nothing can stop me now!~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",-2)~ GOTO 100
  IF ~~ THEN REPLY #69956 /* ~What are you talking about?! This is all horrible!~ */ GOTO 105
  IF ~~ THEN REPLY #69957 /* ~That's not my intention at all, Viconia.~ */ GOTO 105
END

IF ~~ THEN BEGIN 100 // from: 99.0 99.1
  SAY #69958 /* ~And I intend to be by your side, ssinssrigg. I knew that your heritage would ring true one day, I knew it!~ */
  IF ~~ THEN REPLY #69959 /* ~And who says you get to be by my side, Viconia?~ */ GOTO 101
  IF ~~ THEN REPLY #69960 /* ~Perhaps we should wait and see how things work out and not get ahead of ourselves.~ */ GOTO 102
  IF ~~ THEN REPLY #69961 /* ~Well, I never had any doubt.~ */ GOTO 103
END

IF ~~ THEN BEGIN 101 // from: 100.0
  SAY #69962 /* ~Eh? Surely you jest, <CHARNAME>. Do you not wish me by your side?~ */
  IF ~~ THEN REPLY #69963 /* ~Always quick to jump on the bandwagon, eh? Well, forget it.~ */ GOTO 104
  IF ~~ THEN REPLY #69964 /* ~No. It was nice and all that, Viconia, but I think here's where it ends.~ */ GOTO 104
  IF ~~ THEN REPLY #69965 /* ~All I'm saying is that that decision may not be up to us.~ */ GOTO 102
  IF ~~ THEN REPLY #69966 /* ~I would have you by my side if I could, but let's just wait and see what happens.~ */ GOTO 102
  IF ~~ THEN REPLY #69967 /* ~I'm just kidding, Viconia. Relax.~ */ GOTO 103
END

IF ~~ THEN BEGIN 102 // from: 100.1 101.2 101.3
  SAY #69968 /* ~*sigh* True enough. You have waited so long for some form of victory, I just thought we could exult in it for a moment. Must we always be so cautious and contemplative?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 103 // from: 100.2 101.4
  SAY #69969 /* ~Smug bastard. How I adore you when you are like this. Come, then, my potent man... let us be moving onwards.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 104 // from: 101.0 101.1
  SAY #69970 /* ~I see. Viconia is fine until something better comes along, is it? I should have expected as much. Well, you'll not see me crying over you, <CHARNAME>. Let's move on.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)~ EXIT
END

IF ~~ THEN BEGIN 105 // from: 99.2 99.3
  SAY #69971 /* ~I fail to understand, <CHARNAME>. Why does this not please you?~ */
  IF ~~ THEN REPLY #69972 /* ~I would never condone such destruction in my name, never!~ */ GOTO 106
  IF ~GlobalGT("ViconiaChange","GLOBAL",1)~ THEN REPLY #69973 /* ~All this killing is wrong, Viconia. And the fact it's happening because of me is worse!~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 108
  IF ~Alignment(Player1,MASK_GOOD)~ THEN REPLY #69974 /* ~Has killing *ever* pleased me? What are you thinking?!~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 108
  IF ~~ THEN REPLY #69975 /* ~I can't believe you would even ask me that! Get away! You disgust me!~ */ GOTO 107
  IF ~~ THEN REPLY #69976 /* ~Power doesn't automatically equal death and destruction, Viconia. This isn't me.~ */ DO ~IncrementGlobal("ViconiaChange","GLOBAL",1)~ GOTO 108
  IF ~~ THEN REPLY #69977 /* ~I don't want to talk about this with you.~ */ GOTO 106
END

IF ~~ THEN BEGIN 106 // from: 105.0 105.5
  SAY #69978 /* ~You are ever an enigma to me. So be it... I shall be silent on such matters, jaluk, if that is what you truly wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 107 // from: 105.3
  SAY #69979 /* ~Disgust you, do I? Or perhaps you disgust yourself. No matter, iblith... I see I have no place with you. Let us move on before I vomit at your weakness.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)~ EXIT
END

IF ~~ THEN BEGIN 108 // from: 105.1 105.2 105.4
  SAY #69980 /* ~Hm... perhaps I did misunderstand your godly heritage, then. I thought it would please you to celebrate this victory...~ */
  IF ~~ THEN REPLY #69981 /* ~Well, you were wrong.~ */ GOTO 109
  IF ~~ THEN REPLY #69982 /* ~Look around you, Viconia. Does this look like a victory to you?~ */ GOTO 109
  IF ~~ THEN REPLY #69983 /* ~If that's what you think, then we'll never understand each other.~ */ GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 108.0 108.1 108.2
  SAY #69984 /* ~I do not see ugliness where you do, <CHARNAME>. But I will... try to, if that will make you happy. Let us go, then, and leave this place behind.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~Global("ViconiaRomanceActive","GLOBAL",2)
Global("ExpLoveTalk","LOCALS",12)~ THEN BEGIN 110 // from:
  SAY #69985 /* ~I asked you once, long ago, what you saw in your future. Now that it has come closer, have you changed your mind on it? Do you even see one for you, for us, hm?~ [VICO2507] */
  IF ~~ THEN REPLY #69986 /* ~All I know is that I plan on claiming my birthright.~ */ GOTO 111
  IF ~~ THEN REPLY #69987 /* ~I see myself gaining more power for certain.~ */ GOTO 111
  IF ~~ THEN REPLY #69988 /* ~I want us to remain together. Everything else is secondary.~ */ GOTO 114
  IF ~~ THEN REPLY #69989 /* ~I don't want this destiny. If I can go back to a normal life, I will.~ */ GOTO 114
  IF ~~ THEN REPLY #69990 /* ~I don't know, to be honest.~ */ GOTO 114
END

IF ~~ THEN BEGIN 111 // from: 110.0 110.1
  SAY #70000 /* ~This pleases me. I am left to wonder, however, if a time will arrive when there is such a difference between us that remaining together becomes an impossibility.~ */
  IF ~~ THEN GOTO 112
END

IF ~~ THEN BEGIN 112 // from: 111.0 114.0
  SAY #70004 /* ~If you are something akin to a greater power, you will no doubt have enemies of an equal magnitude. I do not wish to be the woman you drag with you and are forced to protect.~ */
  IF ~~ THEN GOTO 113
END

IF ~~ THEN BEGIN 113 // from: 112.0
  SAY #70006 /* ~I see you change each day now, <CHARNAME>. Each day, you become greater and greater and move further beyond my reach. The repercussion of such is a bit... unsettling.~ */
  IF ~GlobalLT("ViconiaChange","GLOBAL",1)~ THEN GOTO 115
  IF ~GlobalGT("ViconiaChange","GLOBAL",0)~ THEN GOTO 119
END

IF ~~ THEN BEGIN 114 // from: 110.2 110.3 110.4
  SAY #70009 /* ~I see. I wonder if such a decision will be made for you in time. Perhaps a time will arrive where there is such a difference between us that remaining together becomes an impossibility.~ */
  IF ~~ THEN GOTO 112
END

IF ~~ THEN BEGIN 115 // from: 113.0
  SAY #70010 /* ~It is not that I do not appreciate your change, <CHARNAME>. I exult in your acquisition of power. You grow beyond me, however, and I wonder if I truly have a place in your future.~ */
  IF ~~ THEN REPLY #70011 /* ~I hope so. We shall have to see.~ */ GOTO 118
  IF ~~ THEN REPLY #70012 /* ~At the very least, you could become my first cleric.~ */ GOTO 117
  IF ~~ THEN REPLY #70013 /* ~If I can, I would prefer to remain with you, Viconia.~ */ GOTO 118
  IF ~~ THEN REPLY #70014 /* ~I love you, Viconia. Nothing else matters.~ */ GOTO 118
  IF ~~ THEN REPLY #70015 /* ~Perhaps you are right. There is no place for you.~ */ GOTO 116
END

IF ~~ THEN BEGIN 116 // from: 115.4
  SAY #70016 /* ~It is... good that the matter is settled now, then. Let us... continue on with your quest and fulfill your destiny, <CHARNAME>. Only after that may I move on.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)~ EXIT
END

IF ~~ THEN BEGIN 117 // from: 115.1
  SAY #70018 /* ~Hmph. You wish my worship, do you? Perhaps... it might be possible, as much as I am sure the idea offends Shar. It is not my first choice, obviously.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 118 // from: 115.0 115.2 115.3
  SAY #70019 /* ~So long as you are not preoccupied on my behalf. I would have you make your choice without the interference of mere affection, <CHARNAME>. Come, let us move on.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 119 // from: 113.1
  SAY #70022 /* ~I see you change each day, in fact. I wonder... to keep up with you, I would have to be capable of such change as well. Do you see me capable of such change, <CHARNAME>?~ */
  IF ~~ THEN REPLY #70024 /* ~What kind of change?~ */ GOTO 121
  IF ~~ THEN REPLY #70025 /* ~No, not really. And I prefer you as you are.~ */ GOTO 120
END

IF ~~ THEN BEGIN 120 // from: 119.1
  SAY #70026 /* ~Flatterer. Come, then, my ssinssrigg... let us move onward.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 121 // from: 119.0
  SAY #70028 /* ~I do not know. Perhaps change in the way of finally shaking off the things that made me drow. To respect life as most surfacers, to become... a better person.~ */
  IF ~GlobalLT("ViconiaChange","GLOBAL",3)~ THEN REPLY #70029 /* ~I would like to see that.~ */ GOTO 123
  IF ~~ THEN REPLY #70031 /* ~I wouldn't want you to change. I like you as you are.~ */ GOTO 122
  IF ~~ THEN REPLY #70032 /* ~Get over it, Viconia. You're talking stupidity here.~ */ GOTO 122
  IF ~GlobalGT("ViconiaChange","GLOBAL",2)~ THEN REPLY #70033 /* ~I would like to see that.~ */ GOTO 124
END

IF ~~ THEN BEGIN 122 // from: 121.1 121.2
  SAY #70035 /* ~Good. The thought was a bit... revolting... on many levels. I am glad you disapprove. Come, then, my powerful jaluk... let us travel onwards.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 123 // from: 121.0
  SAY #70037 /* ~...no. No, I do not think I can change so much, despite my words. I am sorry, <CHARNAME>. Let us... let us just move onwards and forget I said anything.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 124 // from: 121.3
  SAY #70038 /* ~Then... then I will try. I will try to be a better person, <CHARNAME>. For you. Let us... let us move onwards before I change my mind.~ */
  IF ~~ THEN DO ~ChangeAlignment("Viconia",NEUTRAL)~ EXIT
END

IF WEIGHT #6 ~Global("ViconiaRomanceActive","GLOBAL",2)
Global("ExpLoveTalk","LOCALS",14)~ THEN BEGIN 125 // from:
  SAY #70045 /* ~Before we sleep, I have a question that requires your... indulgence.~ [VICO2508] */
  IF ~~ THEN REPLY #70046 /* ~Fine, go ahead.~ */ DO ~SetGlobal("ExpLoveTalk","LOCALS",15)
~ GOTO 128
  IF ~~ THEN REPLY #70048 /* ~For you, Viconia, anything.~ */ DO ~SetGlobal("ExpLoveTalk","LOCALS",15)
~ GOTO 128
  IF ~~ THEN REPLY #70050 /* ~Not now, Viconia. I'm tired.~ */ DO ~SetGlobal("ExpLoveTalk","LOCALS",15)
~ GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 125.2
  SAY #70051 /* ~Do not slither away from me like an eel, <CHARNAME>. You sound like an old woman complaining about her tired bones.~ */
  IF ~~ THEN REPLY #70052 /* ~Well, if you're going to insult me, then okay!~ */ GOTO 128
  IF ~~ THEN REPLY #70053 /* ~I said no, and I meant it!~ */ GOTO 127
END

IF ~~ THEN BEGIN 127 // from: 126.1 128.3
  SAY #70054 /* ~Hmph. I see this is what our future is to be, is it? My complaining and your avoiding. So be it. I am sure a well-placed mace will crush your skull when you sleep no matter what you become.~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 128 // from: 125.0 125.1 126.0
  SAY #70056 /* ~Very well. What do you think of "love," <CHARNAME>? It is a foreign concept. I wish to understand it further.~ */
  IF ~~ THEN REPLY #70058 /* ~I'm not sure I know any more about it than you do.~ */ GOTO 129
  IF ~~ THEN REPLY #70059 /* ~I love you. I know that much.~ */ GOTO 129
  IF ~~ THEN REPLY #70061 /* ~Love is when someone else is more important to you than your own life.~ */ GOTO 129
  IF ~~ THEN REPLY #70062 /* ~*This* is your question? Go to sleep, Viconia.~ */ GOTO 127
END

IF ~~ THEN BEGIN 129 // from: 128.0 128.1 128.2
  SAY #70064 /* ~I wonder... do I love you, <CHARNAME>? I... I do not know. It is difficult to place myself in such a mindset. All I have ever known is cruelty, hatred, and bigotry for most of my life.~ */
  IF ~Alignment("Viconia",MASK_EVIL)~ THEN GOTO 130
  IF ~!Alignment("Viconia",MASK_EVIL)~ THEN GOTO 134
END

IF ~~ THEN BEGIN 130 // from: 129.0
  SAY #70069 /* ~Bah. I suppose such thoughts are only idle ones and prone to make one weak. I do not wish you second-guessing yourself if you must make a decision in the future, <CHARNAME>.~ */
  IF ~~ THEN GOTO 131
END

IF ~~ THEN BEGIN 131 // from: 130.0
  SAY #70070 /* ~Promise me that, my mrann d'ssinss. I would rather remember you strong than know that you had given up the promise of true power for some distracting affection.~ */
  IF ~~ THEN REPLY #70071 /* ~Very well. I promise.~ */ GOTO 132
  IF ~~ THEN REPLY #70072 /* ~Believe me, you never had anything to worry about.~ */ GOTO 133
  IF ~~ THEN REPLY #70073 /* ~I won't promise that, Viconia. You're more than a "distracting affection."~ */ GOTO 133
END

IF ~~ THEN BEGIN 132 // from: 131.0
  SAY #70074 /* ~Good. Then I can sleep a little easier tonight. Come, my lover... let me make you happy in the best way I know, at least for this moment.~ */
  IF ~~ THEN DO ~RestParty()~ EXIT
END

IF ~~ THEN BEGIN 133 // from: 131.1 131.2
  SAY #70075 /* ~Flatterer. Regardless, I will sleep a little easier tonight. Come, my lover... let me make you happy in the best way I know, at least for this moment.~ */
  IF ~~ THEN DO ~RestParty()~ EXIT
END

IF ~~ THEN BEGIN 134 // from: 129.1
  SAY #70077 /* ~But you have made me question so much that I have known. I have been wondering if there has been anyone but you that I have ever cared for more than myself in my life, if I have always been drow or not.~ */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 135 // from: 134.0 147.0
  SAY #70079 /* ~The only one I can think of is... Valas. My poor brother. He saved my life to allow me to escape. I miss his jests and his pranks. I miss the moments we would steal, exchanging stories.~ */
  IF ~~ THEN GOTO 136
END

IF ~~ THEN BEGIN 136 // from: 135.0
  SAY #70080 /* ~I never allowed myself to think of him when I fled. I simply saw his sacrifice as beneficial for myself. But I... I miss him, <CHARNAME>. I wish he had lived. Is that love, maybe, do you think?~ */
  IF ~~ THEN REPLY #70082 /* ~Yes.~ */ GOTO 137
  IF ~~ THEN REPLY #70083 /* ~No.~ */ GOTO 137
  IF ~~ THEN REPLY #70084 /* ~Maybe. It sounds like you cared for him.~ */ GOTO 137
END

IF ~~ THEN BEGIN 137 // from: 136.0 136.1 136.2
  SAY #70085 /* ~With you, it is different. I ache when you are endangered. I long to be with you, and it maddens me when you are not by my side. They are selfish, weak feelings that I want to drive from my heart at moments.~ */
  IF ~~ THEN REPLY #70086 /* ~That could be love, I suppose.~ */ GOTO 138
  IF ~~ THEN REPLY #70087 /* ~I love you too, Viconia.~ */ GOTO 138
  IF ~Alignment("Viconia",MASK_EVIL)~ THEN REPLY #70108 /* ~This is a stupid conversation.~ */ GOTO 148
END

IF ~~ THEN BEGIN 138 // from: 137.0 137.1
  SAY #70088 /* ~Do you think it is possible to have feelings like that for many people? That others, many others, are more important than yourself? Do you think this is how the darthiir, the surface elves, how they feel always?~ */
  IF ~!Alignment("Viconia",MASK_EVIL)~ THEN REPLY #70112 /* ~Viconia... you're crying...~ */ GOTO 139
  IF ~Alignment("Viconia",MASK_EVIL)~ THEN REPLY #70113 /* ~I don't know. Perhaps.~ */ GOTO 148
  IF ~Alignment("Viconia",MASK_EVIL)~ THEN REPLY #70114 /* ~Why does it matter to you?~ */ GOTO 148
END

IF ~~ THEN BEGIN 139 // from: 138.0
  SAY #70090 /* ~I feel... I feel...~ */
  IF ~~ THEN GOTO 140
END

IF ~~ THEN BEGIN 140 // from: 139.0
  SAY #70091 /* ~I can't put words to it, <CHARNAME>. But it feels *good*, this ache. I don't want to lose it.~ */
  IF ~~ THEN GOTO 141
END

IF ~~ THEN BEGIN 141 // from: 140.0
  SAY #70092 /* ~What comes next, <CHARNAME>? Is there only companionship? Is there more to this than just a feeling?~ */
  IF ~~ THEN REPLY #70093 /* ~What comes next? Marriage. Children. Anything is possible.~ */ GOTO 143
  IF ~~ THEN REPLY #70094 /* ~I don't know, Viconia. Anything could happen, I hesitate to tempt the fates.~ */ GOTO 142
END

IF ~~ THEN BEGIN 142 // from: 141.1
  SAY #70095 /* ~Perhaps you are right, <CHARNAME>. Just hold me, then. I cannot sleep, but I want to feel your warmth close to me.~ */
  IF ~~ THEN DO ~RestParty()~ EXIT
END

IF ~~ THEN BEGIN 143 // from: 141.0
  SAY #70096 /* ~Marriage? Your people's union of two mates. A promise to remain together. I like the sound of that, <CHARNAME>. Perhaps... once this is over...~ */
  IF ~~ THEN REPLY #70097 /* ~Perhaps. We should wait and see.~ */ GOTO 144
END

IF ~~ THEN BEGIN 144 // from: 143.0
  SAY #70098 /* ~All right. Let us wait and see. Hold me close, <CHARNAME>. I... do not think I can sleep tonight. I just wish to feel you close.~ */
  IF ~~ THEN DO ~RestParty()~ EXIT
END

IF ~~ THEN BEGIN 145 // from:
  SAY #70099 /* ~What are you saying, <CHARNAME>? Have I weakened you, like some disease? Are you going to go soft on Viconia and claim all manner of love for me, hmm?~ */
  IF ~~ THEN REPLY #70100 /* ~But it's true, Viconia. I do love you.~ */ GOTO 147
  IF ~~ THEN REPLY #70102 /* ~Well... I wouldn't go that far.~ */ GOTO 146
  IF ~~ THEN REPLY #70103 /* ~Sarcasm will get you nowhere.~ */ GOTO 146
END

IF ~~ THEN BEGIN 146 // from: 145.1 145.2
  SAY #70104 /* ~But it will get *you* straight into bed, will it not? Come, my lover... let me please you, at least for now, in the way I know best.~ */
  IF ~~ THEN DO ~RestParty()~ EXIT
END

IF ~~ THEN BEGIN 147 // from: 145.0
  SAY #70106 /* ~Ah. I do not know your "love." I have pondered it of late. I wonder if there has been anyone whose life I have prized over my own.~ */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 148 // from: 137.2 138.1 138.2
  SAY #70110 /* ~It is pointless for me to fawn over such a subject, I suppose. I am tired. Let us go to our bed, then, <CHARNAME>. I will please you as I know best, at least while we can, yes?~ */
  IF ~~ THEN DO ~RestParty()~ EXIT
END

IF WEIGHT #7 ~Global("ViconiaRomanceActive","GLOBAL",2)
Global("ExpLoveTalk","LOCALS",16)~ THEN BEGIN 149 // from:
  SAY #70115 /* ~We draw close... to the end. Don't we? Very soon now, your final destiny will be in your hands.~ [VICO2509] */
  IF ~~ THEN REPLY #70129 /* ~Yes, very close now.~ */ GOTO 150
END

IF ~~ THEN BEGIN 150 // from: 149.0
  SAY #70133 /* ~Good. Then I have only one thing I wish to say to you, my mrann d'ssinss.~ */
  IF ~Alignment("Viconia",MASK_EVIL)~ THEN GOTO 151
  IF ~!Alignment("Viconia",MASK_EVIL)~ THEN GOTO 155
END

IF ~~ THEN BEGIN 151 // from: 150.0
  SAY #70135 /* ~I want you to be strong. I want you to be merciless. Be the <PRO_LADYLORD> of Murder if you must... but bring terror into Melissan's heart. Send her screaming to her death.~ */
  IF ~~ THEN GOTO 152
END

IF ~~ THEN BEGIN 152 // from: 151.0
  SAY #70136 /* ~You deserve nothing less, and I expect nothing less from you. Whatever comes of me matters not... we shall decide our fate afterwards, if it comes to that.~ */
  IF ~~ THEN GOTO 153
END

IF ~~ THEN BEGIN 153 // from: 152.0
  SAY #70138 /* ~But... in case something unforeseen does occur... let me hold you for one moment, <CHARNAME>. Let us kiss as if for the last time, so that I may remember this even if nothing else...~ */
  IF ~True()~ THEN REPLY #70151 /* ~All right...~ */ GOTO 154
  IF ~IsValidForPartyDialogue("Jan")~ THEN EXTERN ~BJAN25~ 97
  IF ~IsValidForPartyDialogue("Edwin")~ THEN EXTERN ~BEDWIN25~ 36
  IF ~IsValidForPartyDialogue("Korgan")~ THEN EXTERN ~BKORGA25~ 74
  IF ~IsValidForPartyDialogue("Imoen2")~ THEN EXTERN ~BIMOEN25~ 111
END

IF ~~ THEN BEGIN 154 // from: 153.0 159.0
  SAY #70159 /* ~...there. Now, my marvelous terror of a <PRO_MANWOMAN>... now we go and finish this.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 155 // from: 150.1
  SAY #70166 /* ~It is... something I have never said to you before, because I was unsure if I truly felt that way. I have called you mrann d'ssinss... lover... my ssinssrigg... my love... but these are drow words.~ */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 156 // from: 155.0
  SAY #70167 /* ~Saying such a thing in drow is a coldness, an injustice, to the true word. And I... I think it is important that I say it to you. At least once. Before this all ends, one way or another.~ */
  IF ~~ THEN GOTO 157
END

IF ~~ THEN BEGIN 157 // from: 156.0
  SAY #70168 /* ~I love you, <CHARNAME>.~ */
  IF ~~ THEN GOTO 158
END

IF ~~ THEN BEGIN 158 // from: 157.0
  SAY #70169 /* ~And if this is the last time I see you, know that I will forever be grateful for all that you have done. I will remember you always.~ */
  IF ~~ THEN REPLY #70170 /* ~I love you too, Viconia. Now and always.~ */ GOTO 159
  IF ~~ THEN REPLY #70173 /* ~Thank you, Viconia. I appreciate the sentiment.~ */ GOTO 159
  IF ~~ THEN REPLY #70174 /* ~I hope this isn't goodbye...~ */ GOTO 159
END

IF ~~ THEN BEGIN 159 // from: 158.0 158.1 158.2
  SAY #70175 /* ~This is not goodbye. It is just... let me hold you for one moment, <CHARNAME>. Let us kiss as if for the last time, so that I may remember this even if nothing else...~ */
  IF ~~ THEN GOTO 154
END

IF ~~ THEN BEGIN 160 // from:
  SAY #102088 /* ~I rather think we ARE the storm.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 53
END

IF ~~ THEN BEGIN 161 // from:
  SAY #102090 /* ~I'm glad you are at least having fun, jaluk.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 54
END

IF ~~ THEN BEGIN 162 // from:
  SAY #102092 /* ~I prefer the shadows, Dorn.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 55
END

IF ~~ THEN BEGIN 163 // from:
  SAY #102094 /* ~I always feel exposed up here. There is a difference between that and announcing our presence with a rain of fire.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 56
END

IF WEIGHT #8 ~  IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
Global("OHH_viconia25","GLOBAL",0)
~ THEN BEGIN 164 // from:
  SAY #102258 /* ~It seems we are spending more and more time away from cities, Hexxat. Don't you get hungry?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_viconia25","GLOBAL",1)
~ EXTERN ~BHEXXA25~ 49
END

IF ~~ THEN BEGIN 165 // from:
  SAY #102260 /* ~I would imagine. With all these lovely throats on display. You must be starving.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 50
END

IF ~~ THEN BEGIN 166 // from:
  SAY #102262 /* ~Another time, perhaps. I rather enjoy the attention.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 51
END

IF ~~ THEN BEGIN 167 // from:
  SAY #88619 /* ~At last you insipid girls end your insipid entertainment.~ */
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
END
