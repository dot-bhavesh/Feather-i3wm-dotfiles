#!/usr/bin/env python3
import subprocess
import json
import os

# Function to read colors dynamically from Polybar's active colors.ini
def load_colors():
    colors = {
        "PINK": "%{F#b4befe}",  # Fallback
        "DIM": "%{F#565869}"    # Fallback
    }
    config_path = os.path.expanduser("~/.config/i3/polybar/colors.ini")
    try:
        with open(config_path, "r") as f:
            for line in f:
                if "accent-pink" in line:
                    hex_code = line.split("=")[1].strip()
                    colors["PINK"] = f"%{{F{hex_code}}}"
                elif "fg-dim" in line:
                    hex_code = line.split("=")[1].strip()
                    colors["DIM"] = f"%{{F{hex_code}}}"
    except Exception:
        pass
    return colors["PINK"], colors["DIM"]

PINK, DIM = load_colors()
RESET = "%{F-}"
OFFSET = "%{O8px}"
FILLED = "%{T8}\ue0b6%{O-1px}\u2588%{O-1px}\u2588%{O-1px}\u2588%{O-1px}\ue0b4%{T-}"
EMPTY = ""
NO_WINDOW = ""

def get_workspace_states():
    """Returns a tuple of (active_workspace_num, set_of_occupied_workspace_nums)"""
    try:
        output = subprocess.check_output(['i3-msg', '-t', 'get_workspaces']).decode('utf-8')
        workspaces = json.loads(output)
        
        active = 1
        occupied = set()
        
        for ws in workspaces:
            occupied.add(ws['num'])
            if ws['focused']:
                active = ws['num']
                
        return active, occupied
    except Exception:
        return 1, {1}

def print_bar():
    active, occupied = get_workspace_states()
    bar_output = []

    # Build the 4-dot layout
    for i in range(1, 5):
        if i == active:
            icon = f"{PINK}{FILLED}{RESET}"
        elif i in occupied:
            icon = f"{DIM}{EMPTY}{RESET}"
        else:
            icon = f"{DIM}{NO_WINDOW}{RESET}"

        segment = f"%{{A1:i3-msg workspace {i}:}}{icon}%{{A}}"
        bar_output.append(segment)

    print(OFFSET.join(bar_output), flush=True)

# 1. Print initial state
print_bar()

# 2. Listen for i3 events continuously
proc = subprocess.Popen(['i3-msg', '-t', 'subscribe', '-m', '["workspace"]'], stdout=subprocess.PIPE)
while True:
    line = proc.stdout.readline()
    if not line:
        break
    print_bar()
