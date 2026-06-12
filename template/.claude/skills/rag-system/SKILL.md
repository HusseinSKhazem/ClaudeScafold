---
name: rag-system
description: Build or modify RAG pipelines — ingestion, chunking, embedding, vector search (Qdrant/pgvector), retrieval, and answer synthesis. Use when the task involves document Q&A, semantic search, knowledge bases, or "chat with your data".
---
# RAG System Skill

## Decision tree (do this first)
1. < 50 docs, rarely change → consider NO vector DB: stuff into context or keyword search. RAG is not free.
2. Need filters per tenant/user → Qdrant with payload filters, or pgvector if already on Postgres and < ~1M vectors.
3. Hybrid (keyword + semantic) needed for names/IDs/codes → BM25 + vector with reciprocal rank fusion.

## Pipeline stages — implement in this order
1. **Ingestion**: one parser per source type; normalize to `{id, text, metadata{source, tenant_id, updated_at}}`.
2. **Chunking**: default 400-600 tokens, 10-15% overlap, split on structure (headings/paragraphs) before size. See `references/chunking.md` for per-content-type strategies.
3. **Embedding**: batch (≥64), cache by content hash — never re-embed unchanged chunks. Store model name + dims in metadata; migrations between models need a re-embed plan.
4. **Indexing**: upsert by deterministic chunk ID (`hash(source_id + chunk_index)`), so re-ingestion is idempotent.
5. **Retrieval**: top_k=8-12 → optional rerank → top 3-5 to the LLM. ALWAYS filter by tenant before search, not after.
6. **Synthesis**: pass chunks with source IDs; require citations in output; "I don't know" instruction when retrieval score < threshold.

## Non-negotiables
- Tenant isolation enforced at the query level (Qdrant payload filter / WHERE tenant_id).
- Eval set from day one: 15-20 question→expected-source pairs; run after every pipeline change. See `references/evaluation.md`.
- Log every retrieval: query, top scores, chunk IDs — you cannot debug RAG without this.

## References (load only when needed)
- `references/chunking.md` — strategies per content type (incl. code, tables, chat logs, RTL text)
- `references/evaluation.md` — minimal eval harness pattern
