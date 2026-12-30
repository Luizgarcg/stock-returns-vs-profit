select t1."close", t2."symbol", t2."close", t2."close" - t1."close" as diferença, (t2."close" - t1."close") / t1."close" * 100 as retorno, t3."GICS Sector"
from prices_split_adjusted as t1
join prices_split_adjusted as t2 on t1."symbol" = t2."symbol"
join securities  as t3 on t2."symbol" = t3."Ticker symbol"
where t1."date" like '2010-01-04%' and t2."date" like '2016-12-30%'
order by retorno desc

 --Retorno médio por setor (2010 a 2016): saude?

select count(*), t3."GICS Sector" as setor,avg((t2."close" - t1."close") / t1."close" * 100) as retorno_medio
from prices_split_adjusted as t1
join prices_split_adjusted as t2 on t1."symbol" = t2."symbol"
join securities  as t3 on t2."symbol" = t3."Ticker symbol"
where t1."date" like '2010-01-04%' and t2."date" like '2016-12-30%'
group by setor order by retorno_medio desc;


select count(*),cast("Period Ending" as INT)as ano from fundamentals group by ano

select "Ticker Symbol", "Net Income" from fundamentals where cast("Period Ending" as INT) = 2013;
select "Ticker Symbol", "Net Income" from fundamentals where cast("Period Ending" as INT) = 2015;

--Variação do lucro 2013 a 2015 (só quem teve lucro em 2013) 
select t1."Ticker Symbol", t1."Net Income" as lucro_2013, t2."Net Income" as lucro_2015,(t2."Net Income" - t1."Net Income") as diferença, (t2."Net Income" - t1."Net Income") / t1."Net Income" * 100 as variacao, t3."GICS Sector" as setor
from fundamentals as t1 join fundamentals as t2 on t1."Ticker Symbol" = t2."Ticker Symbol"  join securities as t3 on  t1."Ticker Symbol" = t3."Ticker Symbol" where  cast(t1."Period Ending" as INT) = 2013 and  cast(t2."Period Ending" as INT) = 2015 and cast(t1."Net Income" as int) > 0;



select count(*), t3."GICS Sector" as setor,avg((t2."close" - t1."close") / t1."close" * 100) as retorno_medio
from prices_split_adjusted as t1
join prices_split_adjusted as t2 on t1."symbol" = t2."symbol"
join securities  as t3 on t2."symbol" = t3."Ticker symbol"
where t1."date" like '2013-01-02%' and t2."date" like '2015-12-31%'
group by setor order by retorno_medio desc;


select  count(*),avg((t2."Net Income" - t1."Net Income") / t1."Net Income" * 100) as lucro_medio, t3."GICS Sector" as setor
from fundamentals as t1 join fundamentals as t2 on t1."Ticker Symbol" = t2."Ticker Symbol"  join securities as t3 on  t1."Ticker Symbol" = t3."Ticker Symbol" where  cast(t1."Period Ending" as INT) = 2013 and  cast(t2."Period Ending" as INT) = 2015 and cast(t1."Net Income" as int) > 0 group by setor order by lucro_medio desc;


