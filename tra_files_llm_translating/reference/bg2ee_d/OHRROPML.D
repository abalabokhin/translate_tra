// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRROPML.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRROPML~

IF ~  Global("OHR_PAIN_TRIAL","OH4101",2)
~ THEN BEGIN 0 // from:
  SAY #79766 /* ~You have entered the Room of Pain. Your only armor is the Twofold Truth. Is this enough to hold and keep you through the trial that awaits?~ [OH79766] */
  IF ~~ THEN REPLY #79767 /* ~It is.~ */ GOTO 1
  IF ~~ THEN REPLY #79768 /* ~I really, really doubt it.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",30)
~ EXIT
  IF ~~ THEN REPLY #79769 /* ~Let's find out.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",3)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #79770 /* ~I do not believe you.~ [OH79770] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",3)
~ EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",4)
~ THEN BEGIN 2 // from:
  SAY #79771 /* ~The goddess has no use for you, <PRO_RACE>! Renounce the Twofold and end the suffering! ~ [OH79771] */
  IF ~~ THEN REPLY #79772 /* ~Never!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",5)
~ EXIT
  IF ~~ THEN REPLY #79773 /* ~All right, all right! No goddess deserves this kind of sacrifice, regardless of how many faces she wears.~ */ GOTO 29
  IF ~~ THEN REPLY #79774 /* ~I'll see you dead for this, monk!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",5)
SetGlobal("OHR_THREAT","LOCALS",1)
~ EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",6)
Global("OHR_THREAT","LOCALS",1)
~ THEN BEGIN 3 // from:
  SAY #79775 /* ~Hollow threats! Who do you serve?~ [OH79775] */
  IF ~~ THEN REPLY #79776 /* ~I serve the Twofold Goddess!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",7)
~ EXIT
  IF ~~ THEN REPLY #79777 /* ~I serve mashed potatoes to Lord Finischuk of Darehold!~ */ GOTO 4
  IF ~~ THEN REPLY #79778 /* ~I'll serve you your own liver, scum!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",7)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #79779 /* ~You'll what?~ [OH79779] */
  IF ~~ THEN REPLY #79780 /* ~Continue the trial, monk.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",7)
~ EXIT
  IF ~~ THEN REPLY #79781 /* ~I don't know, I just said whatever came into my mind.~ */ GOTO 5
  IF ~~ THEN REPLY #79782 /* ~I'll kill you with my bare hands!~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #79783 /* ~Would you continue the trial?~ [OH79783] */
  IF ~~ THEN REPLY #79784 /* ~I would.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",7)
~ EXIT
  IF ~~ THEN REPLY #79785 /* ~No, I think I've had enough for now.~ */ GOTO 29
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #79786 /* ~You'll die trying, <PRO_RACE>!~ [OH79786] */
  IF ~~ THEN DO ~Unlock("DOOR04")
ActionOverride(Player1,MakeUnselectable(0))
ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
SetGlobal("OHR_PAIN_TRIAL","OH4101",31)
Enemy()
~ EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",6)
Global("OHR_THREAT","LOCALS",0)
~ THEN BEGIN 7 // from:
  SAY #79787 /* ~Have you changed your mind? Do you still think yourself worthy of the glory of serving the Twofold?~ [OH79787] */
  IF ~~ THEN REPLY #79788 /* ~I will prove my worth to her and to you.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",7)
~ EXIT
  IF ~~ THEN REPLY #79789 /* ~I can barely think at all at this point. Which is, I think, a good point to stop being brutally assaulted.~ */ GOTO 29
  IF ~~ THEN REPLY #79790 /* ~I'm not worthy! Call off your dogs!~ */ GOTO 29
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",8)
~ THEN BEGIN 8 // from:
  SAY #79791 /* ~You can end this with a word, <PRO_RACE>. Just say it! Say you reject the Twofold Truth!~ [OH79791] */
  IF ~~ THEN REPLY #79792 /* ~Never!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",9)
~ EXIT
  IF ~~ THEN REPLY #79793 /* ~That's five words, you ninny. I'm being beaten senseless, and I can still count better than you!~ */ GOTO 9
  IF ~~ THEN REPLY #79794 /* ~I reject the Twofold Truth! I renounce the Dark Moon heresy and all who embrace it!~ */ GOTO 29
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #79795 /* ~The Twofold Goddess has little use for math!~ [OH79795] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",9)
~ EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",10)
~ THEN BEGIN 10 // from:
  SAY #79796 /* ~How much longer can you endure, <PRO_RACE>? How much will it take before you cast aside the Twofold Goddess?~ [OH79796] */
  IF ~~ THEN REPLY #79797 /* ~More than you've got, torturer!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",11)
~ EXIT
  IF ~~ THEN REPLY #79798 /* ~A little more. Not much, but I still feel the spirit in me. Yea, O yea, praise be to the Twofold Goddess!~ */ GOTO 11
  IF ~~ THEN REPLY #79799 /* ~No more! Mercy, please, I beg you!~ */ GOTO 30
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #79800 /* ~Your body is strong, but your spirit is weak!~ [OH79800] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",11)
~ EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",12)
~ THEN BEGIN 12 // from:
  SAY #79801 /* ~Admit it, <PRO_RACE>! The goddess has abandoned you! Why else would she permit you to suffer? Renounce the Twofold Truth!~ [OH79801] */
  IF ~~ THEN REPLY #79802 /* ~I'd suffer a thousand deaths to prove my loyalty to the goddess!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",13)
~ EXIT
  IF ~~ THEN REPLY #79803 /* ~I don't think a senseless beating is the appropriate place to discuss religious philosophy! When this is over, perhaps we can discuss the goddess's foibles over tea.~ */ GOTO 13
  IF ~~ THEN REPLY #79804 /* ~Yes! I'm not worthy to serve the goddess! End this, please!~ */ GOTO 30
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #79805 /* ~I'll discuss her glory over your grave!~ [OH79805] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",13)
~ EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",14)
~ THEN BEGIN 14 // from:
  SAY #79806 /* ~All of this and still you cling to the Dark Moon heresy? Your misguided faith is your doom! You are a fool, and soon you will be a dead fool!~ [OH79806] */
  IF ~~ THEN REPLY #79807 /* ~I cling to no heresy—I hold to the truth, the Twofold Truth.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",15)
~ EXIT
  IF ~~ THEN REPLY #79808 /* ~I'd rather die a holy fool than wise and without faith.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",15)
~ EXIT
  IF ~~ THEN REPLY #79809 /* ~No! No more! I will not die for a goddess who abandons me to such suffering!~ */ GOTO 30
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",16)
~ THEN BEGIN 15 // from:
  SAY #79810 /* ~Even if your heretic's beliefs are true, they cannot be worth this pain! Just say you don't believe in the Twofold, <PRO_RACE>! They're only words—in your heart, you will know the truth.~ [OH79810] */
  IF ~~ THEN REPLY #79811 /* ~That's not good enough. What I know in my heart, you must know in yours!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",17)
~ EXIT
  IF ~~ THEN REPLY #79812 /* ~I'll tear your heart out and show your lies to the world, you pustulent boil!~ */ GOTO 16
  IF ~~ THEN REPLY #79813 /* ~Nothing is worth this suffering! I tell you I do not believe in the Twofold Goddess! Just end this!~ */ GOTO 31
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #79814 /* ~You'll die in this room, you faithless waste of flesh!~ [OH79814] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",17)
~ EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",18)
~ THEN BEGIN 17 // from:
  SAY #79815 /* ~How does it feel to know you've died for nothing, <PRO_RACE>? Your faith has doomed you, and your pride has damned you!~ [OH79815] */
  IF ~~ THEN REPLY #79816 /* ~If damnation is the Twofold's wish, then I embrace it!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",19)
~ EXIT
  IF ~~ THEN REPLY #79817 /* ~All this being beaten to a bloody pulp is making me hungry. Could you a spare me a crust of bread after you're done with the senseless pummeling?~ */ GOTO 18
  IF ~~ THEN REPLY #79818 /* ~No more, gentle monk, I beg you! I abjure the Twofold Goddess and all who cling to that false religion! Please, just leave me be.~ */ GOTO 31
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #79819 /* ~You say you want a crust of bread?~ [OH79819] */
  IF ~~ THEN REPLY #79820 /* ~That, and membership in the Twofold Trust.~ */ GOTO 19
  IF ~~ THEN REPLY #79821 /* ~Yes, do you have one handy?~ */ GOTO 21
  IF ~~ THEN REPLY #79822 /* ~That, and an end to the merciless drubbing.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #79823 /* ~You're worthy of neither. Continue the trial!~ [OH79823] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",19)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.2
  SAY #79824 /* ~Do you renounce the Twofold Goddess and her servants?~ [OH79824] */
  IF ~~ THEN REPLY #79825 /* ~That is something I will never do.~ */ GOTO 22
  IF ~~ THEN REPLY #79826 /* ~Do you promise you'll give me something to eat?~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 18.1 20.1
  SAY #79828 /* ~Tell me you spurn the Twofold Goddess and her truth, and I'll give you a feast the likes of which you've never seen!~ [OH79828] */
  IF ~~ THEN REPLY #79829 /* ~I'll never spurn the goddess. Never!~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",19)
~ EXIT
  IF ~~ THEN REPLY #79830 /* ~Your offer is just a little too good to be true. I'll stick with the Twofold, if it's all the same to you.~ */ GOTO 22
  IF ~~ THEN REPLY #79827 /* ~Yes, yes! Her servants, her sister, her cousins, her brother-in-law! I'll renounce them all if you'll just put an end to my pain!~ */ GOTO 31
  IF ~~ THEN REPLY #79831 /* ~Let me see: Get beaten near to death, or enjoy a great feast. What to choose, what to choose...? Feed me, please.~ */ GOTO 31
END

IF ~~ THEN BEGIN 22 // from: 20.0 21.1
  SAY #79832 /* ~Then prepare to pay the ultimate price!~ [OH79832] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",19)
~ EXIT
END

IF ~  Global("OHR_PAIN_TRIAL","OH4101",20)
~ THEN BEGIN 23 // from:
  SAY #79833 /* ~Tell me your name, <PRO_SIRMAAM>!~ [OH79833] */
  IF ~~ THEN REPLY #79834 /* ~I am <CHARNAME>.~ */ GOTO 24
  IF ~~ THEN REPLY #79835 /* ~Why do you want to know?~ */ GOTO 25
  IF ~~ THEN REPLY #79836 /* ~I'll stuff my name down your vile throat!~ */ GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 23.0 25.0 27.0 28.0
  SAY #79837 /* ~Rejoice, <CHARNAME>! You have successfully endured the Trial of Pain. You are truly a champion of shadow and light. You will make a fine addition to the Trust.~ [OH79837] */
  IF ~~ THEN REPLY #79838 /* ~I thank you, sir.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",40)
AddJournalEntry(85070,INFO)
~ EXIT
  IF ~~ THEN REPLY #79839 /* ~I would've made a finer one still before I was beaten halfway to death's door. But a win's a win, I suppose.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",40)
AddJournalEntry(85070,INFO)
~ EXIT
  IF ~~ THEN REPLY #79840 /* ~When I am recovered, we shall have words on what occurred here this day.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",40)
AddJournalEntry(85070,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.1 26.0
  SAY #79841 /* ~I would know the name of the worthy who withstood so much to serve our goddess's cause.~ [OH79841] */
  IF ~~ THEN REPLY #79842 /* ~I am <CHARNAME>.~ */ GOTO 24
  IF ~~ THEN REPLY #79843 /* ~I passed?~ */ GOTO 27
  IF ~~ THEN REPLY #79844 /* ~"Withstood so much"? You call that a trial? I'd face worse from a pack of newborn kittens! ~ */ GOTO 28
END

IF ~~ THEN BEGIN 26 // from: 23.2
  SAY #79845 /* ~Peace, <PRO_SIRMAAM>. Your suffering is at an end.~ [OH79845] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #79846 /* ~You have.~ [OH79846] */
  IF ~~ THEN REPLY #79847 /* ~In that case, my name is <CHARNAME>.~ */ GOTO 24
  IF ~~ THEN REPLY #79848 /* ~Then I'll say good day to you and be on my way.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",40)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 25.2
  SAY #79849 /* ~You've nothing more to prove to me, noble <PRO_SIRMAAM>. You have proven your strength, both in body and conviction.~ [OH79849] */
  IF ~~ THEN REPLY #79850 /* ~My name is <CHARNAME>.~ */ GOTO 24
  IF ~~ THEN REPLY #79851 /* ~My body and conviction are strong, but when it comes to odor, I must bow to you, sir. Good day.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",40)
AddJournalEntry(85070,INFO)
~ EXIT
  IF ~~ THEN REPLY #79852 /* ~I never had anything to prove to you, monk. Now stand aside. I would take my leave of this place.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",40)
AddJournalEntry(85070,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 2.1 5.1 7.1 7.2 8.2
  SAY #79853 /* ~You have failed miserably, <PRO_RACE>! Leave the temple now and never return, or you'll know the wrath of the Twofold Trust.~ [OH79853] */
  IF ~~ THEN REPLY #79854 /* ~Woe unto me. My arrogance has cost me dearly.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",28)
SetGlobal("OHR_BULLIES","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #79855 /* ~I've known the Trust's wrath quite enough for this lifetime, thank you very much.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",28)
SetGlobal("OHR_BULLIES","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #79856 /* ~Someday you'll know my wrath, monk.~ */ DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",28)
SetGlobal("OHR_BULLIES","OH4101",1)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 10.2 12.2 14.2
  SAY #79857 /* ~A valiant effort, <PRO_SIRMAAM>... but a failed one. Go forth, heal, and contemplate the Twofold Truth. When your body is restored and your soul fortified, you may return to take the test again.~ [OH79857] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",30)
AddJournalEntry(85071,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 15.2 17.2 21.2 21.3
  SAY #79858 /* ~Ah! You were so close, <PRO_SIRMAAM>! If only you had had the strength to endure just a little more... but no. You have failed the test. Go forth, heal, and contemplate the Twofold Truth. When your body is restored and your soul fortified, you may return to try and prove your worth to the Trust once more.~ [OH79858] */
  IF ~~ THEN DO ~SetCutSceneLite(TRUE)
SetGlobal("OHR_PAIN_TRIAL","OH4101",30)
AddJournalEntry(85071,INFO)
~ EXIT
END
