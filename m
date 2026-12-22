Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7472D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYepOjjv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9R-0004lh-El; Mon, 21 Dec 2026 19:54:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo97-0004h8-7v
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:30 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo93-0000w0-Co
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:28 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so155604b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900864; x=1798505664; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zCU24fyZjIY/l9eJG8yn8GcO9seaTg3YfzyrS+7YVv4=;
 b=vYepOjjvp6pVn43fXXMWUkaZEGR2ftj/PHZkFfw7WkN4bcjCgvXWWtyTgIzywRkyAN
 hg2AmLAc9aysN0fFkW/sWq7P0j+LKaI/8skDMWwIhw82jwfuYErkE9JgXPOhhiWVJEim
 Lh9CIjYJZMqONt4KFnBrMqDXeZ7h9xkrORDoJLsqoV2k9e7Smx3aNxHb6R1+3xAiyKMt
 A0L7Bod/RBLmM0whvMNK7SHgZqrokn4Gp2fPRV6O+rZWQnXqmSqNViYIZV4mkuAn5ekF
 S5bL6KdpOx1931BIx6CC6qdINz1AeoHyQrjRQEkS/9F9paRZwy69k/XIlIkL0usywQih
 yhOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900864; x=1798505664;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zCU24fyZjIY/l9eJG8yn8GcO9seaTg3YfzyrS+7YVv4=;
 b=IHL9EapHekoucXWzARuVPTYUZkKdSqofsj/Df3wFKda2/8Lzkl+52IV2fc4QOO2m96
 o/Ldc9WE/4b6FUwhMdayxbQcrm37TtpOTSaPxwKGO6T9EDcGOGPc2bKAuAz9YvbUNPOn
 Y+KsAdX1JxdE3Fpl7eyoAflEOGjIt7OqbXY+Ha/h1HuseJQHF+j1tUCN1WBZylOfPRMl
 BMjhXagCpYx7MiPVsO1aAf3GO1h/G2yYnxtfUfWaFGVXpQqJi3o0NWyjV3pL0hBswaeE
 mKFjKQR6qBSrzvsRwjNFWW+yrrF5pnJXjaGh8oyrxkTw3lzRw8PnLjFq/0XD0938tmYT
 pvTg==
X-Gm-Message-State: AB4q+uF3NM+RWHf3KCUiRJUZdH/QRdQBODq1SgIjIFnAj+5GqS2ILdHI
 bjeHr2/2qiJaVSAbog5oUTQucJW/6EHU+gYWqqZzHFCsCNzCKoLhEln0pZwMlsuz
X-Gm-Gg: AZFdTZcaGssVOP8WJ0MxgZLLk8aupcWkeZ0kH6yb1bZ+r9H/1Aj3Fd3dUTWwGRRMcNz
 DUM+9gmDwt9jdiKIPhe781ZufOPUACZADAx9GPbVeptSBG96j6gggBiFNmnSY0kAc6g2PEfnzKL
 Y6SAnh1j5LdRvbBOHb04wjuLDy0W5sCELNFeQFcq7nLxglOsGGx+aiCz2PRMS7l4QkMY5ZssH5g
 JryPBGuD0kQYU9/ba8NHogO21cfW4T9ks6iQMVO+NP2OlYytYDaBaZuJNm+n5yUrtLdaT7wIrwv
 r5edpct3aL1hAmvrVcUBOj81FEBMb+gx6OPkviPKu5VTIEO1lBd277fppDXtYHRUt431e8biL3C
 8aEHi5+dje0hl9vZfLqpJoFm3znox0x6xgvsaF5uPTxuUdBXKIN/DhOdZ8rGRQgRbqMrRmjB/Dy
 pTI9xe+oD+3Da156nkpLVF6YSVQrNZ4aCt6eyp1S8vHdoBe4Ob64EcbI+blS/GYg5//TIZmz7Pq
 xmhEEeSMs0WazdJ3TkJ8L54Z2Dkdzyr0MEPKarX/wSqVLTTeGP6Nc9Ds9rId2eXSv3neDTbds5Q
 KOmGRHDpHkEdMCA1esqqk+bCYaNKNYrOWfrFP85n6tVXLdAmNx3791UHdvRqlfePELTY
X-Received: by 2002:a05:6a00:4c12:b0:8f2:3e79:758 with SMTP id
 d2e1a72fcca58-8f274da8e09mr304317b3a.45.1797900863925; 
 Mon, 21 Dec 2026 16:54:23 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:23 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 17/91] hw/riscv: share the PLIC interrupt cells between boards
Date: Tue, 22 Dec 2026 10:50:08 +1000
Message-ID: <20261222005122.284896-18-alistair.francis@wdc.com>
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

From: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>

virt and sifive_u now describe a hart's PLIC contexts with the same rule:
a machine context unless the hart runs under KVM, where there is no
M-mode, and a supervisor context if the hart has supervisor mode.
Writing that rule down twice is what let the virt device tree drift away
from riscv_plic_hart_config_string().

This makes the sifive_u device tree ask whether KVM is in use, which it
did not do before.  Its PLIC device already does, so the two now agree.

Signed-off-by: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <1fab0bc3d752c924f1c83f2a1f59cef0f520c62a.1792700406.git.ralf@vmexit.de>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 include/hw/riscv/fdt-common.h |  3 +++
 hw/riscv/fdt-common.c         | 18 ++++++++++++++++++
 hw/riscv/sifive_u.c           | 12 ++++--------
 hw/riscv/virt.c               | 16 ++++++----------
 4 files changed, 31 insertions(+), 18 deletions(-)

diff --git a/include/hw/riscv/fdt-common.h b/include/hw/riscv/fdt-common.h
index b3b14ada0aca..29bb49bc3954 100644
--- a/include/hw/riscv/fdt-common.h
+++ b/include/hw/riscv/fdt-common.h
@@ -91,6 +91,9 @@ void riscv_create_fdt_socket_cpu_sifive(void *fdt, char *clust_name,
                                         int socket_hartid_base,
                                         uint32_t *phandle,
                                         uint32_t *intc_phandles);
+/* Describe one hart's PLIC contexts, returns the number of cells written */
+uint32_t riscv_plic_hart_fdt_cells(uint32_t *cells, RISCVCPU *hart,
+                                   uint32_t intc_phandle, bool has_m_mode);
 void riscv_create_fdt_plic(void *fdt, hwaddr addr, uint64_t size,
                            uint32_t plic_phandle, uint32_t int_cells,
                            uint32_t addr_cells, uint32_t *plic_cells,
diff --git a/hw/riscv/fdt-common.c b/hw/riscv/fdt-common.c
index e90502b1bc65..0c2d159941b4 100644
--- a/hw/riscv/fdt-common.c
+++ b/hw/riscv/fdt-common.c
@@ -211,6 +211,24 @@ riscv_create_fdt_socket_cpu_sifive(void *fdt, char *clust_name,
                                    phandle, intc_phandles, false, false);
 }
 
+uint32_t riscv_plic_hart_fdt_cells(uint32_t *cells, RISCVCPU *hart,
+                                   uint32_t intc_phandle, bool has_m_mode)
+{
+    uint32_t len = 0;
+
+    if (has_m_mode) {
+        cells[len++] = cpu_to_be32(intc_phandle);
+        cells[len++] = cpu_to_be32(IRQ_M_EXT);
+    }
+
+    if (riscv_cpu_has_supervisor_mode(hart)) {
+        cells[len++] = cpu_to_be32(intc_phandle);
+        cells[len++] = cpu_to_be32(IRQ_S_EXT);
+    }
+
+    return len;
+}
+
 void riscv_create_fdt_plic(void *fdt, hwaddr addr, uint64_t size,
                            uint32_t plic_phandle, uint32_t int_cells,
                            uint32_t addr_cells, uint32_t *plic_cells,
diff --git a/hw/riscv/sifive_u.c b/hw/riscv/sifive_u.c
index 8f50c67a14a5..be194f8aec0a 100644
--- a/hw/riscv/sifive_u.c
+++ b/hw/riscv/sifive_u.c
@@ -58,6 +58,7 @@
 #include "chardev/char.h"
 #include "net/eth.h"
 #include "system/device_tree.h"
+#include "system/kvm.h"
 #include "system/runstate.h"
 #include "system/system.h"
 
@@ -201,14 +202,9 @@ static void create_fdt(SiFiveUState *s, const MemMapEntry *memmap,
     for (cpu = 0; cpu < ms->smp.cpus; cpu++) {
         /* cpu 0 is the management hart that does not have S-mode */
         hart = cpu ? &s->soc.u_cpus.harts[cpu - 1] : &s->soc.e_cpus.harts[0];
-
-        cells[cells_length++] = cpu_to_be32(intc_phandles[cpu]);
-        cells[cells_length++] = cpu_to_be32(IRQ_M_EXT);
-
-        if (riscv_cpu_has_supervisor_mode(hart)) {
-            cells[cells_length++] = cpu_to_be32(intc_phandles[cpu]);
-            cells[cells_length++] = cpu_to_be32(IRQ_S_EXT);
-        }
+        cells_length += riscv_plic_hart_fdt_cells(&cells[cells_length], hart,
+                                                  intc_phandles[cpu],
+                                                  !kvm_enabled());
     }
 
     riscv_create_fdt_plic(fdt, memmap[SIFIVE_U_DEV_PLIC].base,
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index 01058ab425fb..019a6acabd2f 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -158,24 +158,20 @@ static void create_fdt_socket_plic(RISCVVirtState *s,
     unsigned long plic_addr = s->memmap[VIRT_PLIC].base +
                               (s->memmap[VIRT_PLIC].size * socket);
     bool numa_enabled = riscv_numa_enabled(MACHINE(s));
+    bool has_m_mode = !kvm_enabled();
     uint32_t cells_length;
 
     plic_name = g_strdup_printf("/soc/interrupt-controller@%lx", plic_addr);
 
     plic_cells = g_new0(uint32_t,
-                        s->soc[socket].num_harts * (kvm_enabled() ? 2 : 4));
+                        s->soc[socket].num_harts * (has_m_mode ? 4 : 2));
     cells_length = 0;
 
     for (cpu = 0; cpu < s->soc[socket].num_harts; cpu++) {
-        if (!kvm_enabled()) {
-            plic_cells[cells_length++] = cpu_to_be32(intc_phandles[cpu]);
-            plic_cells[cells_length++] = cpu_to_be32(IRQ_M_EXT);
-        }
-
-        if (riscv_cpu_has_supervisor_mode(&s->soc[socket].harts[cpu])) {
-            plic_cells[cells_length++] = cpu_to_be32(intc_phandles[cpu]);
-            plic_cells[cells_length++] = cpu_to_be32(IRQ_S_EXT);
-        }
+        cells_length += riscv_plic_hart_fdt_cells(&plic_cells[cells_length],
+                                                  &s->soc[socket].harts[cpu],
+                                                  intc_phandles[cpu],
+                                                  has_m_mode);
     }
 
     plic_phandles[socket] = (*phandle)++;
-- 
2.56.1


