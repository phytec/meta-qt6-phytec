ffmpeg -i input.mp4 -c:v libvpx-vp9 -filter:v scale=-1:720 -b:v 1M -to 00:00:30 output.webm
