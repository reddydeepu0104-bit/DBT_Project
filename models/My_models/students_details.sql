{{
    config(
        materialized='incremental',
        unique_key='id'
    )
}}

Select 
*
 from 
{{ source('students_source', 'Students') }}
{% if is_incremental() %}
    -- this filter will only be applied on an incremental run
    where ETL_UPDATED_AT > (select max(ETL_UPDATED_AT) from {{ this }})
   {% endif %}
