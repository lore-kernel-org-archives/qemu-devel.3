Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD01A606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/sg9eXg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdfU-0006gg-FC; Thu, 10 Dec 2026 07:54:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfC-0006dd-8n
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:29 -0500
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfA-00072I-9e
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:22 -0500
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1b5d5f9938cso2378954c88.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796907259; x=1797512059; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jorkDWpXVt3aYyrStEE7Djj4ArJ8LUFuhpI7eNXl7C0=;
 b=a/sg9eXg25GQZje1EH6Nwvk//PrYRdpEDc9p4EAM0c2L9IKKyeIiU6VhnoIjznZ6Uq
 lc89z0PS1jqtMy+znRS5w0zGkc/g1o1AarL8Yl4tDBj0yJI78xsrL/J7k5Wys3nWT3/f
 KZ+5dEZcSf1ssZZmwnJIxoxN+LHYSXcj/XRPbRJ2AwgPHt/2ywCHJhakfgsCGFqV8NMJ
 wd2zOjrkv9iIS+CeWTq35uwO0nz8ATdafamoSHLyAsp2aWsam6E6XBI34itZfPOh2h9I
 DkuGUwLx6zEsmW5ORZ+7O7/pDQ4efhYNlKkgn0Jl6+R3eZAzZFzp6i4Di4CDTz9xV1Cj
 XQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796907259; x=1797512059;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jorkDWpXVt3aYyrStEE7Djj4ArJ8LUFuhpI7eNXl7C0=;
 b=z2AhdFYZd0X+Ejy2Q4LHcnYPXYrLl0oEeBEl2mqZig705EeJd3sBM1i/wznAX64m7Q
 pVdjWkJq7N2AZiRcZRgFnlpWYlcoumfIk3EVYgeE2v+0WRccKCG9bzeQXNJY97KQr8N+
 VI3aaIPxZvM+xFTq3OTocP95zQK3r0KPRR3gJWCRqGx8Nbr6bwZBgyQtxraR0tYTSte8
 BnyTTclUo9YBe1r/ctxxDwXdu36Y8D+wsXtrt8/rXgkREPNP/sdZIZoeeRRl4c1YAAzG
 cI2f7pMSIOvxpLTUeEUKKZCpnP/0GoRMTMPLUQNUmWrc28aIHK0C4WVgvogPCBtzzzbn
 MlVQ==
X-Gm-Message-State: AB4q+uEOytfC+FN87DsztPAvZxWmaA98fSV9ufmac/jiLyaEyrDYB7ND
 pIRZjKPgi24RyQzxiYWB2OGHAoyYT9D9bBGARb93GunhR0cItZNKGMFtW+ERjhjA
X-Gm-Gg: AZFdTZeDZmdDrNkugMu9cRh59k7KyM7W/9FBtabFpvhMmc7yJGnhR7n9gnur/CLG7fj
 WStoDFEsvEPLtGyW+7N+Pfx4mTmMuD9+mwnSv8bkieUIy1xQ0gkjXtUYIIPL8qPd+R+0HE1mVz7
 38kkmcKPY/mBwHtUbX7bA4lMygjafqhqLdq0VoazknvJw7LBqSQg43Lzb6RhYld9PcioGt5NK3t
 WZaAKcuVZZkLzfPMhHZrQ/effo+1CcGaDnzntT5Cqpp+mCrARz5enV+oCntgt7lt5iMMBQLcjom
 5K7t4UJyccCLG1PA6qMGIkvGLTFxLITVJy/j/PZnP8rCRwr+0tQ9QEyyiUtLSB6yt1p+dr7TZ3C
 9HWLBeqwokOhXQMpyuNFAPn3yr/sc2TbNPu3PpM5PQY92rEbp6ZOryEWVZGS/5SQ//HBhSQVXX2
 LsHLa8jYAXbNhoK/2AIXc8/eisWTHZae16dHOEve9RHddydWX1CnkzheCMB5HsQF0erKYh96q1J
 bSs8jdfVFhqEdiEDcuKutZ6CbxKOiQELE6WyfMq4DE+Qi0M+C/o7SGf8knJE8RuzdUVUC0nkOhJ
 5PGQ5VKfNyEh+1R43c38a0UZqUiEe2AVxRxRdtQS0Z6pCL14h6L8mcCHlzuxp+cCKQTeGQQNjTM
 qVESlEpLQaqODht4P60nIAUysCwsHig6g3EKWu7iCbL073V2/76ZE9rUl5YAEdgIhZM5d//1j25
 zmAL4puiah4DTK1GQzsLuu8D+JTg5VlOBt+slWcNP9rU7IIlqWbq5Lk6t7Y88O2gZ1HNxnLYtVb
 CS8
X-Received: by 2002:a05:7301:470e:b0:387:7161:6326 with SMTP id
 5a478bee46e88-389bc5d2ec1mr4902740eec.18.1796907258358; 
 Thu, 10 Dec 2026 04:54:18 -0800 (PST)
Received: from localhost.localdomain ([2405:201:c40a:d06d:1455:d45:64e8:2744])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23c2fsm20404220eec.7.2026.12.10.04.54.14
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:54:18 -0800 (PST)
From: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 Jiri Novak <jnovak@fel.cvut.cz>,
 Jan Charvat <jancharvat.charvat@gmail.com>,
 Michal Lenc <michallenc7@gmail.com>, Ondrej Ille <ondrej.ille@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v5 1/4] hw/net/can/ctucan: set RXFI while the RX buffer is full
Date: Thu, 10 Dec 2026 18:24:04 +0530
Message-ID: <20261210125407.8581-2-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>
References: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122a;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dl1-x122a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CTU CAN FD datasheet (v2.7.0, section 2.12.3) says: "When RX buffer
is full, CTU CAN FD generates RX buffer full interrupt (INT_STAT[RXFI]).
If RX buffer is still full after INT_STAT[RXFI] was cleared, CTU CAN FD
generates the interrupt again."

The model reports core version 2.2, so I read the RTL of CTU CAN FD
(https://github.com/Logic-Design-Services/CTU-CAN-FD) at two tags: v2.7,
commit b76a8888ecd10d2a1f38590eadfc8a3dc2394b48, and v2.2, commit
cf6a3c19fd8198238b1f54ba6e9b63c8800f73fa. There is no datasheet for 2.2.
The repository has only doc/core/registerMap.lyx for it, and as far as I
read it, that file says nothing about overrun. So the written ground is
datasheet v2.7.0 plus the RTL at both tags.

As far as I read the RTL, the interrupt manager takes RXFI from the level
of rx_full (interrupt_manager/int_manager.vhd:239 at v2.7, :238 at
v2.2). The signal rx_full is 1 when no free word is left in the RX
buffer (rx_buffer/rx_buffer.vhd:925 at v2.7, :391 at v2.2).

The model never set RXFI. ctucan_receive() tested for a full buffer
before it copied the frame. At that point the overrun check has passed,
and a frame is at least 16 bytes, so rx_cnt is at most
CTUCAN_RCV_BUF_LEN - 16 and the test is never true. RX_STATUS[RXF] reads
1 for a full buffer, but INT_STAT[RXFI] stayed 0.

ctucan_update_irq() already raises RBNEI as long as the RX buffer is not
empty. Do the same for RXFI: raise it while rx_cnt is
CTUCAN_RCV_BUF_LEN, and remove the old test from ctucan_receive(). The
bit is then set by the frame that fills the buffer, and it comes back
after a clear while the buffer is still full.

ctucan_update_irq() runs at the end of ctucan_receive() and at the end
of every register write, so the bit follows rx_cnt after a received
frame, COMMAND[RRB] and a reset. A read of RX_DATA only lowers rx_cnt,
so it cannot make the buffer full and needs no call.

The qtest in this series fills the RX FIFO with empty frames. It checks
that INT_STAT[RXFI] is 0 before the last frame and 1 after it, that it
reads 1 again after a clear while the buffer is full, and that it reads
0 after a clear once one frame has been read out.

Fixes: aa406e8b7ecd ("hw/net/can: CTU CAN FD IP open hardware core emulation.")
Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
---
 hw/net/can/ctucan_core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/net/can/ctucan_core.c b/hw/net/can/ctucan_core.c
index 380a3ee21d..d9505fcb42 100644
--- a/hw/net/can/ctucan_core.c
+++ b/hw/net/can/ctucan_core.c
@@ -161,6 +161,9 @@ static void ctucan_update_irq(CtuCanCoreState *s)
     if (s->rx_status_rx_settings.s.rxfrc) {
         int_rq.s.rbnei = 1;
     }
+    if (s->rx_cnt == CTUCAN_RCV_BUF_LEN) {
+        int_rq.s.rxfi = 1;
+    }
 
     int_rq.u32 &= ~s->int_mask.u32;
     s->int_stat.u32 |= int_rq.u32;
@@ -558,9 +561,6 @@ ssize_t ctucan_receive(CanBusClientState *client, const qemu_can_frame *frames,
     s->status.s.idle = 0;
     s->status.s.rxs = 1;
     int_stat.s.rxi = 1;
-    if (((s->rx_cnt + 3) & ~3) == CTUCAN_RCV_BUF_LEN) {
-        int_stat.s.rxfi = 1;
-    }
     s->int_stat.u32 |= int_stat.u32 & ~s->int_mask.u32;
     s->rx_fr_ctr.s.rx_fr_ctr_val++;
     s->rx_status_rx_settings.s.rxfrc++;
-- 
2.56.1


