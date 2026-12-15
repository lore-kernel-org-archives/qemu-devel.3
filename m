Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3205A606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:56:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdPFy-0003Tt-Fv; Tue, 15 Dec 2026 04:55:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xdPFv-0003TR-L6; Tue, 15 Dec 2026 04:55:35 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xdPFs-0008BS-Am; Tue, 15 Dec 2026 04:55:35 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwBHvN2PDiFrP8BpAg--.40272S2; 
 Tue, 15 Dec 2026 17:55:27 +0800 (CST)
Received: from phytium.com.cn (unknown [218.76.62.144])
 by mail (Coremail) with SMTP id AQAAf8Dwn3OJDiFr1vwIAQ--.62198S3;
 Tue, 15 Dec 2026 17:55:22 +0800 (CST)
From: Tao Tang <tangtao1634@phytium.com.cn>
To: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>, "Michael S . Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Tao Tang <tangtao1634@phytium.com.cn>
Subject: [PATCH v7 00/28] hw/arm/smmuv3: Support Secure state for SMMUv3
Date: Tue, 15 Dec 2026 17:55:17 +0800
Message-Id: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8Dwn3OJDiFr1vwIAQ--.62198S3
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAKBWsgQ8kDJgAGss
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW3JF47Xw47ur1kCFyxGFW8Xrb_yoW7WrWfpa
 yfXws8KrW5Ca4xZ3yxua1xZa45Wa1kXa1jqrnrGryrZw1jyry3Xr42yw15KryDCFW5Jw43
 u3Z7Wan7ur1Ut3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
 UUUUU
Received-SPF: pass client-ip=162.243.164.118;
 envelope-from=tangtao1634@phytium.com.cn;
 helo=zg8tmtyylji0my4xnjqumte4.icoremail.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Thanks to everyone who reviewed v6 [1].

I've sent the CMD_ATC_INV and register access changes from v6
(patches 20-25) as a separate series [2]. Please apply these 28
patches on top of that series.

Based-on: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>

This series adds the Secure programming interface and Secure Stage 1
translation to the SMMUv3 model. Secure Stage 2 is not implemented.
Secure STEs that enable Stage 2 are rejected with C_BAD_STE.

I'd appreciate feedback from the PCI maintainers on the sec-sid
property (patch 21) and on how to validate devices registered before
an IOMMU is attached (patch 22).

Commits layout:
---------------
1. (#21-22, hw/pci only) Add a PCIDevice "sec-sid" property and validate
   existing devices when attaching an IOMMU.
2. (#1-2, #26-28) Register banks, secure-impl and migration.
3. (#3-8, #12, #23-25) Introduce SEC_SID through caches, notifiers,
   and helpers.
4. (#9-11) Page table walk related updates (e.g. NSCFG/PTE helpers).
5. (#13-17) EVTQ/CMDQ handling and invalidation paths.
6. (#18-20) MMIO/register access checks, IRQ routing and S_INIT.

Changes since v6
----------------
- Decode SSec only for commands that define it. Use the same Stage 2
  capability check for VMID tagging and matching.
- Require an explicit Secure transaction to access Secure registers.
  Simplify IRQ routing and share the reset code between banks.
- Mask reserved bits on CR0 writes in both banks. Non-secure CR0 now
  reads back the same masked value as CR0ACK.
- Validate sec-sid at PCI device realization and check existing devices
  when attaching an IOMMU.

Testing
-------
All five iommu-testdev cases passed with the test extensions described
in v6. I also verified that the Secure register state survived migration.

Hafnium accessed the Secure registers but stopped at the SEL2 check.
It completed initialization with the temporary overrides from v5.

The patches also available at [3]. CI is all green [4].

Best regards,
Tao

[1] https://lore.kernel.org/qemu-devel/20261114154623.3599750-1-tangtao1634@phytium.com.cn/
[2] https://lore.kernel.org/qemu-devel/20261215034315.2845346-1-tangtao1634@phytium.com.cn/
[3] https://gitlab.com/TaoTang/qemu/-/tree/series/secure-smmu-v7-2
[4] https://gitlab.com/TaoTang/qemu/-/pipelines/3197207573

Tao Tang (28):
  hw/arm/smmuv3: Introduce Secure registers
  hw/arm/smmuv3: Introduce banked registers for SMMUv3 state
  hw/arm/smmuv3: Thread SEC_SID through helper APIs
  hw/arm/smmuv3: Track SEC_SID in configs and events
  hw/arm/smmu-common: Add security-aware address space selector
  hw/arm/smmuv3: Plumb transaction attributes into config helpers
  hw/arm/smmuv3: Reject Secure STEs with stage-2 enabled
  hw/arm/smmu-common: Key configuration cache on SMMUDevice and SEC_SID
  hw/arm/smmu: Add PTE NS/NSTable helpers
  hw/arm/smmuv3: Store CD NSCFG in TT info
  hw/arm/smmu-common: Implement Secure state handling in ptw
  hw/arm/smmuv3: Tag IOTLB cache keys with SEC_SID
  hw/arm/smmuv3: Pass sec_sid into cmdq consume path
  hw/arm/smmuv3: Make evtq producer use SEC_SID
  hw/arm/smmuv3: Limit IOMMU notifications to Non-secure targets
  hw/arm/smmuv3: Scope configuration invalidation by SEC_SID
  hw/arm/smmuv3: Scope IOTLB invalidation and VMID tagging by SEC_SID
  hw/arm/smmuv3: Select and validate register banks on MMIO accesses
  hw/arm/smmuv3: Route IRQ and GERROR handling by SEC_SID
  hw/arm/smmuv3: Implement SMMU_S_INIT register
  hw/pci: Add sec-sid property to PCIDevice
  hw/pci: Validate existing devices when attaching an IOMMU
  hw/arm/smmuv3: Select sec-sid from PCI property and validate
    SECURE_IMPL
  hw/arm/smmuv3: Select the register bank and bypass address space
  hw/arm/smmuv3: Reject IOMMU notifiers for non-NS devices
  hw/arm/smmuv3: Initialize the Secure register bank
  hw/arm/smmuv3: Add the secure-impl property
  hw/arm/smmuv3: Migrate the Secure register bank

 docs/system/arm/virt.rst       |   11 +
 hw/arm/smmu-internal.h         |   13 +
 hw/arm/smmuv3-internal.h       |   39 +-
 include/hw/arm/smmu-common.h   |   81 ++-
 include/hw/arm/smmuv3-common.h |   68 ++-
 include/hw/arm/smmuv3.h        |   57 +-
 include/hw/arm/virt.h          |    1 +
 include/hw/pci/pci.h           |   14 +
 include/hw/pci/pci_device.h    |    3 +
 hw/arm/sbsa-ref.c              |    8 +
 hw/arm/smmu-common.c           |  359 +++++++++--
 hw/arm/smmuv3-accel.c          |   77 +--
 hw/arm/smmuv3.c                | 1012 ++++++++++++++++++++++----------
 hw/arm/tegra241-cmdqv.c        |    6 +-
 hw/arm/virt-acpi-build.c       |    3 +-
 hw/arm/virt.c                  |    7 +
 hw/core/machine.c              |    1 +
 hw/pci/pci.c                   |   66 ++-
 hw/arm/trace-events            |   36 +-
 19 files changed, 1397 insertions(+), 465 deletions(-)


base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
prerequisite-patch-id: 5feb8f82ee3188f802319ea3653eea61eac7ee7f
prerequisite-patch-id: dcfe041e68820f3776a4e4eac27c660b45bc975c
prerequisite-patch-id: 464fcc53663dad6fc3032eb047c24d48e520c0e4
prerequisite-patch-id: 9e96eaea6c0228c28878444c167cf36a0411a3b1
prerequisite-patch-id: 45393729f1391e0883049dfc6b2af64d628e24c9
prerequisite-patch-id: 8f84f0189019f9ca529bc097c74e77c886655bfb
--
2.34.1


