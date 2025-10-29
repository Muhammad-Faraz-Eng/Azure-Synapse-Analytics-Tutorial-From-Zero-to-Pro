--ROUND ROBIN TABLE--
CREATE TABLE roundtable
(
    id INT,
    name VARCHAR(4000),
    salary INT
)
WITH
(
    DISTRIBUTION = ROUND_ROBIN
)


INSERT INTO roundtable VALUES
(1,'Farhan',5000)

SELECT * FROM roundtable


--REPLICATED DISTRIBUTION--

CREATE SCHEMA gold;

CREATE TABLE gold.dim_table(
    dim_key_prod INT,
    prod_id INT,
    prod_name VARCHAR(4000)
)
WITH( 
    DISTRIBUTION = REPLICATE
)


--HASH DISTRIBUTION--

CREATE TABLE gold.facttable
(
    dim_key_prod INT,
    prod_name VARCHAR(4000),
    cost INT
)
WITH
(
    DISTRIBUTION = HASH(dim_key_prod)
)