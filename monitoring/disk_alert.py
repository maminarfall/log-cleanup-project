#!/usr/bin/env python3
"""Checks disk usage and alerts if it goes over a threshold.

Usage: python3 disk_alert.py --path / --threshold 80
"""
import argparse
import shutil
import sys


def get_usage_percent(path: str) -> float:
    # TODO: use shutil.disk_usage(path) and return used / total * 100
    raise NotImplementedError


def send_alert(message: str) -> None:
    # TODO: start by printing. Later, send to Slack (webhook) or AWS SNS.
    print(f"ALERT: {message}")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--path", default="/")
    parser.add_argument("--threshold", type=float, default=80.0)
    args = parser.parse_args()

    usage = get_usage_percent(args.path)
    print(f"Disk usage on {args.path}: {usage:.1f}%")

    # TODO: if usage > threshold, call send_alert and return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())

# BONUS: expose usage as a Prometheus metric (prometheus_client.Gauge)
# or just use node_exporter and build a Grafana panel on:
#   100 - (node_filesystem_avail_bytes / node_filesystem_size_bytes * 100)
