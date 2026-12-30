-- Histórico completo: ações com preço nos 1762 dias (2010 a 2016)

select "symbol",count("symbol") as contagem , min("date"),max("date") from prices group by symbol having count(*)= 1762 order by contagem desc;

-- Retorno: variação % do fechamento entre 04/01/2010 e 30/12/2016
select t1."close",t2."symbol",t2."close",t2."close" - t1."close" as diferença, (t2."close" - t1."close") / t1."close" * 100 as retorno from prices_split_adjusted as t1 join prices_split_adjusted as t2 on t1."symbol" = t2."symbol" where t1."date" like "2010-01-04%" and t2."date" like "2016-12-30%" order by retorno desc;

-- Risco: média diária de (máxima - mínima) / fechamento, em %
select "symbol",avg(("high" - "low") / "close" * 100 ) as  risco from prices_split_adjusted  GROUP BY "symbol"  having count(*) = 1762 order by risco desc;