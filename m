Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1782606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IycIrW6I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb7MH-0005IG-Ni; Tue, 08 Dec 2026 21:24:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7M6-0005HD-Om
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:24:32 -0500
Received: from mail-eastus2azon11010019.outbound.protection.outlook.com
 ([52.101.56.19] helo=BN1PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7M2-0005ri-Qz
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:24:30 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qUlxKq25KlpRSmBIoohePqMiu1el7jUX6DO2IxdqJxWn8Nzy/GdyTGBKfHYMB391UsI6QwlMdTZHJint4dK6wX2qkko6H1VwHRqt5XTizhFYcVP8Zo3Y1bHt1rfXIL2qefqarIqbnbtdTdX/nN4igif0322p0lot7OEDMDchdEfSA5awTWEIjGDn8psEeP8xk5JeJKrgA7TPmsZa6vFDpUDX7kvaiVhmd5X7hbZ1nuN1rHBIARr8sXQRmNYOrfQxCteCzVuhu30ZmldXSxXG+eTuS68SdPE81KxAM9hYSpF9bjnXDVuvGnjMCh6YGXxNggiGpCAZH3scV8qqTSB+mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+l5vre35Ty1WsXG9ctSUzkxIoyFGzeqiYcBVH/ViOOM=;
 b=u0ES6YpivOLBDDSAvnfFnZUwUZBiXwZawZ19QyThVKyNfQhUQZkAUD+jlKIKMV6z+LO2XS2BWZJ72gC64DPUDgxSIxDkz13DwxgEph27WxP+/cGntwTs4UU+JedxwZ+YeQfMI7wML3o7W2s8e8uQQn450JFRsTmXXAZ/FQXr3+23KeY0/K5MCO26Fgjev/ph3UQ5+GTaEuBWfAWJT4j7yeBr2dMRbWx20p68/bhtxxPSMnh+YZd1y8gvylp2ZUvu98Bpr/HIeOXw+5d7yXjPZvQzltAt9jXO3uUGYjeE47TeItPFLtsRvcTAHOhbGLnuthi1NlTN7aq+eXwf+2VHmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+l5vre35Ty1WsXG9ctSUzkxIoyFGzeqiYcBVH/ViOOM=;
 b=IycIrW6IwoUCLrSlxzSyrw2msLuCR3CCt5PCaGy3xnQ2M+vXApUcpDYJDvLhOjFN4BIgEh7DaLaMmAGZ/eYkM7VTXphIA/INN1u81jGYTsEAnYjB7M0iE8KdKnqJqajHE08FJCKgZeZ6BddZojS62uzAykgM8+9Is8W5E23Tqgo=
Received: from CY5PR19CA0109.namprd19.prod.outlook.com (2603:10b6:930:64::6)
 by CY8PR12MB7265.namprd12.prod.outlook.com (2603:10b6:930:57::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:19:18 +0000
Received: from CY5PEPF00000E86.namprd05.prod.outlook.com
 (2603:10b6:930:64:cafe::59) by CY5PR19CA0109.outlook.office365.com
 (2603:10b6:930:64::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 02:19:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E86.mail.protection.outlook.com (10.167.247.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:19:17 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 20:19:14 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v9 0/5] virtio-gpu: Add userptr support and ROCm capability
Date: Wed, 9 Dec 2026 10:18:56 +0800
Message-ID: <20261209021901.2040375-1-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E86:EE_|CY8PR12MB7265:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fea99f8-87d1-4ff2-519b-08df559ad3f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|6133799003|261009223027099003|13003099007|18002099003|261026140227099003|56012099006|261102123227099003|261026121527099003|261028144727099003|261022075727099003|10067099003|261022113327099003|261021121427099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: uDOxmr90vsJf0ujt6NhxJ/SeDxNCp7t7ao8E9v7rjbPN63lBxOweQEW86ufXC9ZnecHDOudMLolCTqPlU1axbSJHFoCVH/TdJilHCaShwgZdvYerXD9V/UDQIfY3owLgrjUuNEd7RWdlfLuYs1xLnDq5C0CMdBmw02IiRiTmN1Xn/Kl+tx8+NnwVNc9OAB7hzgmq9L/kLQ3/SW6aOfUaxpj4gCjj0GBIHz3c+pqaBKPfcgDpr3dx8BMvzT1beNm4Iajom19wVVJrxo/QC66jT21MwMGjnLAfPn/o4Uvoa+x46ppXgTezGTh0kpKtWry1zzJN/chPLyZoDfW9ae0TdulBycWgqQwyXT7xT+RiqHN2DXkBj4Q6ACP3kZdc8rxX7t8EJ8t8DppSrHwAg0dEu/kw3L4UITpd6bTyZzKuk77X8IdT/Hsft/8rx70uVkIAQ4BHqWS56VdX/EW3WEByesAgH+01ru8+0bn4HJgfqdU0xsAfoDGaGd+18jFWB0HQc6W6L/sSCnHr24p16HcvN+Ed+nAnLOHy3bNCQPW+mA4igascIjgK//8khnfrcgHC68QRIaA0td6yxLf+svi8PpKPKQmV/aReSNkXxBlCgpj1rafNj0xl1nOwZiuy7vnj/SJubnqiFHcnpBk1BcAcYw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(13003099007)(18002099003)(261026140227099003)(56012099006)(261102123227099003)(261026121527099003)(261028144727099003)(261022075727099003)(10067099003)(261022113327099003)(261021121427099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: H7ruZIWlylbSjVx0hJkPNTpgIf+tXDEsVlBZRFV5ohShgSzOeJX1Ar6+A81Lxl5GeJo4BJ6+qMNrFORRhVmbaCSyFduiWS+45zDpav8md4+47W/31UbWcVwJIf9mVc2uVaFPhet7b5MCc/g0FsTYcDtHtxy/HGqtZVaqHctHClHHr4dyrf6FBIRuKGFIH0cfPjyAuOXfCEO/3QVoR6zOnWeKdWvP5l2M/TTUEhX2oPNGDwYroiAN7uE9aFJD85T001L5F9tANZdPMQ7bKMz8Fy2xg3T0CJHowQpxtK90F5Fkm3QmeNtjaRpCNSIZKmwz5piF0Ren/Q8OBj48fhlYM94A9idQIrk1hmSvfm2eUvhOU5MULqOFXu+Dchyz+n5ijXThdd2fpKp9k3AXg0JPo+ugRfHI9H1vQcfIrRjps8MtiGD86LrwgUCgUY1C5Vsj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:19:17.8408 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fea99f8-87d1-4ff2-519b-08df559ad3f5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E86.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7265
Received-SPF: permerror client-ip=52.101.56.19;
 envelope-from=Honglei1.Huang@amd.com;
 helo=BN1PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series introduces enhancements to virtio-gpu to improve
memory management and GPU virtualization capabilities for ROCm (Radeon Open Compute)
workloads.

Usage example:
  -device virtio-gpu-gl,hostmem=32G,blob=on,rocm=on

The series includes:

1. Add ROCm capset ID 10, VIRTIO_GPU_F_BLOB_READONLY and
  VIRTIO_GPU_BLOB_FLAG_USE_READONLY to the imported Linux headers.
2. Enable ROCm native contexts through the "rocm=on" device property.
3. Replace the qemu side 16384 entry limit with an overflow check.
4. Advertise readonly blob support on virtio-gpu-gl when virglrenderer
  supports it.
5. Document ROCm native context in virtio-gpu.rst.

See overall detail in virglrenderer pr [1].
kernel header change patch: [2].
Virtio spec change request: [3].

Changes in v9:
- Patch 1: merge the two linux-headers updates of v8 (Alex).
- Patch 3: use g_size_checked_mul() and PRIu32 (Alex).
- Patch 4: each context type handles the readonly flag in virglrenderer;
  offer VIRTIO_GPU_F_BLOB_READONLY only on virtio-gpu-gl with a
  virglrenderer that supports the flag(Akihiko).
- Patch 5: document ROCm native context in virtio-gpu.rst (Alex).

Changes in v8:
- Rebase onto current master.
- Patches 1, 4: generate with update-linux-headers.sh from [2] (Alex).
- Patch 2: add Dmitry's Reviewed-by.
- Patch 3: check entry array size overflow, not a fixed limit (Dmitry).
- Patch 5: advertise readonly blobs generically (Dmitry).

Changes in v7:
- Replace the obsolete USE_USERPTR=0x8 / USERPTR_RDONLY=0x10 header
  definitions with negotiated BLOB_READONLY feature bit 6 and
  USE_READONLY=0x8.
- Use ROCm capset ID 10 rather than 8.
- Add readonly advertisement for the paired ROCm blob backend.

Changes in v6:
- Changed to RFC status
- Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature flag from patch 1
- Added VIRTIO_GPU_BLOB_FLAG_USERPTR_RDONLY flag to patch 1

Changes in v5:
- Split userptr header updates into dedicated patch (patch 1/4)
- Extracted nr_entries limit removal into standalone commit (patch 2/4)
- Split ROCm header updates into dedicated patch (patch 3/4)
- Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature detection
- Keep ROCm capability support with "rocm=on" device property (patch 4/4)
- Change corresponding commit messages, change corresponding cover letter content
- Remove RFC label

Changes in v4:
- Change this series to RFC
- Renamed HSAKMT-related functionality to ROCm for better clarity and
  alignment with the ROCm ecosystem terminology
- Changed device property from "hsakmt=on" to "rocm=on"
- Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
  VIRTIO_GPU_FLAG_ROCM_ENABLED
- Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
  VIRGL_RENDERER_USE_ROCM
- Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
  VIRTIO_GPU_CAPSET_HSAKMT (8)
- Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
  another thread

Changes in v3:
- Renamed HSAKMT-related functionality to ROCm for better clarity and
  alignment with the ROCm ecosystem terminology
- Changed device property from "hsakmt=on" to "rocm=on"
- Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
  VIRTIO_GPU_FLAG_ROCM_ENABLED
- Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
  VIRGL_RENDERER_USE_ROCM
- Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
  VIRTIO_GPU_CAPSET_HSAKMT (8)
- Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
  another thread

Changes in v2:
- Fixed error handling bug in virtio-gpu-virgl.c where the return
  value check was inverted (changed from "if (!ret)" to "if (ret != 0)")
- Added VIRGL_RENDER_USE_HSAKMT flag initialization in virtio_gpu_virgl_init()
  when HSAKMT support is enabled
- Simplified blob resource creation logic by removing complex conditional
  branching for userptr vs regular blob handling
- Updated commit messages to reflect bug fixes and improvements
- Added references to related patches in Linux kernel, virglrenderer, and
  ROCm Runtime components for complete feature implementation tracking

[1]: https://gitlab.freedesktop.org/virgl/virglrenderer/-/merge_requests/1708
[2]: https://lore.kernel.org/all/20261202101658.1209083-1-honghuan@amd.com/
[3]: https://lore.kernel.org/virtio-comment/20261209020535.1963721-1-honghuan@amd.com/

Honglei Huang (5):
  linux-headers: Update to v7.4-rc2-userptr-v11 (!UPSTREAM)
  virtio-gpu: Add ROCm capability support
  virtio-gpu: remove the artificial IOV mapping limit
  virtio-gpu: advertise readonly blobs
  docs/system: document ROCm native context for virtio-gpu

 docs/system/devices/virtio/virtio-gpu.rst   | 18 ++++++++++++++++
 hw/display/virtio-gpu-base.c                |  3 +++
 hw/display/virtio-gpu-gl.c                  |  6 ++++++
 hw/display/virtio-gpu-rutabaga.c            |  7 ++++++
 hw/display/virtio-gpu-virgl.c               | 24 +++++++++++++++++++++
 hw/display/virtio-gpu.c                     | 18 ++++++++++------
 include/hw/virtio/virtio-gpu.h              |  6 ++++++
 include/standard-headers/linux/virtio_gpu.h |  6 ++++++
 8 files changed, 82 insertions(+), 6 deletions(-)


base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
-- 
2.34.1


