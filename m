Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8910606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=D/4qk8H4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZDfP-0001ZL-Aa; Thu, 03 Dec 2026 15:44:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZDfI-0001WX-S9
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:44:30 -0500
Received: from cyan.elm.relay.mailchannels.net ([23.83.212.47])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZDfG-0005nF-Ob
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:44:28 -0500
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
 by relay.mailchannels.net (Postfix) with ESMTP id EAA99462195;
 Thu, 03 Dec 2026 20:44:24 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com
 (100-96-6-118.trex-nlb.outbound.svc.cluster.local [100.96.6.118])
 (Authenticated sender: dreamhost)
 by relay.mailchannels.net (Postfix) with ESMTPA id A5D7F460614;
 Thu, 03 Dec 2026 20:44:20 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Belong-Suffer: 0f26ed1638d42f9c_1796330664875_3653621483
X-MC-Loop-Signature: 1796330664875:3386729635
X-MC-Ingress-Time: 1796330664874
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162]) (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
 by 100.96.6.118 (trex/8.0.2); Thu, 03 Dec 2026 20:44:24 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dave@stgolabs.net)
 by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jgRSN0Drbz12b; 
 Thu,  3 Dec 2026 12:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
 s=dreamhost; t=1796330660;
 bh=NQmQQze6rttxzsGNpWC8I5ddgB6YS3tIJpIzYucVYFY=;
 h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
 b=D/4qk8H4xVNKzqS6/K9PZultNrriSHG+Kty10EclpPThG6y7EU2YehE8PlpDRYzsM
 Epf1LSta3hCNXdgFfQwPkAAloS38ubM9aQ4veGKO+zxGwmZ5TWpe/zal/5nVKfwLmJ
 eGw16P2U2E82I2Pfiyju3zFiG2Mkgj/5BmNh3/SpigjYmMc+TUh+eI1PcdUxE6H+iZ
 MkX+niGUhQNrGJJW+dHNZ2RUDgFfUgPSTu5xsH09MVZCuOeHTVrSyRUUA52q4yoXda
 sMnVj2GVV1Lqi7WEklk09ZwQsgAsjUZVby+XWQ0JfaH0dcE+UZTmcWfTK6N0GN7/gU
 cCFlcz/b0G9lg==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev, anisa.su@samsung.com, qemu-devel@nongnu.org,
 linux-cxl@vger.kernel.org, dave@stgolabs.net,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v2 2/4] hw/cxl: Fix CEL command effect bit positions
Date: Thu,  3 Dec 2026 12:44:09 -0800
Message-Id: <20261203204411.4126019-3-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261203204411.4126019-1-dave@stgolabs.net>
References: <20261203204411.4126019-1-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: softfail client-ip=23.83.212.47; envelope-from=dave@stgolabs.net;
 helo=cyan.elm.relay.mailchannels.net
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
Reviewed-by: Anisa Su <anisa.su@samsung.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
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


