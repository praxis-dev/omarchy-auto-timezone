# auto-timezone

Moves the system time zone when the machine moves. A user service watches
NetworkManager; after each new connection it asks `tzupdate` which zone the
network is in and, when that zone is new, sets it and refreshes the bar clock.

- A zone set by hand stays until the detected zone changes again.
- Nothing happens while a VPN connection is active.
- Needs `tzupdate`, and passwordless `sudo timedatectl set-timezone` (Omarchy
  ships that rule).

```bash
git clone https://github.com/praxis-dev/omarchy-auto-timezone
cd omarchy-auto-timezone
./install.sh            # install and start
./install.sh --remove   # stop and remove
auto-timezone           # check once, by hand
```

## License

MIT
