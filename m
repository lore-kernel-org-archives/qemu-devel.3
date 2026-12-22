Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD418606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SP+mOg9Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAr-00081c-4C; Mon, 21 Dec 2026 19:56:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAL-0005lS-Og
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:47 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAJ-0000Ct-5D
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:45 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e9cec84da4so189856b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900937; x=1798505737; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8Ou0dNSUqTjFcPxR0dPj2tFTDdLi91utKOJ+KVRAn9M=;
 b=SP+mOg9YYJjqDF7kl4Wj5BwGQNONseZalrRW19mGt6lO6F51finNmBu7ElC9MPhy4q
 3CCUMP8IID8Nk+jGH/71n8kz56ZyLvl9ye8lH+3JZ4z++E+6e6ev8kPEjdN6UTgVzC8i
 eNwVMH4Ogre1177ENIuiCiE0RagLI6jPJQ1sLhuFz9gh6HvufM0kTD2XCTIsE4O5vqcs
 XwGNAI9CRVa+s7H/vksJaiNae3DK5hU53bTCw1cA9po6iKoTh50UGFBKZ7BDMjo0dTfF
 gMzAH2VMiZGCRDimIuowo73vm7Le0RwdRDtTQ3r+jtsPqf+4Z/+ueY5Ot1rocNJTg8m+
 l4Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900937; x=1798505737;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8Ou0dNSUqTjFcPxR0dPj2tFTDdLi91utKOJ+KVRAn9M=;
 b=J9djI575I0Ggc+vPwi3rqMbX77imuGcmfRGp7cmqiexvlt1by75XPYbtbu+XuKzH35
 6hnUkmvUhOrimuPFr9AKe7Gf0CcASFbDu7K2r9E6ZR15avxy529geOvuKIHr82rBFaj8
 n8JjNbhtYvtOxv/KVrnOhbTm1hVIJ2Zm6dqdK5olYPYJU2BmLLA3rjFjxQwYfrTn4Qcw
 RtSLF/CWPfh3RteAShjHEFQIoK8BvH+WqWuFo9JypOQkVAv/qmSAxr+sWNHPKbAKRRMs
 eY2xDB2ypOGo1bM5R4YCalsmXZyx8bB+egHl4WQLqKjRNvvIWK1ehVluz61yxFVdRgU/
 tg1w==
X-Gm-Message-State: AB4q+uFgVZjeNGH0QlhStrwXI73XDbplDwDeOV74jpdP/kfFWRGNypRS
 pkHurXhfiltVErRuCeU5i9jbvGmqexy6uJmn15T5dV2Tuw5DaqdK1RPdOBaoqB1l
X-Gm-Gg: AZFdTZf1XPinrE9SKreLonHUEj70Khfgb+ywPleAbRMcKaBvtxOiaLigVcFfFu4SSst
 IRZKx6BeGfuR3lCxNXps5MAIMifMaAU3KOSGysUFJu7uUjJ0QZlgAPyypeGpJ36QJhgmELLlnA3
 g9J0Y5JuoyBCKbJmEtwqDMaLUW+//y66s+4Wji0N3TNqJ0nKd40580VonZ0x8gQ+7qpqOFmQs8X
 Q7L0yfS2L1ALjApIuzQVvyoGssGq7qd+kjKOwc6CszxfDEAosIvkV7RGwMSk0cqs97hJllXuqeE
 A2xv4HQ/0EeFV/xJyxMwLELQXvmrahDgG3yN5ybTaLT0WYxKTqrTLfGYOnHF7xjECpjGyqmFX4B
 MBC2zMxMzOTkSuuu9WU7Mv2sXqNcLXK/Bf6++IndWDT8fGfTuV5pRI5RmYgkbdY3eUO5Hvsih2i
 nI25Muzb+dNC6LQ8FZbBADHRaToZ7gpuRvjBXdYuQL1n0YD3+PpKw/MWiNqZV3OOa1pwZr9erL+
 nR96jG4cL196mZL5m9S+m7HfsBUbzHSj6n1XDtly1cNI3PITA7yyTJPEMRg4qXY0Dh4w4nGnn/a
 L9wwUfKBOEyGpJSnJNA4LEB01Z1YWs5IGnjAwIwWR4HZLOBOt0XBdFNcO/Qyfx5nKRgs
X-Received: by 2002:a05:6a00:3cc6:b0:8e2:37b3:cb5 with SMTP id
 d2e1a72fcca58-8f274c092dfmr337655b3a.4.1797900937165; 
 Mon, 21 Dec 2026 16:55:37 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:36 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: BillXiang <xiangwencheng@lanxincomputing.com>,
 Nutty Liu <nutty.liu@hotmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 42/91] hw/intc/aplic: Fix msicfgaddrH in split mode
Date: Tue, 22 Dec 2026 10:50:33 +1000
Message-ID: <20261222005122.284896-43-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x431.google.com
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

From: BillXiang <xiangwencheng@lanxincomputing.com>

Add hart_bits and guest_bits to msicfgaddrH in KVM irqchip
split mode.
Also remove the redundant left shift when loading
kvm_msicfgaddrH in riscv_aplic_msi_send().

Rationale:
static void riscv_aplic_msi_send(RISCVAPLICState *aplic,
                                  uint32_t hart_idx, uint32_t guest_idx,
                                  uint32_t eiid)
{
     uint64_t addr;
     MemTxResult result;
     RISCVAPLICState *aplic_m;
     uint32_t lhxs, lhxw, hhxs, hhxw, group_idx, msicfgaddr, msicfgaddrH;

     ...

     if (aplic->kvm_splitmode) {
         msicfgaddr = aplic->kvm_msicfgaddr;
1.        msicfgaddrH = ((uint64_t)aplic->kvm_msicfgaddrH << 32);
     }
     ...

     lhxs = (msicfgaddrH >> APLIC_xMSICFGADDRH_LHXS_SHIFT) &
             APLIC_xMSICFGADDRH_LHXS_MASK;
     lhxw = (msicfgaddrH >> APLIC_xMSICFGADDRH_LHXW_SHIFT) &
             APLIC_xMSICFGADDRH_LHXW_MASK;
     hhxs = (msicfgaddrH >> APLIC_xMSICFGADDRH_HHXS_SHIFT) &
             APLIC_xMSICFGADDRH_HHXS_MASK;
     hhxw = (msicfgaddrH >> APLIC_xMSICFGADDRH_HHXW_SHIFT) &
             APLIC_xMSICFGADDRH_HHXW_MASK;
     ...

     group_idx = hart_idx >> lhxw;

     addr = msicfgaddr;
2.    addr |= ((uint64_t)(msicfgaddrH & APLIC_xMSICFGADDRH_BAPPN_MASK))
<< 32;
     addr |= ((uint64_t)(group_idx &
APLIC_xMSICFGADDR_PPN_HHX_MASK(hhxw))) <<
              APLIC_xMSICFGADDR_PPN_HHX_SHIFT(hhxs);
3.    addr |= ((uint64_t)(hart_idx &
APLIC_xMSICFGADDR_PPN_LHX_MASK(lhxw))) <<
              APLIC_xMSICFGADDR_PPN_LHX_SHIFT(lhxs);
4.    addr |= (uint64_t)(guest_idx & APLIC_xMSICFGADDR_PPN_HART(lhxs));
     addr <<= APLIC_xMSICFGADDR_PPN_SHIFT;
     ...
}

Since msicfgaddrH is left-shifted at (2), the left shift at (1) is
redundant.

At (3) and (4), hart_idx and guest_idx are masked/shifted using lhxw and
lhxs, which are extracted from the LHXW/LHXS fields of msicfgaddrH.
However, riscv_aplic_set_kvm_msicfgaddr() did not program the LHXW/LHXS
fields into kvm_msicfgaddrH, so lhxs/lhxw always read as zero, and the
hart/guest idxs were never encoded into the MSI address. Fix this by
programming hart_bits (LHXW) and guest_bits (LHXS) into kvm_msicfgaddrH
in riscv_aplic_set_kvm_msicfgaddr().

Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Signed-off-by: BillXiang <xiangwencheng@lanxincomputing.com>
Message-ID: <20261111062823.328813-1-xiangwencheng@lanxincomputing.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 include/hw/intc/riscv_aplic.h |  3 ++-
 hw/intc/riscv_aplic.c         | 16 ++++++++++++----
 hw/riscv/aia.c                |  6 +++++-
 3 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/include/hw/intc/riscv_aplic.h b/include/hw/intc/riscv_aplic.h
index de0fed474856..19344ca5b07a 100644
--- a/include/hw/intc/riscv_aplic.h
+++ b/include/hw/intc/riscv_aplic.h
@@ -82,7 +82,8 @@ struct RISCVAPLICState {
 void riscv_aplic_add_child(DeviceState *parent, DeviceState *child);
 bool riscv_is_kvm_aia_aplic_imsic(bool msimode);
 bool riscv_use_emulated_aplic(bool msimode);
-void riscv_aplic_set_kvm_msicfgaddr(RISCVAPLICState *aplic, hwaddr addr);
+void riscv_aplic_set_kvm_msicfgaddr(RISCVAPLICState *aplic, hwaddr addr,
+                                    uint32_t hart_bits, uint32_t guest_bits);
 
 DeviceState *riscv_aplic_create(MemoryRegion *container,
     hwaddr addr, hwaddr size, uint32_t hartid_base, uint32_t num_harts,
diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
index af350fa39b7e..3b513491086e 100644
--- a/hw/intc/riscv_aplic.c
+++ b/hw/intc/riscv_aplic.c
@@ -182,8 +182,12 @@ bool riscv_use_emulated_aplic(bool msimode)
     return kvm_kernel_irqchip_split();
 }
 
-void riscv_aplic_set_kvm_msicfgaddr(RISCVAPLICState *aplic, hwaddr addr)
+void riscv_aplic_set_kvm_msicfgaddr(RISCVAPLICState *aplic, hwaddr addr,
+                                    uint32_t hart_bits, uint32_t guest_bits)
 {
+    assert(hart_bits  <= APLIC_xMSICFGADDRH_LHXW_MASK);
+    assert(guest_bits <= APLIC_xMSICFGADDRH_LHXS_MASK);
+
     if (!kvm_enabled()) {
         return;
     }
@@ -191,8 +195,12 @@ void riscv_aplic_set_kvm_msicfgaddr(RISCVAPLICState *aplic, hwaddr addr)
     if (riscv_use_emulated_aplic(aplic->msimode)) {
         addr >>= APLIC_xMSICFGADDR_PPN_SHIFT;
         aplic->kvm_msicfgaddr = extract64(addr, 0, 32);
-        aplic->kvm_msicfgaddrH = extract64(addr, 32, 32) &
-                                 APLIC_MMSICFGADDRH_VALID_MASK;
+        aplic->kvm_msicfgaddrH =
+            ((hart_bits & APLIC_xMSICFGADDRH_LHXW_MASK) <<
+             APLIC_xMSICFGADDRH_LHXW_SHIFT) |
+            ((guest_bits & APLIC_xMSICFGADDRH_LHXS_MASK) <<
+             APLIC_xMSICFGADDRH_LHXS_SHIFT) |
+            (extract64(addr, 32, 32) & APLIC_xMSICFGADDRH_BAPPN_MASK);
     }
 }
 
@@ -404,7 +412,7 @@ static void riscv_aplic_msi_send(RISCVAPLICState *aplic,
 
     if (aplic->kvm_splitmode) {
         msicfgaddr = aplic->kvm_msicfgaddr;
-        msicfgaddrH = ((uint64_t)aplic->kvm_msicfgaddrH << 32);
+        msicfgaddrH = aplic->kvm_msicfgaddrH;
     } else {
         msicfgaddr = aplic_m->mmsicfgaddr;
         msicfgaddrH = aplic_m->mmsicfgaddrH;
diff --git a/hw/riscv/aia.c b/hw/riscv/aia.c
index 4463ea2be887..d33c97d0479b 100644
--- a/hw/riscv/aia.c
+++ b/hw/riscv/aia.c
@@ -27,6 +27,7 @@ DeviceState *riscv_create_aia(MemoryRegion *container,
 {
     int i;
     hwaddr addr = 0;
+    uint32_t hart_bits, guest_bits;
     DeviceState *aplic_s_dev = NULL;
     DeviceState *aplic_m_dev = NULL;
 
@@ -82,7 +83,10 @@ DeviceState *riscv_create_aia(MemoryRegion *container,
                                  msimode, false, aplic_m_dev);
 
     if (kvm_enabled() && msimode) {
-        riscv_aplic_set_kvm_msicfgaddr(RISCV_APLIC(aplic_s_dev), addr);
+        hart_bits = imsic_num_bits(hart_count);
+        guest_bits = imsic_num_bits(aia_guests + 1);
+        riscv_aplic_set_kvm_msicfgaddr(RISCV_APLIC(aplic_s_dev), addr,
+                                    hart_bits, guest_bits);
     }
 
     return kvm_enabled() ? aplic_s_dev : aplic_m_dev;
-- 
2.56.1


