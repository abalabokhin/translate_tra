// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DEGENIA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEGENIA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~  GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
!Global("Egenia_Talked","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #2137 /* ~Thank you for saving me from the Talonites, but I would have gladly endured their ritual to prevent them from harming the innocents.~ */
  IF ~~ THEN REPLY #2148 /* ~Who are you? What are you doing here?~ */ DO ~AddXP2DA("Level_7_Hard")
DisplayStringNoNameDlg(Myself,6249)
SetGlobal("Egenia_Talked","GLOBAL",1)
AddJournalEntry(4357,INFO)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #2138 /* ~I'm Egenia, a priestess of Ilmater from Kuldahar. When I learned that people were being abducted from our town, I decided to go into the mountains and wait for these vermin to come take me.~ */
  IF ~  Global("Know_Egenia","GLOBAL",1)
~ THEN REPLY #2149 /* ~Ah, yes. Calliana told me about you.~ */ GOTO 2
  IF ~~ THEN REPLY #2150 /* ~The priests of Talona abducted you?~ */ GOTO 3
  IF ~~ THEN REPLY #2151 /* ~Speaking of the people from Kuldahar, where are they?~ */ GOTO 4
  IF ~~ THEN REPLY #2152 /* ~Is there any chance you could heal me?~ */ DO ~StartStore("DETemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2153 /* ~I need to find someplace safe to rest. Could you make sure we aren't attacked while we're sleeping?~ */ DO ~RestPartyEx(0,0,FALSE)
~ GOTO 5
  IF ~~ THEN REPLY #3797 /* ~I need to be going now. Farewell, Egenia.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #2139 /* ~She always worries about me without reason. She should have been worrying about the other people who were abducted.~ */
  IF ~~ THEN REPLY #2154 /* ~Where are the others?~ */ GOTO 4
  IF ~~ THEN REPLY #2155 /* ~What were the priests of Talona doing?~ */ GOTO 3
  IF ~~ THEN REPLY #2156 /* ~I was wondering if I could get some healing.~ */ DO ~StartStore("DETemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2157 /* ~I need to be going now. Farewell, Egenia.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1 4.0
  SAY #2140 /* ~The priests and their reptilian allies seized me as I wandered in the mountains. They were about to sacrifice me to Talona in hopes that their foul god would grant them power for their deed.~ */
  IF ~~ THEN REPLY #2159 /* ~Where are the rest of the captives?~ */ GOTO 4
  IF ~~ THEN REPLY #2162 /* ~I was wondering if I could get some healing.~ */ DO ~StartStore("DETemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2164 /* ~Farewell, Egenia.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2 2.0 3.0 9.0
  SAY #2141 /* ~They are located to the southeast. The children are kept in a separate cave. There were some trolls guarding them. I'm not sure if they are there now.~ */
  IF ~~ THEN REPLY #2165 /* ~What were the priests of Talona doing?~ */ GOTO 3
  IF ~~ THEN REPLY #2166 /* ~I was wondering if I could get some healing.~ */ DO ~StartStore("DETemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2167 /* ~Farewell, Egenia.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.4 1.5 2.3 3.2 4.2
  SAY #2142 /* ~I will remain here until you have removed the source of the suffering that Kuldahar has been subjected to. I hope and pray that you will deliver our town from the terrible things lurking in this place.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 10 even though they appear after this state */
~  GlobalGT("SPRITE_IS_DEADTalonite","GLOBAL",9)
Global("Egenia_Talked","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #2144 /* ~You have returned. Can I help you with something?~ */
  IF ~~ THEN REPLY #2168 /* ~Yes, I need some healing.~ */ DO ~StartStore("DETemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2169 /* ~Yes. Do you know anything about the Talonite religion?~ */ GOTO 7
  IF ~~ THEN REPLY #2170 /* ~I need to find someplace safe to rest. Could you make sure we aren't attacked while we're sleeping?~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
  IF ~~ THEN REPLY #3798 /* ~No, thanks. Farewell, Egenia.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.1 9.1
  SAY #2145 /* ~The Talonites are a foul bunch. They worship Talona, a goddess of venom and pestilence. Allied with the minions of many reptilian gods, I am not surprised to have found them here. They strike out at us Ilmaterians in the name of their goddess's superior, Loviatar, the Maiden of Pain. She is the chief enemy of my god, Ilmater.~ */
  IF ~~ THEN REPLY #2171 /* ~I thought Ilmaterians were supposed to enjoy suffering.~ */ GOTO 8
  IF ~~ THEN REPLY #2172 /* ~I am in need of some healing. Can you help me?~ */ DO ~StartStore("DETemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2173 /* ~Farewell, Egenia.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #2146 /* ~No, no, my child. We do not enjoy suffering. We simply enjoy taking on the suffering of others. Sacrificing yourself for the good of others heals all wounds that you may incur in the process. It is the way of charity and humility.~ */
  IF ~~ THEN REPLY #2174 /* ~I am in need of some healing. Can you help me?~ */ DO ~StartStore("DETemple",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #2175 /* ~Farewell, Egenia.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #2147 /* ~Certainly. Is there anything else I can help you with?~ */
  IF ~~ THEN REPLY #2176 /* ~Where are the rest of the captives?~ */ GOTO 4
  IF ~~ THEN REPLY #2178 /* ~What were the priests of Talona doing?~ */ GOTO 7
  IF ~~ THEN REPLY #2180 /* ~Farewell, Egenia.~ */ EXIT
END

IF WEIGHT #0 ~  GlobalLT("SPRITE_IS_DEADTalonite","GLOBAL",10)
~ THEN BEGIN 10 // from:
  SAY #5720 /* ~While I am willing to suffer and die for my god, I'd rather avoid it. So, please... *HELP ME!*~ */
  IF ~~ THEN EXIT
END
