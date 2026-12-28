#!/bin/bash
# =============================================================================
# Wayne Lock installation script
# Command-line productivity blocker for Linux
#
# This script builds and installs Wayne Lock.
# Run it as root or through sudo.
# =============================================================================

set -euo pipefail

# Check for root privileges.
# Wayne Lock needs these privileges to
#   - copy the executable to /usr/local/bin
#   - install the systemd service
#   - create the database directory
if [ "$(id -u)" -ne 0 ]; then
    echo "Error: run this script as root."
    echo "Usage: sudo ./install.sh"
    exit 1
fi

# Change to the project directory
# so make can find the Makefile.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Build the binary.
echo "==> Step 1/2: Building Wayne Lock..."
make build

# Install the executable and service and configure systemd.
echo "==> Step 2/2: Installing Wayne Lock..."
make install

# Show usage instructions after successful installation.
echo ""
echo "============================================="
echo "  Wayne Lock installed successfully!"
echo "============================================="
echo ""
echo "Useful commands:"
echo "  wayne-lock block create <block>                  - Create a block"
echo "  wayne-lock block add-site <block> <domain>...    - Add sites to a block"
echo "  wayne-lock block remove-site <block> <domain>... - Remove sites from a block"
echo "  wayne-lock start <block>                         - Activate a block"
echo "  wayne-lock stop <block>                          - Deactivate an unlocked block"
echo "  wayne-lock status                                - Show block status"
echo ""
echo "Service management:"
echo "  systemctl status wayne-lock   - Check service status"
echo "  systemctl restart wayne-lock  - Restart the service"
echo "  journalctl -u wayne-lock -f   - Follow the service logs"
echo ""
