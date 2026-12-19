// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CORGEIG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CORGEIG~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1822 /* ~Is there a reason you are here? You should make an appointment to request an audience, or speak directly with Officer Roenall. He serves well as liaison to the nobility.~ [CORGEI02] */
  IF ~Global("NaliaArrested","GLOBAL",1)~ THEN REPLY #1823 /* ~You should stop and examine him a bit closer. He is not as he seems!~ */ GOTO 1
  IF ~~ THEN REPLY #1824 /* ~Sorry to bother you. I was just looking around.~ */ GOTO 19
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.1 18.1
  SAY #1826 /* ~So you are suggesting that one of my officers has behaved inappropriately? What is your evidence of this? What are your claims?~ */
  IF ~~ THEN REPLY #1828 /* ~He imprisoned Nalia de'Arnise to force her submission to an arranged marriage.~ */ GOTO 2
  IF ~Global("TalkedToBarg","GLOBAL",1)~ THEN REPLY #1829 /* ~Isaea finances pirates. I have a witness to these events; a man named Barg.~ */ GOTO 5
  IF ~PartyHasItem("Misc8n")~ THEN REPLY #1830 /* ~Isaea has possession of smuggled gems, a fact proven by his own records. ~ */ GOTO 6
  IF ~PartyHasItem("Misc8p")~ THEN REPLY #1831 /* ~Isaea Roenall deals in slaves. His insignia was used on slave documents.~ */ GOTO 7
  IF ~~ THEN REPLY #1834 /* ~I fear I may have been too rash in my conclusions. Forgive my outburst.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #1832 /* ~Serious charges indeed. However, I am familiar with the young woman in question, and she is hardly to be considered innocent by default. ~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 3 // from: 23.0
  SAY #1833 /* ~I thank you for the concern you have shown, but in this instance, it is misguided. Have you anything else I can help you with?~ */
  IF ~~ THEN REPLY #1836 /* ~No. That will be all. I might have been premature in my judgments.~ */ GOTO 4
  IF ~~ THEN REPLY #1837 /* ~Perhaps. I still think Isaea should be looked into closely.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 1.4 3.0 18.0
  SAY #1835 /* ~Please, good citizen, if you are to besmirch the name of one of my officers, you had best make sure you can back up said arguments. ~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #1838 /* ~A scathing claim, but not enough to pursue a man. Barg is a known scoundrel; his testimony is questionable. Have you other charges that cast further doubt?~ */
  IF ~~ THEN REPLY #1839 /* ~Not at this time.~ */ GOTO 8
  IF ~PartyHasItem("Misc8n")~ THEN REPLY #1840 /* ~Isaea has possession of smuggled gems, a fact proven by his own records. ~ */ GOTO 9
  IF ~PartyHasItem("Misc8p")~ THEN REPLY #1841 /* ~Isaea Roenall deals in slaves. His insignia was used on slave documents.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 1.2
  SAY #1842 /* ~This may have been a simple clerical error. Combined with other charges, it might warrant an inquiry, but alone it does not. Have you other charges to make?~ */
  IF ~~ THEN REPLY #1843 /* ~Not at this time.~ */ GOTO 8
  IF ~Global("TalkedToBarg","GLOBAL",1)~ THEN REPLY #1844 /* ~Isaea finances pirates. I have a witness to these events; a man named Barg.~ */ GOTO 13
  IF ~PartyHasItem("Misc8p")~ THEN REPLY #1845 /* ~Isaea Roenall deals in slaves. His insignia was used on slave documents.~ */ GOTO 14
END

IF ~~ THEN BEGIN 7 // from: 1.3
  SAY #1846 /* ~Any number of factors could place his insignia there and not directly involve him. Alone it is not worth the risk of defaming an innocent man. Have you other charges?~ */
  IF ~~ THEN REPLY #1847 /* ~Not at this time.~ */ GOTO 8
  IF ~Global("TalkedToBarg","GLOBAL",1)~ THEN REPLY #1848 /* ~Isaea finances pirates. I have a witness to these events; a man named Barg.~ */ GOTO 16
  IF ~PartyHasItem("Misc8n")~ THEN REPLY #1849 /* ~Isaea has possession of smuggled gems, a fact proven by his own records. ~ */ GOTO 17
END

IF ~~ THEN BEGIN 8 // from: 5.0 6.0 7.0 9.0 10.0 13.0 14.0 16.0 17.0
  SAY #1850 /* ~If you make further claims of a circumstantial nature, you had better provide enough of them that they warrant investigation despite their inconclusive nature alone. ~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 9 // from: 5.1
  SAY #1851 /* ~This may have been a simple clerical error. Combined with other charges, it might warrant an inquiry, but alone it does not. Have you other charges to make?~ */
  IF ~~ THEN REPLY #1852 /* ~Not at this time.~ */ GOTO 8
  IF ~PartyHasItem("Misc8p")~ THEN REPLY #1853 /* ~Isaea Roenall deals in slaves. His insignia was used on slave documents.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 5.2
  SAY #1854 /* ~Any number of factors could place his insignia there. Combined with the previous it does seem odd, but still more is needed to warrant investigation.~ */
  IF ~~ THEN REPLY #1855 /* ~I have nothing else at this time.~ */ GOTO 8
  IF ~PartyHasItem("Misc8n")~ THEN REPLY #1856 /* ~Isaea has possession of smuggled gems, a fact proven by his own records. ~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 9.1 13.1
  SAY #1857 /* ~Any hint of association with the slave trade can ruin a man, and your claims are all circumstantial, but there is enough here to warrant investigating officially. ~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 12 // from: 10.1 16.1
  SAY #1858 /* ~This may be a clerical error, but combined with the previous, it does seem suspicious. We must endeavor to uncover the truth of the matter as best we can.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 13 // from: 6.1
  SAY #1859 /* ~A scathing claim, but this "Barg" is a known scoundrel; his testimony is questionable. With the previous, it is suspicious, but not enough to slander Isaea's name.~ */
  IF ~~ THEN REPLY #1860 /* ~I have nothing else at this time.~ */ GOTO 8
  IF ~PartyHasItem("Misc8p")~ THEN REPLY #1861 /* ~Isaea Roenall deals in slaves. His insignia was used on slave documents.~ */ GOTO 11
END

IF ~~ THEN BEGIN 14 // from: 6.2
  SAY #1862 /* ~Any number of factors could place his insignia there and still not prove an association with slavers. With the previous, it does appear alarming, but more is needed.~ */
  IF ~~ THEN REPLY #1863 /* ~I have nothing else at this time.~ */ GOTO 8
  IF ~Global("TalkedToBarg","GLOBAL",1)~ THEN REPLY #1864 /* ~Isaea finances pirates. I have a witness to these events; a man named Barg.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.1 17.1
  SAY #1865 /* ~Barg is a scoundrel; his testimony is questionable. Still, all of this together is disturbing. There is enough here to warrant an investigation despite the risks to Isaea's name.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 16 // from: 7.1
  SAY #1866 /* ~A scathing claim, but Barg is a scoundrel; his testimony is questionable. The two claims are still not enough to endanger Isaea's name. Have you additional charges?~ */
  IF ~~ THEN REPLY #1867 /* ~Not at this time.~ */ GOTO 8
  IF ~PartyHasItem("Misc8n")~ THEN REPLY #1868 /* ~Isaea has possession of smuggled gems, a fact proven by his own records. ~ */ GOTO 12
END

IF ~~ THEN BEGIN 17 // from: 7.2
  SAY #1869 /* ~This may have been a clerical error. The two charges are damaging, but still not enough to slander Isaea. Have you other charges that remove all doubt?~ */
  IF ~~ THEN REPLY #1870 /* ~Not at this time.~ */ GOTO 8
  IF ~Global("TalkedToBarg","GLOBAL",1)~ THEN REPLY #1871 /* ~Isaea finances pirates. I have a witness to these events; a man named Barg.~ */ GOTO 15
END

IF ~Global("RoenalConvict","GLOBAL",0)~ THEN BEGIN 18 // from:
  SAY #1872 /* ~I see you have returned. Have you new evidence you wish to show me, or have you given up on this foolish enterprise?~ [CORGEI06] */
  IF ~~ THEN REPLY #1873 /* ~No, I do not have anything to show you at this time. ~ */ GOTO 4
  IF ~~ THEN REPLY #1874 /* ~I may have important information about the conduct of one Isaea Roenall.~ */ GOTO 1
END

IF ~~ THEN BEGIN 19 // from: 0.1
  SAY #1825 /* ~As you will, but you may not be allowed access to some areas. This is the heart of government, after all. ~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 12.0 15.0 26.0
  SAY #1877 /* ~It will take some time to fully investigate, but we should know tomorrow if an inquiry is warranted. I suggest you return then. ~ [CORGEI08] */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 21 // from: 27.0
  SAY #1878 /* ~If your allegations are false, however, you may find yourself indebted to Isaea. I will have Isaea summoned here, and we will see what course must be taken.~ */
  IF ~~ THEN DO ~SetGlobal("RoenalConvict","GLOBAL",1)
TakePartyItem("misc8p")
TakePartyItem("misc8n")
StartCutSceneMode()
StartCutScene("Cut39b")~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 2.0
  SAY #46154 /* ~I also have it on authority of Isaea Roenall that Nalia was distraught after the death of her father, and that he has placed her under his care as a protective measure. ~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #46155 /* ~I am afraid it is his word against yours, and no matter what you think Nalia has said of her motivations, Isaea is the more credible claimant. ~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 24 // from: 4.0
  SAY #46156 /* ~Even an accusation can be harmful when a man's honor is at stake. I will listen if you have other concerns, but best you have proof to back them up. Good day.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #9703 /* ~Nalia abducted by Isaea Roenall

I approached Corgeig, Isaea's superior in the government building, but without evidence, he considers the matter pretty much my word against Isaea's and will not consider any arguments from me until I have concrete evidence of Isaea's wrongdoing.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 8.0
  SAY #46157 /* ~Isaea is an officer in good standing. I will not see a man's name dragged through the mud without good reason.~ [CORGEI07] */
  IF ~~ THEN UNSOLVED_JOURNAL #14924 /* ~Nalia abducted by Isaea Roenall

I brought the evidence I had before Isaea's commander, Corgeig, but it is not enough to warrant an investigation in the man's eyes. I will need to collect more before he will listen to me.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 11.0
  SAY #46158 /* ~Remember that nothing is proven. Any number of factors could place his insignia there and not directly involve him. Whatever the truth is, we will be sure to expose it. ~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 27 // from: 20.0
  SAY #46159 /* ~If the allegations you have made are true, we owe you a debt. Such bad apples are a very destructive influence on our effectiveness.~ */
  IF ~~ THEN GOTO 21
END

IF ~  Global("NaliaIsaeaPlotDone","GLOBAL",0)
Global("RoenalConvict","GLOBAL",1)~ THEN BEGIN 28 // from:
  SAY #46210 /* ~<CHARNAME>, I have reviewed this matter extensively. ~ */
  IF ~~ THEN EXTERN ~ISAEA~ 15
END

IF ~~ THEN BEGIN 29 // from:
  SAY #46212 /* ~You have not been wronged here, Isaea. There has been no slander if the allegations are true.~ */
  IF ~~ THEN EXTERN ~ISAEA~ 16
END

IF ~~ THEN BEGIN 30 // from:
  SAY #46215 /* ~And if it turns out to be true that you have done what this person says, I will have you stripped of your rank, regardless of how "respected" you may be.~ */
  IF ~~ THEN EXTERN ~ISAEA~ 17
END

IF ~~ THEN BEGIN 31 // from:
  SAY #46217 /* ~The matter is closed until further investigation! Nalia, you are free to go. Isaea, you are not to leave Athkatla.~ */
  IF ~~ THEN DO ~AddXPObject(Player1,7000)
AddXPObject(Player2,7000)
AddXPObject(Player3,7000)
AddXPObject(Player4,7000)
AddXPObject(Player5,7000)
AddXPObject(Player6,7000)
SetGlobal("NaliaIsaeaPlotDone","GLOBAL",1)
~ EXTERN ~ISAEA~ 18
END

IF ~  Global("NaliaIsaeaPlotDone","GLOBAL",1)
~ THEN BEGIN 32 // from:
  SAY #103100 /* ~I've no time to speak with you now; matters have arisen that require my immediate attention. Be on your way.~ */
  IF ~~ THEN EXIT
END
