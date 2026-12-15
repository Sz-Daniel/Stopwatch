# Stopwatch

Flutterben, mobile-first szemlélettel készült stopperalkalmazás digitális és analóg kijelzéssel. Eredetileg állásinterjús feladatként készült.

## Funkciók

- Indítás, szüneteltetés, folytatás és nullázás
- Digitális kijelzés (perc : másodperc : ezredmásodperc)
- Analóg óra, a digitális kijelzővel közös időforrásból
- Köridők rögzítése, listázása és törlése
- Váltható megjelenési stílusok (felső középső gomb)
- Reszponzív felület

## Felépítés

Az állapotkezelés Riverpod alapú, három külön controllerrel:

- `StopwatchController`: időmérés és `Ticker` kezelése
- `LapRecordController`: köridők tárolása és törlése
- `DisplayConfigController`: megjelenítési stílusok váltása

## Futtatás

Szükséges a Flutter SDK és egy emulátor vagy csatlakoztatott eszköz.

```bash
flutter pub get
flutter run
```

## Tesztelés

```bash
flutter analyze
flutter test
```

**Unit tesztek**

- **StopwatchController:** kezdeti állapot, indítás, idő növekedése és frissülése, többszöri Start hívás, pause, reset
- **LapRecordController:** üres kezdőállapot, köridő rögzítése, lista törlése

**Widget tesztek**

- Start gomb: a kijelzett idő elindul
- Pause gomb: megállítás, majd folytatás
- Reset gomb: nullázás és leállítás
- Lap és Clear gomb: köridő rögzítése, lista törlése

Az alkalmazást manuálisan is teszteltem.

## AI-használat

A fejlesztéshez GPT Plus, valamint a GPT és a Gemini ingyenes változatát használtam.
