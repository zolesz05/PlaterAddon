Moteve Plates 0.2.16 – WoW Forever / Interface 16001

Önálló névtábla-addon három váltható skinnel és szerepkörfüggő aggrojelzéssel.
A három előzetes látványterv alapján készült. A Plater telepítése nem szükséges.
A Threat Plates-jellegű működés saját megvalósítás, külső addon kódja nélkül.

TELEPÍTÉS
  A ZIP MotevePlates mappáját másold a játék Interface/AddOns mappájába.
  Új addon hozzáadása után indítsd újra a klienst, ha /reload után nem jelenik meg az addonlistában.
  A karakterválasztón engedélyezd a Moteve Plates addont.
  Az ellenséges névtáblákat a játék V gombjával vagy az addon beállításaiban kapcsolhatod be.

BEÁLLÍTÁSOK
  Options / AddOns / Moteve Plates, vagy /mp.
  A három előnézeti kártya kattintható; a kiválasztott skin azonnal érvényes.
    Minimal: vékony, világos keret, sötét háttér, egyszerű betűk.
    Classic: bronzszegély, texturált sáv, klasszikus címbetű.
    Moteve: sötétkék alap, lila szegély, cián célpontjelzés és visszafogott fény.
  Alapértelmezett skin: Classic. Meglévő telepítésnél a korábban mentett skin marad meg;
  az Alapbeállítások gomb Classicra áll vissza.
  Látótáv (yd): 5–100 yard között kérhető, 5 yardos lépésekben; a kliens saját korlátja érvényes.
  Alatta a játékból visszaolvasott nameplateMaxDistance érték látható, eltérés esetén jelzéssel.
  A szerver ennél rövidebb tényleges megjelenítési távolságot is előírhat.
  Első frissítéskor a meglévő kliensbeállítást veszi át. Utána a mentett értéket alkalmazza belépéskor.
  Harc közben a módosítást elhalasztja a harc végéig. Ez a játék közös névtábla-beállítása.
  Névtáblák egymás fölé rendezése: új telepítésnél és frissítéskor bekapcsolva. Sűrű csoportban minden
  ellenséges névtábla saját függőleges helyet kap, mint a Blizzard „Stacking Nameplates” módjában.
  Bekapcsolva belépéskor a játék nameplateMotion beállítását 1-re (egymás fölé) állítja, kikapcsolva 0-ra
  (átfedő); ez felülírja a Blizzard felület Motion Type beállítását. A Blizzard alap-névtábla méretét
  (kattintási területét) akkorára állítja, amekkora az addon kerete a névvel, a debuffsorokkal, a cast sávval,
  az aggroszöveggel, a raid jellel, a méretaránnyal és a függőleges eltolással együtt (alapbeállítással
  262×130), így az egymás fölé rakott helyek nem fedik egymást; a keretet a hely közepére igazítja.
  Kikapcsolva, vagy ha az addon ki van kapcsolva, a Blizzard saját mérete áll vissza. Harc közben a
  módosítást elhalasztja a harc végéig. Ha az addon ki van kapcsolva, a nameplateMotion beállításhoz nem nyúl,
  a Blizzard Motion Type beállítása érvényes. A kapcsoló alatti sor mutatja az állapotot.
  Ellenséges játékosok class színben: új telepítésnél és frissítéskor bekapcsolva. A megtámadható ellenséges
  játékos életerősávja a class színét kapja (mage kék, rogue sárga, priest fehér stb.), így világ-PvP-ben
  ránézésre látszik a class. A mobok színezése (aggro, lefoglalt, semleges) nem változik. Kikapcsolva a
  játékosok sávja ismét a reakció szerinti alapszínt (piros vagy sárga) kapja. A színt a játék
  RAID_CLASS_COLORS táblájából veszi, ha az elérhető; különben a kilenc klasszikus class beépített színét.
  Csak a megtámadható (pl. PvP-jelölt) ellenséges játékosok kapnak Moteve névtáblát.
  A skin, a szerepkör, a méret és a kapcsolók a MotevePlatesDB változóban megmaradnak.

AGGRO
  Harcban a szín a választott szerepkör szerint változik.
  Tank módban:
    Zöld: rajtad az aggro; ha a kliens biztosnak jelzi, STABIL AGGRO.
    Sárga: rajtad van, de bizonytalan – INOG AZ AGGRO.
    Piros: másra került – ELVESZTETT AGGRO.
  DPS / healer módban:
    Zöld: az ellenfél másra figyel – AGGRO MÁSON.
    Sárga: magas fenyegetettség – MAGAS AGGRO.
    Piros: rád fordult – TÉGED TÁMAD.
  Harcon kívül az ellenséges mob sávja piros, a semleges (magától nem támadó) mobé sárga.
  Kikapcsolt aggro-színezésnél is a mob reakciójának megfelelő alapszín látszik.
  Harc közben az engedélyezett tank/DPS aggrojelzés elsőbbséget kap.
  A más által lefoglalt ellenfél szürke;
  ha téged támad, az aggrojelzés akkor is elsőbbséget kap.
  A szöveg, a százalék és a sáv színezése egymástól függetlenül kapcsolható.
  A szöveges jelzés (TÉGED TÁMAD, MAGAS AGGRO stb.) új telepítésnél alapból ki van kapcsolva;
  az "Aggro szöveges jelzése" kapcsolóval kapcsolható be. Meglévő telepítésnél a mentett érték marad.
  Az Alapbeállítások gomb ezt is kikapcsolja, a többi beállítással együtt.
  A százalék a kliens által szolgáltatott, skálázott fenyegetettségi érték.
  A DPS figyelmeztetési küszöb alapértéke 85%; 50–95% között állítható.
  Automatikus módban a játék szerepköre, majd az elérhető specializáció alapján választ.
  Ha nincs használható tankjelzés, DPS/healer módot használ. Klasszikus talenteknél válaszd kézzel a Tank módot.
  Ha a kliens elrejti a fenyegetettségi adatokat és a célpontból sem állapítható meg az állapot,
  az addon AGGRO: ? jelzést mutat. A védett adatokból nem következtet találgatással biztonságos állapotra.

DOT-ELŐREJELZÉS
  Új telepítésnél alapból bekapcsolva; a /mp panelen a "DoT-sebzés előrejelzése" kapcsolóval kapcsolható ki.
  Meglévő telepítésnél a korábban mentett beállítás marad meg; az Alapbeállítások gomb visszakapcsolja.
  Minden ellenséges névtábla életerősávján csíkos jelölő takarja azt a részt, amennyit a saját
  DoT-jaid még sebezni fognak. Ha az életerősáv vége a jelölőn belül van, a mob újabb cast nélkül is meghal.
  A jelölő a sáv bal szélénél levágódik, ha a DoT-ok többet sebeznének a hátralévő életerőnél.
  A jelölő színe a kapcsoló melletti "DoT-szín" négyzetekkel választható: "Skin szerint" (alapérték;
  Minimal fehér, Classic lila, Moteve rózsaszín), fehér, lila, rózsaszín, zöld, sárga, türkiz vagy piros.
  A választás mentődik, azonnal látszik a névtáblákon és az előnézeten; az Alapbeállítások visszaállítja.
  Forrás: saját castok (UNIT_SPELLCAST_SENT/SUCCEEDED), varázslatleírások (angol és magyar kliensen)
  és UNIT_COMBAT sebzések. Az első tickek után a valódi tickméretet tanulja meg és menti.
  Az addon nem hasonlítja össze és nem számol a védett életerőértékekkel: a maximális életerőt és
  a becsült sebzést egy StatusBar kapja meg, a kirajzolást a kliens végzi. Combat logot nem olvas; a saját
  debuffjaidat csak azért nézi, hogy a DoT felkerült-e.
  A Deep Wounds (Mély sebek) cast nélkül, a saját debuffod megjelenésétől számít bármelyik névtáblán;
  egy újabb crit újraindítja, a debuff lekerülése vagy lejárta eldobja. Tickméretét a talentszintből és
  a főkezes fegyver átlagsebzéséből becsli, majd a saját tickjeiből méri; ezt a méretet nem menti.
  Ha a fegyversebzés vagy a talentszint nem olvasható, az első szoros ritmusú tick után jelenik meg.
  Követett DoT-ok: Warlock (Corruption, Curse/Bane of Agony, Immolate, Siphon Life), Priest (Shadow Word: Pain,
  Devouring Plague), Druid (Moonfire, Insect Swarm, Rake, Rip), Rogue (Rupture, Garrote), Hunter (Serpent Sting),
  Mage (Fireball és Pyroblast DoT-része), Shaman (Flame Shock), Warrior (Rend, Deep Wounds).
  Korlátok:
    Csak a saját DoT-jaidat követi, és csak a kijelölt célpontra küldött castokat (mouseover/focus nem).
    Cast nélküli DoT-okat (Ignite, mérgek) és a mob gyógyulását nem számolja.
    Ha a kliens nem adja meg a kombópontokat, a Rip és a Rupture a legkisebb kombópontszámmal számol.
    Más játékos összetéveszthető, azonos iskolájú sebzésénél a jelölő eltűnik, amíg a tickek újra egyértelműek.
    A jelölő csak a saját debuff megjelenése vagy az első tick után számol a DoT-tal, így a resistelt,
    missed vagy immune DoT egy pillanatra sem látszik. Ha a debuff lekerül (pl. dispel), a DoT azonnal kiesik.
    Közvetlenül a cast utáni miss/dodge/parry/resist/immune, illetve két elmaradt tick eldobja a DoT-ot.
    Más nyelvű kliensen a leírást nem olvassa; ott az első tick után jelenik meg a jelölő.
  A tanult tickméreteket a /mp dotreset törli.
  A követés logikája a DoesItDie addon (https://github.com/swirllyman/DoesItDie, MIT-licenc,
  Copyright (c) 2026 Joe Greive) megközelítésén alapul; licence: LICENSE-DoesItDie.txt.

KOMBÓPONTOK
  Rogue és Druid karakternél annak a mobnak a névtábláján, amelyiken a pontokat gyűjtötted, a név sorában
  jobbra öt kis pötty mutatja a megszerzett kombópontokat: a teli pötty a skin kiemelőszínét kapja, a halvány
  szabad helyet jelöl. Célpontváltáskor és célpont nélkül is a mobon maradnak. Egyszerre csak egy táblán
  látszanak: ha egy másik célponton legalább 1 pontot szerzel, oda kerülnek, és minden más táblán 0-ra
  állnak (a képernyőn kívüli tábla is 0-val jön vissza); a finisher törli őket.
  Csak legalább 1 pontnál látszik; addig a név rövidebb helyet kap.
  Más kasztnál semmi nem változik.
  Új telepítésnél bekapcsolva; a /mp panel alján a "Kombópontok a célponton" kapcsolóval kapcsolható ki.
  A kapcsoló csak Rogue és Druid karakternél látszik. Meglévő telepítésnél a mentett érték marad;
  az Alapbeállítások gomb visszakapcsolja. Bekapcsolva az előnézeti kártyákon 3 pötty látszik.
  Druidnál a pontok csak macskaformában gyűlnek, ezért a pöttyök gyakorlatilag csak ott látszanak.
  Ha a kliens formából kilépve megtartja a pontokat, a pöttyök is maradnak, ahogy a játék célpontkeretén.
  Forrás: GetComboPoints("player","target"), a mobot az UnitGUID azonosítja. Ha az nem olvasható,
  UnitPower("player",4); ez a játékosé, ezért ilyenkor csak a target tábláján látszik, és nem vált gazdát.
  Olvashatatlan (védett vagy hiányzó) mobazonosítónál a pöttyök csak a target tábláján látszanak.
  Ha a kliens egyiket sem adja meg (védett vagy hiányzó érték), a pöttyök nem jelennek meg.

TOVÁBBI KIJELZÉSEK
  Küldetésmobok: apró, tompa arany ! a név előtt, háttér és felirat nélkül; a név eredeti színével.
  A kiemelés a /mp panel alján kapcsolható. Az életerősáv aggro szerinti színe megmarad.
  Felismerés: a játék UnitIsQuestBoss jelzése és opcionálisan a Questie aktív célpontadatai,
  beleértve a küldetéstárgyat dobó mobokat. A Questie nem kötelező függőség.
  Befejezett Questie-célok jelzése eltűnik; a változásokat küldetésesemények és másodpercenkénti frissítés követi.
  Védett vagy hiányzó adatokból az addon nem találgat küldetéskapcsolatot.
  Életerő és százalék, szint / elit jelzés, kétoldali célpontkiemelés.
  A szintszám és az elit + jel a mob nehézségi színét kapja a játékos szintjéhez képest
  (szürke/zöld/sárga/narancs/piros, a kliens GetQuestDifficultyColor színe); „??” (-1) szintű mobnál piros.
  Ha a kliens nem ad színt, vagy a szint védett / nem olvasható, a skin kiemelőszíne marad.
  Cast és channel sáv idővel, varázslatikonnal; a nem szakítható / ismeretlen állapotú sáv szürke.
  Alapból legfeljebb 8 saját debuff ikonnal és az elérhető időzítési adatokkal.
  A /mp panelen a Debuffok száma 1–12 között állítható; 6 ikon után új sorba tördel, felfelé.
  A Debuff ikonméret 14–32 px között, 1 px-es lépésekben állítható (alapból 19 px); az ikonok közti
  távolság a mérettel együtt nő. Az előnézet és a tartalék ikonok azonnal, a Blizzard AuraContainer
  ikonjai /reload után veszik fel az új méretet. 32 px-nél egy hatos sor (212 px) túllóghat a tábla jobb szélén.
  Forever kliensen a Blizzard AuraContainer / CustomAuraButton rendszere kezeli az élő ikonokat,
  a stackeket és a cooldown rajzolatát; az addon nem olvassa ki a védett auraadatokat.
  Egynél több stacknél a stackszám az ikon jobb alsó sarkában, a cooldown rajzolata és visszaszámlálója
  fölött látszik (körvonalas, az ikonmérettel nő), mint a Blizzard célpontkeretén.
  A hátralévő idő egyetlen számként, az ikonon belül látszik (a cooldown saját visszaszámlálója),
  az ikon alatt nincs külön időszöveg. Ez a szám a játék cooldown-szám beállításától függ
  (Interface beállítások, „cooldown számok mutatása”); ha az ki van kapcsolva, az ikonon nem látszik idő.
  Az aurák a saját névtáblához kapcsolódnak, a gyári UnitFrame elrejtése nem rejti el őket.
  Régebbi kliensen, ha nincs AuraContainer támogatás, a korábbi aura-lekérés marad tartalékmegoldásként;
  ott is csak az ikonon belüli visszaszámláló mutatja az időt.
  Raid target marker az életerősáv bal oldalán, a célpontjelző nyíl előtt, saját keretben, így a debuff
  ikonok és a többi névtábla nem takarják el. Ha a kliens védett sorszámot ad, az addon a jel saját
  textúráját a sorszám kiolvasása nélkül választja ki; ha ez nem sikerül, a Blizzard saját jelét is
  ugyanoda emeli. Ha a kliens a Blizzard-jel horgonyait sem adja ki, a Blizzard-jelet nem mozgatja,
  csak láthatóvá teszi az eredeti helyén (csak alfa mód), és egy keretszinttel a saját jelkeret fölé emeli,
  hogy a saját névtábla ne takarja. Ilyenkor a jel nem a saját jelkeretben, hanem a Blizzard által adott
  helyen áll, így más névtábla vagy más réteg (strata) eltakarhatja. Ha a jel nem látszik, a /mp raid
  kiírja, miért (raidStatus: native-alpha jelzi ezt a módot).
  A nem célzott ellenfelek halványítása.
  Méretarány 65–150%, szélesség 140–260, sávmagasság 12–26, függőleges eltolás -30…40.
  A baráti és a saját névtáblákat az addon megtartja. Ellenséges játékosnál nincs NPC-aggroszínezés.
  A kliens által tiltott névtáblákhoz nem nyúl. A saját grafika átengedi az egérkattintást a natív névtáblának.
  Kikapcsoláskor visszaállítja az eredeti névtábla láthatóságát.

PARANCSOK
  /mp                         beállítások
  /mp skin minimal|classic|moteve
  /mp tank                    kézi tank mód
  /mp dps                     kézi DPS/healer mód
  /mp auto                    automatikus szerepkör
  /mp scale 0.85              85%-os méret
  /mp distance 40             névtáblák megjelenítési távolsága (yard)
  /mp on /mp off              addon be / ki
  /mp errors                  az aktuális belépés alatt rögzített hibák
  /mp auras                   saját debuffok kapcsolója és az aktív névtáblák aura-megjelenítője
  /mp dotreset                a DoT-előrejelzés tanult tickméreteinek törlése
  /mp raid                    a célpont raid target markerének diagnosztikája (verzió, kliens, sorszám,
                              a Blizzard-jel láthatósága és mérete, állapot)

ELLENŐRZÉS
  Helyi Lua/WoW-szimulációval tesztelve: a szerepkörök és aggroállapotok, három skin,
  előnézeti gombok, beállítások mentése, HP, cast/channel, saját aurák és régi aura-API,
  célpontjelzés, natív felület visszaállítása, névtábla újrafelhasználása, ismeretlen/védett adatok,
  hiányzó API-k, beállítások javítása és parancsok. A beállítópanel geometriáját külön átnéztem.
  0.1.2: a védett aurákhoz tartozó natív megjelenítő kötései, saját debuff-szűrője,
  ki-/bekapcsolása, névtábla-újrafelhasználása és leválasztása helyi szimulációval ellenőrizve.
  0.2.0: a DoT-logika tesztje: lua tools/test_dots.lua (a repository gyökeréből, Lua 5.1+).
  Leírás-feldolgozás angolul és magyarul nyolc osztályra, finisherek, tickpárosítás, eldobás,
  bizonytalanság, eseményregisztráció és a jelölő elrejtése. A magyar minták élő kliens nélkül készültek.
  0.2.1: a szintszín tesztje: lua tools/test_level_color.lua (nehézségi szín, „??” piros,
  hiányzó / hibás / rossz alakú kliensválasz és védett szint esetén skinszín mindhárom skinre).
  0.2.2: a debuff-idő tesztje: lua tools/test_aura_timer.lua (a tartalék és a natív ikonokon
  nincs ikon alatti időszöveg, a cooldown visszaszámlálója nincs elrejtve, a natív gomb cooldownt kap).
  0.2.3: a DoT-szín tesztje: lua tools/test_dot_color.lua (skin szerinti és palettaszín, hibás választás
  és ismeretlen skin, a jelölő három rétegének színe, a mentett érték ellenőrzése betöltéskor és beállításkor).
  0.2.4: a DoT-teszt (lua tools/test_dots.lua) a megerősítetlen, resistelt DoT rejtését, a saját debuff
  beolvasását (spellId és név szerint, védett adatnál semmi), a dispel utáni azonnali eldobást és a
  UNIT_AURA regisztrálását is ellenőrzi.
  0.2.5: az alapbeállítások tesztje: lua tools/test_defaults.lua (új telepítésnél Classic skin és
  bekapcsolt DoT-előrejelzés, a mentett Moteve skin és kikapcsolt előrejelzés megmarad, az érvénytelen
  mentett értékek helyére az új alapértékek kerülnek).
  0.2.6: a DoT-teszt (lua tools/test_dots.lua) a Deep Wounds debuffból indulását, a fegyveralapú becslést
  és a becslés nélküli szoros ablakot, a crit utáni újraindítást, a lekerülést és lejártát, a félúton
  látott debuffot, a magyar nevű debuffot, a mentett tickméret mellőzését és a Warrior UNIT_AURA útját
  is ellenőrzi.
  0.2.7: a kombópontok tesztje: lua tools/test_combo_points.lua (alapérték és mentett érték, Rogue/Druid
  kasztszűrés, GetComboPoints -> UnitPower sorrend, védett / hiányzó / hibás érték, 0–5 közé vágás,
  teli és halvány pöttyök, elrejtés 0 pontnál, kikapcsolva és más kasztnál,
  a név szélessége, a skin kiemelőszíne és a /mp kapcsoló helye, láthatósága és mentése).
  0.2.8: a raid target marker tesztje: lua tools/test_raid_marker.lua (a jel saját kerete a debuffsorok
  fölött, a jelek 1–8 helye a textúrán, a jel váltása és törlése, védett, hiányzó vagy hibás sorszámnál
  a Blizzard-jel átemelése és visszaadása, leválasztáskor és újrahasznosított névtáblánál is).
  0.2.9: a raid target marker tesztje (lua tools/test_raid_marker.lua) a jel új helyét a névtábla bal
  oldalán (a célpontjelző nyíl, a küldetésjel, a névsor és a debuffsorok mellett), minden ág állapotkódját
  (icon:<n>, none, native, unavailable:<kód>), a leválasztáskori törlését és a /mp raid kimenetét is
  ellenőrzi: szám, hiba, hiányzó és védett sorszám, célpont vagy névtábla nélkül; a védett érték soha
  nem lesz szöveg.
  0.2.10: a kombópontok tesztje (lua tools/test_combo_points.lua) azt is ellenőrzi, hogy a pöttyök
  célpontváltáskor és célpont nélkül a gazda mobon maradnak, új célponton szerzett ponttól oda kerülnek és
  minden más tábla (a leválasztott, majd visszatérő régi gazda is) 0-ra áll, a finisher törli a gazdát,
  a UnitPower tartalék nem vált gazdát, a védett vagy hiányzó UnitGUID rejtve marad, kikapcsolt beállításnál
  és más kasztnál pedig nincs gazda.
  0.2.11: a raid target marker tesztje (lua tools/test_raid_marker.lua) a védett sorszám saját ikonját
  (a jel fájlja összefűzéssel, a sorszám kiolvasása nélkül; megerősített, bizonytalan és sikertelen eset),
  a Blizzard-jel két sarokpontos rögzítését a jelkerethez, valamint a /mp raid új sorait (kliens, a
  Blizzard-jel láthatósága és mérete, a saját ikon eredménye) is ellenőrzi; védett érték soha nem lesz szöveg.
  0.2.12: a raid target marker tesztje (lua tools/test_raid_marker.lua) a kiolvashatatlan horgonyú
  Blizzard-jel csak alfa módját (native-alpha, icon:secret+native-alpha) is ellenőrzi: védett vagy hibás
  GetNumPoints/GetPoint mellett egyetlen SetIgnoreParentAlpha(true) írás, ClearAllPoints/SetPoint nélkül;
  a jelző visszaállítása leválasztáskor, sima sorszámnál és újrahasznosított névtáblánál (kiolvashatatlan
  eredeti jelzőnél false), a jel keretszintjének a jelkeret fölé emelését és visszaállítását (kiolvashatatlan
  szintnél érintetlenül hagyva), valamint a /mp raid „Átemelt Blizzard-jel: csak alfa” sora.
  Csak helyi stubokkal ellenőrizve, élő kliensen még nem teszteltük.
  0.2.13: új beállítás, Debuff ikonméret (14–32 px, alapból 19). Az alapbeállítások tesztje
  (lua tools/test_defaults.lua) az alapértéket, a mentett érték megtartását, a 14–32 közé vágást, a hibás
  érték cseréjét és a tört érték lefelé kerekítését; az új lua tools/test_aura_layout.lua a közös
  elrendezést (19 px-nél a korábbi 19/23/31/134), a tartalék ikonok méretét és helyét, valamint a natív
  AuraContainer gombméretét és sorszélességét ellenőrzi. Élő kliensen még nem teszteltük.
  0.2.14: új beállítás, Névtáblák egymás fölé rendezése (alapból bekapcsolva). Az alapbeállítások tesztje
  (lua tools/test_defaults.lua) az alapértéket, a mentett érték megtartását és a hibás érték cseréjét; az új
  lua tools/test_stacking.lua a nameplateMotion írását (1 bekapcsolva, 0 kikapcsolva, harc közben a harc
  végéig halasztva), a Blizzard névtáblaméret beállítását és visszaállítását, a Blizzard-féle méretváltás
  utáni újraírást, a hiányzó vagy elutasító kliens-API-t, a keret helyének számítását (debuffsorok, cast sáv,
  aggroszöveg, méretarány, eltolás) és a keret középre igazítását ellenőrzi. Élő kliensen még nem teszteltük.
  0.2.15: a debuff ikonok stackszáma a jobb alsó sarokba került, a cooldown fölötti saját keretre, így a
  visszaszámláló és a cooldown rajzolata nem takarja el. A lua tools/test_aura_layout.lua a tartalék és a natív
  ikonokon a stackszám keretét (az ikon gyermeke, egy keretszinttel a cooldown fölött), a jobb alsó horgonyt, a
  jobbra igazítást és az ikonmérethez igazodó betűméretet ellenőrzi. Élő kliensen még nem teszteltük.
  0.2.16: új beállítás, Ellenséges játékosok class színben (alapból bekapcsolva): a megtámadható ellenséges
  játékos életerősávja a class színét kapja. Az alapbeállítások tesztje (lua tools/test_defaults.lua) az
  alapértéket, a mentett érték megtartását és a hibás érték cseréjét; az új lua tools/test_class_color.lua a
  class szín kiolvasását (RAID_CLASS_COLORS és beépített tartalék), a nem játékos, hibás vagy ismeretlen class
  esetét, valamint az ns.UpdatePlate sávszínét (játékos class színben, mob és kikapcsolt beállítás a korábbi
  színnel) ellenőrzi. Élő kliensen még nem teszteltük.
  A tényleges WoW Forever kliensben a megjelenést és a harci állapotokat még ellenőrizni kell.

BETŰTÍPUSOK
  Barlow és Marcellus, SIL Open Font License. A licencek a Fonts mappában találhatók.
  A grafika natív WoW-textúrákból és az addon által rajzolt elemekből áll.

API-HIVATKOZÁSOK
  Blizzard API-leírások és UI-forrás:
  https://github.com/Gethe/wow-ui-source/blob/live/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitDocumentation.lua
  https://github.com/Gethe/wow-ui-source/blob/live/Interface/AddOns/Blizzard_APIDocumentationGenerated/SimpleStatusBarAPIDocumentation.lua
  https://github.com/Gethe/wow-ui-source/blob/live/Interface/AddOns/Blizzard_APIDocumentationGenerated/UnitAuraDocumentation.lua
  https://github.com/Gethe/wow-ui-source/blob/live/Interface/AddOns/Blizzard_NamePlates/Blizzard_NamePlates.lua
  https://github.com/Gethe/wow-ui-source/blob/live/Interface/AddOns/Blizzard_APIDocumentationGenerated/CVarDocumentation.lua
  https://github.com/Gethe/wow-ui-source/blob/live/Interface/AddOns/Blizzard_AuraContainer/Blizzard_CustomAuraContainer.lua
  https://github.com/Gethe/wow-ui-source/blob/live/Interface/AddOns/Blizzard_AuraContainer/Blizzard_CustomAuraButton.lua
