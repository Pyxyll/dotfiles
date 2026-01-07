#!/bin/bash
# Fade out and exit Hyprland

# Gradually reduce brightness/opacity effect using hyprctl
hyprctl keyword decoration:dim_strength 1.0
sleep 0.1
hyprctl keyword animation "fadeOut, 1, 3, default"
hyprctl dispatch exit
