Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FF9606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=Ko/91+tK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSnN-00067j-04; Tue, 15 Dec 2026 08:42:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=80296138a=pszucs@amazon.de>)
 id 1xdSdl-0003Qn-Ih
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:32:26 -0500
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com
 ([50.112.246.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=80296138a=pszucs@amazon.de>)
 id 1xdSdj-0004Wc-6N
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:32:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
 t=1797341543; x=1828877543;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=g6vHf4Hu7w6v7VaVqbD9DHdtXw7/tibHTLLbvskfJag=;
 b=Ko/91+tKNd7dIllmp2wx9Zi1VFY1g1EgBlD/CTomvVVubLiMOG8f4kJB
 e+uWi3dqYWjj3umU42hynoiGd1RB+ZHSzh8Mb1pgYa0s+XvyDeFK0+TJY
 ePDlqIMEWnwNmWEwXQEBYT3D1zTh6CJCZZ2o8GV+soOwOq5Bao/JOiqLt
 ozDsvq08ZVC5C+c6GZHfIAvO4Jl97y3Y1f/gVzYLftwZIxWLzYZS/aAxT
 Sdjvx3tMa7+seXcq6nmbijPCNMGkEt7h3Fg6Ml94I3wbmZOqVE8+Zc5se
 L1k+eQzF2KZK8rMh+gtBvyZlv4nesubMWe0QD9FcAcYNobg0TB7BOtJ1T A==;
X-CSE-ConnectionGUID: ez7HMNsqRYGSm1N3Uyc6dQ==
X-CSE-MsgGUID: ORhZS8XPTjWbPW2NR+42aQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794873600"; d="scan'208";a="36830560"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO
 smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
 by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 13:32:15 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:20030]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525]
 with esmtp (Farcaster)
 id f13ae0c0-e8d5-4576-98c7-0a74c9e802a5; Tue, 15 Dec 2026 13:32:15 +0000 (UTC)
X-Farcaster-Flow-ID: f13ae0c0-e8d5-4576-98c7-0a74c9e802a5
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 13:32:14 +0000
Received: from dev-dsk-pszucs-1a-51daa337.eu-west-1.amazon.com (10.253.86.170)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP
 Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 15 Dec 2026 13:32:13 +0000
From: Peter Winkler <pszucs@amazon.de>
To: <qemu-devel@nongnu.org>
CC: <nh-open-source@amazon.com>, Peter Winkler <pszucs@amazon.com>, "Alejandro
 Jimenez" <alejandro.j.jimenez@oracle.com>, Sairaj Kodilkar
 <sarunkod@amd.com>, "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH] hw/i386/amd_iommu: Trace the device table entry on
 INVALIDATE_DEVTAB_ENTRY
Date: Tue, 15 Dec 2026 13:31:37 +0000
Message-ID: <20261215133137.74654-1-pszucs@amazon.de>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Received-SPF: pass client-ip=50.112.246.219;
 envelope-from=prvs=80296138a=pszucs@amazon.de;
 helo=pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com
X-Spam_score_int: -58
X-Spam_score: -5.9
X-Spam_bar: -----
X-Spam_report: (-5.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, T_SPF_PERMERROR=0.01,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:42:08 -0500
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Winkler <pszucs@amazon.com>

The amdvi_devtab_inval trace event names the device whose entry the
guest invalidated, but not what the entry now says. This makes it hard
to see which domain and page table the guest kernel moves a device to,
or whether the device is left without translation in between.

Add amdvi_devtab_inval_dte, which logs the V and TV bits, domain ID,
paging mode and page table root of the entry. The entry is only read
while the event is enabled. It is read directly rather than through
amdvi_get_dte(). That function writes an event to the guest event log
and may raise an interrupt when the entry cannot be read or is invalid,
and enabling a trace event must not change what the guest sees.

AI-used-for: code
Signed-off-by: Peter Winkler <pszucs@amazon.com>
---
 hw/i386/amd_iommu.c  | 21 +++++++++++++++++++++
 hw/i386/trace-events |  1 +
 2 files changed, 22 insertions(+)

diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
index be4b9b28ef..6448ea5d78 100644
--- a/hw/i386/amd_iommu.c
+++ b/hw/i386/amd_iommu.c
@@ -1311,6 +1311,27 @@ static void amdvi_inval_devtab_entry(AMDVIState *s, uint64_t *cmd)
     if (s->dma_remap) {
         amdvi_update_addr_translation_mode(s, devid);
     }
+
+    if (trace_event_get_state_backends(TRACE_AMDVI_DEVTAB_INVAL_DTE)) {
+        uint64_t dte[AMDVI_DEVTAB_ENTRY_SIZE / sizeof(uint64_t)];
+        uint32_t offset = devid * AMDVI_DEVTAB_ENTRY_SIZE;
+        uint64_t dte0, dte1;
+
+        if (dma_memory_read(&address_space_memory, s->devtab + offset, dte,
+                            sizeof(dte), MEMTXATTRS_UNSPECIFIED)) {
+            trace_amdvi_dte_get_fail(s->devtab, offset);
+            return;
+        }
+        dte0 = le64_to_cpu(dte[0]);
+        dte1 = le64_to_cpu(dte[1]);
+        trace_amdvi_devtab_inval_dte(PCI_BUS_NUM(devid), PCI_SLOT(devid),
+                                     PCI_FUNC(devid),
+                                     dte0 & AMDVI_DEV_VALID,
+                                     dte0 & AMDVI_DEV_TRANSLATION_VALID,
+                                     dte1 & AMDVI_DEV_DOMID_ID_MASK,
+                                     get_pte_translation_mode(dte0),
+                                     dte0 & AMDVI_DEV_PT_ROOT_MASK);
+    }
 }
 
 static void amdvi_complete_ppr(AMDVIState *s, uint64_t *cmd)
diff --git a/hw/i386/trace-events b/hw/i386/trace-events
index 3337a7e19c..55b253b4fd 100644
--- a/hw/i386/trace-events
+++ b/hw/i386/trace-events
@@ -97,6 +97,7 @@ amdvi_pages_inval(uint16_t domid) "AMD-Vi pages for domain 0x%"PRIx16 " invalida
 amdvi_all_inval(void) "Invalidation of all AMD-Vi cache requested "
 amdvi_ppr_exec(void) "Execution of PPR queue requested "
 amdvi_devtab_inval(uint8_t bus, uint8_t slot, uint8_t func) "device table entry for devid: %02x:%02x.%x invalidated"
+amdvi_devtab_inval_dte(uint8_t bus, uint8_t slot, uint8_t func, bool v, bool tv, uint16_t domid, uint8_t mode, uint64_t root) "devid: %02x:%02x.%x V %d TV %d domid 0x%"PRIx16" mode %u root 0x%"PRIx64
 amdvi_completion_wait(uint64_t addr, uint64_t data) "completion wait requested with store address 0x%"PRIx64" and store data 0x%"PRIx64
 amdvi_control_status(uint64_t val) "MMIO_STATUS state 0x%"PRIx64
 amdvi_iotlb_reset(void) "IOTLB exceed size limit - reset "
-- 
2.47.3


