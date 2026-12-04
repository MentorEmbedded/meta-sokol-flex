# ---------------------------------------------------------------------------------------------------------------------
# SPDX-License-Identifier: MIT
# ---------------------------------------------------------------------------------------------------------------------

FILESEXTRAPATHS:prepend := "${THISDIR}/babeltrace2:"

# Backport of an upstream fix for a 2.1.x regression: babeltrace2 aborts with
# the library precondition
# `pre:message-packet-beginning-create-with-default-clock-snapshot:without-default-clock-snapshot`
# when reading a CTF 1.8 trace (e.g. produced by barectf) whose event header
# has a clock-mapped timestamp but whose packet context has no
# timestamp_begin/timestamp_end fields.
# Drop once babeltrace2 is upgraded to a release containing upstream commit
# 502ef2f722a27617df4b22746fdf65b06c06cbe8.
SRC_URI += "file://0001-item-seq-iter-fix-_mBeginDefClkVal-to-be-set-only-in.patch"
