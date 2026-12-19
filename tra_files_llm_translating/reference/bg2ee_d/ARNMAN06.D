// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNMAN06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNMAN06~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #39080 /* ~Eh? Who are you? I don't recognize you? Are you here to take me to me execution, finally?~ */
  IF ~~ THEN GOTO 8
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #39085 /* ~Aran sent me to sneak into a fort in Murann... bring someone who was there back out. I was the best, and he told me the mission was important. Just... just not how important, though.~ */
  IF ~~ THEN GOTO 9
END

IF ~  RandomNum(5,1)
~ THEN BEGIN 2 // from:
  SAY #39093 /* ~I just made one mistake. Before that, I was the best the Shadow Thieves had. Thought I was irreplaceable, too. Hmph.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 3 // from:
  SAY #39084 /* ~I don't suppose you even know why I'm here, do you? Aran sent me on a mission, and I failed him. *sigh* I tried my best, though, I really did. How did I know his nephew would die?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 4 // from:
  SAY #39090 /* ~It's so... so cold down here. And the other prisoners are bleaker than a dark pit in the Abyss. I just... I just wish Aran would take pity on me and have it over with.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 5 // from:
  SAY #39094 /* ~You'd best be careful not to cross Aran, if you ever work for him. The Shadow Thieves are deadly assassins... and they're completely at his beck and call.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 6 // from:
  SAY #39096 /* ~There's that other guild now, isn't there? One run by some woman. I wonder... I wonder if she would get me out of here. I'd work for her, for sure... and I bet there's others that would be willing to as well.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 7 // from: 11.0
  SAY #39089 /* ~*sigh* If only I'd known. I never would have come back. Although I suppose they'd have found me eventually.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.0
  SAY #39083 /* ~ 'Twould be a relief, I think. Aran's had me here for over a month. At least... I think it's been a month. I'd hate to think I'd just be left here to rot, forever...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.0
  SAY #39086 /* ~I made it to the fort and even snuck inside under cover of midnight. I got fumbled in a gas trap, though. Didn't even see it coming. My lungs burned as I fought to stay conscious... but I lost.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #39087 /* ~Came to with some knight or other glaring down at me. They just threw me out, spouting some nonsense about honor or such. I wish now that they had just killed me.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #39088 /* ~You see... the one I was sent to retrieve was Aran's nephew. They had him prisoner there. And... and he was executed the next morning, by the time I stumbled back to the guild.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 12 // from: 6.0
  SAY #39098 /* ~But who am I kidding? There's no hope for me... or any of us here. Just... go away, whoever you are.~ */
  IF ~~ THEN EXIT
END
