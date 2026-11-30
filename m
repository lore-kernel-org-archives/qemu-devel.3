Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD93A606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=fPPlhRZg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3Zi-0005Kj-8E; Mon, 30 Nov 2026 10:45:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xY3ZO-0005Dg-AK
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:45:34 -0500
Received: from quail.birch.relay.mailchannels.net ([23.83.209.151])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xY3ZL-0001op-Mr
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:45:33 -0500
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
 by relay.mailchannels.net (Postfix) with ESMTP id F2F1A464137;
 Mon, 30 Nov 2026 15:45:29 +0000 (UTC)
Received: from pdx1-sub0-mail-a206.dreamhost.com
 (100-96-7-119.trex-nlb.outbound.svc.cluster.local [100.96.7.119])
 (Authenticated sender: dreamhost)
 by relay.mailchannels.net (Postfix) with ESMTPA id A8C8B464368;
 Mon, 30 Nov 2026 15:45:25 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Sponge-Little: 0537e1603d2fdb02_1796053529904_178432965
X-MC-Loop-Signature: 1796053529904:2029217290
X-MC-Ingress-Time: 1796053529903
Received: from pdx1-sub0-mail-a206.dreamhost.com (pop.dreamhost.com
 [64.90.62.162]) (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
 by 100.96.7.119 (trex/8.0.2); Mon, 30 Nov 2026 15:45:29 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dave@stgolabs.net)
 by pdx1-sub0-mail-a206.dreamhost.com (Postfix) with ESMTPSA id 4jdSys0cMHzJw; 
 Mon, 30 Nov 2026 07:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
 s=dreamhost; t=1796053525;
 bh=p4gOl/aQxJxwS79JTCNWm+dr6oES/h/RXv0IiMdUFmE=;
 h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
 b=fPPlhRZgRhqOfszF6ix3ouWKqMQJI+anLeXMq7GL+9E0jXKv0+JwwXOOVg3sqHWvw
 Pe27E0546fn2AARfHWz/ZAV3yaiLTm9rCO7E/PjyiC3q7e7OzNjW4gFXLVe6+4ZcFv
 3rBszxke1GTHUaoeTpe1fT4qTdikqD6SccyikrkgmJPa7AYhUKA0Es3V9P3vM+GGDw
 QwSwjxPqV9hVyYyY53gNBM3tuzGJrB3OSla03rN5FdWY6jvMzhmKQ8RwF3qCJQqN55
 /DOxeT7P3of/qo27UrY0DhG0JTSs1PNOm6KRs/js7t026V7mnJaqeObE8trpF9V+yu
 zGtRQO3ZvZS5w==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev, anisa.su@samsung.com, qemu-devel@nongnu.org,
 linux-cxl@vger.kernel.org, dave@stgolabs.net
Subject: [PATCH 4/4] hw/cxl: Fix out of bounds read of the CEL in Get Log
Date: Mon, 30 Nov 2026 07:45:17 -0800
Message-Id: <20261130154517.3480390-5-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130154517.3480390-1-dave@stgolabs.net>
References: <20261130154517.3480390-1-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: softfail client-ip=23.83.209.151; envelope-from=dave@stgolabs.net;
 helo=quail.birch.relay.mailchannels.net
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_SOFTFAIL=0.665 autolearn=no autolearn_force=no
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

Get Log treats the Offset of a Command Effects Log request as a number
of entries, not of bytes: it is added to a pointer to the four byte
entries. It is then checked, as bytes, against the size of the whole
cel_log array, when the log is only as large as the entries built for
the CCI, which is what Get Supported Logs reports.

So a read at any Offset but zero returns the wrong data, one beyond the
log succeeds when the spec asks for Invalid Input, and the guest can
read up to four times the size of the array, most of it past its end.

Use the Offset in bytes, and check it against the size of the log.

Fixes: 056172691bbf ("hw/cxl/device: Add log commands (8.2.9.4) + CEL")
Fixes: a3de73c2a835 ("hw/cxl: Avoid accesses beyond the end of cel_log.")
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


