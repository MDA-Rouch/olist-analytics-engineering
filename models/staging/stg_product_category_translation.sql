select
    product_category_name,

    replace(
        product_category_name_english,
        '_',
        ' '
    ) as product_category_name_english

from {{ source('raw', 'product_category_name_translation') }}