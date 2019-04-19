#!/bin/bash

prefix=""

echo "$(cat pre.html)"
cd images
mkdir thumbs
mogrify -format jpg -thumbnail 400 -path thumbs '*.jpg'

for filename in *.jpg; do
    echo "
<div class='col-md-4 galleryitem mb-4'>
    <a href=\"${prefix}images/${filename}\">
        <div class='card'>
            <div style='background-image:url(\"${prefix}images/thumbs/${filename}\")' class='card-img-top'></div>
        </div>
    </a>
</div>"
done

cd ..

echo "$(cat post.html)"
