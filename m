Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899E5606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 22:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=BYX5Mi4X;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=b2gzYD4v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:Subject:To:Date:in-reply-to:
	references; bh=R5RDTzvEgxKn8vNBZoulFuDpVFgQYiY6R6SMxzyAFk0=; b=BYX5Mi4XK6y1TA
	31++KABfdoMUvRFah5csaZT103w9yDqB41nTk3Xol12tBpUlPNq0BFF7t3R6/3zVkYl2+sk7+WCV/
	XHH1Fem2fDmwoBklGNoS/jq7tHLs55+sJKLEFX1w5uO9TT5xjc8mLCQ2xk9taoDl/JKKs2FH5Hx+o
	L0x1hE8FGSW4mhzc+ywD8yLOGBGdVtzCQ3JAa90wc2qKnM+KyGuakjCUyOURSiv2JssDiyLk1j6eb
	tCIqM/foK5A6CyQWM7ixbuDtaNOBxgQWG8cze252/vQotJ7wAAlE8LRBhi/PqjtRDONBPj+ZV096s
	qKHrVTZ8uNbku34ptVYg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZbZf-0003AP-Qn; Fri, 04 Dec 2026 17:16:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xZbZd-0003AA-J0
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 17:16:13 -0500
Received: from mail-northcentralusazon11013025.outbound.protection.outlook.com
 ([40.107.201.25] helo=CH4PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xZbZa-0001sm-VF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 17:16:13 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p4KtdhENImHxNIBRnidIrYaWctSYyYIsLH9w9pkzNAOLwNBYkcqmJVgptZAyrWdOn4qj9xd53rEgQlpiNGzWxNS96oVViF3Wg4hGUUhefuSkkKzRPIrdJwuSRSPH08Saud3UBTQHCX6jFFeHiUda+mvfllFjprCXSQWWEVb97i+j5knLh4vJI64B2e/LSgA5obAkVA+tfLDI0wZHR/iqGkNQg08HKFcmfjQr82EeBnQ03yaxa72nRX1Bhn/EVf7DjX+Mt5XZ+cE7yaSHE/vGHdd/HFWAP9k33LWvpMFeuRJqgsgXeH6avZuszxNdV1sOuUM/3uPBcCosrMtY2VFAyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/l8kDZfSNAuE914Nq5rhAnsJVu4oYEKfd8nOt8eyp0I=;
 b=YbqJxixDt3LJlIvwtFNg7/JLPF+K4Mbcy7kDA/JEE+vDiBKKpNjPMfegbrUTLr34CaOj1zjdp6O3inlGzBTfSnKmBocqYBNPkbfSaSqkCr1Tqhr6ptbvkatyArGu8hYQmTNkYx5+MpsNR4KLeYwN6OuCkiWRRFNeyetq6t02QT8EAawLShJzrCLMxvGz/RLyPdTRbuLfwIIJ3u7seeS5wvyf2t3QmF/9zTHgAfzAx2vut/GWVYEiCWN/U1guhtE5Pored6lmo1XXEsM/QbCM4j86W/U91SZZpjNVGEEFdhNbDqkah2ChTk6QUwGpR1lBQ8epKKkh72vLudXnrlY7hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/l8kDZfSNAuE914Nq5rhAnsJVu4oYEKfd8nOt8eyp0I=;
 b=b2gzYD4vbZfRfEShmKpgZBKApK5o7SLM65tjiF7dmBqppGd+pZsNeeb3HHB27M3fOFDrOEpQh793nXFMEBM7GOsUYV4S2WmrqipoXk4gwyot1OjjWSN7tIEZsrsIYRVCz2c5FLS7tcxl2f8pBgXlGYUEK0IiLEOWgK//F91nBWg=
Received: from PH8PR02CA0013.namprd02.prod.outlook.com (2603:10b6:510:2d0::14)
 by PH7PR12MB6394.namprd12.prod.outlook.com (2603:10b6:510:1fe::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 22:11:03 +0000
Received: from SJ5PEPF000001D7.namprd05.prod.outlook.com
 (2603:10b6:510:2d0:cafe::25) by PH8PR02CA0013.outlook.office365.com
 (2603:10b6:510:2d0::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 22:11:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D7.mail.protection.outlook.com (10.167.242.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 22:11:03 +0000
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 16:11:03 -0600
Date: Fri, 4 Dec 2026 16:09:47 -0600
To: <qemu-devel@nongnu.org>
CC: <richard.henderson@linaro.org>
Subject: [ANNOUNCE] QEMU 11.2.0-rc3 is now available
Message-ID: <2jvw3xjehfdyz3ekwgjxst3kyvs5rwybofkufpmclszrm3hbsd@blsv34tridp5>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D7:EE_|PH7PR12MB6394:EE_
X-MS-Office365-Filtering-Correlation-Id: fc10eb02-01d2-4c32-5b57-08df52537c93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|6133799003|261009223027099003|3023799007|13003099007|18002099003|10067099003|261022115727099003|56012099006|261026130827099003|261021123027099003|261028144727099003|261026135527099003|261026121527099003|261022113327099003|261022075727099003|261026140227099003|261022105027099003|261021133027099003|261021130227099003|261021135927099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Jwl41xiF1a7ksjDzxUuNI/od01KWikIQ/CMcpqqCY1zDQaUN4nFu9VjbXhav47wIT27A8YILnvMOBRHT+dEalBMdoA51XRIVJSlwsKSVgyjfIO0TsjNZX2ElNN3Fn+hc4Jp828jE3H+IwMg+Iz1goaHBY5SbZ+ikD2PxiQT690Pj58hdNZqD+94pNZR0MNoBrjIdXbeazxY3vLemv8DKAQOK9THRTsDj8Ft0qBLBh5Snpg+ioADHH80EFBCPS3ABMvWXNuHkLR47v4ZUtqnADK+kdddLxKEhtJp/MvOp3oj0QaA5xWjvOJ3onRIeo0KEVD0ttT6XyeRKHf8y5TD8k986NbryovZt8UfLM2vmzfZsXHTU5uqrFc4QmSiNOSGqTdT510YrqbVdffPlCFKiox7drF8mGwl64H/ZnNK34MwY8PYZ5lbSYyxgc03hdIFp/UmuqKHIGbQfDTw65tcm8hM1gDktzo/5kQwbN/r7LsEJqQUgAzxT5CbAXSEMFS0RxexfLaINOdeHx/ElbcxAZ5nFCsti9aZruVC9PK7b4XS4dqayH5/xRKuAVGXd/SfDQrdCbbPAwZT2ykgBXt1qaC1sY2zJiSLbIWgzg5Px8R4Kma8sWVxyKH4G7FgM5UeGSP9Gkop6nkW9ax+lRK+HQQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(10067099003)(261022115727099003)(56012099006)(261026130827099003)(261021123027099003)(261028144727099003)(261026135527099003)(261026121527099003)(261022113327099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021133027099003)(261021130227099003)(261021135927099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AI2mwhyAq1iiXgdva6pTngf4v77JjXsBgJ/IQgD+ni0s8YuWdnZtjw+Ov3UGuV4cSIymUshTYXxabFrcL0AQSMhz5NDJaBMe1jYeBNKbE8Ms6aqI/EZzzf6agVj+reM3YU0odwtu9puVjcmR0oMrOMkKAAqLPkDUgIXKtclR1LypiIRr2JDUY26C75apNSDW9ZuPzfzb1guzrQ1k7CWEmDJa8y1qpnVCwaMwL1LIagfdzTi5NzC2R7osroQdZrlVPicPZhIRxWotKUye46zK1x1CyFoRxCdZBhmMNvrI7w/T/KeQtmOvDhRtfCoQdyrucX7FweZ1ah2idBO/UJPa3VH9n1pa1S504kMX6Lzn36bULQu5k8+kVu6k0966SKvepkkjH56Zcr6IOvGQHk3zanfUpy3kvow2IFmjW8fnXCLwOelkbqSmK0LNXFb5s3O2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 22:11:03.5034 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc10eb02-01d2-4c32-5b57-08df52537c93
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001D7.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6394
Received-SPF: pass client-ip=40.107.201.25; envelope-from=Michael.Roth@amd.com;
 helo=CH4PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-to:  Michael Roth <michael.roth@amd.com>
From:  Michael Roth via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On behalf of the QEMU Team, I'd like to announce the availability of the
fourth release candidate for the QEMU 11.2 release. This release is meant
for testing purposes and should not be used in a production environment.

  http://download.qemu.org/qemu-11.2.0-rc3.tar.xz
  http://download.qemu.org/qemu-11.2.0-rc3.tar.xz.sig

You can help improve the quality of the QEMU 11.2 release by testing this
release and reporting bugs using our GitLab issue tracker:

  https://gitlab.com/qemu-project/qemu/-/milestones/20

The release plan, as well a documented known issues for release
candidates, are available at:

  http://wiki.qemu.org/Planning/11.2

Please add entries to the ChangeLog for the 11.2 release below:

  http://wiki.qemu.org/ChangeLog/11.2

Thank you to everyone involved!

Changes since rc2:

f210851c08: Update version for v11.2.0-rc3 release (Richard Henderson)
9a3f339ca1: backends/iommufd: Delete FD during backend cleanup (Eric Farman)
36dcd51bbd: meson.build: windows-arm64 build fix, use _setjmpex instead of (removed) __mingw_setjmp (Pierrick Bouvier)
bd107c5602: target/hppa: Fix tcg_gen_goto_tb assertion (Kirill A. Korinsky)
c06e442945: tests/qemu-iotests: cover the dmg LZFSE truncated-decode fix (Julio Faracco)
7341f17fe3: tests/tcg/aarch64: test WFE after a failed store-exclusive (Frank Mehnert)
0bc215484d: block/dmg-lzfse: reject truncated LZFSE decodes (Julio Faracco)
37553c2db7: block/vhdx-log: Fix loop index type in vhdx_log_flush_desc() (Peter Maydell)
462cfd7b76: block: Restore fast path for non-serialising requests (Kevin Wolf)
3af4d0a059: tests/qemu-iotest: Add test for qcow2 image with empty reftable (Peter Maydell)
6345efb9f3: block/qcow2: Detect corrupt images where first refcount block is empty (Peter Maydell)
5a050f59c1: target/arm: set the event register on a failed store-exclusive (Frank Mehnert)
a1fbdb9361: vfio-user: block migration (Oguzhan KAYNAK)
9f9b438384: vfio/pci: Fix crash when BAR has zero size (Cédric Le Goater)
b46214b244: tests/unit/test-rcu-list: Drop unused n_nodes/n_updates counters (Cédric Le Goater)
ac1e2121d5: tests/unit/test-qtree: Drop unused destroy counters (Cédric Le Goater)
e4c231a5c0: tests/qtest/migration: Drop orphaned tmpfs global (Cédric Le Goater)
7144acf918: qemu-keymap: Drop unused ctrl modifier (Cédric Le Goater)
556f52f5fb: qemu-vmsr-helper: Actually drop privileges (Cédric Le Goater)
d639f909a0: hw/net/can/ctucan: send a Ready TXT buffer that has priority 0 (Yashaswin Sharma Puranik)
29daa8a45e: hw/block/pflash_cfi02: register VM change state handler once (Peter Maydell)
4c3e4cd885: hw/nvram/spapr_nvram: register VM change state handler once (Peter Maydell)
93e8960718: hw/misc/mac_via: register VM change state handler once (Peter Maydell)
2054d12c91: hw/virtio: Remove hw_compat_4_1[] array and "x-pcie-flr-init" from virtio-pci (Thomas Huth)
63b65d8748: hw/i386: Remove the code of the obsolete pc-q35-4.1 and pc-i440fx-4.1 machines (Thomas Huth)
97f8b1794a: hw/net/can/sja1000: fix receive FIFO corruption (Haseeb Ashraf)
dec50842c1: hw/sd/sdhci: Gate Auto CMD12 error status on its enable (Philippe Mathieu-Daudé)
e91093ce55: hw/sd/sdhci: Treat Software Reset bits as independent pulses (Philippe Mathieu-Daudé)
42c4c78383: hw/sd/sdhci: Cancel queued DMA progression on DAT reset (Philippe Mathieu-Daudé)
b04f29e78c: hw/sd/sdcard: Fix incoming migration of SPI mode cards (Philippe Mathieu-Daudé)
48dd923e01: hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ (David Woodhouse)
efb7611091: hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op (David Woodhouse)
bc1237db34: hw/xen: Bound the rep count of PIO and MMIO ioreqs (David Woodhouse)
e8b434c846: hw/net/xen_nic: Bound the TX and RX rings' producer index (David Woodhouse)
795d5978b2: hw/9pfs/xen-9p-backend: Close event channel handle on disconnect (David Woodhouse)
d9718fd3cf: hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters (David Woodhouse)
dcc10e5046: hw/9pfs/xen-9p-backend: Validate the request header size field (David Woodhouse)
2d52226f80: hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs (David Woodhouse)
de0a9f21b4: hw/char/xen_console: Fix buffer trim when size exceeds twice the limit (David Woodhouse)
56456b0ef9: hw/i386/kvm/xen_xenstore: Apply offset before truncation in xs_append_strings() (David Woodhouse)
7b365dc81d: hw/i386/kvm/xen: Don't leak gnttab handle on reset (David Woodhouse)
17879693d8: hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port() (David Woodhouse)
20233b744d: i386/xen: Don't inject event on invalid port in qmp_xen_event_inject() (David Woodhouse)
c8cf485ff6: hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector() (David Woodhouse)
41f4a4554a: hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations (David Woodhouse)
3956cee34f: hw/xen: Validate grant copy segments against the page size (David Woodhouse)
c5b271d4a5: hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs() (David Woodhouse)
1143191d55: hw/xen: Publish backend features before setting state to InitWait (David Woodhouse)
ae7b83833c: i386/xen: Free Xen vCPU timers when a vCPU is destroyed (David Woodhouse)
e875866edf: i386/xen: Don't resample GSI when per-vCPU upcall vector is in use (David Woodhouse)
2541bb7d28: hw/xen: Fix partial request header handling in emulated XenStore (David Woodhouse)
1b82664089: docs/virtio: add note about virtio-gpu acceleration (Alex Bennée)
b89336344d: accel/tcg: update stale comment for cpu_io_recompile (Alex Bennée)
28ceb1fd03: tests/qtest: remove unused prctl/procctl headers (Brad Smith)
671b0d60bf: tests/functional: use immutable tuxboot kernel URLs (Marc-André Lureau)
dc797e8687: MAINTAINERS: update security reporting links (Alex Bennée)
b4ffdde529: MAINTAINERS: use consistent capitalisation for Alistair (Alex Bennée)
f8508ddfe0: MAINTAINERS: make LIU's entries consistent (Alex Bennée)
dbb7e40b48: MAINTAINERS: update Daniel's entries to be consistent (Alex Bennée)
23f93333cd: hw/hexagon: honor configured RAM backends (Brian Cain)
bec85cbf89: target/hexagon: raise decode failures at the faulting packet (Brian Cain)
7ce1c6dd50: target/hexagon: report the faulting packet for stack limit exceptions (Brian Cain)
6b3546465e: target/hexagon: deliver floating point exceptions after the packet (Brian Cain)
219748ce2c: target/hexagon: fix get_exe_mode assertion in hexagon_stop_thread (Brian Cain)
f8cb32336e: target/hexagon: bound packet lookahead to the current page (Marco Liebel)
d84a208320: target/hexagon: read the old predicate value through C4 (Marco Liebel)
ff4c3cf7ca: gdbstub: reset supported features on Supported request (Justin Sapp)
ad1adcef36: contrib/plugins/uftrace_symbols.py: ignore warning reported by llvm-addr2line (Pierrick Bouvier)
16dff85459: tests/lcitool: Switch to a newer version of netmap and check it out faster (Thomas Huth)
20a2f95615: hw/char/goldfish_tty: Fix signed data length (Laurent Vivier)
363d7b2828: hw/uefi: accept a PK enrolled in setup mode (Martin Pitt)
e71c246816: qom: Really add 'confidential-guest-reset' feature (Markus Armbruster)
af06759df6: target/hppa: Defer PA7300LC multiply assists (Kirill A. Korinsky)
14a689ca0b: target/hppa: Defer PA7300LC FCNVFF on NaNs (Kirill A. Korinsky)
ff85cc4f25: target/hppa: Emulate FREM (Kirill A. Korinsky)
330f29830f: file-posix: Fix loss of QAPI feature 'dynamic-auto-read-only' (Markus Armbruster)
7756285aa3: python/qemu: Don't choke on unknown members in QMP replies (Markus Armbruster)
4eb1b6dbeb: tests/qmp-cmd-test: Simplify @qapi-type test (Markus Armbruster)
fe0cbc34d4: mc146818rtc: set PF even when PIE is clear (Paolo Bonzini)
ac27a3d0af: i386/cpu: Remove AMX-TF32 CPUID bit from Diamond Rapids (Chang S. Bae)
e66e5d5e35: hostmem: allow building without KVM support (Michael Tokarev)
a26e962fd4: target/i386/tcg: apply zero extension to 8- and 16-bit NDD destinations (Paolo Bonzini)


