Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED90606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=eFh5T4aa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xflZz-0000fd-FK; Mon, 21 Dec 2026 17:10:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZy-0000e7-39
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:02 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZv-0000PR-BY
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:01 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b8fd3018cbso1978177b3.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797890998; x=1798495798; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=efKZswpA71OwJbm15MStAaQh6yKOhL87xUOiMdnNCLw=;
 b=eFh5T4aadNnvyZy0x61PDM7WFX5Bdnryw9292QJzyxTBnwH4gSn2jwlge/WvUvu1PR
 PWtcAjBMBBJcUxNkSfxcvlglpA+WMbZ7HR1MQlrPeiIGu9JEq0RGys+/q11N7Cf9IZnD
 L/7TXTIcEr6wTUFeGP+otExCjzIShD6OqZtMASevPWtGMsnI09UbXJznfWPXISdAqips
 zNq9AapxOqwM2SP8wSkslAOoRUygVr/I5WImcgUlywcYnprnyupLEJ7PkoWMjKhEXTrQ
 9L593vxxtJwIb3rqjiCT9flL8oAT0Ve1DM8y7+heTNHSiBL16qe8EbYJDiCqtz2IbIFG
 0llw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797890998; x=1798495798;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=efKZswpA71OwJbm15MStAaQh6yKOhL87xUOiMdnNCLw=;
 b=DasVpypdfbqQ2xSw1HZHeuB+66tXKBdfTMBoocKkVYoiAxzt9Vq0ggVmNQ3c65I6ho
 Ba0L7gmHXn/KdEzcihsFDZ5530FzBsHmqh68YFOdxClWDZy0LyLrhCTObFzimAwPqO1B
 7tRsycYGpJPRptfOf1tMiRm0PAAYlpFDIjlCu5ooBfHO7EHKNr54/XVgaFN1zSwrBW+i
 V2GQATi0oFxkGMlyj3glkZwZ0PcaLSC/I3xNbalMg2mdluGJddOMWqgMR8z7IlHAOO7M
 QUl5gOfox7r4mxALuKAGez/lFa6TmeeucoDC227ZLs1Lm98QfhkikzaaBRWSZiq9soxa
 erlQ==
X-Gm-Message-State: AB4q+uH9c7jNznb3UnZhs3k/bkpEEqSlFvgcdm3+2fQUVfkHOC2VpMwK
 aruq/FRxKLj8NOOn98eG+JN21M/mJxcjmZPlbTZTqgVAQwQKUlsT0Dp/iajSJllUprI=
X-Gm-Gg: AZFdTZdUClksCAwIoQC6JVazUOzY4HKvdjtSAD3efStuxGXzAA85K6SIuaaUgDtihHA
 T3HuXDAVoHNyIzK3ZLxobqOfT1v9Yjo48kAVc+CEmuaK+wnI8iCP68SeShU/5SegmD+7PDIeWiA
 RcPDdu8O/qlVp0yfY+35agcwhhTTZ+hTjxaZ629dqElUCS3Dxb3Wxpv0/G+VsGOrWFSAMusGGTM
 u4LGY8mzVUCSemM3jrLvcbSIvymwALKZRLeidMX9xb07EIHP4b5ZJWHEtV027g23dMF6XPoDY1i
 2PEkYvxeq4H4lgc8nGG7K63NnLh7AI6+gwL/5WWkMlMyaoT3cuRyH7f/Flx+WQIdWqrjxv3ZwMt
 DdPmhSo2aXV+wBi1DEt/IwCYKAPmoZbTDQkj+WIScnTJWesHzaNuIJMkdjQsajfm5InrDjIiy+S
 JeMsFHe6TfY/qKuBl2d21h6EEAJk6uPk+OMAIuiAGVxVsfiJfC8Gk8PhTltMFV1C+a2iMe1JwBe
 mboLjoIJ4Fmck6UGjhCALrQwnl0cojzgCYv1SnashF/Y53hSnad2RIBnbnDDCFgHlLjbM9M3XoW
 1dfebv+QgnCRR26P3myoPRzBz+hiJUac8A8yLqXdXJOOYwUk+Tfxthqt9aKV6g3ernNlp8ms9LM
 A9ZFzw/WRzWSvvyj/byinXVgwjTOPkWZjh2CJPf4QFq0sUCdNZAE=
X-Received: by 2002:a05:690c:6e0e:b0:8b4:c1ef:79d2 with SMTP id
 00721157ae682-8b8e4e16e99mr30711037b3.40.1797890998348; 
 Mon, 21 Dec 2026 14:09:58 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:ab11:99cd:85e4:d8b2])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm26919177b3.8.2026.12.21.14.09.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 14:09:58 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Mon, 21 Dec 2026 16:09:35 -0600
Subject: [PATCH v3 3/9] hw/ssi: Add Freescale QSPI controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-spacemit_k3-v3-3-aa515cbd887b@oss.tenstorrent.com>
References: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
In-Reply-To: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1132.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Freescale QSPI controller exposes 2 register regions. The first one
exposes registers for SPI operations, along with a LUT where multiple
operations can be programmed in one go befor execution. The second
region is a AHB memory mapped window into the flash. Only read
operations are implemented for this window. This controller will be used
by the Spacemit K3 machine.

Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Tested-by: Zixin Wang <w1355457260@gmail.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS               |   2 +
 hw/riscv/Kconfig          |   1 +
 hw/ssi/Kconfig            |   4 +
 hw/ssi/fsl_qspi.c         | 339 ++++++++++++++++++++++++++++++++++++++++++++++
 hw/ssi/meson.build        |   1 +
 hw/ssi/trace-events       |   5 +
 include/hw/ssi/fsl_qspi.h |  56 ++++++++
 7 files changed, 408 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ed9f075dbf..61627d1239 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1867,7 +1867,9 @@ Spacemit Machines
 M: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
 L: qemu-riscv@nongnu.org
 S: Supported
+F: hw/ssi/fsl_qspi.c
 F: hw/ufs/spacemit_*.c
+F: include/hw/ssi/fsl_qspi.h
 F: target/riscv/tcg/spacemit_csr.c
 
 Tenstorrent Machines
diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index 61111ee66a..fa6a5ae226 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -136,6 +136,7 @@ config SIFIVE_U
 config SPACEMIT
     bool
     default y
+    select FSL_QSPI
     select UFS_SYSBUS
 
 config SPIKE
diff --git a/hw/ssi/Kconfig b/hw/ssi/Kconfig
index d477d20e9b..2db0e55b53 100644
--- a/hw/ssi/Kconfig
+++ b/hw/ssi/Kconfig
@@ -36,3 +36,7 @@ config ALLWINNER_A10_SPI
 config IMX_SPI
     bool
     select SSI
+
+config FSL_QSPI
+    bool
+    select SSI
diff --git a/hw/ssi/fsl_qspi.c b/hw/ssi/fsl_qspi.c
new file mode 100644
index 0000000000..83f109df58
--- /dev/null
+++ b/hw/ssi/fsl_qspi.c
@@ -0,0 +1,339 @@
+/*
+ * Freescale QSPI Controller
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Tenstorrent
+ * Authors: Anirudh Srinivasan
+ */
+
+#include "qemu/osdep.h"
+
+#include "hw/core/irq.h"
+#include "hw/core/qdev-properties.h"
+#include "hw/core/registerfields.h"
+#include "hw/ssi/fsl_qspi.h"
+#include "qemu/log.h"
+#include "qemu/units.h"
+#include "trace.h"
+
+REG32(MCR, 0x0)
+    FIELD(MCR, CLR_TXF_MASK, 11, 1)
+    FIELD(MCR, CLR_RXF_MASK, 10, 1)
+
+REG32(IPCR, 0x8)
+
+REG32(BFGENCR, 0x20)
+
+REG32(SFAR, 0x100)
+
+REG32(TBDR, 0x154)
+
+REG32(FR, 0x160)
+    FIELD(FR, TFF_MASK, 0, 1)
+    FIELD(FR, RBDF, 16, 1)
+
+REG32(RSER, 0x164)
+    FIELD(RSER, TFIE, 0, 1)
+
+REG32(RXBUF0, 0x200)
+REG32(RXBUF31, 0x27c)
+
+REG32(LUT1REG0, 0x320)
+REG32(LUT1REG1, 0x324)
+REG32(LUT1REG2, 0x328)
+REG32(LUT1REG3, 0x32C)
+
+REG32(LUT15REG0, 0x400)
+REG32(LUT15REG1, 0x404)
+REG32(LUT15REG2, 0x408)
+REG32(LUT15REG3, 0x40C)
+
+static uint64_t fsl_qspi_read(void *opaque, hwaddr addr,
+                              unsigned int size)
+{
+    FslQSPIState *s = opaque;
+    uint32_t ret = 0;
+
+    if (addr >= A_RXBUF0 && addr <= A_RXBUF31) {
+        for (int idx = 3; idx >= 0; idx--) {
+            ret |= (s->rxbuf[idx + addr - A_RXBUF0] << (8UL * idx));
+        }
+    } else {
+        switch (addr) {
+        case A_MCR:
+            ret = s->mcr;
+            break;
+        case A_FR:
+            ret = s->fr;
+            break;
+        default:
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "%s: read from invalid offset 0x%" HWADDR_PRIx "\n",
+                          DEVICE(s)->canonical_path, addr);
+            ret = 0;
+        }
+    }
+    trace_fsl_qspi_read(addr, size, ret);
+    return ret;
+}
+
+static void fsl_qspi_write(void *opaque, hwaddr addr, uint64_t val,
+                           unsigned int size)
+{
+    FslQSPIState *s = opaque;
+
+    trace_fsl_qspi_write(addr, size, val);
+
+    switch (addr) {
+    case A_MCR:
+        s->mcr = val;
+        if (FIELD_EX32(s->mcr, MCR, CLR_RXF_MASK)) {
+            memset(s->rxbuf, 0, FSL_QSPI_RXFIFO_SIZE);
+            s->rxlevel = 0;
+        }
+        if (FIELD_EX32(s->mcr, MCR, CLR_TXF_MASK)) {
+            memset(s->txbuf, 0, FSL_QSPI_TXFIFO_SIZE);
+            s->txlevel = 0;
+        }
+        break;
+    case A_IPCR:
+        if ((val >> 24) != 1 && (val >> 24) != 15) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "%s: LUT %" PRIu64 " is not modelled\n",
+                          __func__, val >> 24);
+        } else {
+            qemu_set_irq(s->cs_line, 0);
+            for (int lut_reg = 0; lut_reg < 4; lut_reg++) {
+                uint32_t *lut = (val >> 24) == 15 ? s->lut15 : s->lut1;
+                for (int slot = 0; slot < 2; slot++) {
+                    uint32_t lut_entry = (lut[lut_reg] >> (16 * slot)) & 0xffff;
+                    uint32_t inst = lut_entry >> 10;
+
+                    switch (inst) {
+                    case 1: /* CMD */
+                        ssi_transfer(s->spi, lut_entry & 0xff);
+                        break;
+                    case 2: /* ADDR */
+                        uint32_t read_addr = s->sfar - s->ahb_base;
+                        ssi_transfer(s->spi, (read_addr >> 16) & 0xff);
+                        ssi_transfer(s->spi, (read_addr >> 8) & 0xff);
+                        ssi_transfer(s->spi, read_addr & 0xff);
+                        break;
+                    case 3: /* DUMMY */
+                      for (uint32_t num_dummy = 0; num_dummy < (lut_reg & 0xff);
+                           num_dummy += 8)
+                        ssi_transfer(s->spi, 0);
+                      break;
+                    case 4: /* MODE */
+                        ssi_transfer(s->spi, lut_entry & 0xff);
+                        break;
+                    case 7: /* READ */
+                      uint32_t len = val & 0xffffff;
+                      if (len > sizeof(s->rxbuf)) {
+                        qemu_log_mask(LOG_GUEST_ERROR,
+                                      "%s: read length %u exceeds rxbuf size %zu\n",
+                                      __func__, len, sizeof(s->rxbuf));
+                        len = sizeof(s->rxbuf);
+                      }
+                      for (uint32_t num_bytes = 0;
+                           num_bytes < len;
+                           num_bytes++) {
+                        s->rxbuf[num_bytes] = ssi_transfer(s->spi, 0);
+                      }
+                      s->fr = FIELD_DP32(s->fr, FR, RBDF, 1);
+                      s->rxlevel = val & 0xffffff;
+                      break;
+                    case 8: /* WRITE */
+                      len = val & 0xffffff;
+                      if (len > s->txlevel) {
+                        qemu_log_mask(LOG_GUEST_ERROR,
+                                      "%s: write length %u exceeds txlevel %u\n",
+                                      __func__, len, s->txlevel);
+                        len = MIN(len, s->txlevel);
+                      }
+                      for (uint32_t num_bytes = 0;
+                           num_bytes < len;
+                           num_bytes++) {
+                        ssi_transfer(s->spi, s->txbuf[num_bytes]);
+                      }
+                      break;
+                    }
+                }
+            }
+            s->fr = FIELD_DP32(s->fr, FR, TFF_MASK, 1);
+            qemu_set_irq(s->cs_line, 1);
+            if (FIELD_EX32(s->rser, RSER, TFIE)) {
+                qemu_set_irq(s->irq, 1);
+            }
+        }
+        break;
+    case A_BFGENCR:
+        if ((val >> 12) != 1 && (val >> 12) != 15) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "%s: LUT %" PRIu64 " is not modelled\n",
+                          __func__, val >> 12);
+        } else {
+            for (int lut_reg = 0; lut_reg < 4; lut_reg++) {
+                uint32_t *lut = (val >> 12) == 15 ? s->lut15 : s->lut1;
+                for (int slot = 0; slot < 2; slot++) {
+                    uint32_t lut_entry = (lut[lut_reg] >> (16 * slot)) & 0xffff;
+                    uint32_t inst = lut_entry >> 10;
+
+                    switch (inst) {
+                    case 4: /* MODE */
+                        s->sfar = s->ahb_base +
+                                  ((s->sfar - s->ahb_base) << 8) +
+                                  (lut_entry & 0xff);
+                        break;
+                    }
+                }
+            }
+        }
+        break;
+    case A_SFAR:
+        s->sfar = val;
+        break;
+    case A_TBDR:
+        for (int idx = 0; idx < 4; idx++) {
+            if (s->txlevel >= FSL_QSPI_TXFIFO_SIZE) {
+                qemu_log_mask(LOG_GUEST_ERROR,
+                        "%s: TX FIFO full, dropping byte\n", __func__);
+                break;
+            }
+            s->txbuf[s->txlevel++] = val & 0xff;
+            val = val >> 8;
+        }
+        break;
+    case A_FR:
+        s->fr &= ~val;
+        if (FIELD_EX32(s->rser, RSER, TFIE)) {
+            qemu_set_irq(s->irq, 0);
+        }
+        break;
+    case A_RSER:
+        s->rser = val;
+        break;
+    case A_LUT1REG0:
+    case A_LUT1REG1:
+    case A_LUT1REG2:
+    case A_LUT1REG3:
+        s->lut1[(addr - A_LUT1REG0) >> 2] = val;
+        break;
+    case A_LUT15REG0:
+    case A_LUT15REG1:
+    case A_LUT15REG2:
+    case A_LUT15REG3:
+        s->lut15[(addr - A_LUT15REG0) >> 2] = val;
+        break;
+    default:
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: write to invalid offset 0x%" HWADDR_PRIx "\n",
+                      DEVICE(s)->canonical_path, addr);
+        break;
+    }
+}
+
+static const MemoryRegionOps fsl_qspi_ops = {
+    .read = fsl_qspi_read,
+    .write = fsl_qspi_write,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+        .unaligned = false,
+    },
+};
+
+static uint64_t fsl_qspi_ahb_read(void *opaque, hwaddr addr,
+                                  unsigned int size)
+{
+    FslQSPIState *s = opaque;
+    uint64_t ret = 0;
+
+    switch (addr) {
+    default:
+        addr += (s->sfar - s->ahb_base);
+        qemu_set_irq(s->cs_line, 0);
+        ssi_transfer(s->spi, 0x03);
+        ssi_transfer(s->spi, (addr >> 16) & 0xff);
+        ssi_transfer(s->spi, (addr >> 8) & 0xff);
+        ssi_transfer(s->spi, addr & 0xff);
+        for (uint32_t idx = 0; idx < size; idx += 1) {
+            ret |= (uint64_t)ssi_transfer(s->spi, 0) << (8 * idx);
+        }
+        qemu_set_irq(s->cs_line, 1);
+    }
+    trace_fsl_qspi_ahb_read(addr, size, ret);
+    return ret;
+}
+
+static const MemoryRegionOps fsl_qspi_ahb_ops = {
+    .read = fsl_qspi_ahb_read,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid = {
+        .min_access_size = 1,
+        .max_access_size = 8,
+        .unaligned = false,
+    },
+};
+
+static void fsl_qspi_enter_reset(Object *obj, ResetType type)
+{
+    FslQSPIState *s = FSL_QSPI(obj);
+
+    s->mcr = 0;
+    s->ipcr = 0;
+    s->sfar = 0;
+    s->fr = 0;
+    s->rser = 0;
+    memset(s->lut1, 0, 4 * sizeof(uint32_t));
+    memset(s->lut15, 0, 4 * sizeof(uint32_t));
+
+    memset(s->rxbuf, 0, FSL_QSPI_RXFIFO_SIZE);
+    s->rxlevel = 0;
+
+    memset(s->txbuf, 0, FSL_QSPI_TXFIFO_SIZE);
+    s->txlevel = 0;
+}
+
+static void fsl_qspi_realize(DeviceState *dev, Error **errp)
+{
+    FslQSPIState *s = FSL_QSPI(dev);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
+
+    s->spi = ssi_create_bus(dev, "ssi");
+    memory_region_init_io(&s->mmio, OBJECT(s), &fsl_qspi_ops, s,
+                          "fsl-qspi", 4 * KiB);
+    sysbus_init_mmio(sbd, &s->mmio);
+    memory_region_init_io(&s->ahb, OBJECT(s), &fsl_qspi_ahb_ops, s,
+                          "fsl-qspi-ahb", 0x8000000);
+    sysbus_init_mmio(sbd, &s->ahb);
+    sysbus_init_irq(sbd, &s->irq);
+    qdev_init_gpio_out_named(dev, &s->cs_line, "cs", 1);
+}
+
+static const Property fsl_qspi_properties[] = {
+    DEFINE_PROP_UINT32("ahb-base", FslQSPIState, ahb_base, 0xb8000000),
+};
+
+static void fsl_qspi_class_init(ObjectClass *klass, const void *data)
+{
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
+    DeviceClass *dc = DEVICE_CLASS(klass);
+
+    dc->desc = "Freescale QSPI controller";
+    dc->realize = fsl_qspi_realize;
+    device_class_set_props(dc, fsl_qspi_properties);
+    rc->phases.enter = fsl_qspi_enter_reset;
+}
+
+static const TypeInfo fsl_qspi_types[] = {
+    {
+        .name = TYPE_FSL_QSPI,
+        .parent = TYPE_SYS_BUS_DEVICE,
+        .instance_size = sizeof(FslQSPIState),
+        .class_init = fsl_qspi_class_init,
+    },
+};
+DEFINE_TYPES(fsl_qspi_types)
diff --git a/hw/ssi/meson.build b/hw/ssi/meson.build
index f334e48e2f..da3db773a5 100644
--- a/hw/ssi/meson.build
+++ b/hw/ssi/meson.build
@@ -13,3 +13,4 @@ system_ss.add(when: 'CONFIG_IMX_SPI', if_true: files('imx_spi.c'))
 system_ss.add(when: 'CONFIG_IBEX', if_true: files('ibex_spi_host.c'))
 system_ss.add(when: 'CONFIG_BCM2835_SPI', if_true: files('bcm2835_spi.c'))
 system_ss.add(when: 'CONFIG_PNV_SPI', if_true: files('pnv_spi.c'))
+system_ss.add(when: 'CONFIG_FSL_QSPI', if_true: files('fsl_qspi.c'))
diff --git a/hw/ssi/trace-events b/hw/ssi/trace-events
index b9d8648297..2df28411f6 100644
--- a/hw/ssi/trace-events
+++ b/hw/ssi/trace-events
@@ -62,3 +62,8 @@ allwinner_a10_spi_tx(uint8_t byte) "write 0x%02x"
 allwinner_a10_spi_rx(uint8_t byte) "read 0x%02x"
 allwinner_a10_spi_read(const char* regname, uint32_t value) "reg[%s] => 0x%08x"
 allwinner_a10_spi_write(const char* regname, uint32_t value) "reg[%s] <= 0x%08x"
+
+# fsl_qspi.c
+fsl_qspi_read(uint64_t offset, uint32_t size, uint64_t data) "offset 0x%" PRIx64 " size %u: data 0x%" PRIx64
+fsl_qspi_write(uint64_t offset, uint32_t size, uint64_t data) "offset 0x%" PRIx64 " size %u: data 0x%" PRIx64
+fsl_qspi_ahb_read(uint64_t offset, uint32_t size, uint64_t data) "offset 0x%" PRIx64 " size %u: data 0x%" PRIx64
diff --git a/include/hw/ssi/fsl_qspi.h b/include/hw/ssi/fsl_qspi.h
new file mode 100644
index 0000000000..7457a06520
--- /dev/null
+++ b/include/hw/ssi/fsl_qspi.h
@@ -0,0 +1,56 @@
+/*
+ * Freescale QSPI Controller
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Tenstorrent
+ * Authors: Anirudh Srinivasan
+ */
+
+#ifndef HW_SSI_FSL_QSPI_H
+#define HW_SSI_FSL_QSPI_H
+
+#include "hw/core/sysbus.h"
+#include "hw/ssi/ssi.h"
+#include "qom/object.h"
+
+#define TYPE_FSL_QSPI "fsl-qspi"
+OBJECT_DECLARE_SIMPLE_TYPE(FslQSPIState, FSL_QSPI)
+
+#define FSL_QSPI_TXFIFO_SIZE 256
+#define FSL_QSPI_RXFIFO_SIZE 128
+
+struct FslQSPIState {
+    /*< private >*/
+    SysBusDevice parent_obj;
+
+    /*< public >*/
+    MemoryRegion mmio;
+    MemoryRegion ahb;
+    SSIBus *spi;
+    qemu_irq irq;
+    qemu_irq cs_line;
+
+    uint32_t mcr;
+    uint32_t ipcr;
+    uint32_t sfar;
+    uint32_t fr;
+    uint32_t rser;
+
+    /*
+     * Only 2 LUTs are implemented
+     * Bootrom/U-Boot use LUT1, Linux uses LUT15
+     */
+    uint32_t lut1[4];
+    uint32_t lut15[4];
+
+    uint8_t rxbuf[FSL_QSPI_RXFIFO_SIZE];
+    uint32_t rxlevel;
+
+    uint8_t txbuf[FSL_QSPI_TXFIFO_SIZE];
+    uint32_t txlevel;
+
+    uint32_t ahb_base;
+};
+
+#endif /* HW_SSI_FSL_QSPI_H */

-- 
2.43.0


