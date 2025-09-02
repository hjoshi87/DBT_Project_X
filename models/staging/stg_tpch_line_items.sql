select
    concat(l_orderkey::string, '_', l_linenumber::string) as order_item_key,
    l_orderkey as order_key,
    l_partkey as part_key,
    l_linenumber as line_number,
    l_quantity as quantity,
    l_extendedprice as extended_price,
    l_discount as dicount_percentage,
    l_tax as tax_rate
from
    {{ source('tpch', 'lineitem') }}