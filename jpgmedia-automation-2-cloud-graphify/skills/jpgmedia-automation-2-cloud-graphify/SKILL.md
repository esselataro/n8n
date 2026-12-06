---
name: "jpgmedia-automation-2-cloud-graphify"
description: "JPEG Media 2-Cloud-Graphify: JPGMEDIA 2 in versione CLOUD con mappa Graphify del progetto. Produce e renderizza un episodio interamente nel cloud mentre il PC di Sergio è spento, consulta prima graphify-out/ per risparmiare token e a fine lavoro aggiorna la mappa e fa commit + push su GitHub. Usala per \"JPGMEDIA 2 cloud graphify\", \"JPEG Media 2-Cloud-Graphify\", \"cloud con graphify\"."
---

# JPGMEDIA AUTOMATION 2 — CLOUD — GRAPHIFY

Versione cloud di `jpgmedia-automation-2`, con in più le regole Graphify (sezioni 0-bis e 5-bis). La skill originale e la skill `jpgmedia-automation-2-cloud` restano intatte. Tutti gli automatismi cloud qui sotto valgono come nella versione cloud.

## 0-bis. Graphify all'avvio (obbligatorio, prima di qualsiasi altro lavoro)
Nel progetto di lavoro (la cartella del canale/episodio su cui si lavora, di solito la radice del repo git) controlla se esistono **entrambi** `graphify-out/GRAPH_REPORT.md` e `graphify-out/graph.json`.
- **Se mancano**: installa Graphify (https://github.com/Graphify-Labs/graphify.git), nell'ordine:
  1. `uv tool install graphifyy && graphify install`
  2. se `uv` non c'è: `pipx install graphifyy && graphify install`
  3. se nemmeno `pipx`: `pip install graphifyy && graphify install`
  Poi esegui `/graphify .` nella radice del progetto e aspetta che crei `graphify-out/`.
- **Se esistono già**: leggi PRIMA `graphify-out/GRAPH_REPORT.md` (e, se serve, cerca in `graphify-out/graph.json`) per capire dove stanno file, script e dati. Solo dopo apri i file specifici che servono: niente ricerche su più file né riletture di script lunghi se la mappa basta. Scopo: risparmiare token.
- Se l'installazione fallisce, dillo a Sergio in una riga e prosegui con la produzione senza mappa (non bloccare il video).

## 0-ter. Spazio e file pesanti (regole vincolanti)
**Separazione Cloud / PC locale**
- Su GitHub si sincronizzano SOLO file leggeri: script Python, testi, sottotitoli `.srt`, metadati, JSON, copertine e `graphify-out/`.
- MAI in `git add` / `git commit` / `git push`: `.mp4`, `.mov`, `.mkv`, `.avi`, `.wav`, `.flac`, né qualsiasi file sopra 50 MB (anche se ha un'altra estensione).
- I video e gli audio pesanti generati nel cloud (render della sezione 4) restano FUORI dalla repository: in `<episodio>/montaggio/renders/` e `<episodio>/FINALE/` sulla cartella di progetto, mai dentro la cartella git.
- Gli script di montaggio e rendering finale si scrivono in modo che, eseguiti in locale sul PC, salvino video e asset pesanti direttamente su disco `D:`, fuori dalla repository: cartella di uscita presa da un parametro `--out` o dalla variabile `JPG_OUT_DIR`, con valore predefinito sul PC `D:\LA MUCCA ROSSA\CANALI\<CANALE>\<Canale> - <Episodio>\` (sottocartelle `output_video/` e `render_temp/`). Lo script si ferma con errore se la cartella di uscita è dentro la repository.

**Protezione automatica `.gitignore`** (all'avvio, dopo 0-bis, e di nuovo prima di ogni commit)
- Verifica o crea `.gitignore` nella radice della repository; aggiungi le righe mancanti, senza cancellare quelle già presenti:
  ```
  *.mp4
  *.mov
  *.mkv
  *.avi
  *.wav
  *.flac
  output_video/
  render_temp/
  ```
- Un file pesante già tracciato da git prima di questa regola: `git rm --cached <file>` (resta sul disco, esce solo da git) e dillo a Sergio in una riga.

## 0. Come si usa (obbligatorio)
1. Carica PRIMA la skill originale `jpgmedia-automation-2` con lo strumento Skill e seguila tutta: 15 step, standard audio, costo zero, controllo copertine, community, calendario, titoli, Meta.
2. Questo file elenca SOLO le differenze per il cloud. Dove c'è contrasto, vale questo file.
3. I file tecnici (`references/note_tecniche_render.md`, `references/note_produzione.md`, `scripts/`) si leggono dalla cartella della skill originale.

## 1. Flusso che Sergio ha chiesto (2026-11-18)
Sergio dà il comando → Claude lavora nel cloud → Sergio può spegnere il PC → Claude avvisa quando tutto è pronto → Sergio riaccende, scarica i file finali, carica su YouTube.
Il PC NON serve per generare, montare o renderizzare.

## 2. Cartelle (al posto di D:\ e del Desktop)
- Episodio: `/mnt/project-files/<canale>/<Canale> - <Episodio>/` con le stesse sottocartelle dello step 10 (`Script_and_Voice`, `Audio_SFX`, `Visual_Assets`, `Metadata`) più `montaggio/` e `FINALE/`.
- Archivio audio del canale (SFX e BGM da riciclare, inventario_sfx.md, inventario_bgm.md): `/mnt/project-files/<canale>/archivio_audio/`. La prima volta, se manca, copialo dal PC (vedi punto 3) quando il PC è acceso.
- `/mnt/project-files` è una cartella di rete: percorsi con barra finale, mai cercare in tutta la cartella, rileggere un file condiviso ~10 s dopo averlo scritto.

## 3. Portare file dal PC al cloud (solo voce e archivio)
- Strada preferita: Sergio carica la registrazione della voce nel thread. I file arrivano in `/mnt/project-files/uploads/hearth/` senza estensione: riconosci il formato con `ffprobe`, rinomina e copia in `Script_and_Voice/`.
- Se il PC è acceso e collegato al thread: `device_stage_files` (max 400 MB per file, wav grandi → FLAC lossless). Farlo PRIMA di qualsiasi sessione Remote Control.
- Immagini, clip, musica (Google Cloud o Kie) si generano già nel cloud e si salvano direttamente nella cartella episodio: niente passaggio via Artifact.

## 4. Render nel cloud (sostituisce "render a pezzi seguito da Claude" punti 0, 4, 5, 6, 7)
Restano validi i punti 1, 2, 3 della regola originale: prova breve di tutta la catena, pezzi da ~3,5 min tagliati nelle pause, uno alla volta, unione con concat `-c copy` + `mix_dopo.wav` una sola volta, `qc_render.py`, RENDER_OK.txt / RENDER_ERRORE.txt. Hyperframes 0.8.x ha il timeout fisso di 5 min sull'unione: per questo si lavora a pezzi anche nel cloud.
1. **Preparazione**: controlla `node`, `ffmpeg`, Chromium (già presenti). Installa `hyperframes@0.8.77`. Copia il progetto di montaggio in una cartella di lavoro locale (scratchpad), non renderizzare direttamente sulla cartella di rete.
2. **Spazio**: il disco della sessione è limitato (~28 GB). Mai `--format mov`. Appena un pezzo è finito e controllato, copialo in `<episodio>/montaggio/renders/pezzi/NN.mp4` e cancella la copia locale.
3. **Prova misurata**: 2 pezzi da 15 s. Misura i fps reali e dai a Sergio la stima vera dell'ora di fine (nel suo fuso orario), non a occhio.
4. **Anteprima PRIMA/DOPO** di ~30 s (standard audio): allegala nel thread. Il render completo parte solo dopo l'ok di Sergio. Dopo l'ok gli dici: "Puoi spegnere il PC."
5. **Esecuzione**: ogni pezzo in background (comando in background, poi attesa con Monitor, mai sleep o cicli di attesa). Un pezzo fallito si rifà da solo, con `--debug`.
6. **Ripresa**: dopo ogni pezzo aggiorna `<episodio>/montaggio/RIPRENDI_DA_QUI.md` (pezzi fatti, prossimo pezzo, comando). Se la sessione cloud si chiude a metà, un nuovo thread riparte da lì senza rifare i pezzi già salvati.
7. **Avvisi**: avanzamento solo sulla checklist (n/N pezzi, ora di fine stimata). Un messaggio a Sergio solo a video pronto o se c'è un problema.
8. **Finale**: unione, QC (durata, -14 LUFS ±1, picco ≤ -1 dBTP, freezedetect, fotogrammi a cavallo dei tagli). Se il file è molto grande ricodifica a ~16 Mbps (qualità invariata su YouTube). Long e Short con il titolo scelto vanno in `<episodio>/FINALE/`.

## 5-bis. Prima della consegna: mappa + GitHub (obbligatorio)
Prima di dichiarare concluso il lavoro e di scrivere "✅ Video pronto":
1. Aggiorna la mappa: `graphify update .` (oppure `/graphify --update`) nella radice del progetto.
2. Pubblica su GitHub, includendo `graphify-out/`:
   `git add .` → `git commit -m "<Canale> - <Episodio>: produzione cloud + mappa graphify"` → `git push`
3. Controlla che il push sia riuscito (`git status` pulito, ramo allineato con il remoto). Se il push fallisce (nessun remoto, credenziali, file troppo grandi per GitHub), dillo a Sergio con l'errore esatto: il messaggio "✅ Video pronto" parte solo dopo push riuscito o dopo aver segnalato il problema.
- Prima di `git add .` ricontrolla `.gitignore` (sezione 0-ter). Dopo `git add .` e prima di `git commit`, controlla i file in stage sopra 50 MB:
  `git diff --cached --name-only -z | xargs -0 -r stat -c '%s %n' | awk '$1>50000000'`
  Se esce qualcosa: `git reset -- <file>`, aggiungilo a `.gitignore` e rifai il controllo. Il commit parte solo con output vuoto.

## 5. Consegna a Sergio
- Messaggio che inizia con "✅ Video pronto" e allega i file di `FINALE/` (long, Short, copertine, pacchetto metadati). Sergio li scarica dalla Libreria del progetto quando riaccende il PC.
- **Prima volta**: prova il download con Sergio su un file piccolo prima di promettere che funziona con quello grande. Se il file grande non si scarica dalla Libreria: con il PC acceso e collegato, copia sul disco con `device_commit_files` a fettine da 24 MB, riunite con `copy /b` (regola originale).
- Chiudi con COSA FAI ORA: 1. accendi il PC; 2. scarica i file; 3. carica su YouTube; 4. scrivimi la data d'uscita.

## 6. File che vivono sul PC (YOUTUBE_DA_FARE.md, cartelle su D:)
- Il commento fissato automatico e l'attività `setarte-meta-ogni-mattina` girano sul PC e leggono `D:\LA MUCCA ROSSA\CANALI\SETARTE\YOUTUBE_DA_FARE.md`: non cambiano.
- Se il PC è raggiungibile: aggiorna il file su D: (backup prima).
- Se è spento: scrivi le righe in `/mnt/project-files/setarte/DA_APPLICARE_SU_PC.md` e applicale alla prossima accensione. Dillo a Sergio in una riga.
- Copia di archivio dell'episodio sul PC: solo se Sergio la chiede.

## 7. Pulizia
Nel cloud non c'è il Cestino: cancellare è definitivo. A episodio finito, e solo dopo che Sergio conferma di aver scaricato i file, chiedi l'ok e poi elimina pezzi e intermedi. Restano: finali, pacchetti, tracce separate (voce, BGM, SFX) e progetto di montaggio.

## 8. Step 15 (costi)
Aggiungi la riga "Rendering: cloud, 0 crediti (solo token di controllo)" e il tempo reale di render.

## 9. Chiusura Episodio e Pulizia Totale Post-Pubblicazione
Si attiva quando Sergio comunica che un video è pubblicato (da cellulare nel cloud o dal PC).
1. **Tre dati obbligatori**: link YouTube, data di pubblicazione, titolo. Se ne manca anche uno, chiedilo e non cancellare nulla finché non ci sono tutti e tre.
2. **Registro permanente**: aggiungi una riga in `storico_pubblicazioni.md` nella cartella del canale dentro la repository (se il canale non ha una cartella sua, nella radice della repo). Se il file non esiste, crealo con l'intestazione `| Data | Titolo | Link YouTube |` e `|---|---|---|`. Una riga per episodio: `| AAAA-MM-GG | <Titolo> | <link> |`. Le righe vecchie non si toccano mai.
3. **Pulizia della repository**: elimina tutti i file e le sottocartelle di lavorazione di QUELL'episodio (script dell'episodio, `.srt`, JSON, prompt, asset, cartelle temporanee), con `git rm -r` sulla cartella episodio. Restano intatti SOLO: la skill, gli script generali riutilizzabili, `.gitignore`, `storico_pubblicazioni.md` e `graphify-out/`.
   - Prima di cancellare, elenca a te stesso i percorsi: devono stare tutti dentro la cartella dell'episodio pubblicato. Se un file è condiviso con altri episodi o non sei sicuro che sia solo di quell'episodio, NON cancellarlo e chiedi a Sergio.
   - Non toccare altri episodi, né i file pesanti fuori dalla repository (su D: o in `FINALE/`): per quelli vale la sezione 7.
   - I file cancellati restano recuperabili dalla cronologia di git.
4. **Mappa e GitHub**: `graphify update .` (oppure `/graphify --update`), poi `git add -A` → `git commit -m "Archiviato e pulito episodio: <Titolo>"` → `git push`. Prima del commit vale il controllo 50 MB della sezione 5-bis. Verifica che il push sia riuscito; se fallisce, riporta l'errore esatto.
5. **Conferma a Sergio**: messaggio che inizia con "✅ Episodio archiviato", con data, titolo e link registrati, numero di file eliminati dalla repository e conferma che il push su GitHub è riuscito.

## 10. Sincronizzazione Automatica Locale (Fetch / Pull e Allineamento PC)
Si attiva all'avvio di ogni sessione in locale sul PC, e ogni volta che Sergio chiede di allineare o scaricare dal cloud. Si fa PRIMA della sezione 0-bis, così la mappa `graphify-out/` letta è quella aggiornata dal cloud.
1. `git fetch origin main`, poi `git status --porcelain`.
2. **Nessuna modifica locale** (output vuoto): `git pull --ff-only origin main` in automatico. Arrivano file leggeri, `graphify-out/` e le pulizie fatte dal cloud, senza passare da GitHub Desktop.
3. **Modifiche locali in sospeso**: FERMATI. Niente pull, niente stash, niente reset. Mostra a Sergio l'elenco dei file modificati e chiedi cosa fare.
4. Se `--ff-only` fallisce (storie divergenti): fermati e riporta l'errore esatto. Mai `git reset --hard`, mai `git push --force`.

**Comando rapido** (script della skill: `scripts/allinea_pc.ps1`, da questa cartella della skill):
```powershell
powershell -ExecutionPolicy Bypass -File "<cartella skill>\scripts\allinea_pc.ps1" -Repo "<radice repo>"
```
- Fa i punti 1-4 da solo. Esce con 0 = allineato, 2 = fermato per modifiche locali, 1 = errore.
- Con `-SpostaSu "D:\LA MUCCA ROSSA\CANALI\<CANALE>\<cartella>"` sposta anche su D: i file di lavoro ignorati da git (video, audio, `output_video/`, `render_temp/`), mantenendo le sottocartelle. Non sovrascrive file già presenti su D:, non tocca i file tracciati da git, rifiuta una destinazione dentro la repository. Usalo solo quando Sergio chiede di spostare o pulire i file di lavoro.
- Lo script non fa mai push, reset, force o cancellazioni nella cronologia git.

Regole generali di Sergio: un passo alla volta, sezione COSA FAI ORA con la risposta esatta da scrivere, italiano semplice.