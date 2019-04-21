#!/bin/bash

echo "$(cat pre_ru.html)"

cat info.csv | while IFS=";" read filename engname engdesc rusname rusdesc
do
    echo "  <article class=\"col-6 col-12-xsmall work-item\">
                <a href=\"images/full/$filename\" class=\"image fit thumb\"><img src=\"images/thumbs/$filename\" alt=\"\" /></a>
                <h3>$rusname</h3>
                <p>$rusdesc</p>
            </article>"
done

echo "$(cat post_ru.html)"


