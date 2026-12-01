Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2605B606A329
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAKvlspn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYODK-0005Tn-C6; Tue, 01 Dec 2026 08:48:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lovemirae94@gmail.com>)
 id 1xYMOc-0005QV-HS
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:51:43 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <lovemirae94@gmail.com>)
 id 1xYMOa-0007I9-1G
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:51:42 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso6024708b3a.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796125897; x=1796730697; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OHaVkA6uHLcJmGKg/7LpT00iqjPLT2ecF3q2Qt+e+6g=;
 b=jAKvlspnBSSI3vSa1s+s96A9O3TnzFTzqz5fcUSo+WDy9eU6HgVRfRPkjHWk7OsATX
 x5YKLEgaYXNl5ZeUeSPClVZdA3ETh0QLmZ7MbAVsiifFlZ43p44+njPHxld6DgEoJVWD
 Qhiu0ABEXhA3dBN66rEnFET81H5CPJg3pE1gHcC3HkbM8QIZDy25EwBsJuoc6sSUz4aE
 CZPJm9RKkjec3AwNvmsc20HLfRqXExq8pFNRKez2L0ZReEgA+n7rr4mB9xgNpe7fVNEA
 NtrqVPeWIj6f5YL96B3T43yGZP9iec2YFApSvDBmrdp1dIIKsRNlHpBZ5hotoNPnzsVA
 QOsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796125897; x=1796730697;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OHaVkA6uHLcJmGKg/7LpT00iqjPLT2ecF3q2Qt+e+6g=;
 b=ReX1jdJsNq7LuJD9MizCFuGJ2Yso0PR7MVs/US6E8TAAsY3D/mnT2axVH1DstzTqt+
 +gEZwCpd80KossIAS3gHlTn+LYLQxptbe7+FJbYzB2yIMJ00DrI8pSf5bXbHjt+cGdPC
 Mlhhqwi247prCp7mXANAxPUKyTeUGPGRxVgiYCnYs3/QgAjJPxXbGlSa7PyxxmwIs3mW
 DPIpOBniwKmL+wZEvQTS02JwgQQD1ATqDWTYAFho3Jk9vZYEQYmq/z+JD/eq084Az3eY
 4khgmFZV0xPnwtUDJxujLYe8TDWyJNoLhrCrSrrWvBhjPc7OiirGlEQ+OtG8r2igkvU5
 FFrA==
X-Gm-Message-State: APuU4Z+osuSttHONR/ccVS1S7+9BJfDegAH39JPZk/RVsQ1aqEgUpcrj
 2pVbpX5LWbxgiwfSgdJDTduOtCVNjePBRrIAp7AyifIzxxPnLv2y4GGMpH2gVHo2
X-Gm-Gg: AZFdTZckutT9tsWMi9XIhBwpOJVqVpWPnI2Cumm2Ots3h08hnbyVfg41DGRdxgmmqxX
 /Yhl9B0jZQhhUYqE7Uvd6QuXuEsDjZgghw43lPyRgy/myYkMhqfLBQ6X1yBAR5Jlipd2kj+EY8i
 4v7EQXdRrlHQVNyKr5cqXVgWBHuBxRJOzAZwqIskM2uCkIpJ+x0CXOkbwmpX6ls1xnzubcfC36+
 oUiIKYtbz5zAt8wLehFUPyCtx7GPTiA5UAvqlZJCQ+EXN7b9Iwpts8B/mCp4tce/uegxGfdMCQk
 Gi2Lj5Er8m/P3UEcd6F40csSQpCduc7qsG7E0cwSyq/IIcIbHCq3VQeaKF9BQXlp3dlK1C1NlG5
 GpTDShP6hQzZv5pbaAiDmvkwW1S2cBtYX6jR6M7GHP+f3BX87ef5DA8zcTE366iRXgOpzaGIWAv
 C/TuBNjnrwFiW6/jAm9zIT/Tk9+Tem42xq4agPpy5IDvVrqP9Q5kzj4AJPVwcQN+Ewrw864bSp3
 1CCaR0VOKnHkvoy1tM+5MUs7yakHJURRuHbAq9vIsa6gC/SPcNg7yagyaBJYOE+1WJft1SScPkR
 V/LNJ2+IATwgGem0gUs6CDeUq4LUqz2rjuFE31WQjs0E+8rVbo8TxBP2jp18
X-Received: by 2002:a05:6a21:e083:b0:3dd:a196:ffcf with SMTP id
 adf61e73a8af0-4014e25b74dmr29433937637.31.1796125897310; 
 Tue, 01 Dec 2026 03:51:37 -0800 (PST)
Received: from mrlim.localdomain ([220.118.50.121])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87285c272sm20076157b3a.19.2026.12.01.03.51.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:51:36 -0800 (PST)
From: Mirae Lim <lovemirae94@gmail.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org, linux-cxl@vger.kernel.org, junjie.cao@linux.dev,
 anisa.su@samsung.com, Mirae Lim <lovemirae94@gmail.com>
Subject: [PATCH] hw/cxl: reset the CXL Device DVSEC on Conventional Reset
Date: Tue,  1 Dec 2026 20:51:28 +0900
Message-Id: <20261201115128.597068-1-lovemirae94@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=lovemirae94@gmail.com; helo=mail-pf1-x431.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 08:48:08 -0500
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The guest-writable fields of the CXL Device DVSEC (CXL r3.1 Section
8.1.3) keep the values written by the previous guest across a system
reset or Secondary Bus Reset.

Linux writes only Mem_Enable in the DVSEC Control register.  On the
first boot Mem_Enable is 0, so Linux enables HDM decoding and sets
Mem_Enable to 1.  After a reboot Mem_Enable is still 1, so Linux takes
the device to be already configured through the DVSEC Range registers
and checks that those ranges fall inside a CFMWS.  Range Base is 0,
which is outside every CFMWS, and the endpoint fails to probe:

  cxl_pci 0000:0d:00.0: Range register decodes outside platform defined CXL ranges.
  cxl_mem mem0: endpoint2 failed probe

Restore Control to its initial value in ct3d_reset_hold(), which
clears Mem_Enable.  Control2, Lock and the Range 1/2 Base registers
are also guest-writable (cxl_component_create_dvsec() gives them a
write mask), so reset them to 0 along with it.  The DVSEC location
comes from the range recorded when the DVSEC was created
(cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]) and the field offsets from
CXLDVSECDevice, so nothing depends on the current config space layout.
Only these fields are written; the DVSEC header and the capability
chain are left intact.  Rebuilding the DVSEC instead, as Li Zhijian's
2024 patch for this problem did, rewrites the extended capability next
pointer and drops the CDAT DOE capability that follows it.

The initial Control value is shared with build_dvsecs() through
CXL_DEVICE_DVSEC_CTRL_RESET.

Lock is RWO (CXL r3.1 Table 8-1) and is cleared upon a Conventional
Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
early return.

Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
---

Notes:
    Earlier attempt by Li Zhijian (2024).  v2 was dropped from the CXL tree
    because it broke the CDAT DOE:
      v1: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1034316.html
      v2: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1035281.html
      dropped from tree: https://www.mail-archive.com/qemu-devel@nongnu.org/msg1059233.html
    
    Testing:
    - Reproduced the endpoint2 probe failure on v11.2.0-rc2 without this
      patch.
    - With this patch, 3 guest reboots and a system_reset all pass.
    - Checked the five reset fields directly with setpci.
    - Also checked with sn= set, where the CXL Device DVSEC is at 0x10c.
    - Setting Secondary Bus Reset in the root port's Bridge Control
      register restores the five fields as well.
    - cxl-test passes.
    
    Not covered:
    - Root port, USP and DSP DVSECs are not handled.
    - RWL behaviour (fields becoming read-only once Lock is set) is not
      implemented.

 hw/mem/cxl_type3.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/hw/mem/cxl_type3.c b/hw/mem/cxl_type3.c
index 1ff01121f8..82a7a72d6e 100644
--- a/hw/mem/cxl_type3.c
+++ b/hw/mem/cxl_type3.c
@@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
  */
 #define UI64_NULL ~(0ULL)
 
+/*
+ * Initial value of the CXL Device DVSEC Control register (CXL r3.1 Section
+ * 8.1.3.2), used both when the DVSEC is built and when it is reset.
+ * Only IO_Enable is set.
+ */
+#define CXL_DEVICE_DVSEC_CTRL_RESET 0x2
+
 static void build_dvsecs(CXLType3Dev *ct3d)
 {
     CXLComponentState *cxl_cstate = &ct3d->cxl_cstate;
@@ -371,7 +378,7 @@ static void build_dvsecs(CXLType3Dev *ct3d)
 
     dvsec = (uint8_t *)&(CXLDVSECDevice){
         .cap = 0x1e,
-        .ctrl = 0x2,
+        .ctrl = CXL_DEVICE_DVSEC_CTRL_RESET,
         .status2 = 0x2,
         .range1_size_hi = range1_size_hi,
         .range1_size_lo = range1_size_lo,
@@ -1343,6 +1350,7 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
     CXLType3Class *cvc = CXL_TYPE3_GET_CLASS(obj);
     uint32_t *reg_state = ct3d->cxl_cstate.crb.cache_mem_registers;
     uint32_t *write_msk = ct3d->cxl_cstate.crb.cache_mem_regs_write_mask;
+    uint8_t *dvsec;
 
     if (cvc->parent_phases.hold) {
         cvc->parent_phases.hold(obj, type);
@@ -1382,6 +1390,26 @@ static void ct3d_reset_hold(Object *obj, ResetType type)
         return;
     }
 
+    /*
+     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r3.1
+     * Section 8.1.3) to their initial values, so that a guest booting after
+     * the reset does not find the Control, Lock and Range Base values left
+     * by the previous one.  Lock is RWO and must only be cleared by a
+     * Conventional Reset, hence this placement after the wakeup check.
+     * The header, Capability, Status and Range Size fields are read-only
+     * or device-defined and are left as they are.
+     */
+    dvsec = PCI_DEVICE(obj)->config +
+            range_lob(&ct3d->cxl_cstate.dvsecs[PCIE_CXL_DEVICE_DVSEC]);
+    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl),
+                 CXL_DEVICE_DVSEC_CTRL_RESET);
+    pci_set_word(dvsec + offsetof(CXLDVSECDevice, ctrl2), 0);
+    pci_set_word(dvsec + offsetof(CXLDVSECDevice, lock), 0);
+    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_hi), 0);
+    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range1_base_lo), 0);
+    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_hi), 0);
+    pci_set_long(dvsec + offsetof(CXLDVSECDevice, range2_base_lo), 0);
+
     cxl_discard_all_event_records(&ct3d->cxl_dstate);
     for (int i = 0; i < CXL_EVENT_TYPE_MAX; i++) {
         ct3d->cxl_dstate.event_logs[i].irq_enabled = false;

base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
-- 
2.34.1


