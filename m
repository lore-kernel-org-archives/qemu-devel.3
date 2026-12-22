Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4202606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chiiEpZh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9E-0004i2-C1; Mon, 21 Dec 2026 19:54:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8i-0004eQ-U3
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:13 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8f-0008Ls-T1
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:04 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8f156ce1844so153025b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900839; x=1798505639; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LR+AXmU66j2qhMUauley4/xKHubI6wuGIH7UQtG12fs=;
 b=chiiEpZheLKSwxj4R47FfA1qju40ePYwKlFSBMY18rAjXL5ZXEbJmvcsqj2lIqqGwn
 sQgbyvytixvC2UBSBxTeWfFVHUdG+1uePXl+Ve2k+vEBWDgtkfjZDjZUKsibBMETm/bN
 G8y8QZjJ9okEfi+8aRkWMrpTEnuJaTd9GGWKDLi+yxmgH0nqX8xOzN/tLrKwXmQKb7Qv
 zePzRJm4NslVcP9aiE/23rbBqjJ8h4HybrX3vUtuHz4I5cw8OPBDxDiAJ/UJIqXzoOcT
 iObw3gufWZvw8DguPLDyUrTVLCF5C0OCUo31xYiqVNemyWUkmY0rVw8514RDc9Fe10u6
 /aBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900839; x=1798505639;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LR+AXmU66j2qhMUauley4/xKHubI6wuGIH7UQtG12fs=;
 b=xtC7tw+F4HpfMkI6XnyGCT5/SzodOgaqgQwbSsa7AAL7v3whUo8PuNcFYNpD6HHc6y
 +nvmMVOFn6nqV+Xyww0PxS/hXoqp+z42ATkWxvY8my9Y3OEz83Iz+j8vX0gwST5at9rP
 WFRkccHSpemJXz+JjPwCCIeMndyfmt7L25mJoLzOzyFiLQ2Bfc/Ik70H32q87FLAAyLs
 uAp0CEvGhWG0+tcBb+ZfiOGv0x4cYcAbfSa4TJZLPcH7xbqwzmCEwRcVkmiz1k3A0Y9r
 epq9YzrrSCI1bj4PSeEik5hDXov6YJZmob6qJZbW8KU8yjQFUoiXR6uaCXTnPMp1KQqI
 0qUQ==
X-Gm-Message-State: AB4q+uF9ghlaUZstNSdCQ10D4CP5eA2vtUK71VUg0Gfz4zgFEWpYfFVy
 jBr/SXXOr3F6dKXLjwwqgHMeRZVbFu5aMEixK46SQxToy6RYiVPKPEjiaHI9Ltkr
X-Gm-Gg: AZFdTZfVqY5TwHTM1IFsTfQDsg/9ZR2EzcYtg7TA7P8s4m3rxpZnmBk4ewUKgE+BvcD
 PE4uUXGfihGOfTGfn0V+ZtLmdtqj03yvkghk0PLVhdxphHjSD2UEvmZHJz/MZUoqpMycZffpMjD
 datgpfnfPINuZRSJC3Tky20Tddy9sDRmFkeWwtU/P5TBceQgqDx+KExoaRS6+CLxm9M3pSDKw1r
 1EIrViahuTxxeigXTTX6OOOOU5n/++N5/fmkLBwM0GgfubWT5YImH9YrOFSNBwhBQLY4XOoK0wb
 RAfDQZhA0sfYB1/bvxVMZoiq9iO5ffFvs/2NPwxPLfo3Pdc+DJqxSZG2mq1HOArARR5FYwKHRCL
 09dTF/kLV+TVnI8nSyFGK2NaRcs+AlYatuHYESEYsrsfCIEtrbiitNWQNsl69xc3nlX+MLz2Yw1
 MEMjHiw014n4zFjSLYZ/OqaWTV4EyW1ZcCNusgcWvQATab5o5uk53qtACvdGkyW76Y015sg0GWB
 cyzzt/cP4+heOOM+KNapKAA5MCHqnZuDC7IbjDuW4WTXeBn644fWpH/ADsPiSrx7zrj3+VqF/cD
 1kLZ3opfenRQ6zX6/LgbfWhUY3ftNyRsobVGDXJCqXhj9SMFQFEh0dbQvK22ZN+oBlk0
X-Received: by 2002:a05:6a00:2e09:b0:8e2:1452:25f5 with SMTP id
 d2e1a72fcca58-8f274d9e0c0mr303498b3a.11.1797900839467; 
 Mon, 21 Dec 2026 16:53:59 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.53.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:53:58 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Jay Chang <jay.chang@sifive.com>, Frank Chang <frank.chang@sifive.com>,
 Jim Shu <jim.shu@sifive.com>, Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 09/91] hw/net/xilinx_axienet: Fix packet double-buffering issue
Date: Tue, 22 Dec 2026 10:50:00 +1000
Message-ID: <20261222005122.284896-10-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jay Chang <jay.chang@sifive.com>

In the Xilinx AXI Ethernet device model, U-Boot network commands
(ping, dhcp, tftp) all fail due to a packet duplication bug.

The original implementation had a packet duplication issue where the same
packet could exist in both the internal buffer and the incoming queue:

Problem Flow:
1. eth_rx() receives a packet from the network layer.
2. Packet is processed and stored in s->rxmem buffer.
3. axienet_eth_rx_notify() is called to push data to DMA.
4. If DMA cannot accept data immediately, the rxpos is 0 and wth_rx
will return 0
5. Because eth_rx callback returns 0, the network layer queues this
packet again in the incoming queue.
6. Now the same packet exists in TWO places:
   - Already copied in s->rxmem buffer
   - Queued in the incoming packet queue
7. This causes duplicate packets to be delivered to the guest
8. Network protocols fail due to receiving identical packets twice

Root Cause:
eth_rx() did not check if the DMA stream could accept data before
copying the packet into the internal buffer. This caused unnecessary
buffering and potential double-processing.

Fix:
1. Check stream_can_push() at the beginning of eth_rx()
   - If DMA cannot accept data, set need_flush and return 0 immediately
   - This prevents packet buffering when DMA is not ready
   - The packet will be redelivered by QEMU's network layer

2. Move need_flush check outside the while loop in axienet_eth_rx_notify()
   - Ensures flush happens even when rxsize == 0
   - Handles edge cases where the buffer is already empty but flush is needed

Signed-off-by: Jay Chang <jay.chang@sifive.com>
Reviewed-by: Frank Chang <frank.chang@sifive.com>
Reviewed-by: Jim Shu <jim.shu@sifive.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261015033733.35116-7-jay.chang@sifive.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/net/xilinx_axienet.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/hw/net/xilinx_axienet.c b/hw/net/xilinx_axienet.c
index d35f4a847d6f..cb9aa47707a0 100644
--- a/hw/net/xilinx_axienet.c
+++ b/hw/net/xilinx_axienet.c
@@ -699,6 +699,12 @@ static void axienet_eth_rx_notify(void *opaque)
             }
         }
     }
+
+    /* Check need_flush outside the loop for an empty RX buffer. */
+    if (!s->rxsize && s->need_flush) {
+        s->need_flush = false;
+        qemu_flush_queued_packets(qemu_get_queue(s->nic));
+    }
     enet_update_irq(s);
 }
 
@@ -722,6 +728,12 @@ static ssize_t eth_rx(NetClientState *nc, const uint8_t *buf, size_t size)
         return 0;
     }
 
+    /* Check if DMA can accept data before processing packet */
+    if (!stream_can_push(s->tx_data_dev, axienet_eth_rx_notify, s)) {
+        s->need_flush = true;
+        return 0;
+    }
+
     unicast = ~buf[0] & 0x1;
     broadcast = memcmp(buf, sa_bcast, 6) == 0;
     multicast = !unicast && !broadcast;
-- 
2.56.1


