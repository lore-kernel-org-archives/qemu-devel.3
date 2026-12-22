Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3165D606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0c1siw3Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9K-0004ip-26; Mon, 21 Dec 2026 19:54:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8Z-0004dv-JI
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:59 -0500
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8S-0007AJ-Ey
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:52 -0500
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-ce3cb325425so110286a12.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900827; x=1798505627; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Omgi3D1dWsUIyWkFVI76was4ZUXcHL1+blzD2E7+Ygg=;
 b=0c1siw3Z4WGhObqSEjQLusiVaEGOb+vnfOkGkXn4FiO/m/v5zlhHmwgOCgwScGTEhG
 gSsbScI52D0U+wfJ8duzEIsmZXdCoa5ciYfqhcsXt3lGa/F8eliDWdTBqcHoKFwVLIg8
 Ht2zxI4d83yynsH11v2HfQLb8jTr65Lof75NJwZmNO8fVd3rTDuWsFJCgyrIfml7pGxM
 GpG3/Shu+OZaY/OLRON40we2SRl9L9XK3vN4lsjhvGk6B6vTvvYgqOxkirUxeoIjX8fU
 jPcx9X7bi+BRGLUxvW6NhrzuN+10Ycb96gi2tvTB2BqYAgDUq1ijCCs1efm8vgdw75/S
 eS3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900827; x=1798505627;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Omgi3D1dWsUIyWkFVI76was4ZUXcHL1+blzD2E7+Ygg=;
 b=j/3gdLDkazx0aeVHjq+FNSeaPNnEKu7HC9SqJbbybWEfYrtMW0svuDA5LWNRviepN9
 y4KCY6pCfyyR5c1ZWzfhiVzr5LN0/E2YOt+qB0karRWGEkP3UtN2PI++Qflo83DMJGFH
 hzG98siQiUlJB77BsLamioGxoSOC53M/kfdWLIrwRJzsZ+OwXlnVqL+HNMOo2c1JBxPf
 BKNdPXrftd7iIJbh4TCpXHmH0co5hOLoAn5uQpakOciumEbV1kuUK4nUIkzHMcNGrEm/
 6C/uGKMwyT3Fm4WBeJM+rovJWlt86UzlHmLNwkj7jP0JQwj3Yr0Kge5U+ySSAnvDGO7U
 wz6w==
X-Gm-Message-State: AB4q+uEmHH8rgP6PJhCIuE9xAyrCRTx/5jwCjq79ou7VsU1Chjk/vKPG
 zeFfALeHv1w9QbYMpmNzUMkbZUpzIEQcQLFv/Acu4ouiYS5R0NxdHh4UILDF7i39
X-Gm-Gg: AZFdTZf400ztg5PUPgsL7k4X9ihRv8cAvDmuHxEanuxyP3AYde+Oh6pxVaSa3bl9eaf
 3mXvYM28mU60dWRp/7Zyh07Lbf3V16HUwwOTZxxJUNE8iXXGGvVqOuPIIXj8wiMcRjKYJeaF6DF
 OvS4WapFEkkTwiqeCZda2KumVdv4bCmzVLyXAw5uaryxlMKxj6JPc3rbMERznqyPcneHdZUe23D
 gBQPIuYlFpDhyUSNRTBq8+naOJeFPcczwnWD0Kh/2RmrNBCxkjwupzOI3YjNYARfzbBKKtXUQWL
 c7GjLLnFyuQLbTCl5anuDcmpEtVntMA1grRixNcj60aBMBip0sUQ57+oMXx8XpfpAG20xRbjWk6
 vBvkT1AEDsLbGIBGKZYFEIhPHHPVwjnpFiNd4vowaCaI2QlHGgSgLtkpbukbtnDduM/ZobU0VzS
 yAPYYsqGgO3yW0n1o40S/Q7W7gZgdXpK2PS1pkqDcOJy+c1IQyYjw4lL1V/4KewTbbCIq1AAe2h
 GZNVyVrRyX86MO+1N1lAG9d4eL54MYjE4e1cj6BD5ptyVORCAaMB/i0rJ6WJjxi32BqrSx3aC7Q
 SCN/IkmYY/EEPnmzah6jHLdI3MCi71mrX1Cbgay0uiR0CFol1yscdfmRjHKK5ArYRmXh
X-Received: by 2002:a17:90b:35c3:b0:3bb:6e70:cd4c with SMTP id
 98e67ed59e1d1-3bbbb7dc1f9mr448184a91.59.1797900826687; 
 Mon, 21 Dec 2026 16:53:46 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.53.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:53:46 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Jay Chang <jay.chang@sifive.com>, Frank Chang <frank.chang@sifive.com>,
 Jim Shu <jim.shu@sifive.com>, Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 05/91] hw/dma/xilinx_axidma: Add 64-bit MMIO access support
Date: Tue, 22 Dec 2026 10:49:56 +1000
Message-ID: <20261222005122.284896-6-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=alistair23@gmail.com; helo=mail-pg1-x52c.google.com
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

Implement 32-bit and 64-bit descriptor register accesses through dedicated MMIO helpers.

Signed-off-by: Jay Chang <jay.chang@sifive.com>
Reviewed-by: Frank Chang <frank.chang@sifive.com>
Reviewed-by: Jim Shu <jim.shu@sifive.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261015033733.35116-3-jay.chang@sifive.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/dma/xilinx_axidma.c | 199 +++++++++++++++++++++++++++++------------
 1 file changed, 143 insertions(+), 56 deletions(-)

diff --git a/hw/dma/xilinx_axidma.c b/hw/dma/xilinx_axidma.c
index 45fd2e45c1e8..282f92867d97 100644
--- a/hw/dma/xilinx_axidma.c
+++ b/hw/dma/xilinx_axidma.c
@@ -56,7 +56,9 @@ DECLARE_INSTANCE_CHECKER(XilinxAXIDMAStreamSink, XILINX_AXI_DMA_CONTROL_STREAM,
 #define R_DMACR             (0x00 / 4)
 #define R_DMASR             (0x04 / 4)
 #define R_CURDESC           (0x08 / 4)
+#define R_CURDESC_MSB       (0x0C / 4)
 #define R_TAILDESC          (0x10 / 4)
+#define R_TAILDESC_MSB      (0x14 / 4)
 #define R_MAX               (0x30 / 4)
 
 #define CONTROL_PAYLOAD_WORDS 5
@@ -477,12 +479,40 @@ xilinx_axidma_data_stream_push(StreamSink *obj, unsigned char *buf, size_t len,
     return ret;
 }
 
-static uint64_t axidma_read(void *opaque, hwaddr addr,
-                            unsigned size)
+static uint32_t axidma_readl(XilinxAXIDMA *d, struct Stream *s,
+                             hwaddr addr, int sid)
+{
+    switch (addr) {
+    case R_DMACR:
+        /* Simulate one cycle reset delay.  */
+        s->regs[R_DMACR] &= ~DMACR_RESET;
+        return s->regs[R_DMACR];
+    case R_DMASR:
+        s->regs[R_DMASR] &= 0xffff;
+        s->regs[R_DMASR] |= (s->complete_cnt & 0xff) << 16;
+        s->regs[R_DMASR] |= (ptimer_get_count(s->ptimer) & 0xff) << 24;
+        return s->regs[R_DMASR];
+    default:
+        D(qemu_log("%s ch=%d addr=" HWADDR_FMT_plx " v=%x\n",
+                   __func__, sid, addr * 4, s->regs[addr]));
+        return s->regs[addr];
+    }
+}
+
+static uint64_t axidma_readq(XilinxAXIDMA *d, struct Stream *s,
+                             hwaddr addr, int sid)
+{
+    /* Combine two consecutive 32-bit slots into a 64-bit value.  */
+    if (addr + 1 < R_MAX) {
+        return s->regs[addr] | ((uint64_t)s->regs[addr + 1] << 32);
+    }
+    return s->regs[addr];
+}
+
+static uint64_t axidma_read(void *opaque, hwaddr addr, unsigned size)
 {
     XilinxAXIDMA *d = opaque;
     struct Stream *s;
-    uint32_t r = 0;
     int sid;
 
     sid = streamid_from_addr(addr);
@@ -490,26 +520,102 @@ static uint64_t axidma_read(void *opaque, hwaddr addr,
 
     addr = addr % 0x30;
     addr >>= 2;
+
+    switch (size) {
+    case 8:
+        return axidma_readq(d, s, addr, sid);
+    case 4:
+    default:
+        return axidma_readl(d, s, addr, sid);
+    }
+}
+
+static void axidma_kick(XilinxAXIDMA *d, struct Stream *s, int sid)
+{
+    s->regs[R_DMASR] &= ~DMASR_IDLE;
+    if (!sid) {
+        stream_process_mem2s(s, d->tx_data_dev, d->tx_control_dev);
+    }
+}
+
+static void axidma_writel(XilinxAXIDMA *d, struct Stream *s, hwaddr addr,
+                          uint32_t value, int sid)
+{
     switch (addr) {
-        case R_DMACR:
-            /* Simulate one cycles reset delay.  */
-            s->regs[addr] &= ~DMACR_RESET;
-            r = s->regs[addr];
-            break;
-        case R_DMASR:
-            s->regs[addr] &= 0xffff;
-            s->regs[addr] |= (s->complete_cnt & 0xff) << 16;
-            s->regs[addr] |= (ptimer_get_count(s->ptimer) & 0xff) << 24;
-            r = s->regs[addr];
-            break;
-        default:
-            r = s->regs[addr];
-            D(qemu_log("%s ch=%d addr=" HWADDR_FMT_plx " v=%x\n",
-                           __func__, sid, addr * 4, r));
-            break;
+    case R_DMACR:
+        /* Tailptr mode is always on.  */
+        value |= DMACR_TAILPTR_MODE;
+        /* Remember our previous reset state.  */
+        value |= (s->regs[R_DMACR] & DMACR_RESET);
+        s->regs[R_DMACR] = value;
+
+        if (value & DMACR_RESET) {
+            stream_reset(s);
+        }
+
+        if ((value & 1) && !stream_resetting(s)) {
+            /* Start processing.  */
+            s->regs[R_DMASR] &= ~(DMASR_HALTED | DMASR_IDLE);
+        }
+        stream_reload_complete_cnt(s);
+        break;
+
+    case R_DMASR:
+        /* Mask away write to clear irq lines.  */
+        value &= ~(value & DMASR_IRQ_MASK);
+        s->regs[R_DMASR] = value;
+        break;
+
+    case R_CURDESC:
+        s->regs[R_CURDESC] = value;
+        break;
+
+    case R_CURDESC_MSB:
+        s->regs[R_CURDESC_MSB] = value;
+        break;
+
+    case R_TAILDESC:
+        s->regs[R_TAILDESC] = value;
+        axidma_kick(d, s, sid);
+        break;
+
+    case R_TAILDESC_MSB:
+        s->regs[R_TAILDESC_MSB] = value;
+        axidma_kick(d, s, sid);
+        break;
+
+    default:
+        D(qemu_log("%s: ch=%d addr=" HWADDR_FMT_plx " v=%x\n",
+                   __func__, sid, addr * 4, value));
+        s->regs[addr] = value;
+        break;
     }
-    return r;
+}
 
+static void axidma_writeq(XilinxAXIDMA *d, struct Stream *s, hwaddr addr,
+                          uint64_t value, int sid)
+{
+    switch (addr) {
+    case R_CURDESC:
+        s->regs[R_CURDESC] = (uint32_t)value;
+        s->regs[R_CURDESC_MSB] = (uint32_t)(value >> 32);
+        break;
+
+    case R_TAILDESC:
+        s->regs[R_TAILDESC] = (uint32_t)value;
+        s->regs[R_TAILDESC_MSB] = (uint32_t)(value >> 32);
+        axidma_kick(d, s, sid);
+        break;
+
+    default:
+        D(qemu_log("%s: ch=%d addr=" HWADDR_FMT_plx " v=%x\n",
+                   __func__, sid, addr * 4, (unsigned)value));
+        s->regs[addr] = (uint32_t)value;
+        if (addr + 1 < R_MAX) {
+            s->regs[addr + 1] = (uint32_t)(value >> 32);
+        }
+        break;
+    }
 }
 
 static void axidma_write(void *opaque, hwaddr addr,
@@ -524,44 +630,17 @@ static void axidma_write(void *opaque, hwaddr addr,
 
     addr = addr % 0x30;
     addr >>= 2;
-    switch (addr) {
-        case R_DMACR:
-            /* Tailptr mode is always on.  */
-            value |= DMACR_TAILPTR_MODE;
-            /* Remember our previous reset state.  */
-            value |= (s->regs[addr] & DMACR_RESET);
-            s->regs[addr] = value;
-
-            if (value & DMACR_RESET) {
-                stream_reset(s);
-            }
-
-            if ((value & 1) && !stream_resetting(s)) {
-                /* Start processing.  */
-                s->regs[R_DMASR] &= ~(DMASR_HALTED | DMASR_IDLE);
-            }
-            stream_reload_complete_cnt(s);
-            break;
-
-        case R_DMASR:
-            /* Mask away write to clear irq lines.  */
-            value &= ~(value & DMASR_IRQ_MASK);
-            s->regs[addr] = value;
-            break;
 
-        case R_TAILDESC:
-            s->regs[addr] = value;
-            s->regs[R_DMASR] &= ~DMASR_IDLE; /* Not idle.  */
-            if (!sid) {
-                stream_process_mem2s(s, d->tx_data_dev, d->tx_control_dev);
-            }
-            break;
-        default:
-            D(qemu_log("%s: ch=%d addr=" HWADDR_FMT_plx " v=%x\n",
-                  __func__, sid, addr * 4, (unsigned)value));
-            s->regs[addr] = value;
-            break;
+    switch (size) {
+    case 8:
+        axidma_writeq(d, s, addr, value, sid);
+        break;
+    case 4:
+    default:
+        axidma_writel(d, s, addr, (uint32_t)value, sid);
+        break;
     }
+
     if (sid == 1 && d->notify) {
         StreamCanPushNotifyFn notifytmp = d->notify;
         d->notify = NULL;
@@ -574,6 +653,14 @@ static const MemoryRegionOps axidma_ops = {
     .read = axidma_read,
     .write = axidma_write,
     .endianness = DEVICE_NATIVE_ENDIAN,
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 8
+    },
+    .impl = {
+        .min_access_size = 4,
+        .max_access_size = 8
+    }
 };
 
 static void xilinx_axidma_realize(DeviceState *dev, Error **errp)
-- 
2.56.1


