Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F61606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=VAekb9zW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZDfb-0001aL-7L; Thu, 03 Dec 2026 15:44:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZDfK-0001XH-8n
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:44:30 -0500
Received: from puffin.cherry.relay.mailchannels.net ([23.83.223.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZDfH-0005nT-IG
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:44:29 -0500
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
 by relay.mailchannels.net (Postfix) with ESMTP id 4DF4A4E2190;
 Thu, 03 Dec 2026 20:44:26 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com
 (100-96-23-92.trex-nlb.outbound.svc.cluster.local [100.96.23.92])
 (Authenticated sender: dreamhost)
 by relay.mailchannels.net (Postfix) with ESMTPA id EEE5B4E3531;
 Thu, 03 Dec 2026 20:44:21 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Tank-Skirt: 20f5e61d7f0355c0_1796330666230_2315011028
X-MC-Loop-Signature: 1796330666230:3846566365
X-MC-Ingress-Time: 1796330666230
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162]) (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
 by 100.96.23.92 (trex/8.0.2); Thu, 03 Dec 2026 20:44:26 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dave@stgolabs.net)
 by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jgRSP2Bqzz12h; 
 Thu,  3 Dec 2026 12:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
 s=dreamhost; t=1796330661;
 bh=XqRmxR3lsHDgFuG7w+yf3Ll9hbLd0njGMZVDEW3SXF4=;
 h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
 b=VAekb9zWowF7GjTYb5YcmnZ7+yhpM6l0MTGuDrONXAscRkfBHuG5ahjZCl48jD7nA
 bcoP5XRZkdUJqLW05Ik3vwyV3bpKY2YNnX1rsFjL0xYc3y3aFcXrSvx/RIckAZwcXy
 Z5nzHd3DceNqjbOG1ESmEkB8IICdREH/tAjaaZiwQ79aWk5U/EhQB4JiWAJ4TlyXlu
 Lrv7lF7yDgqPdWd//mOrip/jL98TxhAb2gfAO+4vaw2R1tWMxpkiGp0n7aI2HMVL35
 SAmTcUfWn1Km7zSepBHAQFLfPiU86DTXfGG5yV6IzZt5STY4tcc0lEU0ynL8v5ou2Z
 dYGiqL9RLjTcA==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev, anisa.su@samsung.com, qemu-devel@nongnu.org,
 linux-cxl@vger.kernel.org, dave@stgolabs.net,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v2 4/4] hw/cxl: Fix out of bounds read of the CEL in Get Log
Date: Thu,  3 Dec 2026 12:44:11 -0800
Message-Id: <20261203204411.4126019-5-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261203204411.4126019-1-dave@stgolabs.net>
References: <20261203204411.4126019-1-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: softfail client-ip=23.83.223.216; envelope-from=dave@stgolabs.net;
 helo=puffin.cherry.relay.mailchannels.net
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_SOFTFAIL=0.665 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two issues in Get Log currently return the wrong entries and permit out
of bounds reads.

First, CXL r4.0 Section 8.2.10.5.2 requires returning Invalid Input "if
the Offset or Length fields attempt to access beyond the size of the
log as reported by Get Supported Logs". Currently, the check compares
offset + length against the whole cel_log array instead of the log
actually built for this CCI, which permits reads past the end of the
log.

Second, the log is copied incorrectly to the return payload. Offset is
a byte count, but gets added to cci->cel_log, a pointer to four byte
entries, without a cast to uint8_t *, resulting in the offset being
treated as a number of entries. This returns the wrong data for any
offset but zero, and the guest can read up to four times the size of
the cel_log array, most of it past its end.

Check the actual size of the log and calculate the offset in bytes.

Fixes: 056172691bbf ("hw/cxl/device: Add log commands (8.2.9.4) + CEL")
Fixes: a3de73c2a835 ("hw/cxl: Avoid accesses beyond the end of cel_log.")
Reviewed-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 hw/cxl/cxl-mailbox-utils.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index 5d225ff4dd28..f2dfdb9ca4eb 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1206,18 +1206,19 @@ static CXLRetCode cmd_logs_get_log(const struct cxl_cmd *cmd,
      *   fields attempt to access beyond the size of the log as reported by Get
      *   Supported Log.
      *
-     * Only valid for there to be one entry per opcode, but the length + offset
-     * may still be greater than that if the inputs are not valid and so access
-     * beyond the end of cci->cel_log.
+     * The log is as large as the entries built for this CCI, which is what
+     * Get Supported Logs reports, not the cel_log array that holds them.
      */
-    if ((uint64_t)get_log->offset + get_log->length >= sizeof(cci->cel_log)) {
+    if ((uint64_t)get_log->offset + get_log->length >
+        sizeof(cci->cel_log[0]) * cci->cel_size) {
         return CXL_MBOX_INVALID_INPUT;
     }
 
     /* Store off everything to local variables so we can wipe out the payload */
     *len_out = get_log->length;
 
-    memmove(payload_out, cci->cel_log + get_log->offset, get_log->length);
+    memmove(payload_out, (uint8_t *)cci->cel_log + get_log->offset,
+            get_log->length);
 
     return CXL_MBOX_SUCCESS;
 }
-- 
2.39.5


