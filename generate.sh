#!/bin/bash

echo "$(cat pre.html)"

cd images
mkdir thumbs
mogrify -format jpg -resize 50% -path thumbs './fulls/*.jpg'

cat ../info.csv | while IFS=";" read filename engname engdesc rusname rusdesc
do
    echo "  <article class=\"col-6 col-12-xsmall work-item\">
                <a href=\"images/fulls/$filename\" class=\"image fit thumb\"><img src=\"images/thumbs/$filename\" alt=\"\" /></a>
                <h3>$engname</h3>
                <p>$engdesc</p>

                <h3>$rusname</h3>
                <p>$rusdesc</p>
            </article>"
done

cd ..

echo "$(cat post.html)"


