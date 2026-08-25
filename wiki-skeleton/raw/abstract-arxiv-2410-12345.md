<!-- SYNTHETIC. This is not arXiv:2410.12345 and it is not any real paper. The filename
     is the book's placeholder, kept so the chapter 3 prompt runs unchanged. The finding
     below is invented, and it is invented to be benchmark-specific on purpose: chapter 5
     opens on a wiki entry that promoted a benchmark result to a universal, and you can
     reproduce that drift against this file. Swap in a real abstract when you have one. -->

# Overlap-aware chunking for retrieval over long technical documents

**Preprint. Synthetic; no real identifier. Six authors, one lab.**

## Abstract

Retrieval-augmented systems over long technical documents commonly split source text
into fixed-size chunks with no overlap between adjacent chunks. We show that this
default loses facts that straddle a chunk boundary, and that the loss is
disproportionately concentrated in exactly the sentences that carry a named entity and
a value together.

We evaluate four chunking configurations over a benchmark of 1,200 question-answer
pairs drawn from internal engineering documentation at a single organization. Chunk
size is held at 1,000 tokens throughout; overlap varies from 0 to 30 percent.

On this benchmark, 20 percent overlap reduced retrieval noise by approximately 30
percent relative to the zero-overlap baseline, measured as the share of retrieved
chunks a human judge marked irrelevant to the question. Gains flatten above 20 percent
and the token cost of the index grows linearly, so we do not recommend going higher on
this corpus.

We also find that retrieval depth interacts with overlap: at k=10 with zero overlap,
precision collapses, and most of the benefit attributed to larger k in prior work
disappears once overlap is introduced at k=3 to k=5.

We do not claim these numbers transfer. The benchmark is one organization's
documentation in one domain, the judges were three of the authors, and prose-heavy
corpora behaved differently from the dense technical material that makes up most of
this set.

## Limitations

Single-corpus evaluation. No multilingual sources. Human relevance judgments were not
blinded. The 30 percent figure is a benchmark result and not a general property of
overlapping chunks.

## Keywords

retrieval, chunking, overlap, long documents, evaluation
