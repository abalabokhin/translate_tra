// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHKORK.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHKORK~

IF ~  Global("OHH_korkorran","GLOBAL",0)
IsValidForPartyDialogue("hexxat")
~ THEN BEGIN 0 // from:
  SAY #85711 /* ~Who are you? Who trespasses in and destroys my home?~ [OH85711] */
  IF ~~ THEN REPLY #85786 /* ~My name is <CHARNAME>.~ */ DO ~SetGlobal("OHH_korkorran","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #85787 /* ~Destroys? I've done you a favor. I don't know if you're aware of this, but your whole place was crawling with undead before I got here.~ */ DO ~SetGlobal("OHH_korkorran","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #85788 /* ~You can call me L.~ */ DO ~SetGlobal("OHH_korkorran","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #85712 /* ~My former master sent you, then. You are to tame his rebellious servant?~ [OH85712] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 239
END

IF ~~ THEN BEGIN 2 // from:
  SAY #85713 /* ~You're Hexxat, are you not?~ [OH85713] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 240
END

IF ~~ THEN BEGIN 3 // from: 5.0
  SAY #85714 /* ~L spoke highly of you once. And then he spoke of you not at all. Now I know why.~ [OH85714] */
  IF ~~ THEN REPLY #85789 /* ~The past is the past. It means nothing now.~ */ GOTO 8
  IF ~~ THEN REPLY #85790 /* ~Remind me again why I'm not in the process of utterly destroying you?~ */ EXTERN ~HEXXA25J~ 241
  IF ~~ THEN REPLY #85791 /* ~No more talk. It's time to kill, or die.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #85715 /* ~Agreed.~ [OH85715] */
  IF ~~ THEN DO ~SetGlobal("ohh_add_journal_86501","oh7300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.0
  SAY #85716 /* ~I do not know this name. But there beside you... it is Hexxat, is it not?~ [OH85716] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #85717 /* ~You'll join their number soon enough.~ [OH85717] */
  IF ~~ THEN REPLY #85795 /* ~That number will be zero once you're destroyed.~ */ GOTO 12
  IF ~~ THEN REPLY #85796 /* ~Joining their number ever is too soon for me.~ */ GOTO 7
  IF ~~ THEN REPLY #85797 /* ~You'll join them in their final slumber now, monster.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #85718 /* ~You'll change your mind—or perhaps I should say I will change it.~ [OH85718] */
  IF ~~ THEN DO ~SetGlobal("ohh_add_journal_86501","oh7300",1)
SetGlobal("OHH_viccomment","OH7300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.0
  SAY #85719 /* ~Is that true, Hexxat? Are you happy with your lot in—heh, well, it's not really a life now, is it?~ [OH85719] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 243
END

IF ~~ THEN BEGIN 9 // from:
  SAY #85725 /* ~A vampire has many powers, far beyond those of normal humans. And many weaknesses, too. Some would gladly trade their humanity for a vampire's kiss. But you were not one of them, were you?~ [OH85725] */
  IF ~~ THEN REPLY #85801 /* ~You don't have to answer that, Hexxat.~ */ DO ~SetGlobal("ohh_kork_offered_mortality","global",1)
~ EXTERN ~HEXXA25J~ 244
  IF ~~ THEN REPLY #85802 /* ~What's done is done. We cannot let the past take the future hostage.~ */ DO ~SetGlobal("ohh_kork_offered_mortality","global",1)
~ EXTERN ~HEXXA25J~ 244
  IF ~~ THEN REPLY #85803 /* ~This goes no further, fiend.~ */ DO ~SetGlobal("ohh_kork_offered_mortality","global",1)
~ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 6.2
  SAY #85743 /* ~There will be no rest for you, <PRO_RACE>—not even in death!~ [OH85743] */
  IF ~~ THEN DO ~SetGlobal("ohh_add_journal_86501","oh7300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #85744 /* ~The only screams you hear will be echoes of your own as you die by my hand!~ [OH85744] */
  IF ~~ THEN DO ~SetGlobal("ohh_add_journal_86501","oh7300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 6.0
  SAY #85745 /* ~That it would be—had you the power to destroy me.~ [OH85745] */
  IF ~~ THEN DO ~SetGlobal("ohh_add_journal_86501","oh7300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.2
  SAY #85746 /* ~That is true enough—for one of us, at least.~ [OH85746] */
  IF ~~ THEN DO ~SetGlobal("ohh_add_journal_86501","oh7300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #85747 /* ~If it's humanity you want, I can give you that as easily as the one who sent you.~ [OH85747] */
  IF ~~ THEN DO ~SetGlobal("ohh_kork_offered_mortality","global",1)
~ EXTERN ~HEXXA25J~ 248
END

IF ~~ THEN BEGIN 15 // from:
  SAY #85748 /* ~In exchange, you and your friends shall leave this place, never to return.~ [OH85748] */
  IF ~~ THEN REPLY #85809 /* ~But why would you sacrifice all that you've gained?~ */ EXTERN ~HEXXA25J~ 254
  IF ~~ THEN REPLY #85810 /* ~If you truly would be mortal again, you should take the lich's offer.~ */ EXTERN ~HEXXA25J~ 253
  IF ~~ THEN REPLY #85811 /* ~Sounds like a good deal to me.~ */ EXTERN ~HEXXA25J~ 251
  IF ~~ THEN REPLY #85812 /* ~You and L have a deal, Hexxat.~ */ EXTERN ~HEXXA25J~ 255
END

IF ~~ THEN BEGIN 16 // from:
  SAY #85749 /* ~Then die!~ [OH85749] */
  IF ~~ THEN DO ~SetGlobal("ohh_add_journal_86501","oh7300",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #85750 /* ~Very well.~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 18 // from:
  SAY #85751 /* ~You don't know?~ [OH85751] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 258
END

IF ~~ THEN BEGIN 19 // from: 17.0
  SAY #85752 /* ~You asked for this, Hexxat.~ [OH85752] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatmortal","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 21.2
  SAY #85753 /* ~Come end it, then—or try to!~ [OH85753] */
  IF ~~ THEN DO ~AddJournalEntry(86503,INFO)
SetGlobal("OHH_hexxatdeadcomments","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~  Global("OHH_hexxatmortal","GLOBAL",2)
AreaCheck("OH7300")
~ THEN BEGIN 21 // from:
  SAY #86671 /* ~Hrmm. Mortality. I never did understand the appeal.~ [OH86671] */
  IF ~~ THEN REPLY #85828 /* ~No! What have you done?~ */ DO ~SetGlobal("OHH_hexxatmortal","GLOBAL",3)
~ GOTO 22
  IF ~~ THEN REPLY #85829 /* ~I really should've seen this coming.~ */ DO ~SetGlobal("OHH_hexxatmortal","GLOBAL",3)
~ GOTO 28
  IF ~~ THEN REPLY #85830 /* ~You just made the last mistake of your misbegotten semi-life, monster!~ */ DO ~SetGlobal("OHH_hexxatmortal","GLOBAL",3)
~ GOTO 20
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #85754 /* ~I gave her what she wanted—her humanity. All two hundred and thirty-seven years of it.~ [OH85754] */
  IF ~~ THEN REPLY #85831 /* ~Restore her. Now!~ */ GOTO 23
  IF ~~ THEN REPLY #86480 /* ~You think this is some kind of joke?~ */ GOTO 26
  IF ~~ THEN REPLY #85832 /* ~And in doing so, instigated your doom!~ */ GOTO 27
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #85755 /* ~I could... but why would I, now that I've got your little trinket?~ [OH85755] */
  IF ~~ THEN REPLY #85833 /* ~I'll spread your pieces from Thay to Athkatla, hellspawn!~ */ GOTO 24
  IF ~~ THEN REPLY #85834 /* ~You think I need some toy to lay you low?~ */ GOTO 25
  IF ~~ THEN REPLY #85835 /* ~Here, let me show you.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.2
  SAY #85756 /* ~Yes, do that. Join Hexxat in the Hells!~ [OH85756] */
  IF ~~ THEN DO ~AddJournalEntry(86503,INFO)
SetGlobal("OHH_hexxatdeadcomments","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #85757 /* ~I think this toy was your only hope of surviving this place.~ [OH85757] */
  IF ~~ THEN DO ~AddJournalEntry(86503,INFO)
SetGlobal("OHH_hexxatdeadcomments","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 22.1
  SAY #85758 /* ~You are not amused? No matter. I'll carve you a smile that will last forever.~ [OH85758] */
  IF ~~ THEN DO ~AddJournalEntry(86503,INFO)
SetGlobal("OHH_hexxatdeadcomments","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 22.2 28.2 30.2 31.0
  SAY #85759 /* ~Join your vampire trollop in the Hells, <PRO_RACE>!~ [OH85759] */
  IF ~~ THEN DO ~AddJournalEntry(86503,INFO)
SetGlobal("OHH_hexxatdeadcomments","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 21.1
  SAY #85760 /* ~Oh, you really should have. Now, I believe we had a deal. I kept my end of the bargain. Will you do the same?~ [OH85760] */
  IF ~~ THEN REPLY #85836 /* ~Out of respect for Hexxat, I will. Pray we never cross paths again.~ */ GOTO 29
  IF ~~ THEN REPLY #85837 /* ~I will—once you give me the Casque.~ */ GOTO 30
  IF ~~ THEN REPLY #85838 /* ~I'll see you burn for this, Korkorran. With holy water, I'll turn your ashes to mud.~ */ GOTO 27
END

IF ~~ THEN BEGIN 29 // from: 28.0 30.1
  SAY #85761 /* ~It's been a pleasure doing business with you, <PRO_RACE>.~ [OH85761] */
  IF ~~ THEN DO ~AddJournalEntry(86502,INFO)
SetGlobal("OHH_hexxatdeadcomments","GLOBAL",1)
SetGlobal("OHH_korkagreedleave","OH7300",1)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 28.1
  SAY #85762 /* ~This? Oh no, I think I'll be keeping this.~ [OH85762] */
  IF ~~ THEN REPLY #85839 /* ~Hand it over, lich. I won't ask again.~ */ GOTO 31
  IF ~~ THEN REPLY #85840 /* ~Very well, then. Get me out of here.~ */ GOTO 29
  IF ~~ THEN REPLY #85841 /* ~You made your choice. You won't have to live with it long.~ */ GOTO 27
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #85763 /* ~I hardly think you're in a position to be making demands.~ [OH85763] */
  IF ~~ THEN REPLY #85842 /* ~You'll find out what position I'm in if you don't give me the Casque.~ */ GOTO 27
  IF ~~ THEN REPLY #85843 /* ~Think again. Very carefully.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.1
  SAY #85764 /* ~All right... After considering the matter, I realize you can go join your bloodsucking friend in the Hells!~ [OH85764] */
  IF ~~ THEN DO ~AddJournalEntry(86503,INFO)
SetGlobal("OHH_hexxatdeadcomments","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~  Global("OHH_korkorran","GLOBAL",0)
!IsValidForPartyDialogue("hexxat")
~ THEN BEGIN 33 // from:
  SAY #85773 /* ~Who are you? Who trespasses and destroys my home?~ [OH85773] */
  IF ~~ THEN REPLY #85844 /* ~My name is <CHARNAME>.~ */ DO ~SetGlobal("OHH_korkorran","GLOBAL",1)
~ GOTO 41
  IF ~~ THEN REPLY #85845 /* ~Destroys? I've done you a favor. I don't know if you're aware of this, but your whole place was crawling with undead before I got here.~ */ DO ~SetGlobal("OHH_korkorran","GLOBAL",1)
~ GOTO 42
  IF ~~ THEN REPLY #85846 /* ~You can call me L.~ */ DO ~SetGlobal("OHH_korkorran","GLOBAL",1)
~ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.2
  SAY #85774 /* ~My former master sent you, then. You are to tame his rebellious servant?~ [OH85774] */
  IF ~~ THEN REPLY #85847 /* ~That was the plan.~ */ GOTO 35
  IF ~~ THEN REPLY #85848 /* ~I will tame you, one way or another.~ */ GOTO 37
  IF ~~ THEN REPLY #85849 /* ~What L wants is no longer relevant. Let me go on my way, and I'll leave you in peace.~ */ GOTO 38
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #85775 /* ~Plans change.~ [OH85775] */
  IF ~~ THEN REPLY #85850 /* ~This is true.~ */ GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #85776 /* ~Lives end.~ [OH85776] */
  IF ~~ THEN DO ~AddJournalEntry(100269,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 34.1
  SAY #85777 /* ~Let's see you try it, then!~ [OH85777] */
  IF ~~ THEN DO ~AddJournalEntry(100269,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 38 // from: 34.2
  SAY #85778 /* ~You've damaged my home, slain my servants. I cannot let that go unpunished.~ [OH85778] */
  IF ~~ THEN REPLY #85851 /* ~Fine. We do it the hard way, then.~ */ GOTO 40
  IF ~  OR(2)
CheckStatLT(Player1,18,STR)
CheckStatLT(Player1,17,CHR)
~ THEN REPLY #85852 /* ~You could. And if you want to survive this <DAYNIGHTALL>, you will.~ */ GOTO 40
  IF ~  CheckStatGT(Player1,17,STR)
CheckStatGT(Player1,16,CHR)
~ THEN REPLY #85852 /* ~You could. And if you want to survive this <DAYNIGHTALL>, you will.~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.2
  SAY #85779 /* ~I'll not see more resources lost to your vandalism, <PRO_RACE>. Go, and never return.~ [OH85779] */
  IF ~~ THEN DO ~SetGlobal("OHH_korkagreedleave","OH7300",1)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.0 38.1
  SAY #85780 /* ~Die!~ [OH85780] */
  IF ~~ THEN DO ~AddJournalEntry(100269,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 33.0
  SAY #85781 /* ~I do not know this name. I do know what you have done, and for that, you must pay.~ [OH85781] */
  IF ~~ THEN DO ~AddJournalEntry(100269,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 33.1
  SAY #85782 /* ~You'll join their number soon enough.~ [OH85782] */
  IF ~~ THEN REPLY #85853 /* ~That number will be zero once you're destroyed.~ */ GOTO 45
  IF ~~ THEN REPLY #85854 /* ~Joining their number ever is too soon for me.~ */ GOTO 43
  IF ~~ THEN REPLY #85855 /* ~You'll join them in their final slumber now, monster.~ */ GOTO 44
END

IF ~~ THEN BEGIN 43 // from: 42.1
  SAY #85783 /* ~You'll change your mind—or perhaps I should say I will change it.~ [OH85783] */
  IF ~~ THEN DO ~AddJournalEntry(100269,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 42.2
  SAY #85784 /* ~There will be no rest for you, <PRO_RACE>—not even in death!~ [OH85784] */
  IF ~~ THEN DO ~AddJournalEntry(100269,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 42.0
  SAY #85785 /* ~That it would be—had you the power to destroy me.~ [OH85785] */
  IF ~~ THEN DO ~AddJournalEntry(100269,INFO)
Enemy()
~ EXIT
END

IF ~  Global("OHH_korkfalls","OH7300",1)
~ THEN BEGIN 46 // from:
  SAY #85856 /* ~YOU HAVE DONE WELL, HEXXAT.~ [OH85856] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 262
  IF ~  IsValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 23
END

IF ~~ THEN BEGIN 47 // from:
  SAY #85857 /* ~GO ABOUT YOUR BUSINESS FOR NOW. CABRINA WILL CONTACT YOU SHORTLY.~ [OH85857] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 263
END

IF ~~ THEN BEGIN 48 // from:
  SAY #86167 /* ~CABRINA. YOU HAVE BROUGHT THE VAMPIRE?~ [OH86167] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 38
END

IF ~~ THEN BEGIN 49 // from:
  SAY #86174 /* ~THE OVERMIND IS RESTORED. MY MINION ONCE AGAIN BOWS TO MY WILL.~ [OH86174] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 266
END

IF ~~ THEN BEGIN 50 // from:
  SAY #86176 /* ~SO YOU DO KNOW WHO I AM. WHEN DID YOU FIND OUT?~ [OH86176] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 270
END

IF ~~ THEN BEGIN 51 // from:
  SAY #86185 /* ~YOU HAVE DONE ME A SERVICE, AND I HAVE PROMISED YOU ONE IN RETURN.~ [OH86185] */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 52 // from:
  SAY #86186 /* ~AS I AM WITH HER.~ [OH86186] */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 51.0 52.0
  SAY #86187 /* ~IF IT IS STILL YOUR WISH, HEXXAT, I WILL MAKE YOU MORTAL AGAIN.~ [OH86187] */
  IF ~~ THEN REPLY #86188 /* ~Make you mortal? That's the deal you struck with him?~ */ EXTERN ~HEXXA25J~ 271
  IF ~~ THEN REPLY #86189 /* ~You can do that?~ */ GOTO 54
  IF ~~ THEN REPLY #86190 /* ~And lose your vampiric powers? Ridiculous!~ */ EXTERN ~HEXXA25J~ 273
  IF ~~ THEN REPLY #86191 /* ~You're talking nonsense, lich. I'll hear no more of it. Come on, Hexxat, let us leave this place.~ */ EXTERN ~HEXXA25J~ 272
END

IF ~~ THEN BEGIN 54 // from: 53.1
  SAY #86272 /* ~AFTER A FASHION.~ [OH86272] */
  IF ~~ THEN REPLY #86299 /* ~That qualifier has a sinister air to it. Explain yourself.~ */ GOTO 56
  IF ~~ THEN REPLY #86300 /* ~And here comes fine print...~ */ EXTERN ~HEXXA25J~ 277
  IF ~~ THEN REPLY #86301 /* ~Walk away from him, Hexxat. Walk away and be done with him now.~ */ EXTERN ~HEXXA25J~ 273
  IF ~~ THEN REPLY #86302 /* ~I don't care to hear what fashion that might be. Neither should you, Hexxat.~ */ EXTERN ~HEXXA25J~ 272
END

IF ~~ THEN BEGIN 55 // from:
  SAY #86273 /* ~SHE HAS NOTHING TO FEAR FROM ME. BUT THERE IS SOMETHING YOU MUST UNDERSTAND, HEXXAT.~ [OH86273] */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 54.0 55.0
  SAY #86274 /* ~YOUR HUMANITY I CAN RESTORE. THE TIME YOU'VE LOST, I CANNOT. BECOME MORTAL AGAIN AND YOU'LL FEEL THE WEIGHT OF THE LAST TWO CENTURIES UPON YOU.~ [OH86274] */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #86275 /* ~YOU WILL DIE. BUT YOU WILL DIE AS A MORTAL.~ [OH86275] */
  IF ~~ THEN REPLY #86311 /* ~Out of the question. I'll not allow it.~ */ EXTERN ~HEXXA25J~ 295
  IF ~~ THEN REPLY #86312 /* ~Is that what you want, Hexxat? Truly?~ */ EXTERN ~HEXXA25J~ 282
  IF ~~ THEN REPLY #86313 /* ~You see, Hexxat? There is no life for you—no mortal life, at any rate.~ */ EXTERN ~HEXXA25J~ 282
  IF ~~ THEN REPLY #86314 /* ~And that is the end of this conversation. Come on, Hexxat.~ */ EXTERN ~HEXXA25J~ 279
END

IF ~~ THEN BEGIN 58 // from:
  SAY #86277 /* ~YOU'VE MADE YOUR DECISION, THEN?~ [OH86277] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 310
END

IF ~~ THEN BEGIN 59 // from:
  SAY #86278 /* ~YOUR DECISION, HEXXAT?~ [OH86278] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 310
END

IF ~~ THEN BEGIN 60 // from:
  SAY #86280 /* ~HAVE YOU MADE A DECISION, HEXXAT?~ [OH86280] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 294
END

IF ~~ THEN BEGIN 61 // from:
  SAY #86283 /* ~ALL DEBTS BETWEEN US ARE BALANCED. YOU WILL NOT SEE ME, OR THIS VESSEL, AGAIN.~ [OH86283] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 40
END

IF ~~ THEN BEGIN 62 // from:
  SAY #86284 /* ~THE PACT IS SEALED.~ [OH86284] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatmortal","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 63 // from:
  SAY #86285 /* ~OUR BUSINESS HERE IS COMPLETE. YOU WILL NOT SEE ME AGAIN.~ [OH86285] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatdeadcomments","GLOBAL",1)
SetGlobal("OHH_cabkorkleave","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 64 // from:
  SAY #86286 /* ~WE SHALL LEAVE NOW. YOU WILL NOT SEE US AGAIN.~ [OH86286] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabkorkleave","GLOBAL",1)
~ EXIT
END
