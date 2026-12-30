select max("date") as maior_date, min("date") as menor_date from prices;

select max("Period Ending") as maior_ano, min("Period Ending") as menor_ano from fundamentals;

select max("For Year") as maior_ano, min("For Year") as menor_ano from fundamentals where "For Year" <> '';
