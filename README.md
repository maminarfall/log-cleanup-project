# Automated Linux Log Cleanup

Automates cleanup of `/var/log` on RHEL and Ubuntu servers so disks never fill up.

## Project layout

```
terraform/          # Step 1: builds 2 EC2 servers (Ubuntu + RHEL)
scripts/            # Step 2: log_cleanup.sh
systemd/            # Step 3: nightly 2 AM timer
Jenkinsfile         # Step 4: lint -> test -> deploy
monitoring/         # Step 5: disk usage alert (Python)
tests/              # fake logs for dry-run testing
```

## Your checklist

- [ ] Step 1: Fill in `terraform/` and run `terraform apply`
- [ ] Step 2: Finish the TODOs in `scripts/log_cleanup.sh`
- [ ] Step 3: Install the systemd timer on both servers
- [ ] Step 4: Finish the `Jenkinsfile` and get a green build
- [ ] Step 5: Finish `monitoring/disk_alert.py`
- [ ] Step 6: Work on `feature/log-cleanup`, then open a PR into `main`

## How to run the script

```bash
sudo ./scripts/log_cleanup.sh --dry-run   # show what would happen
sudo ./scripts/log_cleanup.sh             # do it for real
```

## Test locally

```bash
./tests/make_fake_logs.sh /tmp/fake-logs
LOG_DIRS=/tmp/fake-logs ./scripts/log_cleanup.sh --dry-run
```

## Done when

- Disk usage drops after the script runs (save before/after screenshots)
- The Jenkins pipeline is green
- Running the script twice in a row is safe
