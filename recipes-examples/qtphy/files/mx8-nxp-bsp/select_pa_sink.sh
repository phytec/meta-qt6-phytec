#!/bin/sh

echo "Selecting appropriate pulseaudio device"

if [ "$(pactl list short sinks | wc -l)" = "2" ]; then
	echo "2 sinks found, selecting..."
else
	echo "Only one sink found...skipping..."
	exit 0
fi

status="$(cat /sys/class/drm/card*HDMI*/status)"
if [ $? -ne 0 ]; then
	echo "Unknown HDMI status...skipping"
	exit 0
fi

if [ "$status" = "disconnected" ]; then
	SINK_DEV=peb-av-10
else
	SINK_DEV=hdmi
fi

sink="$(pactl list short sinks | grep $SINK_DEV | sed -n 's/.*\(alsa_output[^/\t]*\).*/\1/p')"
echo "Selected: $sink"
pactl set-default-sink $sink
