
{% snapshot students_snapshot %}
{{
    config(
        target_schema='DBT_PRACTICE_DATA',
        unique_key='id',
        strategy='timestamp',
        updated_at='ETL_UPDATED_AT',  
        invalidate_hard_deletes=True
    )
}}

select
    ID, NAME, SECTION, EMAIL, CONTACT_NO, SCIENCE, ENGLISH, HISTORY, MATHS, SOCIAL,etl_updated_at
from {{ ref('students_details') }}

{% endsnapshot %}
