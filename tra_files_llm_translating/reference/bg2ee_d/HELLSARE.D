// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HELLSARE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HELLSARE~

IF ~~ THEN BEGIN 0 // from: 20.0
  SAY #54974 /* ~You have finally joined us, to claim your heritage as I had attempted. A pity that you arrive in pieces, weak and pathetic. My death was far more final than yours.~ */
  IF ~~ THEN REPLY #54975 /* ~Claim my heritage? What are you talking about?~ */ GOTO 1
  IF ~~ THEN REPLY #54984 /* ~I am not dead! Irenicus is dead, and somehow I have followed him here.~ */ GOTO 6
  IF ~~ THEN REPLY #54987 /* ~What are you talking about, "in pieces"?~ */ GOTO 7
  IF ~~ THEN REPLY #54990 /* ~And I can kill you again if need be, Sarevok!~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #54976 /* ~*snort* You don't know? This is Bhaal's realm, and since your essence has not joined with our dead father, you are still partly alive and your blood holds sway here.~ */
  IF ~~ THEN REPLY #54977 /* ~Holds sway? What are you speaking of?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 6.0 7.0 8.0
  SAY #54978 /* ~Your soul is tainted by the touch of our father, fool, and it is that part which rules over this realm. But you share your soul with another, don't you?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #54979 /* ~The mage, he stole most of your soul, but not all. You are tethered like a helpless calf, dragged into Hell after him. Neither of you is truly alive, or truly dead.~ */
  IF ~~ THEN REPLY #54980 /* ~Irenicus? Do you know where he is?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #54981 /* ~Bah! Have you heard nothing? You have *power* here. Already you search, and already the mage obstructs you. The Tears of Bhaal are your only choice.~ */
  IF ~~ THEN REPLY #54982 /* ~The Tears of Bhaal?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #54983 /* ~A tear fell for every murdered soul, every torment paid by our father, and he kept each one. They can show the path to your wizard... if you gather them all, that is.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #5017 /* ~Finding Irenicus in Hell

The demon I encountered has explained much. This plane was once the realm controlled by Bhaal, and my heritage means that I hold a certain amount of power over it. So does Irenicus, however, since he remains in possession of most of my soul. I don't quite understand, but the great doorway in this place "represents" the path to my own soul... the other piece that the mage holds. So long as Irenicus holds that piece, we are tethered... it is what drew me down here, and is the reason why neither of us is fully dead or alive.

By finding the Tears of Bhaal, I will be able to open the doorway and face Irenicus. And then, I suppose, I must take all of my soul back. What will happen then, I can only wonder.~ */ GOTO 21
END

IF ~~ THEN BEGIN 6 // from: 0.1
  SAY #54985 /* ~And therefore your essence has not joined with our dead father, fool. You are still partly alive... and as this is Bhaal's realm, your blood holds sway here.~ */
  IF ~~ THEN REPLY #54986 /* ~Holds sway? What are you speaking of?~ */ GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 0.2
  SAY #54988 /* ~I speak of your soul, fool. You are just a part, not fully dead, so your essence has not joined our dead father. This is his realm, so your blood holds sway here.~ */
  IF ~~ THEN REPLY #54989 /* ~Holds sway? What are you speaking of?~ */ GOTO 2
END

IF ~~ THEN BEGIN 8 // from: 0.3
  SAY #54991 /* ~We shall see. Unlike me, your essence has not rejoined our dead father. You yet live, so in his realm, your blood holds sway. I would gladly strip that from you.~ */
  IF ~~ THEN REPLY #54992 /* ~Holds sway? What are you speaking of?~ */ GOTO 2
END

IF ~~ THEN BEGIN 9 // from: 20.1
  SAY #54993 /* ~You have been collecting the Tears on your hunt and have drawn near the mage you chase so relentlessly. Very clever, <CHARNAME>... more than I expected of you.~ */
  IF ~~ THEN REPLY #54994 /* ~What are you talking about?! All I have done is been subjected to a series of strange tests!~ */ GOTO 10
  IF ~~ THEN REPLY #55005 /* ~I suppose you're going to tell me Irenicus has been waiting behind that strange doorway this entire time?~ */ GOTO 17
  IF ~~ THEN REPLY #55008 /* ~You are making no sense. Explain or die!~ */ GOTO 18
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #54995 /* ~Hmph. You are testing yourself, if that is the case. The mage holds power here too, fool; he is influencing this place just as you, and you use the tests to find him.~ */
  IF ~~ THEN REPLY #54996 /* ~What do you mean?~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 17.0 18.0
  SAY #54997 /* ~It is your soul you seek, fool—what the mage stole! Did you think it would be in a box, or if you walked about long enough, you would see it? Do not be such a buffoon!~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #54998 /* ~You test yourself to know your abilities and faults more fully, to know your soul better. You are looking for yourself, <CHARNAME>, whether you know it or not.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #54999 /* ~And the mage fights against you. He prepares, but he knows the soul he holds is not his. You *will* find him. Soon, all of the eyes on the door will be open.~ */
  IF ~~ THEN REPLY #55000 /* ~And what then? The door will be open and Irenicus will be there?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #55001 /* ~Bah! It is a doorway only in your mind! Your power and perception creates reality here! Do you not even know *that*?! Pfeh! To think that *you* killed *me*!~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #55002 /* ~Do you even know the nature of the Tears, or the price you pay acquiring them? The Nine Hells is for retribution, and if you stumble blindly, you are twice the fool!~ */
  IF ~~ THEN REPLY #55003 /* ~What is their true nature? What price are you talking about?~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #55004 /* ~I will not tell you. I am not here to give you revelation. I am here for retribution.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #6945 /* ~Finding Irenicus in Hell

The demon that holds the last of the Tears of Bhaal has made things clearer to me. In this place, this piece of Hell over which I hold power, things are not what they seem. My inner thoughts battle against Irenicus here. I search for him, and he seeks to obscure himself. But Irenicus has my soul... and the way to discover my soul is to know more of it. Hence the "tests" that I am putting myself through. With each, I grow closer to Irenicus's location, and soon the way to my soul will be clear.

The idea that my subconscious is what gives this place form and summons these demons is disturbing. More so, perhaps, because it seems to happen so naturally. The demon also warned me that the Tears of Bhaal sting... Hell is a place of retribution. What it means by that, I do not know.~ */ GOTO 21
END

IF ~~ THEN BEGIN 17 // from: 9.1
  SAY #55006 /* ~Don't be ridiculous. He is using his power over Bhaal's realm like you are. If you test yourself, you are doing it to track him, and as I said, you are nearly there.~ */
  IF ~~ THEN REPLY #55007 /* ~What do you mean?~ */ GOTO 11
END

IF ~~ THEN BEGIN 18 // from: 9.2
  SAY #55009 /* ~You are not even aware that you test yourself? The mage uses his power to obscure himself, and you are using the tests to find him... and you are very close.~ */
  IF ~~ THEN REPLY #55010 /* ~What do you mean?~ */ GOTO 11
END

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 19 // from:
  SAY #55149 /* ~So we meet again. How fitting that our reunion should be in this... place of retribution.~ [HELSAR02] */
  IF ~~ THEN REPLY #55150 /* ~Sarevok?!~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #55151 /* ~It is I. Or an echo, perhaps. My essence joined that of our dead father after you murdered me, after all... but in the end, all the children of Bhaal end up here.~ [HELSAR06] */
  IF ~Global("BhaalTest","GLOBAL",0)~ THEN GOTO 0
  IF ~Global("BhaalTest","GLOBAL",4)~ THEN GOTO 9
  IF ~!Global("BhaalTest","GLOBAL",0)
!Global("BhaalTest","GLOBAL",4)~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 5.0 16.0 20.2
  SAY #55152 /* ~I have one of the Tears of Bhaal you will need. I will not hand it over to you, however. You do not deserve it.~ [HELSAR07] */
  IF ~~ THEN REPLY #55153 /* ~Deserve it? What do you mean by that?~ */ GOTO 22
  IF ~~ THEN REPLY #55154 /* ~You are in no position to place judgment on me, Sarevok.~ */ GOTO 23
  IF ~~ THEN REPLY #55155 /* ~Don't make me laugh! I will take it from your corpse if need be!~ */ GOTO 24
  IF ~~ THEN REPLY #55156 /* ~Hand it over or die, shade!~ */ GOTO 24
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #55157 /* ~I mean you are a pathetic worm, a sniveling little cretin. I relished spitting Gorion on my blade, and were there true justice, our positions would be reversed now!~ [HELSAR08] */
  IF ~~ THEN REPLY #55158 /* ~You dare speak of Gorion!~ */ GOTO 24
  IF ~~ THEN REPLY #55159 /* ~True justice would be destroying you forever!~ */ GOTO 24
  IF ~~ THEN REPLY #55160 /* ~I warn you, Sarevok... hand over the Tear or your existence here will be a short one!~ */ GOTO 24
  IF ~~ THEN REPLY #55161 /* ~That's it! Die!~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 21.1
  SAY #55162 /* ~But I am. I am in excellent position. Rule of this realm was rightfully mine, and had I spitted *you* on my blade as easily as that pathetic wizard Gorion, our positions would be reversed now!~ [HELSAR09] */
  IF ~~ THEN REPLY #55163 /* ~You dare to speak of Gorion!~ */ GOTO 24
  IF ~~ THEN REPLY #55164 /* ~But they aren't, are they?! I killed you then, and I can do so now!~ */ GOTO 24
  IF ~~ THEN REPLY #55165 /* ~I warn you, Sarevok... hand over the Tear or your existence here will be a short one!~ */ GOTO 24
  IF ~~ THEN REPLY #55166 /* ~I've had enough of you! Prepare to die again!~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 21.2 21.3 22.0 22.1 22.2 22.3 23.0 23.1 23.2 23.3
  SAY #55167 /* ~Ah, yes. Stoke that infernal wrath of yours. I can *feel* the anger within you, boiling like a pit of sulfur in the crevices of your heart!~ [HELSAR10] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #55168 /* ~You feel it, do you not? The taint that surrounds your soul like a serpent, squeezing it, spreading its venom? That taint, that wrath, exists in all the children of Bhaal... but few know how to use it.~ [HELSAR11] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #55169 /* ~You have become the Slayer, have you not? The avatar of our dead father. The blackest expression of murder... I see it behind your eyes. Summon your wrath for me... if you can.~ [HELSAR12] */
  IF ~~ THEN REPLY #55170 /* ~No! I will not give into the taint!~ */ GOTO 27
  IF ~~ THEN REPLY #55171 /* ~Why?! What do you get out of this?!~ */ GOTO 27
  IF ~~ THEN REPLY #55172 /* ~You want me to become the Slayer again? I can't just control it like that!~ */ GOTO 28
  IF ~~ THEN REPLY #55173 /* ~Very well! You want my wrath, Sarevok?! You have it!~ */ GOTO 31
END

IF ~~ THEN BEGIN 27 // from: 26.0 26.1
  SAY #55174 /* ~You are the one who brought me here. Your power over this place has summoned forth my essence once again. And why do you think you have done that?~ [HELSAR13] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 26.2 27.0
  SAY #55175 /* ~I can teach you how to use your wrath. You can control the taint, direct it, summon it at will! You can become the Slayer at will and become the weapon of murder that you were meant to be!~ [HELSAR14] */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #55176 /* ~So think of me! Think of how I destroyed your precious Gorion! How I plundered the lives of your Candlekeep! Summon your rage, stir the depths of your black heart!~ [HELSAR15] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #55177 /* ~Summon wrath! Summon wrath and *become* it! Because if you cannot, then you are not worth your destiny! It should have been I! It should have been I! ATTACK ME, WORM, IF YOU DARE!~ [HELSAR16] */
  IF ~~ THEN REPLY #55178 /* ~No! I won't do it! I don't need the taint, and I won't use it!~ */ GOTO 32
  IF ~~ THEN REPLY #55179 /* ~I don't feel the wrath you claim, Sarevok. I pity you and what you have become, but that is all.~ */ GOTO 32
  IF ~~ THEN REPLY #55180 /* ~If this will allow me to become the Slayer when I wish, then so be it! It shall be a pleasure to destroy you again!~ */ GOTO 31
  IF ~~ THEN REPLY #55181 /* ~YES! DIE! DIE FOREVER!~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 26.3 30.2 30.3
  SAY #55182 /* ~YES! YOU *ARE* WORTHY ENOUGH TO BATTLE AGAIN! THE CHILD OF BHAAL INCARNATE!~ [HELSAR17] */
  IF ~~ THEN DO ~SetGlobal("Player1Wrath","GLOBAL",2)
Enemy()~ UNSOLVED_JOURNAL #46841 /* ~Finding Irenicus in Hell

I encountered my "half-brother" Sarevok, or at least his spirit. He offered to show me how to summon the power to become the Slayer at will, the pure avatar of Bhaal, and I have accepted. Sarevok was glad... he wanted to battle what he considered an equal, and he has certainly found one in me.~ */ EXIT
END

IF ~~ THEN BEGIN 32 // from: 30.0 30.1
  SAY #55183 /* ~THEN YOU WERE NEVER WORTHY OF BHAAL'S BLOOD, AND I SHALL CRUSH YOU WHERE YOU STAND!~ [HELSAR18] */
  IF ~~ THEN DO ~SetGlobal("Player1Wrath","GLOBAL",1)
Enemy()~ UNSOLVED_JOURNAL #5742 /* ~Finding Irenicus in Hell

I have encountered my "half-brother" Sarevok, or at least his spirit, here in Hell. He offered to show me how to use my wrath to become the Slayer at will, the avatar form of Bhaal, but I don't know what the consequences of such a decision would be. I am not about to trust Sarevok, whether it was I who summoned him here or not. I refused, and he flew at me in a rage. I will not give in to whatever darkness my blood threatens to plunge me into, I won't!~ */ EXIT
END
