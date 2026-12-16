Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B4D606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vCoY3AEr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjS6-0006zU-D1; Wed, 16 Dec 2026 02:29:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS3-0006ui-5k; Wed, 16 Dec 2026 02:29:27 -0500
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjRx-0002Q8-2C; Wed, 16 Dec 2026 02:29:26 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=nO19ykLAvP1wJlIhdinkdeRFdgagtXHroBJBoo7A71Y=;
 b=vCoY3AErV7tLQXvVP1v5PM6eWgWnx3KC4XR/ZAVzFVbs5SWBSrvAwK+0fN07h0fS4aEJMVxfy
 rXvryrbPa33418aWNn/pf5pJxVKKQn6zq0H4QbEdOn7uDOtktYm4yCEvGSlmVIpFHQjHBZ3I8s6
 P0eT0g99z5xTaF9Nk+XbXds=
Received: from mail.maildlp.com (unknown [172.19.162.197])
 by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jq5971RpJzRhT5;
 Wed, 16 Dec 2026 15:27:39 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 3D10040579;
 Wed, 16 Dec 2026 15:29:12 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:11 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 00/31] hw/arm/mpam: Add Arm MPAM emulation
Date: Wed, 16 Dec 2026 15:28:46 +0800
Message-ID: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.221;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout06.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arm MPAM (Memory System Resource Partitioning and Monitoring) allows
partitioning and monitoring of memory-system resources.

This series adds the model for the TCG virt machine, which models
MPAM v1.1 without the MPAM virtualization option.

Series layout:
- target/arm (1-3): MPAM2_EL2/MPAMHCR_EL2, MPAMIDR_EL1, MPAM0/1_EL1 and
  MPAMSM_EL1, with the EL2 traps.
- PPTT/ACPI prerequisites (4-6): PPTT revision 3 with cache IDs, needed to
  resolve the MPAM table's cache_reference against cache nodes.
- MSC model (7-18): register map and base device, memory-side and cache
  subtypes, CPOR/MBW/PRI/CCAP controls, PARTID narrowing and error MSI
  storage.
- Machine wiring (19-22): the mpam property, implicit node 0 / single
  memory-MSC handling, MSC creation and interrupt SPIs.
- ACPI tests (22-24): Add MPAM ACPI table and a bios-tables-test case.
- Monitors, errors and introspection (25-30): MBWU bandwidth and CSU
  cache-usage monitors, CMIN/CASSOC storage, MSC-global ECR/ESR, error
  recording and injection, the error/overflow interrupt outputs.
- The QMP query-mpam-cache command (31).

The model implements the architectural register interfaces.  Monitoring
counters are observable but synthetic: MBWU tracks the configured
bandwidth control, and CSU occupancy is the cache capacity scaled by the
CPBM fraction; there is no memory-system performance model.  Cache-MSC
MBWU follows the linked memory-side bandwidth control when the topology
has exactly one memory MSC.

The series derives from Jonathan Cameron's RFC:
	https://patchew.org/QEMU/20230808115713.2613-1-Jonathan.Cameron@huawei.com/

Tested with:
- AARCH64 and X86_64 builds (the latter for the QAPI stub);
- Per-patch compilation;
- MPAM register qtest, bios-tables-test (aarch64 virt), the migration
  timer test and no-NUMA boot/ACPI table verification on Linux 7.4-rc1;
- End-to-end guest run on Linux 7.4-rc1. Resctrl mounting, PARTID
  narrowing, the L3/L2 cache-portion, memory-bandwidth, priority and
  capacity controls, and the MBWU/CSU monitors all work, with the
  emulated MSC state matching what the guest driver programmed.

Changes in v3:
- Collect Reviewed-by and Tested-by tags.
- Register the target/arm MPAM registers only when FEAT_MPAM is present.
- Re-encode the PPTT Cache ID (Drew).
- Add Cache ID iasl dump result in commit message (Jonathan);
- Copyright (c) 2023 -> Copyright (c) 2023-2026 (Jonathan).
- Move the call of mpam_msc_state_init() from the shared parent realize
  to the more specific ones we have set up the state (Jonathan).
- Gate mpam_mbw_fraction() on the MBW_PART support and MBW_MAX so that
  we end up with full bandwidth if neither feature is supported and only
  take one into account it not (Jonathan).
- Add a bios-tables-test case (Jonathan).
- QMP 11.2 -> 12.0, mpam.json rendered after misc-arm.json (Markus)
- v2: https://lore.kernel.org/all/20261208035813.3983305-1-ruanjinjie@huawei.com/

Changes in v2:
- Add Reviewed-by.
- MBWU: add a 1 ms virtual-clock tick so overflow interrupts fire without
  guest reads (Jonathan).
- MBWU: 31-bit VALUE and 44/63-bit long-view wrap thresholds, W0C
  OFLOW_STATUS, OFLOW_INTR_L.
- Split error-MSI storage from the MSC-global ECR/ESR; add error
  injection and interrupt wiring.
- No -numa reuses the normal memory-MSC loop with an implicit node 0
  (Jonathan).
- Unify bitmask/constant style and declaration placement; move the
  instance checker before its first use.
- Fold review fixes into the patches that introduce the code so no
  separate cleanup patches (Jonathan).
- QAPI: keep the schema in Miscellanea, use uint64/uint32/uint16/uint8
  for the register and identity widths, set Since 11.2, drop the level
  filter (Markus).
- Put the QAPI stub in stubs/ so non-ARM targets link (Jonathan).
- Fix some author issues (Jonathan).
- Link to v1: https://lore.kernel.org/all/tencent_22E95650AA60C6E59860452C0D61A21F1105@qq.com/

Jinjie Ruan (17):
  target/arm: Add the MPAM2_EL2 register
  target/arm: Add MPAMSM_EL1 register
  tests/qtest: Allow PPTT table differences for MPAM
  hw/acpi: Build PPTT rev 3 with cache IDs for MPAM cross-references
  tests/data/acpi: Update PPTT expected tables for revision 3
  hw/arm/mpam: Implement PARTID narrowing
  hw/arm/virt: Add the mpam machine property
  hw/arm/virt: Create memory-side MPAM MSCs
  hw/arm/virt: Create L2/L3 cache MPAM MSCs
  tests/data/acpi: Add MPAM expected tables
  tests/qtest: Add MPAM ACPI table test
  hw/arm/mpam: Emulate MBWU bandwidth monitoring
  hw/arm/mpam: Implement CMIN/CASSOC storage
  hw/arm/mpam: Emulate CSU cache-usage monitoring
  hw/arm/mpam: Add ECR/ESR as MSC-global registers
  hw/arm/mpam: Drive the error and overflow interrupt outputs
  hw/arm/mpam: Record errors and reject invalid configuration writes

Jonathan Cameron (14):
  target/arm: Add support for MPAM CPU registers
  hw/arm/mpam: Add MPAM MSC register map
  hw/arm/mpam: Add MPAM MSC base device
  hw/arm/mpam: Add mpam-msc-mem memory-side MSC subtype
  hw/arm/mpam: Add mpam-msc-cache MSC subtype
  hw/arm/mpam: Handle MPAMCFG_PART_SEL selection
  hw/arm/mpam: Add per-RIS partition config storage
  hw/arm/mpam: Implement CPOR cache portion partitioning
  hw/arm/mpam: Implement MBW bandwidth partitioning
  hw/arm/mpam: Implement PRI priority partitioning
  hw/arm/mpam: Implement CCAP capacity partitioning
  hw/arm/mpam: Add error MSI register storage
  hw/acpi: Add the MPAM ACPI table
  qapi: Add MPAM cache introspection schema and stub

 docs/system/arm/virt.rst                      |   10 +
 hw/acpi/aml-build.c                           |   30 +-
 hw/arm/Kconfig                                |    4 +
 hw/arm/meson.build                            |    1 +
 hw/arm/mpam-qapi.c                            |   49 +
 hw/arm/mpam.c                                 | 2149 +++++++++++++++++
 hw/arm/virt-acpi-build.c                      |  194 ++
 hw/arm/virt.c                                 |  247 ++
 include/hw/acpi/aml-build.h                   |   10 +
 include/hw/arm/mpam.h                         |   26 +
 include/hw/arm/virt.h                         |    3 +
 qapi/meson.build                              |    1 +
 qapi/mpam.json                                |  107 +
 qapi/qapi-schema.json                         |    1 +
 stubs/meson.build                             |    1 +
 stubs/qmp-arm-mpam.c                          |   12 +
 target/arm/cpu-features.h                     |   34 +
 target/arm/cpu.c                              |   25 +-
 target/arm/cpu.h                              |    8 +
 target/arm/helper.c                           |  164 ++
 tests/data/acpi/aarch64/virt/MPAM.mpam        |  Bin 0 -> 324 bytes
 tests/data/acpi/aarch64/virt/PPTT             |  Bin 96 -> 96 bytes
 .../data/acpi/aarch64/virt/PPTT.acpihmatvirt  |  Bin 176 -> 176 bytes
 tests/data/acpi/aarch64/virt/PPTT.mpam        |  Bin 0 -> 220 bytes
 tests/data/acpi/aarch64/virt/PPTT.topology    |  Bin 516 -> 540 bytes
 tests/data/acpi/loongarch64/virt/PPTT         |  Bin 96 -> 96 bytes
 .../data/acpi/loongarch64/virt/PPTT.topology  |  Bin 196 -> 196 bytes
 tests/qtest/bios-tables-test.c                |   20 +
 tests/qtest/qmp-cmd-test.c                    |    1 +
 29 files changed, 3086 insertions(+), 11 deletions(-)
 create mode 100644 hw/arm/mpam-qapi.c
 create mode 100644 hw/arm/mpam.c
 create mode 100644 include/hw/arm/mpam.h
 create mode 100644 qapi/mpam.json
 create mode 100644 stubs/qmp-arm-mpam.c
 create mode 100644 tests/data/acpi/aarch64/virt/MPAM.mpam
 create mode 100644 tests/data/acpi/aarch64/virt/PPTT.mpam

-- 
2.34.1


