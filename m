Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87157606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jWgcX0xT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I4r7mZgM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xazBz-0001Tb-Lr; Tue, 08 Dec 2026 12:41:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xazBe-0001S0-2R
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:41:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xazBb-0002NQ-EM
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:41:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796751665;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type;
 bh=27PqAbHO8uZuFuZyYCNuyRFXd1SincD1L2P7w+L46Dk=;
 b=jWgcX0xTEgeDGs9XbUDSE1J71c7ZBw5pQy7lqNOvfmO7MIHLlYsr5t+iASAhVp0jG9idyF
 nXY39OGd51mWtBxeH9lNgv629aEfalq7F9/EZQk/U6kD31wEUMe/do23DbPZwiddAOcGsb
 t74OmZi9CVorqrycb4beNBe6VFb4yOA=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-335-s5ufySRnN2-6ZE4hbDNXgg-1; Tue, 8 Dec 2026 17:41:03 +0000
X-MC-Unique: s5ufySRnN2-6ZE4hbDNXgg-1
X-Mimecast-MFC-AGG-ID: s5ufySRnN2-6ZE4hbDNXgg_1796751662
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bc070a980bso6066435e9.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 09:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796751662; x=1797356462; darn=nongnu.org;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=27PqAbHO8uZuFuZyYCNuyRFXd1SincD1L2P7w+L46Dk=;
 b=I4r7mZgM8kOwxU7qaU/LW6EzxgVMNJ3PtL7GcheFbTMAfW+2UR9Jw8QQHD5+h5h65c
 5qwVq5w4l1gw2VToBWeNerQsbdAAOJzGHA4dEPvqtzY9SBOPT2ReEq1RteGbWdruW0hb
 7a7jKoYeUmarZngJwWKRChZtowoEGJqoduDjkp5NPhkBNm2QeNWI5SorEJ2Hr3jTpj6c
 ZAaXLwdYgKb7VUe+TJ5VM06tkrUWlpfKM0Jq/drfqCHmNeIki8RRIQB1cxfvolnhcic7
 cPm7/GfBN/wLeCdeVB5u5RH47Bws/DsU1SqWkBHSfni2KinhqNZ0omQFxVmSOdLByhgS
 X3Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796751662; x=1797356462;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=27PqAbHO8uZuFuZyYCNuyRFXd1SincD1L2P7w+L46Dk=;
 b=GHX3xQcqIerToYjAqXCrhgzWVi0pw6ZntuYW4xvGMO61myZXDo72hcChSaUGql3bh6
 KGiaobYn1XLwz4T/s5wx3voViMI1JgXZFjtsezdyVATUac0H1YmV89/bl+N38pbLnlAL
 QfWLLupoyDcbNrzI9iQD2aLNlxIaNaOA0RV5Ny8QU4Cay/wZyHzz+uwzE0ai75gCSFw9
 0x0GhN9WjQqc0+kzGYHNwmshrDM9s2W27o9eAFLpz6P8bzKUpHL/HxY3RgI7eNthaqfI
 ukILh2e3N6rJOodwBBkcKeTJDf2Y9+576fA8gcXbUp3xjexgjPYk2fUrTWsJyGq6LM+V
 kmoA==
X-Gm-Message-State: APuU4Z8cNDW17QsmXq58XbSZJRvl+b8kUhdNUH9twcOlaune7An58d6N
 SkcQNndjCtzMdb3bCGpk6nX0saQizQ+TcxvSBhxpikmXGd08MCCJvnHDZqIRcRnmiA0jjmUYVCW
 o+b4+LR40wWWopi2pLRIxZgXGnhC+QwoYQPKOD/KmM3vOkXr+5r/UwfvU2/62Qr3SYqEpl9OhZt
 e+l6z2snfByGbG7ZbwZIHBEDUkyou4gtvdOA==
X-Gm-Gg: AZFdTZd0sZLuYeMxxAmpZp5B6fpESzTW713azpAUW1kdtk9zTK9rx4zPxpV7d4WiuTQ
 cyqquseIC895FP56OggzKWXQvVanN8TY0mUwF7x2NtiLAIIMYc6Z518t8Ba3Wmw3l64mVR6ulOd
 hx5zyNN/cqRY0nM/rbqaFOhL2dZUXbP3CMKTN0ZN9vYEmC656sDztEjXaMZQGeX0+fBjvJO8UT7
 qctCK58F31Jl3NJRL9F1Afg34bIYPujK0nCeeE5cNL9rNmQpjLZYxcNwE0M5+fHUUPLXZr7WvwH
 1JdIAbQ3y4/OJ80CZFS1nzkhTKxbyuBql0dPNDPuTjajB6gs0g7ziMBynVZuMAtHYhMFzm+HTaD
 sRt+gNUV7bqfr8v/2CgqUkMqukdvkEaIaigILulmw
X-Received: by 2002:a05:600c:a116:b0:4a2:392:9de2 with SMTP id
 5b1f17b1804b1-4bc0ed59f0emr325485e9.28.1796751661607; 
 Tue, 08 Dec 2026 09:41:01 -0800 (PST)
X-Received: by 2002:a05:600c:a116:b0:4a2:392:9de2 with SMTP id
 5b1f17b1804b1-4bc0ed59f0emr324975e9.28.1796751660836; 
 Tue, 08 Dec 2026 09:41:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298adfc2sm413607f8f.48.2026.12.08.09.40.59
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 09:40:59 -0800 (PST)
Date: Tue, 8 Dec 2026 12:40:58 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: qemu-devel@nongnu.org
Subject: [PATCH] pcie: block DMA access to ECAM
Message-ID: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-24.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCIe devices normally should not be able to target the ECAM with DMA:
the PCI express spec says things like (emphasis mine):
    For those systems that implement the ECAM, the PCI Express Host
    Bridge is required to translate the memory-mapped PCI Express
    Configuration Space *accesses from the host processor* to PCI Express
    configuration transactions.

But in QEMU, the ECAM is just MMIO, and QEMU is using same access rules
for devices as for the CPU (esp when no IOMMU).  Thus, any device that
can issue a memory access can corrupt PCI config, triggering things like
reset,hotplug etc which we never envisioned to be device-triggerable.

To fix, add is_dma flag to MemTxAttrs, make DMA helpers set it, and
make ECAM reject it.  This way, device accesses to ECAM fail like they
do on real hardware.

Fixes: a9f49946113 ("pcie_host: pcie_host: introduce pcie_host to handle MMIO for pcie extended config space")
Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4895
Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5140
CVE: CVE-2026-144214
AI-used-for: code
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 include/exec/memattrs.h | 2 ++
 include/system/dma.h    | 1 +
 hw/pci/pcie_host.c      | 8 ++++++++
 3 files changed, 11 insertions(+)

diff --git a/include/exec/memattrs.h b/include/exec/memattrs.h
index 52ee9552491..7692986924d 100644
--- a/include/exec/memattrs.h
+++ b/include/exec/memattrs.h
@@ -48,6 +48,8 @@ typedef struct MemTxAttrs {
     unsigned int debug:1;
     /* Requester ID (for MSI for example) */
     unsigned int requester_id:16;
+    /* Access by device DMA (as opposed to by a CPU) */
+    unsigned int is_dma:1;
 
     /*
      * PID (PCI PASID) support: Limited to 8 bits process identifier.
diff --git a/include/system/dma.h b/include/system/dma.h
index 82e7ad54374..e35136ce475 100644
--- a/include/system/dma.h
+++ b/include/system/dma.h
@@ -84,6 +84,7 @@ static inline MemTxResult dma_memory_rw_relaxed(AddressSpace *as,
                                                 DMADirection dir,
                                                 MemTxAttrs attrs)
 {
+    attrs.is_dma = 1;
     return address_space_rw(as, addr, attrs,
                             buf, len, dir == DMA_DIRECTION_FROM_DEVICE);
 }
diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
index 3717e1a0861..035833f57c3 100644
--- a/hw/pci/pcie_host.c
+++ b/hw/pci/pcie_host.c
@@ -67,10 +67,18 @@ static uint64_t pcie_mmcfg_data_read(void *opaque,
     return pci_host_config_read_common(pci_dev, addr, limit, len);
 }
 
+static bool pcie_mmcfg_accepts(void *opaque, hwaddr addr,
+                                     unsigned size, bool is_write,
+                                     MemTxAttrs attrs)
+{
+    return !attrs.is_dma;
+}
+
 static const MemoryRegionOps pcie_mmcfg_ops = {
     .read = pcie_mmcfg_data_read,
     .write = pcie_mmcfg_data_write,
     .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid.accepts = pcie_mmcfg_accepts,
 };
 
 static void pcie_host_init(Object *obj)
-- 
MST

