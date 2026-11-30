Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785B7606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=C9wWfePr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3ZP-0005Da-0Q; Mon, 30 Nov 2026 10:45:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xY3ZL-00059q-S8
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:45:32 -0500
Received: from cockroach.ash.relay.mailchannels.net ([23.83.222.37])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xY3ZI-0001Nl-J2
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:45:31 -0500
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
 by relay.mailchannels.net (Postfix) with ESMTP id 610E17A2BE9;
 Mon, 30 Nov 2026 15:45:24 +0000 (UTC)
Received: from pdx1-sub0-mail-a206.dreamhost.com
 (100-96-4-166.trex-nlb.outbound.svc.cluster.local [100.96.4.166])
 (Authenticated sender: dreamhost)
 by relay.mailchannels.net (Postfix) with ESMTPA id 341B17A27D9;
 Mon, 30 Nov 2026 15:45:24 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Abortive-Chief: 4d1aa1c21141aac2_1796053524307_1446754332
X-MC-Loop-Signature: 1796053524307:2763144853
X-MC-Ingress-Time: 1796053524307
Received: from pdx1-sub0-mail-a206.dreamhost.com (pop.dreamhost.com
 [64.90.62.162]) (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
 by 100.96.4.166 (trex/8.0.2); Mon, 30 Nov 2026 15:45:24 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dave@stgolabs.net)
 by pdx1-sub0-mail-a206.dreamhost.com (Postfix) with ESMTPSA id 4jdSyq4wqfz2H; 
 Mon, 30 Nov 2026 07:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
 s=dreamhost; t=1796053524;
 bh=8WHW+cX8ti9aS5JtMmGhjCYylvPKlQMi/GUXT7Qregk=;
 h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
 b=C9wWfePrFXWNhOQi01QehFgvM50avrsE5ONLPOAl2ENdQio7UV2wkfd240gM3oAzc
 nZ9mY/nVum4ze2wi9vZkWTtrqmo8vQpyprDzvfvNwFWbLEJYqDSlN1VEtYqBQkIqhw
 y2ge/wLRrTQpW5L18rk6+1Jn6oChc+GJz12y/H+tM9h4YOEKaTQO157r1faUnFpz2R
 SDfFDh2lhyVeeZ/wB3u79sxw95n9aD4F64+jjHX8FRnyhCf3B+KJL5WgC97iTIL6HH
 J1fMtIcJro+7YRtdp9eQYyMz48S5wxGuXrurupDi3uvAaJXT/kAlOCJ4MU7ASsuvKM
 wuBdn942s9G4A==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev, anisa.su@samsung.com, qemu-devel@nongnu.org,
 linux-cxl@vger.kernel.org, dave@stgolabs.net
Subject: [PATCH 2/4] hw/cxl: Fix CEL command effect bit positions
Date: Mon, 30 Nov 2026 07:45:15 -0800
Message-Id: <20261130154517.3480390-3-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130154517.3480390-1-dave@stgolabs.net>
References: <20261130154517.3480390-1-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: softfail client-ip=23.83.222.37; envelope-from=dave@stgolabs.net;
 helo=cockroach.ash.relay.mailchannels.net
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

The command effects from bit 7 onwards are off by one, and one of them
is there twice. Per CXL r4.0 Table 8-254 (CEL Entry Structure), bit 7
is Secondary Mailbox Supported, bit 8 Request Abort Background
Operation Supported, bit 9 CEL[11:10] Valid, and bits 10 and 11 the
configuration changes after a Conventional and after a CXL Reset.

As a result every abortable background command advertised Secondary
Mailbox Supported instead, so software could not find out that Request
Abort Background Operation applies to it, and the FM DCD commands set
the reserved bit 12.

Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 include/hw/cxl/cxl_mailbox.h | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/include/hw/cxl/cxl_mailbox.h b/include/hw/cxl/cxl_mailbox.h
index a05d7cb5b7d1..752758219792 100644
--- a/include/hw/cxl/cxl_mailbox.h
+++ b/include/hw/cxl/cxl_mailbox.h
@@ -15,11 +15,10 @@
 #define CXL_MBOX_IMMEDIATE_LOG_CHANGE (1 << 4)
 #define CXL_MBOX_SECURITY_STATE_CHANGE (1 << 5)
 #define CXL_MBOX_BACKGROUND_OPERATION (1 << 6)
-#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 7)
-#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 8)
-#define CXL_MBOX_REQUEST_ABORT_BACKGROUND_OP_SUPPORTED (1 << 9)
-#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 10)
-#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 11)
-#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 12)
+#define CXL_MBOX_SECONDARY_MBOX_SUPPORTED (1 << 7)
+#define CXL_MBOX_BACKGROUND_OPERATION_ABORT (1 << 8)
+#define CXL_MBOX_CEL_10_TO_11_VALID (1 << 9)
+#define CXL_MBOX_CONFIG_CHANGE_CONV_RESET (1 << 10)
+#define CXL_MBOX_CONFIG_CHANGE_CXL_RESET (1 << 11)
 
 #endif
-- 
2.39.5


