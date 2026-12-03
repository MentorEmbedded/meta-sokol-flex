# ---------------------------------------------------------------------------------------------------------------------
# SPDX-License-Identifier: MIT
# ---------------------------------------------------------------------------------------------------------------------

# Flex OS Flex does not support systemtap. Systemtap brings boost which takes lots of resources. So we do not need it.
SYSTEMTAP:innexis-linux = ""

# Add perfetto to tools-profile for tracing
RDEPENDS:${PN}:append:innexis-linux = " perfetto libperfetto"

# Replace babeltrace2 with babeltrace (1.x), brought in meta-flex-distro from
# oe-core scarthgap
BABELTRACE2:innexis-linux = ""
RDEPENDS:${PN}:append:innexis-linux = " babeltrace"
