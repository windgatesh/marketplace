# Docker Status

Shows in the status bar how many containers run on the server you are in, and updates it every 15 seconds.

## List them

Right click in the terminal and choose **List containers**. It types `docker ps` in that terminal and runs it.

## What it needs

- An SSH session. Local terminals aren't counted.
- A user who can run `docker` without `sudo`.

If `docker ps` fails on a server, the plugin stops asking there until you open it in a new tab.

## What it runs

- `docker ps -q`, in the background, to count.
- `docker ps`, in your terminal, only when you ask for the list.
