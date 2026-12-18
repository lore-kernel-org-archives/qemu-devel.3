Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B57606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEOj3DL4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeV8z-0000UB-OZ; Fri, 18 Dec 2026 05:24:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lovemirae94@gmail.com>)
 id 1xeV8u-0000Pk-1h
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 05:24:52 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <lovemirae94@gmail.com>)
 id 1xeV8q-0001eU-AV
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 05:24:51 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so2210529c88.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797589485; x=1798194285; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3pBBHP0v+BlMgUUnFaZp0V8CpguK1zOKsxLxisWEDuc=;
 b=KEOj3DL4aZcx79e+HmY4xcQYZ9ybv9IUohTU+Kp4ypaRpamlQaSjIMIANi+4CtPAzz
 2caw+nPRglfmKbiZhv5Bt53HtxiTsvXOoWyyDerHQGTht/KsLase+ADm5kbCD/Mfm2Lp
 8BsG2HsA4vaG3wGj7B2lTU6JZR5axO3H15NNaT0DIK9ObHX1res3b0Sr3uGSBj/1FG4H
 taaSbLY9v3uXUwnAcb9C+Ih6h9Dota5wk9xpAaNIbiAS+ePA86dmQDavmrPZfjha/1Zq
 zuY/XxcHTMTu3KAl/625rYhFfJajvWmfeUFVx6Ohp2QxdNye/azgBp3Hi9rA5KxIfR8g
 WxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797589485; x=1798194285;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3pBBHP0v+BlMgUUnFaZp0V8CpguK1zOKsxLxisWEDuc=;
 b=alh0k05doZCHOjKGVn0W1sxfzRimD1q7P7MWW/pt+54YSm5mbwU3MGmQf/+dodpN+O
 Hqa1e0QWJJiiRmp01Tamu54GIKrrqYAEA4N4mrtOCb9ty07K86LfgFBmyKAuZfvSPWms
 6Xn+mvBlgZ4PBCAn1HpAWounkgwunBbDVT9d2xUppGrBvHHD+j3BTBa0dGWR0yIqxT1S
 L/w1VWqQTG8q9wBYXOQPm2C0jZvWl4M1vutWI0w1jWTCvZx3O0BQ2V2Xgd5/9CZOSITk
 1a0YA7HLSlMT7A8feTCBKlQ927eoCdltuyFcRXkK5mz1FKgBzaaoVOkCHdjWYzHXNI/v
 hdBg==
X-Gm-Message-State: AB4q+uFnM6/Mant+Ra5ulmB2WB9unrhYqbytFsbcYnUTkvhiSNRLpHzA
 w4jZ+41U3XXZo0AlRtMme+E+FN0/ySwjEaJeQom9kSAAMuGImoqqTKBbR6Ca8A8w
X-Gm-Gg: AZFdTZepCDhaGxtu2qQinMFbjF/owk/w+RNtMhkUgWw0acBNCAbqac04Q3Tx9o5nWIH
 uj+ae4nGPNB3e9ybEvud00HYfhH2FjgYId2ABe/muCeFOiTma7wLZ1HcF1FcXoxsgxa5tvVKR+I
 4uzq99HK5a9QrBBNT0sQrr2TA8CalHvX3nGjcNFkTzCn6SP6kS2ZJM8ivJOHn7tOtJp0+BxwGYC
 Dc1JBwSQOIGKUo/P1J3HkW+30QvclwB8B6jQIikIxVaOkH08TKMFz4joenVmh7H56U4VdjrgSF7
 NJRKW0SDwYs/EbP+e0xjJPaMs0CO23H7zkHcoznOkeDO+A/tEhuKiZF+pkmBAogKxIzEtkOZg7W
 R4LUScJtYRzk2asbRU7vHe0UZetUFdMh/f/MrssLKcjD5yx28KO6zn0udKisAPuoALddTCxSioY
 +suOnX4FEUmGJqSRD+DgsDGPE91bKwHpaqjuCMnWUcwYVJKp3gH9Jx1WjeekYJ1u/pAYnfJPmhM
 h5gy6bTSdzhru1HSVPJWUHWaHz/46dWX0vV68lExcZrahf9Q1w6RUtMiODyGBTVdC575UlFZOll
 CQ3IElAzaLQXtqRDPsqoXvsdy3IylEPSfVnvZgy7yr+4MVhFHMgkMqOrsruW
X-Received: by 2002:a05:7022:b053:10b0:1b7:8a24:edc5 with SMTP id
 a92af1059eb24-1bc08fa8642mr4870040c88.23.1797589484864; 
 Fri, 18 Dec 2026 02:24:44 -0800 (PST)
Received: from mrlim.localdomain ([220.118.50.121])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841c23f6sm25871278c88.11.2026.12.18.02.24.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:24:44 -0800 (PST)
From: Mirae Lim <lovemirae94@gmail.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org, linux-cxl@vger.kernel.org, junjie.cao@linux.dev,
 anisa.su@samsung.com, Mirae Lim <lovemirae94@gmail.com>
Subject: [PATCH v2] hw/cxl: reset the CXL Device DVSEC on Conventional Reset
Date: Fri, 18 Dec 2026 19:24:33 +0900
Message-Id: <20261218102433.262208-1-lovemirae94@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1230;
 envelope-from=lovemirae94@gmail.com; helo=mail-dl1-x1230.google.com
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

The guest-writable fields of the CXL Device DVSEC (CXL r4.0 Section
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

Lock is RWO (CXL r4.0 Table 8-1) and is cleared upon a Conventional
Reset (Section 8.1.3.6), so the reset runs after the RESET_TYPE_WAKEUP
early return.

Fixes: e1706ea83da0 ("hw/cxl/device: Add a memory device (8.2.8.5)")
Signed-off-by: Mirae Lim <lovemirae94@gmail.com>
---

Notes:
    v2:
    - Cite CXL r4.0 instead of r3.1 in the commit message and code
      comments.
    - Rebase onto master fed0d8d56b.  No code changes.
    
    v1: https://lore.kernel.org/qemu-devel/20261201115128.597068-1-lovemirae94@gmail.com/
    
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
index 1ff01121f8..eebab91e73 100644
--- a/hw/mem/cxl_type3.c
+++ b/hw/mem/cxl_type3.c
@@ -334,6 +334,13 @@ static void ct3d_config_write(PCIDevice *pci_dev, uint32_t addr, uint32_t val,
  */
 #define UI64_NULL ~(0ULL)
 
+/*
+ * Initial value of the CXL Device DVSEC Control register (CXL r4.0 Section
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
+     * Restore the guest-writable fields of the CXL Device DVSEC (CXL r4.0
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

base-commit: fed0d8d56bfb507efe66c757cd0b8e41dac3e61f
-- 
2.34.1


