#!/bin/bash

echo "$(cat pre.html)"

#echo "Current Directory:"
#pwd

#cd images
#mkdir thumbs
#echo "Current Directory:"
#pwd
#mogrify  -format jpg -path thumbs -thumbnail 300x300 *.jpg
#mogrify '.images/full/*.jpg' -format jpg -resize 50% -path '.images/thumbs' 

#echo "Current Directory:"
#pwd

cat ../info.csv | while IFS=";" read filename engname engdesc rusname rusdesc
do
    echo "  <article class=\"col-6 col-12-xsmall work-item\">
                <a href=\"images/full/$filename\" class=\"image fit thumb\"><img src=\"images/thumbs/$filename\" alt=\"\" /></a>
                <h3>$engname</h3>
                <p>$engdesc</p>
            </article>"
done

cd ..

echo "$(cat post.html)"


