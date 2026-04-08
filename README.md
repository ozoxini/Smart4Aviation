# Zadanie techniczne

Skrypt w języku Bash automatyzujący rotację logów i zwalniający miejsce na dysku w katalogu `/opt/logs`.

## Co robi ten skrypt?
1. **Zmienia nazwy:** Znajduje wszystkie pliki zawierające `.log.` i wstawia w ich nazwę dzisiejszą datę (np. `app.log.1` -> `app.YYYY-MM-DD.log.1`).
2. **Kompresuje:** Pakuje pliki ze zmienioną nazwą do formatu `.gz` (gzip).
3. **Sprząta:** Automatycznie usuwa archiwa `.gz` starsze niż 10 dni.

## Jak uruchomić
Nalezy upewnic sie, że skrypt ma nadane uprawnienia do wykonywania:
```bash
chmod +x script.sh