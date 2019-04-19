#!/bin/bash

echo "$(cat pre.html)"

cd images/thumbs

for filename in *.jpg; do
    echo "  <article class=\"col-6 col-12-xsmall work-item\">
                <a href=\"images/fulls/${filename}\" class=\"image fit thumb\"><img src=\"images/thumbs/${filename}\" alt=\"\" /></a>
                <h3>Magna sed consequat tempus</h3>
                <p>Lorem ipsum dolor sit amet nisl sed nullam feugiat.</p>
            </article>"
done

cd ../..

echo "$(cat post.html)"
