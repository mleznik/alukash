#!/bin/bash

echo "$(cat pre.html)"

cd images/thumbs


cat ../../info.csv | while IFS=";" read filename engname engdesc rusname rusdesc
do
    echo "  <article class=\"col-6 col-12-xsmall work-item\">
                <a href=\"images/fulls/$filename\" class=\"image fit thumb\"><img src=\"images/thumbs/$filename\" alt=\"\" /></a>
                <h3>$engname - $rusname</h3>
                <p>$engdesc $rusdesc</p>
            </article>"
done

cd ../..

echo "$(cat post.html)"


