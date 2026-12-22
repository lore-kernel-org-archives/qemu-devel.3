Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5FF606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izGpJBl4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAX-00069G-CD; Mon, 21 Dec 2026 19:55:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9R-0004la-9w
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:49 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9P-0001z6-Hu
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:49 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8e9fb9ca464so119672b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900886; x=1798505686; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E+0zbevW51vytN/u2w1jJEGDdVZXEJ+by6L0UMgHKPY=;
 b=izGpJBl4FsQ3oAP5PaVMHMa3O7FsGYo4hBdnSi007ouEVnuDyjXgMG6VyuerNJxOuK
 ou+BfaiIsa3qtk/aSnIlubGpW6eO0jUnydaluaztgsYSLrhi5UXEsp2ay2UaTOgXytzQ
 EToZ6jNlTQ8fEr7U9cUp6a8eJP/Jm9ODd0mvSkJR5AcMwoYKFSSTAqfD+Ezgj4a2L0nb
 jGKhvlHz0WyU3SH/v6+47+9/dUuZ/5FxhXHsZdi9PPaowxXiulygr5oTc0pGQ495HS46
 kpuAVwziEVzpIShAsLZ0436t/lbouBez6UmOiki3YgxobLksE9tRqkyIjDuZoQCZQ6lb
 85Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900886; x=1798505686;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E+0zbevW51vytN/u2w1jJEGDdVZXEJ+by6L0UMgHKPY=;
 b=voUqCv4c9OtB8vkCfMQFQYNi0QLClJ7XxYKZHLjUyfaEV7Wwzm9xNPK6kDK6RLx3DT
 5YyXuACHmTuGkIN9pENSsHXc+dbd/UfW7sJo2vfmkTUCK6SIQnsgROhybr2d15tudbXF
 s1jJRFidceBL8zuN3wzbURkg+dOgg7RipU4tXo486ruKYRZiYucrnjcWVFtQtQG5s0WQ
 z1kLAtxA319RXn4CRk8x0M8qT/tjv1f481c+3vFDbPRRLDPuZlyzgRal7xoc/q+YYpuF
 9ypr+5uDm6ZtCLsLE6SKk/ky9l/r2m+nhPk+yA/PG0cDC8sZ0Cpn5lbpiRJSzqWJVpYF
 8vpQ==
X-Gm-Message-State: AB4q+uFohmG+tTglO66Hu1vBzduM2FeQ5v89O4+D2scekfX0DJATSKCR
 MQUx5EKhPQ9WoBIOpzxZy8enxEM9PS8BDDAwwN25wz85EkPkdiJNH/XJEw4cgCJH
X-Gm-Gg: AZFdTZfrmt71K3t0MFGwarxTx8Y4/MyhCzkAavzOWuyhaIwpd0oja1o12wJsaiGV/xd
 6LLp9eih3peMZmJqZ4QNqdtpnl8xRn6CII4wwdjUTAgzg19xYQ6z3QuO4QnB2A1Ufo8MPPRSG5N
 59VLOCq9r0Xu8gJsjtkIL8bzWfaImcV+4ZGDn5taCeiwP3hK7Up4f5QJJRspA2Q2bQQkxappdHT
 6teXxV4zSFwPH9rY8E8cRsnRncOzIf32Y3MCZ9eBB/DL27XGu+2jVkPf8ve77awA/oAWA1iDgJh
 9g+7u03cAiEX6/P84gjU9aAOhNYtuGQ39ddfIKWWmeYMB4XjUDFwrmeon9eID+60skD9tguhY3B
 KlhqRNKgt2tJmA0mULZrXkS2fE2N4ID3EWIdQWsZMEyUd1u3lFo1OY3U96CVyJP2Op2mWXqMqyz
 CPxu8FFbR40YxOZBuxnQPPzvABREVwthaw8d+S9KPfluzaGxiz+XCdurnSVd6vaiEPae7Sec3hv
 bwaQe7UmnAaQIHETGLgM5j18M+2suVRNiBuTORYZmbhzageiaLEJmL8dzxqaT6nf9FttkFcfyP4
 VlNIz4hC89akNkndeqvTqavCsWkuF/LpAQTOmzixhxuNjSQw4v+Iv4HBTjsbsV/DBLmh
X-Received: by 2002:a05:6a00:1703:b0:8a0:2580:c43f with SMTP id
 d2e1a72fcca58-8f274d806f8mr363380b3a.20.1797900886237; 
 Mon, 21 Dec 2026 16:54:46 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:45 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Tan Chi <tanchi25@mails.ucas.ac.cn>, Nutty Liu <nutty.liu@hotmail.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 24/91] target/riscv/kvm: Translate MSI addresses through the
 IOMMU
Date: Tue, 22 Dec 2026 10:50:15 +1000
Message-ID: <20261222005122.284896-25-alistair.francis@wdc.com>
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

From: Tan Chi <tanchi25@mails.ucas.ac.cn>

KVM irqfd bypasses the PCI device's IOMMU AddressSpace, so MSI
addresses requiring translation may fail to reach the guest IMSIC.

Translate MSI addresses through the device's IOMMU AddressSpace when
setting up KVM routes. Only direct mappings to an IMSIC MemoryRegion
are installed in KVM routes.

Other IOMMU MSI remapping forms are not converted to KVM routes and
continue to use the existing userspace MSI delivery path.

Select PCI for RISCV64 KVM builds, as QEMU currently enables the
RISC-V KVM target only for riscv64-softmmu builds and the MSI route
fixup requires PCI support. Also trace translation failures to help
diagnose route setup failures.

Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261028140122.1560-1-tanchi25@mails.ucas.ac.cn>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/kvm/kvm-cpu.c | 54 ++++++++++++++++++++++++++++++++++++++
 target/riscv/Kconfig       |  2 ++
 target/riscv/trace-events  |  4 +++
 3 files changed, 60 insertions(+)

diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index 5de996e7b152..786a78012e60 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -1654,6 +1654,60 @@ int kvm_arch_release_virq_post(int virq)
 int kvm_arch_fixup_msi_route(struct kvm_irq_routing_entry *route,
                              uint64_t address, uint32_t data, PCIDevice *dev)
 {
+    AddressSpace *as;
+    hwaddr xlat, translated;
+    MemoryRegionSection section;
+    MemoryRegion *mr;
+    Object *owner;
+
+    if (!dev) {
+        return 0;
+    }
+
+    as = pci_device_iommu_address_space(dev);
+    if (as == &address_space_memory) {
+        return 0;
+    }
+
+    RCU_READ_LOCK_GUARD();
+
+    mr = address_space_translate(as, address, &xlat, NULL, true,
+                                 MEMTXATTRS_UNSPECIFIED);
+
+    if (!mr) {
+        trace_kvm_riscv_fixup_msi_route_failed(address,
+                                               "address translation failed",
+                                               "none");
+        return 1;
+    }
+
+    /*
+     * Only direct IMSIC writes can be represented by a KVM MSI route.
+     * MSI page-table translations instead target the RISC-V IOMMU trap
+     * region, which requires further BASIC/MRIF processing.
+     */
+    owner = memory_region_owner(mr);
+    if (!owner || !object_dynamic_cast(owner, TYPE_RISCV_IMSIC)) {
+        trace_kvm_riscv_fixup_msi_route_failed(address,
+                                               "non-IMSIC target",
+                                               memory_region_name(mr));
+        return 1;
+    }
+
+    section = memory_region_find(mr, xlat, 1);
+    if (!section.mr) {
+        trace_kvm_riscv_fixup_msi_route_failed(address,
+                                               "memory region lookup failed",
+                                               memory_region_name(mr));
+        return 1;
+    }
+
+    translated = section.offset_within_address_space;
+    memory_region_unref(section.mr);
+
+    route->u.msi.address_lo = translated;
+    route->u.msi.address_hi = translated >> 32;
+    trace_kvm_riscv_fixup_msi_route_translated(address, translated);
     return 0;
 }
 
diff --git a/target/riscv/Kconfig b/target/riscv/Kconfig
index 11bc09b4146b..0cf2c8e1c41c 100644
--- a/target/riscv/Kconfig
+++ b/target/riscv/Kconfig
@@ -7,3 +7,5 @@ config RISCV64
     bool
     select ARM_COMPATIBLE_SEMIHOSTING if TCG
     select DEVICE_TREE # needed by boot.c
+    # kvm_arch_fixup_msi_route() needs to access PCIDevice
+    select PCI if KVM
diff --git a/target/riscv/trace-events b/target/riscv/trace-events
index 93837f82a191..50980c031d13 100644
--- a/target/riscv/trace-events
+++ b/target/riscv/trace-events
@@ -12,3 +12,7 @@ mseccfg_csr_write(uint64_t mhartid, uint64_t val) "hart %" PRIu64 ": write msecc
 
 # op_helper.c
 riscv_exception(uint32_t exception, const char *desc, uint64_t epc) "%u (%s) on epc 0x%"PRIx64""
+
+# kvm-cpu.c
+kvm_riscv_fixup_msi_route_translated(uint64_t iova, uint64_t gpa) "MSI iova = 0x%"PRIx64" is translated into 0x%"PRIx64
+kvm_riscv_fixup_msi_route_failed(uint64_t iova, const char *reason, const char *region) "MSI iova = 0x%"PRIx64" failed: %s (region=%s)"
-- 
2.56.1


