// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMAL~

IF ~~ THEN BEGIN 0 // from:
  SAY #2133 /* ~Стой, где стоишь! Ты разыскиваешься за убийство двух граждан этого города. Сдавайся, и тебя будет ожидать справедливый суд.~ */
  IF ~~ THEN EXTERN ~ALDETH~ 23
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2134 /* ~Спасибо, Алдет, ты оказал большую услугу нашему городу.~ */
  IF ~~ THEN DO ~ActionOverride("Aldeth",EscapeArea())
ActionOverride("Brandi",EscapeArea())
ActionOverride("ffhunt1",EscapeArea())
ActionOverride("ffhunt2",EscapeArea())
ActionOverride("ffhunt3",EscapeArea())
EscapeArea()
SetGlobal("Captured","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("Capcut01")
~ UNSOLVED_JOURNAL #26844 /* ~Наперекор закону
Мне пришлось сдаться Пламенному Кулаку и предстать перед судом Анджело Досана. Сомневаюсь, что этот Анджело будет ко мне справедлив, но у меня не было выбора. Вступи я в бой с Пламенным Кулаком, обо мне стали бы говорить как об убийце стражи. Ведь они лишь следуют приказам своего нового командира и не повинны ни в чём, хоть и нападают на меня. Если в будущем мне придется столкнуться с подобным выбором, лучше будет связать их как-нибудь и сбежать, не причиняя им вреда. Независимо от их намерений, судьба вряд ли будет благосклонна ко мне после убийства невинных.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #6938 /* ~По словам Алдета Сашенстара, преступн<MANWOMAN>, что разыскивается за убийства в Кендлкипе, укрывается в его доме. Но теперь, когда мы с тобой друзья, я ничего не могу с этим поделать. Ты не выглядишь, как убийца.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9017 /* ~Ты предстанешь перед судом за свои преступления или умрешь прямо здесь!~ */
  IF ~~ THEN EXIT
END
