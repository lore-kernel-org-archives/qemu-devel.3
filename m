Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A500E606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pR8L+rAM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5uP-0005sd-TU; Mon, 30 Nov 2026 13:15:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xY5uK-0005rg-Lf
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:15:20 -0500
Received: from mail-westcentralusazon11010070.outbound.protection.outlook.com
 ([40.93.198.70] helo=CY7PR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xY5uF-0008CG-VM
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:15:19 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M1bQ7xcub7NXa8Wrzq85kV2QwyJOMJDCeKsLZDw33FiKYKOWd8REKdkoH39pXnrEalpOk1fY9xeaxZdBG30LvL8j1Gl+u/wnFXUxWwZlqb26c8pDC7X2i3W9QVNmPDo7FvObDHAaEnLUgjevJI5ypd3ukVEZKuGmAUy6AuIN/EV7K+dti3qd+Forh6RnKfCT/85JKeSpxJA2opVQWM/K23uvH6cCQYud05CD8438ZVURSAxz1CJ6mL4eOiPNr5PejvDY9RlNjlJppu918bceWOVt1hxUjKsaloKfHcYfRe6M0dcMMQu4G1wPh0M59lUGWwivYMpQpY8j0D8I/AeOlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fn0k+2mYaKkwko/y9AtQBL5BIsefN4UnKR0H8K7jA+w=;
 b=uhgJY97VivhPcAwatD4hA3oVtsU4D01YXDIna79FkCHPOn+4ut5wFLhfpw/Mtm9Hjb5JkwB9RVqF/2ObdZgaUly1RhyxK4lEQT1+DtuVBag5MKs9Tcv9SvOXtB8uI9lB86t7BfQA1I7qiY7yrNq9HvpBt8/44zsDuiWLGUpf76VsHJXtyaVKxWrY/3hkmLRZQCiNDSi1A9LU5R8ihJwLw9H0GLNJ42PscYs7KCx/miuQgxnj6gB4GfNYISaH5GOCngvwwahLn2/1FsqUOPj2EbYKTrtsJLP85fEuGt7Ch3BghNr4K6TDrnTMPAwerwJZYJXWQ08NOe3KzQOgVeKbtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fn0k+2mYaKkwko/y9AtQBL5BIsefN4UnKR0H8K7jA+w=;
 b=pR8L+rAMrT912w4sXG4QPNBDTSpfPA3Qxkfr7XzRD3WiLGBVnomS9/DVqomFGwUVdIdDj9hUNDmphZ6hPDsRD+RRDcVlSo7YpvkeU1RX105ai2pBy6QI1gm++JlmLdKNYdErh4XD4yrI1Zo6mC8b6URD5jt4ixwDbkfWvTPeOKk=
Received: from BN9P222CA0008.NAMP222.PROD.OUTLOOK.COM (2603:10b6:408:10c::13)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:09:59 +0000
Received: from BN5PEPF0004698A.namprd02.prod.outlook.com
 (2603:10b6:408:10c:cafe::b) by BN9P222CA0008.outlook.office365.com
 (2603:10b6:408:10c::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 18:09:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN5PEPF0004698A.mail.protection.outlook.com (10.167.245.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 18:09:58 +0000
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 12:09:58 -0600
Date: Mon, 30 Nov 2026 12:08:44 -0600
From: Michael Roth <michael.roth@amd.com>
To: <qemu-devel@nongnu.org>
CC: <richard.henderson@linaro.org>
Subject: [ANNOUNCE] QEMU 11.2.0-rc2 is now available
Message-ID: <kqo74qjornaa3jiraetzeq4jx5bsgrk55pe6imgyt7a7y3i7pa@arnlbb3cczqe>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF0004698A:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: f6d52304-a09b-4686-508b-08df4f0d255f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|3023799007|13003099007|260925021911599003|260925022911599003|260925021311599003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: nl1tnFmBkFCL6fiYRubiFPp6ZRRvB1FdUU5ZTtRP/eD+wbVdau1gE6BvoKbu7Hd77+dBIem0owBOJyKe7KquF/yNovSNdi/7GCAY4WsnAJXUGAj1GchLWdfxG2iZIBOeuayHUdPANM2KJh0QsnCJNkkRov3diDml0rtT9EUaQvdbuMdnvufpEGVB4/Y4LVGapxO7OLk297lKPqO57pzyM9AyMtbzrFSEk2SWxBHegHycu6pjTHa6URqZpBbtWA3IQBNxiA5F8Fg2kAioVqUhlPZveupcamrrAMQCl9JSWBUUQxExzSof1PEvHxdRp1UJ1Jj5rsl5YyDALWZ+lp0CfzCt9x/iXBB6VnMfzO7eP+cHHF9A3h0aoSVd5wcAfgMLxq0hzfho/IBmXqZeIAmwcgpo1OGw9Dc/OAy4HSB8ixvJNNom4sRmCzXuGXACMkBPPo2BFUhiCDJ6yRn3mN1Tm9cOuJ8TsI7QI5IgIAdpuaWgQ3b2l/YegiAk83GjQdwPB4N3JQzrz/8S3mHiEeGWYCvbwC7cbF75ey4lFBS4YwCduNcmzghStMsoPdDMwoUnjXo7SgXkFfidzoUw8yyAw/CHbot5ZQQ+Eiy+KuOqYeSzl/noF1y0XYjvpUXoNoiwBN2YSMG40BHNfnGphnohhRsnCjfyGceSudlGmwbeO64=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(13003099007)(260925021911599003)(260925022911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0FH4zjixkCyzmaCCGy6uO4Vv8a8l85wZ7IF5KzTJUNl/NQ5Td/93C/o3ZFSy55dqLAxKTizI2qUwiPANeqgvtxync4g2K9Htu7Unro36ioyvcl2o6/uA7OwvheFctzLZbEPDBYUmqfgkgWb/t4GJ1hMq1SODsaSe3RLCiq1hZ+H0QljL+uZFNiXjV7itsdPus6Z5hF7gsIs91Nl4lADHbvwNWXy+T/cVY+SMUbgKRgIkfUKXeKEMpKKhSShgGPWDWQiY5MFeJW3S3KaEC20BGovnUl1RTYp0IRZLSjbe9BBejyA+PkBDnRSGoqBx3yomF4708Fz94HHCjsHwNz+nf4C/axMvnRRgV8LYiCR7D9xuU1CIAk9f6P+y+BhkghU5rmsZ4Oa1zIxk7fTzYCmdgPTSc9P2se9eiBWp6ki+POIqfQSm1BO0L6PSk10Dwwwi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:09:58.9640 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6d52304-a09b-4686-508b-08df4f0d255f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF0004698A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8984
Received-SPF: permerror client-ip=40.93.198.70;
 envelope-from=Michael.Roth@amd.com;
 helo=CY7PR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On behalf of the QEMU Team, I'd like to announce the availability of the
third release candidate for the QEMU 11.2 release. This release is meant
for testing purposes and should not be used in a production environment.

  http://download.qemu.org/qemu-11.2.0-rc2.tar.xz
  http://download.qemu.org/qemu-11.2.0-rc2.tar.xz.sig

You can help improve the quality of the QEMU 11.2 release by testing this
release and reporting bugs using our GitLab issue tracker:

  https://gitlab.com/qemu-project/qemu/-/milestones/20

The release plan, as well a documented known issues for release
candidates, are available at:

  http://wiki.qemu.org/Planning/11.2

Please add entries to the ChangeLog for the 11.2 release below:

  http://wiki.qemu.org/ChangeLog/11.2

Thank you to everyone involved!

Changes since rc1:

9751c62358: Update version for v11.2.0-rc2 release (Richard Henderson)
a4de3d6e91: hw/scsi/ncr53c710: Bump the migration version (Keith Monahan)
ffa3183a1c: hw/scsi/ncr53c710: Document the SIGP latch deviation (Philippe Mathieu-Daudé)
b3eb023d9b: hw/scsi/lasi_ncr710: Map the full LASI SCSI module page (Keith Monahan)
799d3c5876: hw/scsi/ncr53c710: Guard SCRIPTS reentrancy and cancel requests on soft reset (Keith Monahan)
50e43532c2: hw/scsi/ncr53c710: Append SAVE DATA POINTERS after MESSAGE REJECT for HP-UX (Keith Monahan)
06f5331cc1: hw/scsi/ncr53c710: Drain asynchronous transfers in the register write (Keith Monahan)
e93511f13b: hw/scsi/ncr53c710: Deliver completions from bottom halves (Keith Monahan)
f6e107f321: hw/scsi/ncr53c710: Rewrite the 53C710 SCRIPTS engine (Keith Monahan)
c78a8cda76: target/mips: Do not sign-extend partial LWR results on Octeon (Philippe Mathieu-Daudé)
fe207cd6a0: target/mips: Decode 6-bit bit number of nanoMIPS BBEQZC/BBNEZC (Philippe Mathieu-Daudé)
f876fae1ee: target/mips: Pass the nanoMIPS BREAK code to generate_exception_break() (Philippe Mathieu-Daudé)
ae3b0b05fd: target/mips: Fix nanoMIPS BC1EQZC/BC1NEZC always raising RI (Philippe Mathieu-Daudé)
3abef2f809: target/mips: Pass the right instruction size for nanoMIPS RESTORE.JRC (Philippe Mathieu-Daudé)
95ab09fca2: target/mips: Fix nanoMIPS BPOSGE32C branch offset sign extension (Philippe Mathieu-Daudé)
4c53ae3540: target/mips: Fix microMIPS CACHE offset used for ITC tag access (Philippe Mathieu-Daudé)
ba64a93462: target/mips: Fix microMIPS BC2NEZC POOL32I minor opcode (Philippe Mathieu-Daudé)
62629d92bc: target/mips: Fix reset into microMIPS mode when Config3.ISA is 3 (Philippe Mathieu-Daudé)
578e72e0d0: target/mips: Enforce alignment and 64-bit CPU for the DSP LX loads (Philippe Mathieu-Daudé)
63931bc189: target/mips: Require the MT module for MFTR/MTTR (Philippe Mathieu-Daudé)
08a22c7946: target/mips: Require rt == 0 when decoding BLEZL/BGTZL (Philippe Mathieu-Daudé)
a892dd7a13: target/mips: Check for MIPS II when decoding BLEZL/BGTZL (Philippe Mathieu-Daudé)
355bc80a44: target/m68k: Fix TB_FLAGS_TRACE* definitions (Philippe Mathieu-Daudé)
da70db241d: target/ppc: Test CF_NO_GOTO_PTR in cflags, not in TB flags (Philippe Mathieu-Daudé)
b98b854842: target/arm: Kick other vCPUs on SEV under TCG round-robin (Philippe Mathieu-Daudé)
042cb260f0: Revert "target/arm: don't pass env to the sev helper" (Philippe Mathieu-Daudé)
1f68657238: accel/tcg: Check current CPU in icount interrupt handler (Philippe Mathieu-Daudé)
c380030266: hw/ppc/amigaone: Invalidate TBs on NVRAM write (Philippe Mathieu-Daudé)
714f3dfd8d: hw/block/pflash_cfi02: Return to read-array mode on reset (Philippe Mathieu-Daudé)
7dcf2a7955: hw/block/pflash_cfi01: Reject out-of-range blk_offset on load (Philippe Mathieu-Daudé)
c12cd67241: hw/block/pflash_cfi01: Allow zero-count buffer write (Philippe Mathieu-Daudé)
0522a9457b: hw/block/pflash_cfi01: Register VM change handler once (Philippe Mathieu-Daudé)
a67cc2d476: hw/dma/i8257: Honor the command register group-disable bit (Philippe Mathieu-Daudé)
808365500e: hw/display/vmware-vga: Check incoming migration width and height (Peter Maydell)
555c5af38c: hw/display/vmware_vga: Reject attempts to set resolution outside VRAM size (Peter Maydell)
0b3a666499: hw/display/vmware_vga: Check for bogus FIFO_STOP and FIFO_NEXT values (Peter Maydell)
fe8c3c7149: hw/display/vmware_vga: Zero-initialize scratch space (Peter Maydell)
ea3ce90aaa: hw/dma/i8257: Read the mask from the RWAMB port (Philippe Mathieu-Daudé)
f2a3eb6bcf: hw/ide/atapi: fix abort on CD-ROM reads past LBA 2^31 (Denis V. Lunev)
bbfb3b2b08: hw/sd/sdhci: Report Auto CMD12 response timeout in error status (Philippe Mathieu-Daudé)
3ff2400ba1: hw/sd/sdcard: Reject zero block length (CMD16) (Philippe Mathieu-Daudé)
4bcf8c5b6e: hw/sd/sdcard: Fill SPI R1 response for rejected commands (Philippe Mathieu-Daudé)
2a9bd40be7: hw/sd/sdcard: Validate migrated blk_len in post_load (Harshit Mukhedkar)
a814ba092e: hw/sd/sdcard: Do not abort when writing DAT lines on invalid cmd state (Philippe Mathieu-Daudé)
b6a03b8645: hw/hppa: adjust CPU HPA on 715 to avoid broadcast address (Helge Deller)
226f3b2fb9: tests/functional/hppa: add OpenBSD CD-ROM boot test for qemu-system-hppa (Kirill A. Korinsky)
ae354c6042: hw/hppa: fix OpenBSD boot on B160L emulation (Helge Deller)
d8be4d3166: fdmon-io_uring: avoid idle event loop being accounted as IO wait (Thomas Lamprecht)
c020bf4696: hw/intc/arm_gicv5: Fix value of the IRS_DEVARCH register (Zenghui Yu)
d0ec72885a: hw/watchdog/wdt_imx2: Fix migration when pretimeout-support not enabled (Peter Maydell)
e2ea7400eb: target/arm: Handle "PMU disabled" in migration validate functions (Peter Maydell)
9b00833dfd: hw/intc/arm_gicv3_cpuif: Don't count a virtual EOI in EOImode 1 (Fuad Tabba)
a7de87e9f4: hw/arm/bcm2838: Route system timer interrupts to GIC (Jayesh Agarwal)
4ffa12178c: hw/net/rtl8139: Limit DMA transfers to plain memory (Peter Maydell)
d6a29ca67e: hw/ssi/aspeed_smc: Correct minimum_version_id in vmstate (Peter Maydell)
811ec415a6: net/checksum: Correct handling of checksums when IP options present (Peter Maydell)
434b0d52dc: net/checksum.c: Correct handling of IP header length (Peter Maydell)
2bfbe39d0f: gitlab-ci: Switch the msys2 job to use ucrt (Thomas Huth)
046384d89a: hw/scsi: Move shared LSI/NCR definitions to lsi_scsi.h (Keith Monahan)
093fed6f9c: hw/scsi/ncr53c710: Keep DCNTL.EA and DMODE.FC1 across an ISTAT.RST reset (Philippe Mathieu-Daudé)
000adf2cde: hw/scsi/lasi_ncr710: Limit max_target and max_lun to 7 (Philippe Mathieu-Daudé)
3350c9a7a7: hw/scsi/scsi-disk: Add quirk_mode_page_no_flexible_disk, use it on the 715 (Keith Monahan)
2f88286f4a: hw/scsi/ncr53c710: Do not load SBCL from DBC after a SCRIPTS phase move (Philippe Mathieu-Daudé)
d327d5b194: hw/scsi/ncr53c710: Cancel the in-flight request on soft reset (Philippe Mathieu-Daudé)
df235ec670: qapi: correctly mark 'ignore-unavailable' deprecated (Daniel P. Berrangé)
d590dd631f: docs: document 'unavailable' state is no longer output (Daniel P. Berrangé)
c00419a464: tests/functional: add Accept header when downloading assets (Daniel P. Berrangé)
9c5356169f: tests/functional: update to newer sunxi kernel package (Daniel P. Berrangé)
6a62af1ec0: crypto: add newline in error hint messages (Daniel P. Berrangé)
c13d68f43c: crypto: avoid overwriting Error object erasing keyslot (Daniel P. Berrangé)
31b27c0b64: linux-user: do not emulate PI futexes given endianness mismatch (Barnabás Pőcze)
7e20372641: hw/nvme: advance zone write pointer only once the write is committed (Klaus Jensen)
d31a68f013: hw/nvme: bound zrwa flush by the write area and zone write boundary (Klaus Jensen)
86d136c484: hw/nvme: fix open zone zrwa allocation (Klaus Jensen)
63c9653696: hw/nvme: fix zone descriptor extension allocation overflow (Klaus Jensen)
c448f7d212: hw/nvme: report data transfer error on failed dma (Klaus Jensen)
2bf4854e79: linux-user: copy nanosleep's remaining time on EINTR (Brian Cain)
7281c9b0a2: linux-user/hexagon: Reset hlx_ctx pointer on cpu clone (Anton Johansson)
f82aba047b: target/hexagon: Forward return address to HLX load/store helpers (Anton Johansson)
b0f076105d: target/hexagon: HLX, search for .new values in pair high register (Anton Johansson)
44ace7da91: target/hexagon: HLX, preserve scalar :mem_noshuf ordering (Anton Johansson)
a733150f7b: target/hexagon: Explicitly pass GP to helpers (Anton Johansson)
2bd98fffa9: target/hexagon: Fix disassembly of extended GP-relative accesses (Brian Cain)
60642d037b: roms: record the H2 commit in a file (Brian Cain)
4249709128: hw/hppa: preload a BTLB entry for the soft power button page (Keith Monahan)
9eb788b8ce: Revert "target/hppa: Move emulated power button into CPU I/O region" (Keith Monahan)
d945f73e76: target/hppa: re-arm the interval timer after loadvm (Keith Monahan)
d96e81376f: target/hppa: clear EIRR under the BQL and keep the interval timer matching (Keith Monahan)
08ed97c33c: tests/tcg/i386: compile test-i386-blendv.c with -msse4.1 (Paolo Bonzini)
470888ffb0: nbd/client: Don't leak uninitialized memory on malicious server (Eric Blake)
3b89d47491: docs/tcg-ops: Rename cpu_env to tcg_env (Chinmay Rath)
b96bec51a5: nbd: Pass back offset/length for all structured read replies (Eric Blake)
369852b536: nbd: Refactor structured payload interpretation (Eric Blake)
8f18c59c01: host/include/loongarch64: Fix build with 128-bit LL/SC enabled (WANG Xuerui)
c885271538: accel/tcg: Fix jump cache flush after large page flush (Richard Henderson)
8f2e232b9c: MAINTAINERS: Change XIVE status to Maintained, adding self as co-maintainer (Gautam Menghani)
517f7dbf79: MAINTAINERS: Mark PowerNV as Maintained (Aditya Gupta)
52fcda1d20: MAINTAINERS: update sPAPR status to Maintained (Amit Machhiwal)
dd0738c7fe: MAINTAINERS: Step up as maintainer for PPC KVM CPUs (Amit Machhiwal)
bc9494dfd0: MAINTAINERS: Mark PPC TCG CPUs as Maintained (Chinmay Rath)
8a91c8327c: hw/scsi: validate IU buffer bounds in vscsi_preprocess_desc() (Chinmay Rath)
902c849979: hw/virtio/virtio-crypto: Drain in-flight operations before unrealizing (CVE-2026-50625) (Thomas Huth)
0907e56e1e: accel/tcg: Adjust tlb assertions to allow stopped cpus (Richard Henderson)
1912765442: accel/tcg: Drop DEBUG_TLB_LOG_GATE (Richard Henderson)
bc1c13c212: hw/virtio/virtio-iommu: Fix IOVA address lookup (Eric Auger)
9a90624000: libvhost-user: return the backend mapping address for SET_MEM_TABLE (Simon Lucido)
e027283951: intel_iommu: Keep PASID cache consistent with PT fast path (Zhenzhong Duan)
8efc85f165: vhost-user-fs: fix virtqueue array leak on realize failure (Alexandr Moshkov)
27c730492d: backends/vhost-user: fix memory leak when vhost_dev_init() fails (Stefano Garzarella)
f818dc0165: hw/i386/amd_iommu: Mask address when calculating large PTE page size (Peter Maydell)
1d0777c4b6: virtio: Reset free_head on shadow virtqueue start (Li RongQing)


