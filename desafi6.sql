select count(*) from prices where cast("open" as real) <= 0;

select count(*) from prices where cast("close" as real) < cast("low" as real) or cast("close" as real) > cast("high" as real);

select count(*) from prices where cast("low" as real) > cast("high" as real);

select count(*) from prices where cast("high" as real) <= 0;
