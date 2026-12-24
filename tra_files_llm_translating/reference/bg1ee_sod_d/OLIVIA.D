// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : OLIVIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~OLIVIA~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #5078 /* ~Пожалуйста, странн<MANWOMAN>, оставь меня наедине с музой и чайками. Их крик смягчит даже самую черствую душу.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #15478 /* ~Чайки даже прекрасней ветра, что их носит, не правда ли? Знаешь, когда-нибудь я тоже стану одной из них. Это моя самая заветная мечта.~ */
  IF ~~ THEN JOURNAL #15792 /* ~Друидка Оливия сидит у моря и сплетает слова так, как другие плетут заклятия. Она мечтает когда-нибудь стать чайкой и летать вместе с подобными ей. Это благородная мечта, и если я смогу воплотить ее в жизнь, то обязательно сделаю это, хотя бы даже для того, чтобы просто насладиться красотой ее полета...~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #15480 /* ~Ты добрее всех тех, кого я когда-либо знала. Вот, возьми этот жезл молний в знак моей признательности. Там, куда я отправляюсь, он мне не понадобится.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #15484 /* ~Ты ничего не знаешь о мудрости, а о красоте еще меньше.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15485 /* ~Останься и понаблюдай за чайками, если хочешь. Мир подождет.~ */
  IF ~~ THEN EXIT
END
