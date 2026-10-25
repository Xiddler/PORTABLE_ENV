# FRONTMATTER

URLs
https://www.w3reference.com/blog/command-line-basics-resizing-images-with-imagemagick/#basic-resizing-commands

# IMAGEMAGICK VERBS

imagemagick /usr/bin/animate					:: 
imagemagick /usr/bin/compare				    :: 
imagemagick /usr/bin/composite				    :: 
imagemagick /usr/bin/conjure					:: 
imagemagick /usr/bin/convert					:: convert  between image formats incl. resize an image, blur, crop, despeckle, dither, draw on....
imagemagick /usr/bin/display					:: show an image using the default terminal image viewer (eg feh)
imagemagick /usr/bin/identify					:: 
imagemagick /usr/bin/import					    :: 
imagemagick /usr/bin/magick                     :: 
imagemagick /usr/bin/mogrify					:: batch resize, manipulate or change formats of a whole directory full of images; 
imagemagick /usr/bin/montage     				:: 
imagemagick /usr/bin/stream					    :: 



# SAMPLE COMMAND USING IMAGEMAGICK/CONVERT

For each file | find the colors | pick only the most frequent one that is not white or black | move the file into a folder with the color name

ls | xargs -I{} sh -c "convert {} -colorspace RGB -format %c histogram:info:- | grep -v FFFFFF | grep -v 000000 | sort -n | tail -1 | grep -Eo '#[^ ]*' |
sed 's/#//' | xargs -III mv {} II"

EXPLANATION

ls: list the file names
xargs -I{} sh -c: on each line, run the script (sh -c is a useful way to run multiple commands without creating a script file)
convert: get the colors
{}: replace {} with the contents of the line
grep -v FFFFFF | grep -v 000000: -v is for inverse, exclude lines with these patterns (we don’t want any white or black colors)
sort -n: sort numerically
tail -n 1: take only the last line (the most frequently seen color)
grep -Eo '#[^ ]*' | sed 's/#//': find only the color value without #
xargs -III mv {} II: run mv (move) command, notice -III instead of -I{} , {}is already taken, so we use another placeholder instead.

# ROTATE AN IMAGE BY 90 DEG
-> % convert -rotate 90  girl.jpg  newgirl.jpg

# CROP THE IMAGE TO TARGET SIZE 240×160 WITH CROP STARTING POINT AT X=100,Y=50
->% convert -crop 240x160+100+50 convert-crop-img1.jpg convert-crop-img2.jpg


# MAKEFILE CONTENTS TO CONVERT A .JPG FILE TO .PNG USING CONVERT 

.SUFFIXES: .jpg .png

.jpg.png:
    @echo converting $< to $@
    convert $< $@

 then
-> % make file.png 

# MAKEFILE CONTENTS TO CONVERT A NUMBER OF .JPG FILES TO .PNG FILES USING CONVERT 

JPEG=$(wildcard *.jpg *.jpeg) 
JPG=$(JPEG:.jpeg=.jpg) 
PNG=$(JPG:.jpg=.png) 
.SUFFIXES: .jpg .jpeg .png

convert: $(PNG)

.jpeg.png .jpg.png: 
	@echo converting $< to $@ using ImageMagick… 
	@convert $< $@ 
	@echo conversion to $@ successful! 

 then
-> %  make convert
 (Tested? yes, and it worked )


# REDUCE SIZE OF IMAGE

keep height and adjust the width to 600
-%> magick input.jpg -resize x600 output.jpg

-%> magick input.jpg -resize 50% output.jpg

## FORCE EXACT DIMENSIONS

-%> magick input.jpg -resize 800x600! output.jpg
