Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2275606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxH0usDf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb78x-0000AW-7H; Tue, 08 Dec 2026 21:10:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joel.stan@gmail.com>)
 id 1xb78p-00009z-UG
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:10:48 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <joel.stan@gmail.com>)
 id 1xb78o-0004An-1r
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:10:47 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f03920c477so2070405ad.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796782244; x=1797387044; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EbIwzGmk6dIQn2bt/pl+mcbuk/w6rjZJliZNDyNKfJg=;
 b=pxH0usDffbtWJ3lM5YOLDBMZ8I4YeuE7XsaszOPq07xBz4luRwBKFn2l2hCOwT87lM
 KidYy6ghXfy1OZ8ZYWBWAHlzvJ2BcJwQJdFOCqcB/DCDiYuisroFEv4rPr4L/bxMbN9T
 t7wTIXsR2yLrvCHdLgtg4gt4NFlrghbPvt9qlR9d4IQTzJtvYPEP+FG66AGUPMuMkh37
 Frn0HeIP5xZDtYi4fg5s76Vvj0n+hXfsFsQJXSBJ0I+V+jBwBrAPtzUCqWr46CUJGBGv
 RrpOPmjPnghyjVZ32R1xMr6vezqia1o2oy/gqPfJ2ylCSPKJFTXw4PbnSv+AQkWBGsXM
 sm4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796782244; x=1797387044;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EbIwzGmk6dIQn2bt/pl+mcbuk/w6rjZJliZNDyNKfJg=;
 b=Q0ydEaf8wshK9NWv9a/DnmrYBWJW8gfQjVikKvKSVMOwXatZLqdAHOuCZuG5T/oLpY
 Wj9FAFmvZoc2Chd2PIJJVMcwtylylK5mI97117y9d5nYdaoLXonAtiahrVxUpDPVZFrM
 2Wj6oz7QWK1hkN+/LX1/X7J3kGA8puMWDE6MlIiUvraFI/FWddnUIlvFq2Z3bJTmoGNO
 9PifGKmSiCv3MkUyA8P9XDcoAOZRVyfhpssvWv7SZoV6FSh8k+MGINGmWQtJczLiwMRR
 psF6q8waNXGfJA+wb2ABHRHzrBKYYDM+0lVJmNBBLzu/Zu57pcRYp6ExUKVsxTIO3Ajz
 c8WA==
X-Forwarded-Encrypted: i=1;
 AL+hErHArCyomchNhT+l+5OV012QwfhDd86IKxnC+kbx2i/icd8s5eA1n+FSFukZ8X/ppTlT/jkcmZEGYP/K@nongnu.org
X-Gm-Message-State: AB4q+uHslfSM6OskeAiYy/MDkpHaGw2D16S4ut/jx3/FgEYQ16qTrVHF
 o5bXQW1vmdMWIEt4ylUBbRhOmXferOHglXzn4c2NUWkTP3B5dKGepo87
X-Gm-Gg: AZFdTZc/wuIuYz1r1kMYEowbmPm6bRZyT/XhVx3v/1Wqliqhy6WES6EgzqpzDP8JYZy
 9ilQXzyiKadoqzKIlm1VgJa2+bUp98a80NFCqI2YGY+IpjWE6sk8Z4pa3uq48LUMOP71TQes3AZ
 +cFmYidPFqBasKHwiTWk+ui80vMFLJMRQ8pPNi5Ruw3UHLm1/aEqRTj5tfXGptM8lsFC1P4EYBE
 ct1BwgST4zc3IkKkC1cunG722RP884/haH/sL+VuSxgjblPzzI1xc+Bqy1DqUrTtuP9FBMOByE1
 bGQt9pdVX5xJGPdUv3Slrb3Neqv5LCpBsfXtx7DBkP6vGPwGAnYFSGFeK1rW3E4fzui2C70L5HL
 kdoFERYaTh+RhYWiVw0T7cKklgJ8knItfyxJ5N8tnnwgyqU5b/boiYUG8oZ3SCvYY4M7gbdNW0j
 XvaFVbkphVtctIW9mJPc9Cbyhq8TSqZahZCpk4VCLvASQ/8T0mQ72PCXVNzvyzXniOMeKaC7qOa
 JLoxwPr+FM8TEPZk8+9lxGWSjFxIoSX/E4b2oLpcHFJ8Qd7shr55nMxoi3qnZzfPegt69tdHF03
 vG8g3CTkriW2MQ9ob4IeEm7dpWuZfNf5X/gBG7G8W88tPe5m9hpVHOO8ZwguZVnhFP85L0J4BVD
 ABfuMY0yREB3u1VPq2YfY/JRKKmxHTAW7pWwUow7eexOoGAM8bHwcBSe2pngpDmSJ
X-Received: by 2002:a17:90b:4f86:b0:3ac:3588:b548 with SMTP id
 98e67ed59e1d1-3b86f35a6femr1665062a91.13.1796782244299; 
 Tue, 08 Dec 2026 18:10:44 -0800 (PST)
Received: from donnager-debian.. ([101.185.117.142])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b870b0e5a0sm1425618a91.17.2026.12.08.18.10.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 18:10:43 -0800 (PST)
From: Joel Stanley <joel@jms.id.au>
To: Chris Rauer <crauer@google.com>,
	Alano Song <alanosong@163.com>
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-devel@nongnu.org,
 Corey Minyard <cminyard@mvista.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH 2/2] hw/i2c/designware: Implement Rx FIFO Not-Empty
Date: Wed,  9 Dec 2026 12:40:25 +1030
Message-ID: <20261209021026.11731-3-joel@jms.id.au>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209021026.11731-1-joel@jms.id.au>
References: <20261209021026.11731-1-joel@jms.id.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=joel.stan@gmail.com; helo=mail-pl1-x629.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FORGED_FROMDOMAIN=0.001,
 FREEMAIL_FROM=0.001, HEADER_FROM_DIFFERENT_DOMAINS=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IC_STATUS register has a RFNE bit that was not implemented.

U-Boot's driver for this hardware polls the bit to know when a byte has
been received. Without it the driver fails to read the incoming byte
from the FIFO and times out.

The bit is cleared if the FIFO is empty after popping, and set after a
byte is pushed. Both of these only happen once in the driver.

Fixes: 8dd2e138bec7 ("hw/i2c: Add DesignWare I2C Controller")
Signed-off-by: Joel Stanley <joel@jms.id.au>
---
 hw/i2c/designware_i2c.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/i2c/designware_i2c.c b/hw/i2c/designware_i2c.c
index 4aa4e01d32..efca0bf59f 100644
--- a/hw/i2c/designware_i2c.c
+++ b/hw/i2c/designware_i2c.c
@@ -192,7 +192,12 @@ static uint64_t dw_ic_data_cmd_reg_post_read(RegisterInfo *reg, uint64_t value)
         dw_i2c_update_irq(s);
     }
 
-    return fifo8_pop(&s->rx_fifo);
+    value = fifo8_pop(&s->rx_fifo);
+    if (fifo8_is_empty(&s->rx_fifo)) {
+        s->regs[R_DW_IC_STATUS] &= ~R_DW_IC_STATUS_RFNE_MASK;
+    }
+
+    return value;
 }
 
 static uint64_t dw_ic_clr_intr_reg_post_read(RegisterInfo *reg, uint64_t value)
@@ -299,6 +304,7 @@ static void dw_i2c_reset_to_idle(DesignWareI2CState *s)
     s->regs[R_DW_IC_RAW_INTR_STAT] &= ~DW_IC_INTR_RX_OVER_MASK;
     s->regs[R_DW_IC_RXFLR] = 0;
     fifo8_reset(&s->rx_fifo);
+    s->regs[R_DW_IC_STATUS] &= ~R_DW_IC_STATUS_RFNE_MASK;
     s->regs[R_DW_IC_STATUS] &= ~R_DW_IC_STATUS_ACTIVITY_MASK;
     s->status = DW_I2C_STATUS_IDLE;
     dw_i2c_update_irq(s);
@@ -383,6 +389,7 @@ static void dw_ic_data_cmd_reg_post_write(RegisterInfo *reg, uint64_t value)
         if (!fifo8_is_full(&s->rx_fifo)) {
             fifo8_push(&s->rx_fifo, i2c_recv(s->bus));
             s->regs[R_DW_IC_RXFLR]++;
+            s->regs[R_DW_IC_STATUS] |= R_DW_IC_STATUS_RFNE_MASK;
         } else {
             s->regs[R_DW_IC_RAW_INTR_STAT] |= DW_IC_INTR_RX_OVER_MASK;
             dw_i2c_update_irq(s);
-- 
2.56.1


