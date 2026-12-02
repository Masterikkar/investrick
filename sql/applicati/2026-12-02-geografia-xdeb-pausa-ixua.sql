-- Applicato il 02/12/2026 via Supabase MCP.

-- Avvia il tracking dell'esposizione per Xtrackers MSCI World Minimum Volatility (XDEB)
insert into geografia_fonti (isin, emittente, parametro, attiva)
values ('IE00BL25JN58', 'xtrackers', null, true);

-- Mette in pausa il tracking dell'esposizione per iShares MSCI World ex-USA (IXUA).
-- I prezzi EODHD di IXUA restano attivi: la posizione nel PAC ETF è ancora aperta.
update geografia_fonti set attiva = false where isin = 'IE000R4ZNTN3';
