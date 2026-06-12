# Chunking strategies by content type

| Content | Strategy | Size | Notes |
|---|---|---|---|
| Prose / docs | Recursive: heading → paragraph → sentence | 400-600 tok | Keep heading as prefix in chunk text |
| Code | Per function/class via AST or tree-sitter | whole unit | Include imports summary in metadata |
| Tables / CSV | Row-group with header repeated | 20-50 rows | Or serialize row→sentence for small tables |
| Chat / WhatsApp logs | Conversation-turn windows | 6-10 turns | Overlap 2 turns; metadata: participants, date |
| PDF forms / gov docs | Section-per-chunk by detected headings | section | OCR confidence in metadata; flag low-conf chunks |
| Non-Latin / RTL (Arabic, Hebrew, CJK) | Same as prose; apply language-specific normalization BEFORE embedding (e.g. diacritics stripping, character-form unification) | 400-600 tok | Use a multilingual embedding model; explicitly test text extraction quality from PDFs |

## Overlap rule
Overlap exists to avoid cutting answers in half. If chunks split on real structure (headings), reduce overlap to ~5%. Pure size-based splitting needs 15%.

## Metadata minimum
`{source_id, chunk_index, tenant_id, title, updated_at, lang}` — anything you'll ever filter or display.
