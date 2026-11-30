Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3814D606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=UukJaYgp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3ZO-0005DY-V9; Mon, 30 Nov 2026 10:45:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xY3ZK-00059T-Ji
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:45:31 -0500
Received: from cheetah.ash.relay.mailchannels.net ([23.83.222.34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xY3ZI-0001OV-Ji
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:45:30 -0500
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
 by relay.mailchannels.net (Postfix) with ESMTP id D7D7F383DD0;
 Mon, 30 Nov 2026 15:45:23 +0000 (UTC)
Received: from pdx1-sub0-mail-a206.dreamhost.com
 (trex-green-2.trex.outbound.svc.cluster.local [100.96.4.166])
 (Authenticated sender: dreamhost)
 by relay.mailchannels.net (Postfix) with ESMTPA id A8E65383DC7;
 Mon, 30 Nov 2026 15:45:23 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Dime-Occur: 151dde8809d625dd_1796053523782_604152803
X-MC-Loop-Signature: 1796053523782:1176450409
X-MC-Ingress-Time: 1796053523781
Received: from pdx1-sub0-mail-a206.dreamhost.com (pop.dreamhost.com
 [64.90.62.162]) (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
 by 100.96.4.166 (trex/8.0.2); Mon, 30 Nov 2026 15:45:23 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dave@stgolabs.net)
 by pdx1-sub0-mail-a206.dreamhost.com (Postfix) with ESMTPSA id 4jdSyq16WqzNg; 
 Mon, 30 Nov 2026 07:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
 s=dreamhost; t=1796053523;
 bh=EWdVLInMGPJuShb/7eFNzxDFLmZK2XV3uITrb3h9thE=;
 h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
 b=UukJaYgp2csE5bR4dZvVoyRvjOnkDaCZsmCb22UEr7Pin346YLqcajE8464szrISI
 qOcWagVs5SLWvl45cuLPtNtOiKyL7odUl4BeHTxCcfxwKryhckkLu3TtFHJqLoCByX
 xnPte+MskzPl8qYirWPIHmt4AA1HykaQgaDjSIzNLeTYdnW7vuN72b/nMMT2/AmI/8
 n8X0/A9GqeRf2Vo7TJyCvuX7SB9YAqy2rfO877osdIi3M7dyB+s/eMR0oxkWmjkVNB
 39zBD7buXv0ocN5razNa1DYIFfbP87SZE4XubWV+r1h+Hlea7QlZgQ7V4q91k1oJru
 24XLYdiWcN4hA==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev, anisa.su@samsung.com, qemu-devel@nongnu.org,
 linux-cxl@vger.kernel.org, dave@stgolabs.net
Subject: [PATCH 1/4] hw/cxl: Use runtime for bg cmd running semantics
Date: Mon, 30 Nov 2026 07:45:14 -0800
Message-Id: <20261130154517.3480390-2-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130154517.3480390-1-dave@stgolabs.net>
References: <20261130154517.3480390-1-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: softfail client-ip=23.83.222.34; envelope-from=dave@stgolabs.net;
 helo=cheetah.ash.relay.mailchannels.net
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

The current check incorrectly misses the 0% case, which semantically
can either be not running or one that just started. The runtime
is a better way to check for 0%, 100% or aborted. This is currently
benign in the kernel equivalent without cancel support.

Fixes: 98cbac128f1c ("hw/cxl: Support aborting background commands")
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 hw/cxl/cxl-device-utils.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
index e150d7445762..add0ab615976 100644
--- a/hw/cxl/cxl-device-utils.c
+++ b/hw/cxl/cxl-device-utils.c
@@ -95,13 +95,10 @@ static uint64_t mailbox_reg_read(void *opaque, hwaddr offset, unsigned size)
         }
         if (offset == A_CXL_DEV_MAILBOX_STS) {
             uint64_t status_reg = cxl_dstate->mbox_reg_state64[offset / size];
-            int bgop;
 
             qemu_mutex_lock(&cci->bg.lock);
-            bgop = !(cci->bg.complete_pct == 100 || cci->bg.aborted);
-
             status_reg = FIELD_DP64(status_reg, CXL_DEV_MAILBOX_STS, BG_OP,
-                                    bgop);
+                                    !!cci->bg.runtime);
             cxl_dstate->mbox_reg_state64[offset / size] = status_reg;
             qemu_mutex_unlock(&cci->bg.lock);
         }
-- 
2.39.5


