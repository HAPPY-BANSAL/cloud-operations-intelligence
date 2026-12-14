"""Identify idle Azure resources (unattached disks and unassociated Public IPs) via Azure CLI."""

import json
import subprocess
import sys


def run_az_json(args: list[str]) -> list[dict]:
    """Execute an Azure CLI query and return parsed JSON."""
    result = subprocess.run(
        ["az", *args, "-o", "json"],
        capture_output=True,
        text=True,
        check=False,
    )
    if result.returncode != 0:
        print(f"Azure CLI error: {result.stderr.strip()}", file=sys.stderr)
        sys.exit(result.returncode)
    return json.loads(result.stdout or "[]")


def main() -> None:
    """Print FinOps report for orphaned disks and unassociated public IPs."""
    disks = run_az_json(["disk", "list"])
    unattached_disks = [d for d in disks if d.get("diskState") == "Unattached"]

    pips = run_az_json(["network", "public-ip", "list"])
    orphan_pips = [p for p in pips if not p.get("ipConfiguration")]

    report = {
        "unattached_disks_count": len(unattached_disks),
        "unattached_disks": [
            {"name": d["name"], "rg": d["resourceGroup"], "size_gb": d.get("diskSizeGb")}
            for d in unattached_disks
        ],
        "unassociated_public_ips_count": len(orphan_pips),
        "unassociated_public_ips": [
            {"name": p["name"], "rg": p["resourceGroup"], "sku": p.get("sku", {}).get("name")}
            for p in orphan_pips
        ],
    }
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
