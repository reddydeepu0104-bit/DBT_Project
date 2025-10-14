
{% macro subject_pass_fail(subject_scores) %}
    {% set results = {} %}

    {% for subject, score in subject_scores.items() %}
        {% do results.update({ subject ~ '_status': 'Pass' if score >= 35 else 'Fail' }) %}
    {% endfor %}

    {{ return(results) }}
{% endmacro %}
