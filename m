Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAF1606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DLt7LzN3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeQqJ-0005En-Hw; Fri, 18 Dec 2026 00:49:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xeQqI-0005EM-5P
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:49:22 -0500
Received: from mail-westusazon11012047.outbound.protection.outlook.com
 ([52.101.43.47] helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xeQqF-0004oi-Rg
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:49:21 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GhF1rgGa9QH/2adjVnoXMNLDxD58oyIhFq0nRYdMWVVwpgUcUzPEee2HCuDK7eUlrVjb/pQzd1Gc8DSpx2BwozWCRSRseFTnV279qnzBrXfL7tWxL/2SeBdnUMgJMKV5u25EoPm7RmfTltbb2obXb0n1coJSco5VDYHMuARTWzAi5PXxCMYg8gAS9iwN63T/XsE1nLGo1CU0aGdG1sYnAQNUcAzbLaBfWvowKLkycFsnSlxUrymF++Vcw6IrlcHGK4D3La4Fm8k5K6Y63oufAW87+mX7hSy6w84uVZjFg2rQpICCh7UBxCX/hf1CI1+sHFPv5moNqQVVKzLywdsCUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3CVVod+6JXx74M+5uL50+egr/4O418DtlX2YcXFlLHw=;
 b=Tg6Za5iWIk8DWEJEPTbU8+qXB6nWIKggw4u8+tRT7G3iR5+grdZPPGYPIa66nXkCn9DGuPrYkQmvcyabRDbGSJLp+QmXxlHxuG/3Vgzl5J4YuckfvtJ0jEooucG5rvHSzLG5B7n/snXXuH9XCjEl38zLgThuZRy4et8DMsDTd8Msd0gh95pX87ft13Mlgpp0+uFwJ/gcdfpS5/fSDpM9HEJFHWOS7jpSGnTfiF7RObrMg/7FdoEGsahc2HO3S3qFgqKHPzMUf5moUPhvkZds6gPCI9m9NcK54evtNLprb79kn6kfPFtX63ofEpvvl7G6yxZ7m+g/MA539x5oPucTgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3CVVod+6JXx74M+5uL50+egr/4O418DtlX2YcXFlLHw=;
 b=DLt7LzN3WmW3Xp1+lee1Gc0UfKMAk8MYJC6WIfOIe8MCakCCV7sOYl+B6TM3sU6tXiytfyp56WszsqtOuoKZiauxp1sQimiHtvhGEVE3LRdiL3xTtnpdwPvwD+w5YpnYo6ofoPnW++5qmU7tKEBiCdyXBeuHy4NojO549N6H/dE=
Received: from CH0PR04CA0044.namprd04.prod.outlook.com (2603:10b6:610:77::19)
 by IA0PPFA19DE7612.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bdd) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 05:44:12 +0000
Received: from CH2PEPF000166BD.namprd04.prod.outlook.com
 (2603:10b6:610:77:cafe::15) by CH0PR04CA0044.outlook.office365.com
 (2603:10b6:610:77::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 05:44:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF000166BD.mail.protection.outlook.com (10.167.252.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 05:44:12 +0000
Received: from localhost (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 23:43:59 -0600
Date: Thu, 17 Dec 2026 23:14:01 -0600
From: Michael Roth <michael.roth@amd.com>
To: <qemu-devel@nongnu.org>
CC: <richard.henderson@linaro.org>
Subject: [ANNOUNCE] QEMU 11.2.0 is now available
Message-ID: <ntpnzp4nj7hhaoqtf7vk545usaf76pjdfubcafoqqdro3phmoo@nq5pid4zgkuw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BD:EE_|IA0PPFA19DE7612:EE_
X-MS-Office365-Filtering-Correlation-Id: 8132ec49-cc44-44a4-d963-08df5cc9f19e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|261102123227099003|261102124527099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003|3023799007|261022105027099003|261022075727099003|261028144727099003|11063799006|56012099006|13003099007|18002099003;
X-Microsoft-Antispam-Message-Info: tH5/FomSutEmOYwOlS7EkmIDl4B2TeNiJQ4orHOjKbjQv7xXiNI6FidpVWRgkazaNpPlxcgVj6lBnaTqE2/Vc6GwN8JCFCzfPZBLtWdrOIV6Zu/07WezLRS7z9NDsegcRE49+XXj4A+St86SlLpenaSu6xrQr8VgCM2II/4Jj6bO/AvLt56yENaJHCuMX3uYKCkraiLWvB5WmU/NMl+lqASxGXGck3d8e/Nar6GWco1PiFDEB65/Ta0IDCXVtLnIiDpCii2VVP1/lg0BlC4aevHg5BFqqkACHdM+zI21zDmO4zuHrvDC0HKGflhJ+nijXF8g6tNjdVsj3LJv+oEjBGKJqIXijSZGDH9yQ/+4mDcpy+SHjENWUeSKCo0RPLH2IO47D1aw+/yPwopxR4Zk1zeTl/FzH6JZyu6Q2fkLKkX4k5XzA391GJGumXAkG7ADv+QDm/glcoeaNeCUb9JlJUKz8FYvL7EDx91a9iM59Ri2Axjhw+eV3l+KBSvawySeK+XLi7ibpyT0+dG72EuSbPOI/HCZNE4TJKxqoaANTWhRsN/Iofu6wmuN3FmgUDBxazHB++YuAiD0CAUoPat9euAmdGZ3Wzmh9mIjELtz/WAgW4uioEZ5oYpCTZp4qfUM4rZYNcNt6akOy/+xRIcg4g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(261102123227099003)(261102124527099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003)(3023799007)(261022105027099003)(261022075727099003)(261028144727099003)(11063799006)(56012099006)(13003099007)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1hEP6jDQFoQGOv4/sgzsS/uXvCoiXGmimt1PlhylMN3uYE3PBNr8OQNQFISLZG1CJrwXI9PZGx8M4rlVYE6icu130Z211ucta16zro5n5T9VxhqF2wCtECWRKU2sQN6lrHKR1VaFhCvlixvpQhuQJTo5Y/LCrNIlC4gWGdYme56fjKJqa1drl1dBgbMepQpzSZoaBbl/d0/dNzhjwkDTjNY6Bmkqg9kn5hmXyqCqR1H0BcQJYaoEENDIlasf6wp9tWnhx2BqUSSnsMTmgT8x3pbJunHs9fNHnwNoGlrAMJdagxWjK1JSTKh5wyYW2LdDMrGuLpbdI1cLqxCmjpK40v0oVZjTUiISGxltCAroSKDxM3YUme3a5z+zYwZq9cv6rJwxG6MP9r5djTuGbgoKiQQw4YAgxl9ZSrn1oUaF6sqXt9C4SAniKS+MZqN2pMV7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:44:12.1257 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8132ec49-cc44-44a4-d963-08df5cc9f19e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BD.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFA19DE7612
Received-SPF: pass client-ip=52.101.43.47; envelope-from=Michael.Roth@amd.com;
 helo=SJ2PR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On behalf of the QEMU Team, I'd like to announce the availability of
the QEMU 11.2.0 release. This release contains 3900+ commits from 314
authors.

You can grab the tarball from our download page here:

  https://www.qemu.org/download/#source

The full list of changes are available at:

  https://wiki.qemu.org/ChangeLog/11.2

Highlights include:

 * ARM: support for new architectural CPU features including FEAT_SME_TMOP,
   FEAT_FGWTE3, FEAT_SVE2p2, FEAT_SME2p2, FEAT_SVE_BFSCALE, FEAT_SSVE_BitPerm,
   FEAT_SVE_AES2, FEAT_UINJ, and FEAT_IDTE3
 * ARM: support for new cortex-m85 CPU type
 * ARM: support for new axiado-scm300" and mps3-an555 board models
 * ARM: GPIO support for the Allwinner A10 SoC
 * Hexagon: support for v75, v79, v81, v83, and v85 CPU models
 * Hexagon: support for qcs6490, sa8775p-cdsp, sc8480xp-nsp0, sa8797p-nsp0,
   and sm8975-nsp board models, as well as a virt machine type.
 * Hexagon: multi-threaded TCG support
 * HPPA: mmulation support for National Semiconductor 87560 SuperIO chip,
   which improves emulation of HP C3700 workstation
 * HPPA: New SeaBIOS-hppa version 27 with many fixes and enhancements, e.g.
   fix potential deadlock of serial output, SuperIO chip support, many PDC
   call fixes in narrow mode, initial SCSI tape support, support for monarch
   CPU at given address, enhanced 715/64 support
 * HPPA: improvements to emulation of 715/64 and many other areas
 * PowerPC: initial support for PHB5 for PowerNV machine
 * PowerPC: boot support for OpenBSD on POWER9 and mac99
 * PowerPC: fixes for XIVE, security, and nested guests, as well as
   improvements for TCG emulation
 * RISC-V: ISA/extension support for Ziccism, sdext, and additional int8
   matrix-multiply extensions
 * RISC-V: support for Milk-V Duo and Server Platform Reference boards
 * RISC-V: support for Tenstorrent Atlantis PRCM (power/reset/clock
   management) board, and K230 DDR controller and PHY models
 * x86: TCG support for APX ISA extensions
 * x86: SEV virtual machines now support debug-swap and SecureTSC

 * virtio-blk: support for FUA (Force Unit Access) write requests to allow
   optimizing certain workloads (e.g. databases)
 * UFS: Added Task Management Request support for QUERY_TASK and ABORT_TASK in
   both legacy and MCQ modes
 * block: mirror block jobs no longer require a root node, but can now be run
   on any block node
 * GUI: new UIInfo interface to return and set console UI properties
 * Support for running non-confidential guests using guest_memfd (not just
   confidential guests)

 * and lots more...

Thank you to everyone involved!

