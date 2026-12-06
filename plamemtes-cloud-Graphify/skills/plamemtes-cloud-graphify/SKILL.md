---
name: "plamemtes-cloud-graphify"
description: "PLAMEMTES in versione CLOUD: fa una lezione del Baccalaureato interamente nel cloud con il PC di Sergio spento (cartella del progetto al posto del disco D). Uguale a plamemtes-cloud ma risparmia token con la mappa Graphify (graphify-out). Usala per plamemtes cloud graphify, lezione nel cloud con Graphify."
---

# PLAMEMTES — CLOUD + GRAPHIFY

Copia di `plamemtes-cloud` con in più Graphify, separazione Cloud/PC, protezione file pesanti, pulizia a fine lezione e sincronizzazione Git (sezioni 9-13). Tutte le regole e gli automatismi di `plamemtes` e `plamemtes-cloud` restano validi; le skill originali restano intatte.

## 0. Come si usa (obbligatorio)
1. Carica PRIMA la skill originale `plamemtes` con lo strumento Skill e seguila tutta: passi 1-9, regole di Sergio (materiali del docente, lingue antiche, riquadri NOTA/DOMANDA/ALUNNI, immagini, numerazione §, Notion con allegati Word).
2. Questo file elenca SOLO le differenze per il cloud. Dove c'è contrasto, vale questo file.
3. Gli script (`scripts/`) e i riferimenti (`references/corsi.md`, esempi) si leggono dalla cartella della skill originale: copiare `scripts/` nello scratchpad come dice l'originale.
4. Prima di cercare tra file, trascrizioni o dispense: sul PC allineamento (sezione 13), poi mappa Graphify (sezione 9) e `.gitignore` (sezione 10).
5. Leggere anche la memoria del progetto: ultima § di ogni corso, titoli Plaud sbagliati, file del docente già usati.

## 1. Flusso che Sergio ha chiesto (2026-11-19)
Sergio dà il comando → Claude lavora nel cloud → il PC può restare spento → Claude avvisa quando la lezione è pronta (anche su Notion, con i Word allegati) → alla riaccensione una sessione sul PC copia tutto su D e fa le poche cose che il cloud non può fare (punto 7).

## 2. Cartelle (al posto del disco D)
- Corso: `/mnt/project-files/lezioni/<CORSO>/` (stessi nomi delle cartelle su D, es. `CRISTOLOGIA`, `SSCRITTURA`, `CATECHETICA 1`).
- Lezione: `/mnt/project-files/lezioni/<CORSO>/<titolo Plaud>/` con dentro `MEMOVIA/` (e `MEMOVIA/AUDIO/` se ci sono riquadri in lingua antica). Disposizione uguale al passo 8 dell'originale.
- File di lavoro (trascrizione grezza, content.txt, audio.tsv, immagini, bozze): `/mnt/project-files/lezioni/<CORSO>/_lavoro_L<N>/`. Lo scratchpad è solo per i calcoli: si cancella.
- `/mnt/project-files` è una cartella di rete: percorsi con barra finale, mai cercare in tutta la cartella, rileggere un file condiviso ~10 s dopo averlo scritto. Costruire docx e PDF nello scratchpad e poi copiarli nella cartella.

## 3. Ambiente del cloud
- `pip install --user pymupdf python-docx` all'inizio; poi lanciare gli script **senza** `-I` (con `-I` non vedono i pacchetti utente). Per stampare caratteri speciali `sys.stdout.reconfigure(encoding='utf-8')`.
- Plaud funziona dal cloud (connettore). Il presigned_url di `get_file` scade in pochi minuti: scaricare l'mp3 con `dl.py` subito dopo `get_file`.
- Rete bloccata (verificato 19.11.2026): Sefaria, voci edge-tts (speech.platform.bing.com), vatican.va. Funzionano raw.githubusercontent.com e, dal 19.11.2026, api.notion.com (Sergio l'ha aggiunto ai domini consentiti dell'ambiente cloud «Default»): gli upload dei Word su Notion vanno.
- C'è LibreOffice (`soffice`) per i PDF provvisori.

## 4. Modelli (trascrizione e tesina precedente)
- Con il PC spento: modello = trascrizione e tesina della lezione precedente in `/mnt/project-files/lezioni/<CORSO>/…`. Attenzione: possono essere VECCHIE rispetto a D (Sergio rifà la grafica sul PC). Dirlo nel resoconto.
- Se il PC è acceso e collegato al thread: leggere PRIMA da D con `device_stage_files` la trascrizione e la tesina L(n-1) (`D:\BACCALAUREATO IN TEOLOGIA\5 ANNO\1 TRIMESTRE\<CORSO>\…`) e usare quelle come modello. Fare tutte le letture prima di un'eventuale sessione Remote Control (che spegne i tool cartella).
- La prima § si prende da `info.py` sulla tesina modello E dalla memoria del progetto; se non coincidono, vale la memoria (la copia cloud può essere vecchia) e lo si segnala.

## 5. Differenze passo per passo
- **Passo 5.1 — testo della lezione (regola di Sergio del 27.11.2026).** Per generare la tesina si legge SOLO il file Markdown della trascrizione: `<lezione>/MEMOVIA/<titolo>-transcript.md` (su D con `device_stage_files`, oppure nella cartella della lezione nel progetto). Non leggere il .docx né il .pdf della trascrizione per scrivere la tesina: il .md costa meno token. Il .docx della trascrizione serve solo come allegato su Notion (passo 9).
- **Passo 5.2 — materiali del docente.** Con il PC spento i file sparsi su D non si vedono. Usare: i file già copiati in `/mnt/project-files/lezioni/<CORSO>/` (radice del corso), quelli che Sergio carica nel thread (`/mnt/project-files/uploads/hearth/`, senza estensione: riconoscere il formato e rinominare), e quelli che la memoria segnala come «da usare nella prossima lezione». Lanciare `materiali.py` sulla cartella del corso nel progetto. Ciò che non si può vedere va in `DA_APPLICARE_SU_PC.md` come «materiali del docente da controllare e inserire» (poi si ricostruisce con `docx2content.py` + `[DOC]`). Vale la regola del 10.11: dopo l'uso i file sparsi su D vanno in `MATERIALI DOCENTE` dentro la cartella della lezione → anche questo va in `DA_APPLICARE_SU_PC.md`. Niente link «▶ Apri il documento» nei DOC (regola del 5.11).
- **Passo 5.3 — infografiche Plaud Web.** Dal cloud serve il browser con l'accesso di Sergio: se non c'è, segnarlo da fare a PC acceso, oppure chiedere a Sergio di mandare le immagini nel thread.
- **Passo 6 — testi biblici.** Ebraico: Codice di Leningrado da `raw.githubusercontent.com/openscriptures/morphhb` (file WLC del libro), non Sefaria. Greco: `bible.py gnt` (SBLGNT) funziona. Latino, Settanta, documenti del Magistero: solo testi brevi e notissimi, segnati «da verificare» nel resoconto.
- **Passo 6 — audio delle pronunce.** Nel cloud la voce è bloccata: non lanciare `tts.py`. Salvare `audio.tsv` in `_lavoro_L<N>/` e mettere in `DA_APPLICARE_SU_PC.md` il comando `python tts.py audio.tsv "<lezione>\MEMOVIA\AUDIO"` più `check_audio.py`. I link ▶ nella tesina restano: funzioneranno quando gli mp3 saranno in `AUDIO`.
- **PDF (passi 3 e 7).** PDF provvisorio con LibreOffice: `soffice --headless --convert-to pdf --outdir <scratch> <file.docx>`, poi copiarlo al suo posto. Il PDF definitivo si rifà con Word sul PC (sezione «PDF con Word» dell'originale) → in `DA_APPLICARE_SU_PC.md`. Controllo visivo con `sheet.py` sul PDF provvisorio.
- **Passo 9 — Notion.** La condizione «tutto è già su D» si sostituisce con «tutto è nella cartella della lezione nel progetto». Si fanno TUTTI i passi 1-6 dell'originale, con i due Word presi dal progetto: tesina `.docx` da `MEMOVIA/`, trascrizione `.docx` dalla cartella della lezione (copiati nello scratchpad con nomi corti). Upload: `notion-create-file-upload` → `curl -X POST <upload_url>` con l'header ricevuto e `-F "file=@…;type=application/vnd.openxmlformats-officedocument.wordprocessingml.document"` → risposta `status: uploaded` → `file-upload://<id>` nel contenuto; inserire subito la pagina (l'upload scade in circa 10 minuti se non agganciato). Provato il 19.11.2026: funziona. Solo i Word su Notion, mai i PDF. Se un giorno l'upload risponde di nuovo 403 dal proxy: controllare con `get_environment` che `api.notion.com` sia ancora tra i domini consentiti; se manca, allegare i due `.docx` nel messaggio e guidare Sergio a caricarli dall'app (blocco ▶, a capo, `/file`, «Carica»), lasciando Tesina `In corso`.

## 6. Consegna a Sergio
- Prima: sezione 11 (mappa + GitHub).
- Messaggio che inizia con «✅ Lezione pronta» con il riepilogo del passo 8 dell'originale, il link alla pagina Notion della lezione (con i due Word già allegati) e allega: tesina `.docx`, trascrizione `.docx` (e i PDF provvisori).
- Dire chiaro cosa manca perché il cloud non può farlo (audio, PDF Word, materiali su D, infografiche) e da quale modello è partita la tesina.
- Chiudere con COSA FAI ORA, la risposta esatta da scrivere: es. 1. controlla la pagina su Notion; 2. quando accendi il PC scrivimi «PC acceso, applica plamemtes».
- Aggiornare la memoria del progetto: corso, lezione, § prima-ultima, prossima §, cosa resta da fare su PC.

## 7. File DA_APPLICARE_SU_PC.md
Scriverlo (o aggiornarlo, aggiungendo in fondo) in `/mnt/project-files/lezioni/DA_APPLICARE_SU_PC.md`, una sezione per lezione:
1. copiare la cartella `/mnt/project-files/lezioni/<CORSO>/<titolo Plaud>/` in `D:\BACCALAUREATO IN TEOLOGIA\5 ANNO\1 TRIMESTRE\<CORSO>\` (senza sovrascrivere file più nuovi su D: prima confrontare);
2. audio delle pronunce con `tts.py` + `check_audio.py`;
3. PDF con Word di trascrizione e tesina (sostituiscono quelli di LibreOffice);
4. materiali del docente sparsi su D da controllare con `materiali.py`, inserire nella tesina e spostare in `MATERIALI DOCENTE`;
5. se la tesina cambia sul PC (materiali del docente, grafica), ricaricare il Word nuovo su Notion al posto del vecchio.
Alla riaccensione: con PC collegato, far fare tutta la lista a una sessione Remote Control sul PC (ha Word, voce, Plaud), con le istruzioni senza parentesi angolari e senza URL con &. Prima della sessione, leggere con `device_stage_files` ciò che serve. Le voci fatte si spuntano nel file; a lista finita la sezione si cancella.

## 8. Pulizia
Nel cloud non c'è il Cestino: cancellare è definitivo. I file di `_lavoro_L<N>` si tengono finché la lezione non è su D e su Notion; la pulizia si fa con la sezione 12, dopo la conferma di Sergio.

Regole generali di Sergio: un passo alla volta, sezione COSA FAI ORA, italiano semplice.

## 9. Graphify all'avvio (obbligatorio, prima di qualsiasi altro lavoro)
Sul PC si fa PRIMA la sezione 13 (allineamento), così la mappa letta è quella aggiornata dal cloud.
Nella cartella del corso/progetto (di solito la radice della repository git, es. `/mnt/project-files/lezioni/`) controlla se esistono **entrambi** `graphify-out/GRAPH_REPORT.md` e `graphify-out/graph.json`.
- **Se mancano**: installa Graphify (https://github.com/Graphify-Labs/graphify.git), nell'ordine:
  1. `uv tool install graphifyy && graphify install`
  2. se `uv` non c'è: `pipx install graphifyy && graphify install`
  3. se nemmeno `pipx`: `pip install --user graphifyy && graphify install`
  Poi esegui `/graphify .` nella radice del progetto e aspetta che crei `graphify-out/`.
- **Se esistono già**: leggi PRIMA `graphify-out/GRAPH_REPORT.md` (e, se serve, cerca in `graphify-out/graph.json`) per sapere dove stanno trascrizioni, tesine, dispense, materiali del docente e script. Solo dopo apri i file che servono davvero: niente ricerche su più file né letture intere di trascrizioni o dispense lunghe se la mappa basta. Scopo: risparmiare token.
- Se l'installazione fallisce (es. rete del cloud bloccata), dillo a Sergio in una riga, prosegui la lezione senza mappa (non bloccare la tesina) e metti in `DA_APPLICARE_SU_PC.md` «installare Graphify ed eseguire `/graphify .`».

## 10. Cloud / PC, Notion e file pesanti (regole vincolanti)
**Separazione Cloud / PC locale**
- Su GitHub viaggiano SOLO file leggeri: testi, trascrizioni `.md`, script Python, `.docx` leggeri (tesina, trascrizione), JSON, note per Notion, `DA_APPLICARE_SU_PC.md` e `graphify-out/`.
- MAI in `git add` / `git commit` / `git push`: `.mp3`, `.wav`, `.m4a`, `.mp4`, `.mov`, `.mkv`, `.avi`, `.flac`, né qualsiasi file sopra 50 MB (anche con un'altra estensione). Questo vale anche per l'mp3 Plaud della lezione e per gli mp3 delle pronunce in `MEMOVIA/AUDIO/`: restano su D: (e nella cartella di progetto), mai nella repository.
- Quando la lezione viene portata sul PC (`DA_APPLICARE_SU_PC.md`, sezione 7) e sistemata su D: e su Notion, la struttura delle cartelle resta quella del passo 8 dell'originale; audio, PDF provvisori, materiali pesanti e file temporanei vanno su D:, non nella repository. Per spostarli usa `scripts/allinea_pc.ps1 -SpostaSu` (sezione 13).

**Protezione automatica `.gitignore`** (all'avvio, dopo la sezione 9, e di nuovo prima di ogni commit)
- Verifica o crea `.gitignore` nella radice della repository; aggiungi le righe mancanti, senza cancellare quelle già presenti:
  ```
  *.mp3
  *.wav
  *.m4a
  *.mp4
  *.mov
  *.mkv
  *.avi
  *.flac
  output_video/
  render_temp/
  ```
- Un file pesante già tracciato da git prima di questa regola: `git rm --cached <file>` (resta sul disco, esce solo da git) e dillo a Sergio in una riga.

## 11. Prima della consegna: mappa + GitHub (obbligatorio)
Prima di dichiarare conclusa la lezione e di scrivere «✅ Lezione pronta»:
1. Aggiorna la mappa: `graphify update .` (oppure `/graphify --update`) nella radice del progetto, così include la nuova trascrizione, la tesina, le dispense e le note della sessione.
2. Ricontrolla `.gitignore` (sezione 10), poi `git add -A`.
3. Controlla i file in stage sopra 50 MB:
   `git diff --cached --name-only -z | xargs -0 -r stat -c '%s %n' | awk '$1>50000000'`
   Se esce qualcosa: `git reset -- <file>`, aggiungilo a `.gitignore` e rifai il controllo. Il commit parte solo con output vuoto.
4. `git commit -m "<CORSO> - L<N> <titolo>: lezione cloud + mappa graphify"` → `git push`.
5. Verifica il push (`git status` pulito, ramo allineato con il remoto). Se fallisce (nessun remoto, credenziali, file troppo grandi), dillo a Sergio con l'errore esatto: «✅ Lezione pronta» parte solo dopo push riuscito o dopo aver segnalato il problema.
Se la cartella di lavoro non è una repository git: solo il punto 1, e dillo nel resoconto.

## 12. Chiusura lezione e pulizia della repository
Si attiva quando Sergio conferma che la lezione/tesina è completata e salvata (su D: e su Notion), oppure comunica la chiusura.
1. **Dati**: corso, numero e titolo della lezione, link della pagina Notion. Se manca il link Notion o la conferma che è su D:, chiedilo e non cancellare nulla.
2. **Registro**: se esiste `storico_pubblicazioni.md` (o un altro registro/indice leggero delle lezioni), aggiungi una riga `| AAAA-MM-GG | <CORSO> | L<N> <titolo> | <link Notion> |`. Le righe vecchie non si toccano mai. Non crearlo se non c'è.
3. **Pulizia**: elimina con `git rm -r` solo i file temporanei e di lavorazione di QUELLA lezione: `_lavoro_L<N>/` (trascrizione grezza, content.txt, audio.tsv, immagini, bozze) e i PDF provvisori di LibreOffice già sostituiti dai PDF Word. Restano intatti: la skill, gli script riutilizzabili, `.gitignore`, `storico_pubblicazioni.md` e gli altri registri/indici leggeri, `graphify-out/`, e la trascrizione `.md` e la tesina `.docx` della lezione (servono come modello per la lezione successiva, sezione 4).
   - Prima di cancellare, elenca a te stesso i percorsi: devono stare tutti dentro i file di lavoro di quella lezione. Se un file è condiviso con altre lezioni o non sei sicuro, NON cancellarlo e chiedi a Sergio.
   - Non toccare altre lezioni né i file su D:. Togli dal `DA_APPLICARE_SU_PC.md` la sezione della lezione se la lista è finita.
   - I file cancellati restano recuperabili dalla cronologia di git.
4. **Mappa e GitHub**: `graphify update .` (oppure `/graphify --update`), poi `git add -A` → controllo 50 MB della sezione 11 → `git commit -m "Archiviata e pulita lezione: <CORSO> L<N>"` → `git push`. Verifica il push; se fallisce, riporta l'errore esatto.
5. **Conferma a Sergio**: messaggio che inizia con «✅ Lezione archiviata», con corso, lezione, link Notion, numero di file eliminati dalla repository e conferma del push.

## 13. Sincronizzazione sul PC (fetch / pull e allineamento)
Si attiva all'avvio di ogni sessione sul PC (es. «PC acceso, applica plamemtes») e quando Sergio chiede di allineare o scaricare dal cloud. Si fa PRIMA della sezione 9.
**Comando rapido** (script della skill):
```powershell
powershell -ExecutionPolicy Bypass -File "<cartella skill>\scripts\allinea_pc.ps1" -Repo "<radice repo>"
```
- Fa `git fetch`, controlla le modifiche locali e fa `git pull --ff-only`. Esce con 0 = allineato, 2 = fermato per modifiche locali, 1 = errore.
- Modifiche locali in sospeso: FERMATI. Niente pull, niente stash, niente reset: mostra a Sergio l'elenco dei file e chiedi cosa fare. Storie divergenti: riporta l'errore. Mai `git reset --hard`, mai `git push --force`.
- Con `-SpostaSu "D:\BACCALAUREATO IN TEOLOGIA\<cartella>"` sposta su D: anche i file ignorati da git (audio, video, `output_video/`, `render_temp/`), mantenendo le sottocartelle. Non sovrascrive file già su D:, non tocca i file tracciati, rifiuta una destinazione dentro la repository. Usalo solo quando Sergio chiede di spostare o pulire i file di lavoro.
- Dopo l'allineamento si procede con `DA_APPLICARE_SU_PC.md` (sezione 7).
