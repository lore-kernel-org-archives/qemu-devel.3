Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E585606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i7NCo33W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSLl-0006Fq-37; Tue, 15 Dec 2026 08:13:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xdSLh-00063A-Km; Tue, 15 Dec 2026 08:13:45 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xdSLd-0002si-R0; Tue, 15 Dec 2026 08:13:45 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD0A8v3134661; Tue, 15 Dec 2026 13:13:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=XQalIuD7WyDxPoY43
 R1RO54AoRG6MxOrCwFLB86oFGk=; b=i7NCo33WXSSj5FJC5rBhp7p/6BV8jAyXf
 9gv/IB7lZolk115DY7pvAsx3AanJXRfFwyBUJQo74yntvT/9WWboM2wIu9UnGJtz
 YsyZDortzaoqSyq43a6cTrl+8eux3wZYg2zsoIa0DQf21u6R8VdfYJxWVyN8Uusq
 uojHIbkMTrVUMTqaQKZF4OVsPvicYSba21zlMvtF8oU1XHDXVKzfc7Q1zSG8bR1b
 xLVxGMeHx2jKmVO3XVD1q34wccsoBfMGVNPQBereWD7Dqn+1hf/sm3xX6gSBzpZ8
 rTEd77Z1xuC8prMEIv7Bch0IEsmq1urCM/JAFvH1NVq4NIm/WmBUg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemfew0-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 13:13:38 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD4pnl3615577; Tue, 15 Dec 2026 13:13:37 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h1duu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 13:13:37 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BFDDaIg32572078
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Dec 2026 13:13:36 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7B5A758062;
 Tue, 15 Dec 2026 13:13:36 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CAEE65805E;
 Tue, 15 Dec 2026 13:13:30 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.124.218.234])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 15 Dec 2026 13:13:30 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, sbhat@linux.ibm.com,
 mahesh@linux.ibm.com, sourabhjain@linux.ibm.com, adityag@linux.ibm.com,
 npiggin@gmail.com, harshpb@linux.ibm.com, alex@shazbot.org,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
Subject: [PATCH v4 1/2] vfio/pci: Add persistent BAR mmap blocking helper
Date: Tue, 15 Dec 2026 18:42:47 +0530
Message-ID: <20261215131248.80076-2-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131248.80076-1-nnmlinux@linux.ibm.com>
References: <20261215131248.80076-1-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX7ML8vClpYMpf
 gZ+zl5lZX6WgIDQo6NSP+gfa6SVAHg+IRHQkDpsDELQGLYss8z8QBlRHAh2642/H/RWjruCln7M
 5hHaa1aRkICh0T2XODy1Qs2n0ewu9js=
X-Proofpoint-GUID: px3XKsNMgqHHFIJwVPd_vapxY1L_FsJc
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b213d03 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=rG-UVZN6froun8Nsr7gA:9
X-Proofpoint-ORIG-GUID: jWq-YD-bUb85bczaHZal9d23EionUOnZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MSBTYWx0ZWRfX7Ftu5DVIszgO
 yLJujMWUSXthpy3RHKPyumlTmogE41iWF2UOQkJ2VGXNUaWvLeGx7S1d8Yjo6quThChy6Oz9+xD
 Z2ZLwdiuvCnXmRvmhtIrCJLMkF0HN9uSY+dCVU5z0KdgfFHMx0rAS5DBVYGGCoOMOWGea4aoFCQ
 0x859AWdG40x0wDSHOgKyupnppK4FQWlIcZ8JgmJTih7fsBUprs1fRz7I2t0Y47u/sHmu7N5YY5
 rc33dmThE9wTh2zWtP8+kcVtsy9LHsfIv9T8xt4SsoMMGg1JbW9LkpZVtH2cGH1eBs7R5LhROe4
 Z54dfgfTLbz0Jt3ljPVTpQ9XrY9grPGGXGZdawXm06svKjK1cOC8ESPwpMkOnX/yiw+K0CWb74H
 ZYwDh6lgzcGJACXZ0qRfL6aKbL8MJAyX42CxYpNaKtkHN7HN4iVW+elIpB9PosjwuCV1AoZYRgy
 jpw8LOdWWO+LssOxc4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150051
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some platform recovery flows need to stop using direct mmap-backed BAR
subregions after a device reset. Disabling the subregions once is not
sufficient because the VFIO INTx mmap timer and interrupt-mode
transitions can later call vfio_mmap_set_enabled() to re-enable them.
Furthermore, merely disabling the subregions leaves the underlying
host mappings alive in QEMU's address space.

Add a reusable vfio_region_unmap() helper to remove the mmap-backed
MemoryRegions and release the underlying host mappings of a VFIORegion.

Add a generic per-device mmap_blocked state and vfio_pci_mmap_block().
Once a device is blocked, attempts to re-enable its direct BAR mmap
subregions are ignored. The helper also cancels any pending INTx mmap
re-enable timer and releases all currently mapped BAR subregions via
vfio_region_unmap().

The parent VFIO MemoryRegion remains intact, allowing BAR accesses to
continue through vfio_region_read()/vfio_region_write() using
pread()/pwrite() on the VFIO device fd, subject to the device's access
state. The helper contains no platform-specific recovery policy;
callers decide when direct mmap access needs to remain blocked.

The block is intentionally persistent for the lifetime of the VFIO
device object. No unblock operation is provided until a safe mechanism
for re-establishing direct BAR mappings following recovery has been
established.

Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 hw/vfio/pci.c         | 63 +++++++++++++++++++++++++++++++++++++++++++
 hw/vfio/pci.h         |  7 +++++
 hw/vfio/region.c      | 15 +++++++++++
 hw/vfio/vfio-region.h |  1 +
 4 files changed, 86 insertions(+)

diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
index cb7cc011fc..2c32f031bc 100644
--- a/hw/vfio/pci.c
+++ b/hw/vfio/pci.c
@@ -1949,11 +1949,74 @@ static void vfio_mmap_set_enabled(VFIOPCIDevice *vdev, bool enabled)
 {
     int i;
 
+    /*
+     * Some recovery flows require direct BAR mmap to remain disabled
+     * after a device reset.  Honour mmap_blocked so that INTx timer
+     * callbacks and interrupt-mode transitions cannot re-enable
+     * the direct mmap subregions once the device has been blocked.
+     */
+    if (vdev->mmap_blocked) {
+        return;
+    }
+
     for (i = 0; i < PCI_ROM_SLOT; i++) {
         vfio_region_mmaps_set_enabled(&vdev->bars[i].region, enabled);
     }
 }
 
+/**
+ * vfio_pci_mmap_block - Persistently block direct BAR mmap access
+ * @vdev: the VFIO PCI device
+ *
+ * Some recovery flows cannot safely resume direct BAR mmap access using
+ * mappings that were established before the device was reset.  Once the
+ * device is blocked, keep accesses on the VFIO region read/write path
+ * rather than allowing later interrupt-mode or timer activity to restore
+ * the direct mmap subregions.
+ *
+ * This helper:
+ *   1. Sets mmap_blocked so that no subsequent interrupt-mode
+ *      transition or INTx mmap timer callback can re-enable direct
+ *      BAR mmap access.
+ *   2. Cancels any pending INTx mmap re-enable timer.
+ *   3. Unmaps all currently active BAR mmap subregions.
+ *
+ * The parent slow-path VFIO MemoryRegion remains enabled, so BAR
+ * accesses continue via vfio_region_read()/vfio_region_write() which
+ * use pread()/pwrite() on the VFIO device fd.  This is slower than
+ * the direct mmap path but remains available while mmap is blocked.
+ *
+ * The flag is intentionally not cleared by this helper.  Blocking is
+ * persistent for the lifetime of the VFIO device object unless a future
+ * change introduces an explicit, proven-safe unblock operation.
+ *
+ * The function is idempotent.
+ */
+void vfio_pci_mmap_block(VFIOPCIDevice *vdev)
+{
+    int i;
+
+    if (vdev->mmap_blocked) {
+        return;
+    }
+
+    vdev->mmap_blocked = true;
+
+    /*
+     * Cancel any pending INTx mmap re-enable timer.  Without this the
+     * timer could still fire and call vfio_mmap_set_enabled() with
+     * enabled=true.  That would be blocked by the flag above, but
+     * cancelling it avoids the unnecessary wakeup.
+     */
+    if (vdev->intx.mmap_timer) {
+        timer_del(vdev->intx.mmap_timer);
+    }
+
+    for (i = 0; i < PCI_ROM_SLOT; i++) {
+        vfio_region_unmap(&vdev->bars[i].region);
+    }
+}
+
 static void vfio_bar_prepare(VFIOPCIDevice *vdev, int nr)
 {
     VFIOBAR *bar = &vdev->bars[nr];
diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
index 7ff52e9a52..d4c3c9eeae 100644
--- a/hw/vfio/pci.h
+++ b/hw/vfio/pci.h
@@ -187,6 +187,12 @@ struct VFIOPCIDevice {
     bool defer_kvm_irq_routing;
     bool clear_parent_atomics_on_exit;
     bool skip_vsc_check;
+    /*
+     * Block direct BAR mmap subregions for the lifetime of this
+     * VFIO device.  Calls that would re-enable mmap are ignored
+     * while this flag is set.
+     */
+    bool mmap_blocked;
     uint16_t vpasid_cap_offset;
     OnOffAuto ats;
     VFIODisplay *dpy;
@@ -243,6 +249,7 @@ bool vfio_populate_vga(VFIOPCIDevice *vdev, Error **errp);
 /* BARs */
 void vfio_pci_bars_exit(VFIOPCIDevice *vdev);
 void vfio_sub_page_bar_update_mappings(VFIOPCIDevice *vdev);
+void vfio_pci_mmap_block(VFIOPCIDevice *vdev);
 
 /* Capabilities */
 bool vfio_pci_add_capabilities(VFIOPCIDevice *vdev, Error **errp);
diff --git a/hw/vfio/region.c b/hw/vfio/region.c
index 8de26f3d9b..3832984668 100644
--- a/hw/vfio/region.c
+++ b/hw/vfio/region.c
@@ -536,6 +536,21 @@ void vfio_region_finalize(VFIORegion *region)
     region->nr = 0;
 }
 
+void vfio_region_unmap(VFIORegion *region)
+{
+    int i;
+
+    if (!region->mem) {
+        return;
+    }
+
+    for (i = 0; i < region->nr_mmaps; i++) {
+        if (region->mmaps[i].mmap) {
+            vfio_subregion_unmap(region, i);
+        }
+    }
+}
+
 void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled)
 {
     int i;
diff --git a/hw/vfio/vfio-region.h b/hw/vfio/vfio-region.h
index abcfbacfff..8705c41c68 100644
--- a/hw/vfio/vfio-region.h
+++ b/hw/vfio/vfio-region.h
@@ -42,6 +42,7 @@ uint64_t vfio_region_read(void *opaque,
 int vfio_region_setup(Object *obj, VFIODevice *vbasedev, VFIORegion *region,
                       int index, const char *name, Error **errp);
 int vfio_region_mmap(VFIORegion *region);
+void vfio_region_unmap(VFIORegion *region);
 void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled);
 void vfio_region_exit(VFIORegion *region);
 void vfio_region_finalize(VFIORegion *region);
-- 
2.54.0


