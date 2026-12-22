Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016D9606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7HD7sMi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9E-0004iG-Dp; Mon, 21 Dec 2026 19:54:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8Z-0004dw-JQ
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:59 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8V-0007P5-Ak
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:52 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-ce3ecf37de5so181679a12.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900830; x=1798505630; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R4H1Kmeodrc0LZyVA4LIMTcsKQBDQ/dzDT0IeaxxKPM=;
 b=E7HD7sMil9OatOm45nm4u8GmZyM9Kh9P4a+5cuOr3KXiZuYVoCa5/2dQ2eVUBF+OUk
 YE/YaSU4q5RbDDSGVDLpujPhRN5+Rh0FcdpvRXNzFLxEnEnSNpgdIVznSsK9doLMVYT1
 eXXaL2Q+Nh5W8z4NhTgAL573EiMIaWzZye8Gx28AlSshqkBeFJxB9tcWTLbMNA2OoVIt
 nVPwvni+ZF3LVeOWamXeFMD+LEuRcKM8tH2lp71/kIY61e1LacmCU17uSm0mnXLktWoZ
 pOUzmuoz/N3Bc6DshljUQem77eLGfbdny9kEEh8gq+mA59LK5MgDCXIM+fu9xRFlWqRj
 jlZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900830; x=1798505630;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R4H1Kmeodrc0LZyVA4LIMTcsKQBDQ/dzDT0IeaxxKPM=;
 b=nJalJqTlzE5ykWdHpV3lfivzc37knv+NBNR3QA0fhFBhAef77k1kQpj3DPXHsR7Gl0
 AnRFv6YyYYVH86kCUq1ZyyafNYgYj7q4Lo76AbVFQDL98BP08DX+W6L35k1M4lDTmbN6
 ajO1wKv0sWtGaGuRD6PI5ymJsZHT+reca274VU0ObXOxdIVOseAGYL/6zHoc8/xWa/ls
 8eh92CXPmbGtatkaCCNMPEeaGZBZC5x1oUVokfmQ/Dw+PTun+kQAuh2C1ZzkBpane+FB
 ZdRu0cWi+qaKFjfIZGgHD9XDX7pYozpGoO0laLkZMXlAAsE1ea0mpw22nEZKU/79e9lD
 EACQ==
X-Gm-Message-State: AB4q+uHUcxOICFO50zc9aqfNfzHf2d5Ws0k9v0PvcU3JR+Stte3Pjiwc
 0WIy9VxfoRFtE1TkyvZWyIADJkrb559XJDqwt2TvaWVa0MsLo9UhruIZDL/ZTK+d
X-Gm-Gg: AZFdTZcmSHuT1VaEnmc76Frp6JNeMSS6OWGegsP8x5UdZLreSJGhEX7rnrF7X0rYjId
 sNBVQ3OW9dG6gG5aU1W5dmVc/hCvszjGDF3sayETNxOLcmmdPKmLu0YQ0u7qqvga/LsixAMtda0
 9CKzHzDo8o5LcHuS9tQLotpCSTdv77FbLuZnt8WScOyIGtTeRQH7M0myj6O408E/06uCF+0ppqO
 TY2XaqcWI/sIep/0xJtksZdGJI5feiif1MHC6jNDHXYVfUdia7JBVX28IllHJwm4hpycZGSN4T/
 5KuPpaG50a92niSIRX4eHdwB6Qz/lqtpk9TI740vkRRdhef2FYK/+lxMGKwJ5DZQnFgp6LdtgnF
 aL1zH9on2VHZwzhDgDB72cEoRN5QgQImDeYi21/laN0hAcauUxJznt0vmLW8c8Of281CX5Lr7fM
 n/Cn+WG8SFn/hLeNT8BE8nUMKNB3FnzABrdAE7JtntH5hZGvKqeete/UFFnlTxC4i+24TEm55px
 EshOWWj4MXlso4NeCgfTPeO/V2NavU6y5Fo9nCASZW2KFUEjpuX94HOZPseWruVQKuAIPPcgJLS
 OhbgfHMuL+i9sqntvBXBAFl30HJ5UL1nzysFOgeLSbiySbqs+EjHsA4dYNft5SHGaiTTKg==
X-Received: by 2002:a17:90b:3c41:b0:3b0:9a0d:b825 with SMTP id
 98e67ed59e1d1-3bbbb7c283amr408944a91.45.1797900829790; 
 Mon, 21 Dec 2026 16:53:49 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.53.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:53:49 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Jay Chang <jay.chang@sifive.com>, Frank Chang <frank.chang@sifive.com>,
 Jim Shu <jim.shu@sifive.com>, Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 06/91] hw/dma/xilinx_axidma: Fix DMASR register handling
Date: Tue, 22 Dec 2026 10:49:57 +1000
Message-ID: <20261222005122.284896-7-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=alistair23@gmail.com; helo=mail-pg1-x534.google.com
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

This patch fixes two register handling issues in the Xilinx AXI DMA
controller:

1. DMACR Start Processing Logic:
   When the guest writes to R_DMACR to start DMA processing, the
   original code cleared both DMASR_HALTED and DMASR_IDLE flags.
   However, DMASR_IDLE should only be cleared when TAILDESC is written
   (indicating actual work is queued). Incorrectly clearing IDLE on
   DMACR write can cause the DMA state machine to behave incorrectly.

2. DMASR W1C (Write-1-to-Clear) IRQ Bits:
   The original implementation had incorrect W1C logic:
       value &= ~(value & DMASR_IRQ_MASK);
       s->regs[addr] = value; // write R/O bit

   This would clear the entire register instead of just the IRQ bits.
   The correct W1C implementation should clear only the bits that are
   both set in the register AND written as 1 by the guest:
       s->regs[addr] &= ~(value & DMASR_IRQ_MASK);

3. Enhanced Error Logging:
   Added qemu_log_mask(LOG_GUEST_ERROR) when the DMA engine encounters
   a descriptor that is already marked COMPLETE. This indicates a guest
   driver error (reusing descriptors without proper reset) and helps
   debugging network issues.

Signed-off-by: Jay Chang <jay.chang@sifive.com>
Reviewed-by: Frank Chang <frank.chang@sifive.com>
Reviewed-by: Jim Shu <jim.shu@sifive.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261015033733.35116-4-jay.chang@sifive.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/dma/xilinx_axidma.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/hw/dma/xilinx_axidma.c b/hw/dma/xilinx_axidma.c
index 282f92867d97..6892d494c0f5 100644
--- a/hw/dma/xilinx_axidma.c
+++ b/hw/dma/xilinx_axidma.c
@@ -385,6 +385,10 @@ static size_t stream_process_s2mem(struct Stream *s, unsigned char *buf,
 
         if (s->desc.status & SDESC_STATUS_COMPLETE) {
             s->regs[R_DMASR] |= DMASR_HALTED;
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "xilinx_axidma: HALT: curdesc=0x%016lx already"
+                          " COMPLETE status=0x%x\n",
+                          (unsigned long)curdesc, s->desc.status);
             break;
         }
 
@@ -555,15 +559,14 @@ static void axidma_writel(XilinxAXIDMA *d, struct Stream *s, hwaddr addr,
 
         if ((value & 1) && !stream_resetting(s)) {
             /* Start processing.  */
-            s->regs[R_DMASR] &= ~(DMASR_HALTED | DMASR_IDLE);
+            s->regs[R_DMASR] &= ~DMASR_HALTED;
         }
         stream_reload_complete_cnt(s);
         break;
 
     case R_DMASR:
-        /* Mask away write to clear irq lines.  */
-        value &= ~(value & DMASR_IRQ_MASK);
-        s->regs[R_DMASR] = value;
+        /* Clear W1C IRQ bits.  */
+        s->regs[R_DMASR] &= ~(value & DMASR_IRQ_MASK);
         break;
 
     case R_CURDESC:
-- 
2.56.1


