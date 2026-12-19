// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDARDUL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDARDUL~

IF ~Global("PhaereJob","GLOBAL",8)
Global("MatronJob","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #51854 /* ~What is this? Who is this impertinent fool that comes before me and dares to speak?~ [ARDULA02] */
  IF ~~ THEN EXTERN ~UDPHAE01~ 115
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51855 /* ~I can see <PRO_HIMHER> well enough, fool girl. You think I am blind? Ehhh... I see nothing special about <PRO_HIMHER>. What fascinates you so?~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 116
END

IF ~~ THEN BEGIN 2 // from:
  SAY #51857 /* ~*This* is that one? Illithids, eye tyrants, gnomes... and the mighty Solaufein! Are you sure? To me, <PRO_HESHE> looks scrawny, and there is... something... odd...~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 117
END

IF ~~ THEN BEGIN 3 // from:
  SAY #51859 /* ~Ehhh... perhaps. Let <PRO_HIMHER> prove it, then, if <PRO_HESHE> is to become so favored in the eyes of Despana.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #51860 /* ~You, <PRO_GIRLBOY>! You there... Veldrin, is it? Pay attention.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #51861 /* ~The eye tyrant you killed coming from their so-called city. It was not the right type. I told the girl here which type I required, and that was not the one.~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 118
END

IF ~~ THEN BEGIN 6 // from:
  SAY #51863 /* ~Silence, girl! I'll not swallow your lies! Speak again and I'll send you into the pits of Lolth... would you like to deal with the drider again so soon, girl?~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #51864 /* ~Now, Veldrin... you have proven yourself as competent. This is good. House Despana needs competence, a rare commodity when one is surrounded by fools.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #51865 /* ~House Despana is about to embark on the path to greatness, Veldrin. You can tie yourself tightly to us. Mother Lolth approves of the successful.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #51866 /* ~But I require something rather rare to begin this path. You might acquire it for me. So I shall give you the task and see if you can earn Despana's favor. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #51870 /* ~I need the blood of one of the neighbor races, Veldrin. The noble races only, and blood from one of their most powerful members. A dangerous task.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #51871 /* ~Your first option is to acquire the blood of an elder orb, most powerful of the eye tyrants. Its blood or its eye. I bade the fool girl do this, but she failed.~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 119
END

IF ~~ THEN BEGIN 12 // from:
  SAY #51873 /* ~SILENCE! You should have checked on it yourself, girl! Do you rely solely on this <PRO_MALEFEMALE> to be your strength and your wits?!~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 120
END

IF ~~ THEN BEGIN 13 // from:
  SAY #51875 /* ~Enough! Should you go after the elder orb, you will no doubt find one in their tunnels in the southeastern portion of the main caverns.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #51876 /* ~Your other options are to gather blood from the elder brain of the illithids or from a prince of the kuo-toa. Either would be as difficult as the elder orb.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #51877 /* ~The elder brain is guarded in the illithid city, through the southeast caverns. An old ruin of the kuo-toa lies in the western caverns, ruled by a mad prince.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #51878 /* ~Go, then, Veldrin. Bring me the blood of one of these creatures. House Despana awaits your return... but do not tarry. This is my command.~ */
  IF ~~ THEN REPLY #58860 /* ~Very well, I will do my best.~ */ DO ~EraseJournalEntry(97334)
AddJournalEntry(97334,QUEST_DONE)
AddJournalEntry(97335,QUEST)
SetGlobal("MatronJob","GLOBAL",2)
~ UNSOLVED_JOURNAL #15792 /* ~The drow summoning ritual

Matron Ardulace has sent me to get the blood of one of the elder races that inhabit the Underdark with the drow. I either need to go to the beholder tunnels in the southeast and kill an elder orb, go to the illithid city in the southeast and kill an elder brain, or go to the kuo-toan ruins in the west and kill a kuo-toan prince. Once I have the blood, I am to return to Ardulace forthwith.~ */ GOTO 65
  IF ~PartyHasItem("MISCBV")~ THEN REPLY #58856 /* ~I actually collected some of the blood from the elder brain when I was at the illithid city earlier. Will this do?~ */ DO ~SetGlobal("MatronJob","GLOBAL",2)~ GOTO 64
  IF ~PartyHasItem("MISCA8")~ THEN REPLY #58857 /* ~I have already encountered an elder orb... I have some of its blood here.~ */ DO ~SetGlobal("MatronJob","GLOBAL",2)~ GOTO 64
  IF ~PartyHasItem("MISCA7")~ THEN REPLY #58858 /* ~I think I already met the kuo-toa you spoke of, and I have some of its blood here.~ */ DO ~SetGlobal("MatronJob","GLOBAL",2)~ GOTO 64
  IF ~~ THEN REPLY #58862 /* ~Forget it! I have no intention of helping you with anything you plan!~ */ GOTO 66
END

IF ~Global("PhaereJob","GLOBAL",8)
Global("MatronJob","GLOBAL",2)
!PartyHasItem("misca8")
!PartyHasItem("misca7")
!PartyHasItem("miscbv")~ THEN BEGIN 17 // from:
  SAY #51889 /* ~I sense you possess none of the blood I require, Veldrin. I know... I have attuned my magic for this. Go, and do not come back without the blood I need.~ */
  IF ~~ THEN EXIT
END

IF ~Global("PhaereJob","GLOBAL",8)
Global("MatronJob","GLOBAL",2)
OR(3)
PartyHasItem("misca8")
PartyHasItem("misca7")
PartyHasItem("miscbv")~ THEN BEGIN 18 // from:
  SAY #51892 /* ~Ahhh... the Spider Queen smiles upon us. Our gamble does not go unwasted, daughter. Your champion has brought us the blood that we need!~ */
  IF ~~ THEN DO ~TakePartyItem("misca8")
TakePartyItem("misca7")
TakePartyItem("miscbv")
DestroyItem("misca8")
DestroyItem("misca7")
DestroyItem("miscbv")
AddXPObject(Player1,28000)
AddXPObject(Player2,28000)
AddXPObject(Player3,28000)
AddXPObject(Player4,28000)
AddXPObject(Player5,28000)
AddXPObject(Player6,28000)~ EXTERN ~UDPHAE01~ 123
END

IF ~~ THEN BEGIN 19 // from:
  SAY #51894 /* ~Indeed. But we must be cautious, daughter, ever cautious. The ritual may be disturbed before it is completed. The silver one may get desperate.~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 124
END

IF ~~ THEN BEGIN 20 // from:
  SAY #51896 /* ~Yes. We cannot be disturbed from the outside. I shall go now and begin the proper preparations. This shall be a glorious day indeed!~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #51897 /* ~Veldrin. You have done House Despana the greatest of services. You will be a <PRO_MALEFEMALE> without equal... riches and slaves shall be yours.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #51898 /* ~I shall see to it as soon as the ritual has been completed. Now is the time for you to rest, strong one... there is nothing more for you to prove to me.~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 125
END

IF ~InPartySlot(LastTalkedToBy,0)
Global("PhaereJob","GLOBAL",9)~ THEN BEGIN 23 // from:
  SAY #51900 /* ~Ehhh? I thought I told you to begone, Veldrin. Rest, if you must... but disturb me no further or you shall find how quickly my favor can be spoiled!~ */
  IF ~~ THEN EXIT
END

IF ~!InPartySlot(LastTalkedToBy,0)
Global("PhaereJob","GLOBAL",9)~ THEN BEGIN 24 // from:
  SAY #51901 /* ~You are one of Veldrin's companions, <MALEFEMALE>? I am deep in preparation... disturb me and your association with Veldrin will mean little in the pits!~ */
  IF ~~ THEN EXIT
END

IF ~Global("PhaereJob","GLOBAL",10)
GlobalLT("udDrowPlot","GLOBAL",18)~ THEN BEGIN 25 // from:
  SAY #52050 /* ~I am preparing for the ritual that will bring the Despana into unquestioned supremacy... so your interruption had better be important, <MALEFEMALE>. Is it?~ */
  IF ~~ THEN REPLY #52053 /* ~Yes, it is. Phaere is planning on betraying you during the ceremony.~ */ GOTO 28
  IF ~~ THEN REPLY #52055 /* ~I think so. I need to ask you some questions.~ */ GOTO 26
  IF ~~ THEN REPLY #52061 /* ~No, I'll go.~ */ GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 25.1
  SAY #52062 /* ~I have no interest in your questions, foolish <MALEFEMALE>. Begone! And do not interrupt me again!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.2
  SAY #52063 /* ~Then begone! Interrupt me again and you will be fed to the driders, impertinent <MALEFEMALE>!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from: 25.0
  SAY #52064 /* ~That is... most interesting, <MALEFEMALE>. It is not the first time a daughter attempted to replace me. I have always succeeded in killing the traitors.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #52065 /* ~But I have had no hint of betrayal from Phaere, and I would not throw away a daughter high in Lolth's favor without proof. Do you *have* proof, <MALEFEMALE>?~ */
  IF ~PartyHasItem("MISC9u")~ THEN REPLY #52066 /* ~Phaere gave me these copies of the dragon eggs to replace the real ones in the treasury.~ */ DO ~TakePartyItem("MISC9u")~ GOTO 30
  IF ~PartyHasItem("MISC9t")~ THEN REPLY #52067 /* ~She had me steal the dragon eggs... these... and intended to replace them with fakes.~ */ DO ~TakePartyItem("MISC9t")~ UNSOLVED_JOURNAL #6535 /* ~The drow summoning ritual

I gave the real dragon eggs to Matron Ardulace, proof of Phaere's treachery, and she has called for Phaere to be brought before her.~ */ GOTO 38
  IF ~PartyHasItem("KEY25")~ THEN REPLY #52068 /* ~She gave me the key to your treasury room, where the dragon eggs are kept.~ */ DO ~TakePartyItem("KEY25")~ GOTO 36
  IF ~~ THEN REPLY #52094 /* ~Ah... no. No, I don't. Just a hunch.~ */ GOTO 39
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #52069 /* ~Let me see those! Yes... very close. I begin to see her plan. I would have been fooled, had this deception not been pointed out to me.~ */
  IF ~PartyHasItem("MISC9t")
!PartyHasItem("MISC9v")~ THEN GOTO 31
  IF ~PartyHasItem("MISC9t")
PartyHasItem("MISC9v")~ THEN GOTO 32
  IF ~!PartyHasItem("MISC9t")~ THEN GOTO 35
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #52070 /* ~And I see the real eggs in your possession. I shall take those. My daughter had to give you her key... the only way into the treasury.~ */
  IF ~~ THEN DO ~TakePartyItem("MISC9t")~ UNSOLVED_JOURNAL #16339 /* ~The drow summoning ritual

I revealed Phaere's treachery to Matron Ardulace, showing her the fake eggs that Phaere gave me. She noticed the real eggs and took them, too... but at least she believes that Phaere is the one behind all of this.~ */ GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 30.1
  SAY #52071 /* ~What of the real eggs, then? Have you taken them from the treasury already, with my daughter's key? If so, give them to me now.~ */
  IF ~PartyHasItem("MISC9t")~ THEN REPLY #52072 /* ~Here you are. (Give her the real eggs.)~ */ DO ~TakePartyItem("MISC9t")~ UNSOLVED_JOURNAL #16339 /* ~The drow summoning ritual

I revealed Phaere's treachery to Matron Ardulace, showing her the fake eggs that Phaere gave me. She noticed the real eggs and took them, too... but at least she believes that Phaere is the one behind all of this.~ */ GOTO 33
  IF ~PartyHasItem("MISC9v")~ THEN REPLY #52073 /* ~Here you are. (Give her Solaufein's eggs.)~ */ DO ~TakePartyItem("MISC9v")
SetGlobal("MatronHasFakeEggs","GLOBAL",1)~ UNSOLVED_JOURNAL #6943 /* ~The drow summoning ritual

I revealed Phaere's treachery to Matron Ardulace by showing her the fake eggs Phaere gave me. She asked for the real ones and was fooled by the fakes that Solaufein gave me. The real eggs are still in my own possession. Ardulace believes me now and has called for Phaere to be punished.~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0 32.1
  SAY #52075 /* ~Excellent. Yes, these are the real ones indeed. And you could only have entered with my daughter's key. Obviously, the foolish girl thought you a simple pet.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 31.0 33.0 36.0 38.0
  SAY #52080 /* ~You shall be rewarded well for your loyalty, <MALEFEMALE>. And my foolish daughter shall be punished for her treachery. Guards! Come to me!~ */
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("udPhaTimerOn","GLOBAL",0)
StartCutSceneMode()
StartCutScene("Cut44r")~ EXIT
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 468
  IF ~!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 139
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 200
END

IF ~~ THEN BEGIN 35 // from: 30.2
  SAY #52083 /* ~But there is no guarantee the deception is Phaere's. It may be your own doing, <MALEFEMALE>. Have you more proof? Or must I kill you for knowing too much?~ */
  IF ~PartyHasItem("KEY25")~ THEN REPLY #52085 /* ~I have the key to the treasury... Phaere gave it to me.~ */ DO ~TakePartyItem("KEY25")~ GOTO 36
  IF ~!PartyHasItem("KEY25")~ THEN REPLY #52086 /* ~Ah... no. No, I don't...~ */ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 29.2 35.0
  SAY #52087 /* ~That is my daughter's copy. The only other besides my own.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #16529 /* ~The drow summoning ritual

The key that Phaere gave me to get the real eggs from the treasury was enough to convince the Matron Ardulace of her treachery. This means I won't be able to get the eggs now... but my chance may come later. Phaere, in the meantime, is about to receive her just desserts.~ */ GOTO 34
END

IF ~~ THEN BEGIN 37 // from: 35.1
  SAY #52088 /* ~This requires more investigation then, I think. In the meantime, foolish <MALEFEMALE>... you die.~ */
  IF ~~ THEN DO ~EraseJournalEntry(9649)
EraseJournalEntry(6405)
EraseJournalEntry(6403)
EraseJournalEntry(6590)
EraseJournalEntry(7147)
EraseJournalEntry(7148)
EraseJournalEntry(15793)
EraseJournalEntry(15792)
EraseJournalEntry(23424)
Enemy()
SetGlobal("DrowCityHostile","GLOBAL",1)~ SOLVED_JOURNAL #22931 /* ~The drow summoning ritual

My clumsy attempt at turning Phaere in to Matron Ardulace has only resulted in Ardulace turning on me and the entire drow city being alerted to my presence. My disguise is up... I shall have to fight my way out of here now if I wish any chance at living.~ */ EXIT
END

IF ~~ THEN BEGIN 38 // from: 29.1
  SAY #52092 /* ~Let me see those! Yes... I begin to see her plan. And if you were able to acquire these, she obviously gave you her key... the only copy other than my own.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 39 // from: 29.3
  SAY #52095 /* ~And my "hunch" is that you shall die today, idiotic <MALEFEMALE>.~ */
  IF ~~ THEN DO ~EraseJournalEntry(9649)
EraseJournalEntry(6405)
EraseJournalEntry(6403)
EraseJournalEntry(6590)
EraseJournalEntry(7147)
EraseJournalEntry(7148)
EraseJournalEntry(15793)
EraseJournalEntry(15792)
EraseJournalEntry(23424)
Enemy()
SetGlobal("DrowCityHostile","GLOBAL",1)~ SOLVED_JOURNAL #22931 /* ~The drow summoning ritual

My clumsy attempt at turning Phaere in to Matron Ardulace has only resulted in Ardulace turning on me and the entire drow city being alerted to my presence. My disguise is up... I shall have to fight my way out of here now if I wish any chance at living.~ */ EXIT
END

IF ~Global("udDrowPlot","GLOBAL",18)~ THEN BEGIN 40 // from:
  SAY #52096 /* ~Guards... bring my eldest daughter to me. Do not allow her to command you otherwise. She has betrayed House Despana.~ */
  IF ~~ THEN DO ~SetGlobal("udDrowPlot","GLOBAL",19)
StartCutSceneMode()
StartCutScene("Cut44s")~ EXIT
END

IF ~~ THEN BEGIN 41 // from:
  SAY #52098 /* ~I see through your innocent words, daughter. You are a fool. You have betrayed House Despana.~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 156
END

IF ~~ THEN BEGIN 42 // from:
  SAY #52100 /* ~Why? Look on who stands with me, daughter... and I think you shall know why.~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 157
END

IF ~~ THEN BEGIN 43 // from:
  SAY #52102 /* ~You *dare* to call the Spider Queen's name?! You are pathetic, Phaere. Pathetic and weak. I should have killed you long ago... I shall rectify that now.~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #52104 /* ~Mother Lolth! I call on you to strike down this impertinent daughter of yours! She is no longer worthy of you! Strike her down!~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 158
END

IF ~Global("udDrowPlot","GLOBAL",21)~ THEN BEGIN 45 // from:
  SAY #52105 /* ~There. It is done. If she had been stronger and more worthy of the Spider Queen, she would have succeeded.~ */
  IF ~~ THEN DO ~SetGlobal("udDrowPlot","GLOBAL",22)~ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #52106 /* ~You have done well yet again, Veldrin. You continue to prove yourself worthy of the House's favor. Very well... you will attend the ritual as it is performed.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #52107 /* ~You will stand in a place of honor and ensure that there are no further... interruptions... that will stop the ritual from reaching completion.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #52108 /* ~Wait here. A guard will be dispatched to bring you to the ritual when it is ready to begin. It shall not be long, favored one.~ */
  IF ~~ THEN DO ~ActionOverride("udmove01",EscapeArea())
ActionOverride("udmove02",EscapeArea())
DestroyItem("key25")
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(1)
JumpToPoint([992.283])
Wait(2)~ UNSOLVED_JOURNAL #5810 /* ~The drow summoning ritual

Ardulace has been impressed by my betrayal of Phaere... enough so that she wishes me to be present at the ritual to prevent any further interruptions. I am to be collected by a guard shortly in order to be brought to the ritual, which is taking place soon.~ */ EXIT
END

IF ~GlobalLT("PhaereJob","GLOBAL",8)
GlobalLT("MatronDisturbed","LOCALS",3)~ THEN BEGIN 49 // from:
  SAY #52119 /* ~I am the matron mother of House Despana, foolish <MALEFEMALE>. Disturb me again without cause, and I shall have you fed to the driders. Begone!~ */
  IF ~~ THEN DO ~IncrementGlobal("MatronDisturbed","LOCALS",1)~ EXIT
END

IF ~GlobalLT("PhaereJob","GLOBAL",8)
Global("MatronDisturbed","LOCALS",3)~ THEN BEGIN 50 // from:
  SAY #52120 /* ~Enough of your impudence! I have been disturbed by you for the last time! Now you shall die, fool!~ */
  IF ~~ THEN DO ~SetGlobal("DrowCityHostile","GLOBAL",1)
Enemy()~ EXIT
END

IF ~Global("udDrowPlot","GLOBAL",30)~ THEN BEGIN 51 // from:
  SAY #52121 /* ~Very well. All preparations have been made... it is time for the ritual to begin. In moments the drow will stand supreme with House Despana first among them.~ */
  IF ~~ THEN DO ~SetGlobal("udDrowPlot","GLOBAL",31)~ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #52122 /* ~Ensure nothing disturbs my casting. When the demon appears, do not interfere. Mistakes from any of you will earn you a quick death and eternal torment.~ */
  IF ~Dead("Phaere")~ THEN GOTO 53
  IF ~!Dead("Phaere")~ THEN GOTO 54
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #52123 /* ~Now... I shall begin.~ */
  IF ~~ THEN DO ~SetGlobalTimer("udDemonSummon","GLOBAL",20)
ForceSpell(Myself,LONG_RED_MIGHT)~ EXIT
END

IF ~~ THEN BEGIN 54 // from: 52.1
  SAY #52124 /* ~Now... I shall begin.~ */
  IF ~~ THEN DO ~SetGlobalTimer("udDemonSummon","GLOBAL",20)
ForceSpell(Myself,LONG_RED_MIGHT)~ EXIT
END

IF ~Global("udDrowPlot","GLOBAL",32)~ THEN BEGIN 55 // from:
  SAY #52125 /* ~You fool! Damnable, insolent insect! The ritual cannot be recast—you have interfered and caused our ruin!~ [ARDULA07] */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #52126 /* ~No drow would be so insipid as to DARE such a thing! Who are you?! Why are you here?! I *shall* find out, and then I shall TEAR YOU LIMB FROM LIMB!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearActions(Player1)
ClearActions(Player2)
ClearActions(Player3)
ClearActions(Player4)
ClearActions(Player5)
ClearActions(Player6)
EraseJournalEntry(5810)
EraseJournalEntry(6535)
EraseJournalEntry(16529)
EraseJournalEntry(6943)
EraseJournalEntry(16339)
EraseJournalEntry(9649)
EraseJournalEntry(6405)
EraseJournalEntry(6403)
EraseJournalEntry(6590)
EraseJournalEntry(7147)
EraseJournalEntry(7148)
EraseJournalEntry(15793)
EraseJournalEntry(15792)
EraseJournalEntry(23424)
SetGlobal("udDrowPlot","GLOBAL",33)
ForceSpell(Myself,DO_NOTHING)
ActionOverride(Player1,ApplySpell(Myself,UNDER_NORM))
ActionOverride(Player2,ApplySpell(Myself,UNDER_NORM))
ActionOverride(Player3,ApplySpell(Myself,UNDER_NORM))
ActionOverride(Player4,ApplySpell(Myself,UNDER_NORM))
ActionOverride(Player5,ApplySpell(Myself,UNDER_NORM))
ActionOverride(Player6,ApplySpell(Myself,UNDER_NORM))
Wait(1)
EndCutSceneMode()~ SOLVED_JOURNAL #6954 /* ~The drow summoning ritual

With Phaere dead and Matron Mother Ardulace's ritual stopped in mid-casting, the drow's plans have been ruined. According to the silver dragon's imp, Ardulace must be killed so that the seal on Ust Natha is lifted... and then I must flee the city with the dragon's eggs as quickly as possible!~ */ EXIT
END

IF ~OR(2)
Global("udDrowPlot","GLOBAL",33)
Global("udDrowPlot","GLOBAL",36)~ THEN BEGIN 57 // from:
  SAY #52127 /* ~WHAT?! Surface creatures?! Here?! Hidden amongst us?! YOU SHALL DIE HORRIBLY FOR THIS IGNOMINY! GUARDS! KILL THEM ALL!~ */
  IF ~~ THEN DO ~ActionOverride("udDemon",Enemy())
SetGlobalTimer("udEscape","GLOBAL",120)
Enemy()~ EXIT
END

IF ~~ THEN BEGIN 58 // from:
  SAY #52129 /* ~I have good reason, lord of the nether pits! I beseech you to aid the drow cause in the war against our hated surface cousins, to carve their pale flesh! ~ */
  IF ~~ THEN EXTERN ~UDDEMON~ 1
END

IF ~~ THEN BEGIN 59 // from:
  SAY #52131 /* ~I offer you *these*, lord of fiends... eggs of a silver dragon, a self-righteous creature of light. Yours to do with as you please, in return for your aid.~ */
  IF ~OR(2)
!Dead("Phaere")
Global("MatronHasFakeEggs","GLOBAL",1)~ THEN EXTERN ~UDDEMON~ 5
  IF ~Dead("Phaere")
Global("MatronHasFakeEggs","GLOBAL",0)~ THEN EXTERN ~UDDEMON~ 2
  IF ~HasItem("MISC9T","ARDULACE")~ THEN EXTERN ~UDDEMON~ 2
END

IF ~~ THEN BEGIN 60 // from:
  SAY #52133 /* ~Then take them! Take them and destroy our elven enemies!~ */
  IF ~~ THEN DO ~EraseJournalEntry(97338)
AddJournalEntry(97339,QUEST)
DestroyItem("MISC9t")
GiveItemCreate("MISCBY","UDDEMON",0,0,0)
SetGlobal("EggsDie","GLOBAL",1)
~ EXTERN ~UDDEMON~ 3
END

IF ~Global("udDrowPlot","GLOBAL",35)~ THEN BEGIN 61 // from:
  SAY #52135 /* ~WHAT?! Veldrin is... is a surface <PRO_RACE>? No! NO! AN OUTRAGE! DESTROY THE SURFACERS, LORD OF DARKNESS! KILL THEM ALL!~ */
  IF ~~ THEN DO ~SetGlobal("udDrowPlot","GLOBAL",36)
Enemy()~ EXTERN ~UDDEMON~ 4
END

IF ~~ THEN BEGIN 62 // from:
  SAY #52138 /* ~Wh-what do you mean, O dark lord? These... these are—~ */
  IF ~~ THEN EXTERN ~UDDEMON~ 6
END

IF ~~ THEN BEGIN 63 // from:
  SAY #52140 /* ~NO! NO! LOLTH PROTECT YOUR FAITHF—~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,CLERIC_FLAME_STRIKE)
SetGlobalTimer("udEscape","GLOBAL",180)
SetGlobal("udDemonHasDoneTheKill","GLOBAL",1)
Unlock("Door02")
Unlock("Door01")
Wait(1)
Kill(Myself)~ EXIT
END

IF ~~ THEN BEGIN 64 // from: 16.1 16.2 16.3
  SAY #58859 /* ~You... you have already...? Yes. Yes, you have! I have attuned my magic to sense this blood, but I did not think to look for it on you!~ */
  IF ~~ THEN EXTERN ~UDPHAE01~ 122
END

IF ~~ THEN BEGIN 65 // from: 16.0
  SAY #58861 /* ~Of course you will. Go now and begin your task.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 66 // from: 16.4
  SAY #58863 /* ~A pity. It seems you were wrong about this one, my daughter. Now it is time to kill <PRO_HIMHER> and find another pawn. So be it.~ */
  IF ~~ THEN DO ~EraseJournalEntry(7096)
EraseJournalEntry(15787)
EraseJournalEntry(20170)
EraseJournalEntry(9978)
EraseJournalEntry(5832)
EraseJournalEntry(15725)
EraseJournalEntry(23500)
EraseJournalEntry(11690)
EraseJournalEntry(15746)
EraseJournalEntry(15745)
EraseJournalEntry(23519)
EraseJournalEntry(6933)
EraseJournalEntry(23486)
EraseJournalEntry(23485)
EraseJournalEntry(23445)
EraseJournalEntry(23444)
EraseJournalEntry(15793)
EraseJournalEntry(15792)
EraseJournalEntry(23424)
SetGlobal("DrowCityHostile","GLOBAL",1)
ActionOverride("Phaere",Enemy())
Enemy()~ EXIT
END
