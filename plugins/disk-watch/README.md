# Disk Watch

Checks the disks of each SSH server when you connect, and warns you if one is **90% full or more**.

The warning says which disk it is and how full, like `/var at 94%`. If everything is fine, it says nothing.

## Check when you want

Right click in the terminal and choose **Check this server's disks**. This one also answers when every disk is fine.

## What it runs

Only `df`, which reads the space and changes nothing. Temporary disks are left out where `df` can do it.

It works on servers with `df -P`, which is nearly every Linux, macOS and BSD.
