
{% macro assign_grade(science, english, history, maths, social) %}
    {% set subjects = [science, english, history, maths, social] %}
    {% set total = 0 %}
    {% set pass = true %}

    {% for score in subjects %}
        {% set total = total + score %}
        {% if score < 35 %}
            {% set pass = false %}
        {% endif %}
    {% endfor %}

    {% set average = total / subjects | length %}

    {% set grade = (
        'A' if pass and average >= 75 else
        'B' if pass and average >= 60 else
        'C' if pass else
        'Fail'
    ) %}

    {{ return({
        'total_marks': total,
        'average': average,
        'grade': grade
    }) }}
{% endmacro %}
