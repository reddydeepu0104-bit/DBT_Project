SELECT ID, NAME, SECTION, EMAIL, CONTACT_NO,
REGEXP_SUBSTR(EMAIL,'@.*') AS DOMAIN,
REGEXP_REPLACE(EMAIL,'.+\@','******@') AS Masked_email
FROM {{ ref('students_details') }}
WHERE EMAIL IS NOT NULL




