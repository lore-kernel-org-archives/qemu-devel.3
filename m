Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6E1606A327
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 13:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=JJK5E5cT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HHbglJoI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:Subject:To:Date:in-reply-to:
	references; bh=wdx3X3MulDFH1xIWHvsb+RtTCbdWvzGPjkvsZbIf1Y4=; b=JJK5E5cT/UMIIi
	gxwpem6i681Azro382EHlhYHQsqYBCxmM7MotqpQuUj7DgTIUZSILhzuBGnNcfwPjWlqyBThjpauX
	z79SQaZvvNQUjfQgYzrdoad8pUZGloaqM8/BMK4o+qbiiUUkK49TiTSHU3Dj9wNHuPQBVc1iIIV8M
	DPbADiN1pB15WCbGURYE/oMb13AUbBUkSS3di/ghAje3uU/eaBPopNcDlWOrHuRcF1ahFy2rmRL+X
	FI0OPNF8ZEJ9KZ6JV6DojBOqjBDu7IwGHJx6Ou3r+BO9HE/Qn9DZAyJ8R4hm99HTZqN4CGpEbzK9r
	vohtPgkqN231H9xVeomg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcjLP-0007Zd-Dq; Sun, 13 Dec 2026 08:10:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xcjLB-0007Wt-Nc
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 08:10:15 -0500
Received: from mail-eastus2azlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c110::1] helo=BN1PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xcjL8-0002XT-FR
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 08:10:13 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MvCyX4xJZkfp9teUHTLjgDQuOkffGgdRm1zZXSpuyZvPArQrz7FgtBVJ1jqASioVffQY+nOeJi2a97MdaltZPcXG5LNqUQmdoDPYYAiwVpVviC4AdGk380qrg+O+EPNn6IwNNU0NxbAssmtMY0tBvYMlg3etD/ANiR8hyneQ5vbV9VtOApAjKinK0hyjrgMXR/KfyHF+v30xmgNOYfy9t2Nsrod5iPCUwXulDhwKFN4oxTdfYtRhJo5Un8MifVDSHZR9GPCW6XyHIW4E6KehSDAvfoRTqE/+rrSarlrLsHBCDLaPacMWpETiOhkrU9Ex0TmfCj6iQTv7Y6K8DN85ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sdlWHOreLpo2H1ynx3mbjsX2QuPm8d72jZxwrVqEGMs=;
 b=pzLsIM9yPg+3voienARoS/oRngKrxNGoIZ8lyVVutXn492JP8TGBs6Ue7Kd+qHtvMoCKrlLQLOVnpPLQUp7G5D7N1MOBSTZCWiV5g1sz6kazxS/U0hFYjdU2wvyhAEAIrXRqHcLkBbSPpon+qVj8t82W4iKfwi0Umy/PE3ZJIh/T3aj0kxBVXsDmbja+xZuskzkvM8dIpCv2+vJfK0hSEyhvXPuqm1SHKV7hVccBJ9SHSt6bFSrz7643iDY0Fmwc5JRtL6KQpS8c7EMJGcsO/SQQ2wvc3iLBfsZuRP1jvtItDpj7ckqe7QCDi1H8oZbzAaXC+IX5LlJPNYWXdNXjzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sdlWHOreLpo2H1ynx3mbjsX2QuPm8d72jZxwrVqEGMs=;
 b=HHbglJoITzmkp4Ey+M9mzEWU4tfa/P/Ko76/2n7AqciEU0g2wrN9BhOTRCKqbpGzyT12V59mpOUml53vzCzi1ocY72EV2RL520xASY+BKpU3Guwcq9nsrnkjhGHXV+stEU+K2QRb5FD+1a2CvYFUSMFongxjXQ7Qu5xjXLRAP3Y=
Received: from CH2PR10CA0028.namprd10.prod.outlook.com (2603:10b6:610:4c::38)
 by PH7PR12MB7162.namprd12.prod.outlook.com (2603:10b6:510:201::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:10:04 +0000
Received: from CH2PEPF00016D49.namprd02.prod.outlook.com
 (2603:10b6:610:4c:cafe::3d) by CH2PR10CA0028.outlook.office365.com
 (2603:10b6:610:4c::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun,
 13 Dec 2026 13:10:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D49.mail.protection.outlook.com (10.167.244.118) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:03 +0000
Received: from localhost (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 12:48:23 -0600
Date: Fri, 11 Dec 2026 12:48:03 -0600
To: <qemu-devel@nongnu.org>
CC: <richard.henderson@linaro.org>
Subject: [ANNOUNCE] QEMU 11.2.0-rc4 is now available
Message-ID: <ijd7iybbans7esffo6tolqosp4sexjpd3fk7kkuidglkon3qkc@ydted4eqjudf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D49:EE_|PH7PR12MB7162:EE_
X-MS-Office365-Filtering-Correlation-Id: d2b68a78-5abb-49a7-2a4a-08df591a6685
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261022075727099003|261026130827099003|261022113327099003|261022115727099003|261026121527099003|261026135527099003|261026140227099003|261028144727099003|261021123027099003|261021135927099003|261021130227099003|261021121427099003|261021133027099003|6133799003|261009223027099003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: zR0j3s1U2Pl2h1BFAdQb4X8XYvwEnBivmk2ASw+Khp6FbOoDuSU3l+I3kv5bxSzKhkFKcA9SFRJzsl/glQ9KAEb6qacCBEINPNUsbNHjl7VtXgpQFecwhYN6e/iDDFLNenf3ees7kf9agsGKVhwlOPKJYOgqVqdD4DucCL/GAeuMLOqFlZB3ObkNHdgjoJg3brVcNyiNB1XqABilVH6yn9WLHbCPjHMFUX1nF0PbZw0Pp4HEXakX5o5Pw4HbzfTGjWQY0wXkUhCwsC/fPdhuvAs/iq+sdRxQpaNhBXYm6yhAEsJKf73xfNWNWMiFiiDI16wiNLR8zrcPerbjoQUAqav0oN5t+xlwzzk0xVqQVJirbpUdCe+XckE9WaVEEWF8/nxRnPzZM7zVOthrJOepJSc1CzbTKB6Ef/cZQId1AezywkkNeRzohxbAsSWq8anqJ8jE+G5GnNJ8O65qL0VI13lk+218aAbw3nfIMwKp4fR3LkWzBFPWrhJOE2HKB4IGI1Cw3QQmWCzYMOLduoSd5c3Eh143qIMnIVTsLbh5+a0hhohgN7SV2O3WI+hPGIH96fB6qwqWOoZRQeandHEG+CAAu0U37eTAuM12ss6vkwEUOsbbtZ7emEKS8gb0vM7uaGev5u79PKCUlQGNT+Vx4g==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261022075727099003)(261026130827099003)(261022113327099003)(261022115727099003)(261026121527099003)(261026135527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021135927099003)(261021130227099003)(261021121427099003)(261021133027099003)(6133799003)(261009223027099003)(11063799006)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Vjm1sojp9VR53TMU3XKKSxbgKqfdZDIbLspmYxdY9cnEerX+aSUaCEuY6xcQRS4E76TEKywtk63izkcNkGtnPNmqa1GDqgzTiYMsky369VFyszUklNmpP/2GxOXLoxzGfgiItiPHeMngVT2kZscT9bDpzGHveKCYLE57asQNS/mvCVL9WJ7enOnxz2RWoeOHkeyGRA8MYsCpN6TDSp+Br14JZ5LvLojF73+wxw25IAOpbCjzPBwg1PWogy36Qp38WVXQ9koSNWaJd+INTirrcHsZgnogd+EaCDbGLiZuOnWvsPO+/RGly0gc6EaiaJ0Zb4djZ4GTxhzBu9nXcdzh6yFk9XsdD1DalPFGZqP43WBMIHAxwOFazh8iwJvem13UB458NiUwBKNuBD34I4zSRE4njTxbl0auCmZfA46veaq6xRbT5CytisYhh3NcBO6r
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:03.3377 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d2b68a78-5abb-49a7-2a4a-08df591a6685
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D49.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7162
Received-SPF: pass client-ip=2a01:111:f403:c110::1;
 envelope-from=Michael.Roth@amd.com;
 helo=BN1PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
fifth release candidate for the QEMU 11.2 release. This release is meant
for testing purposes and should not be used in a production environment.

  http://download.qemu.org/qemu-11.2.0-rc4.tar.xz
  http://download.qemu.org/qemu-11.2.0-rc4.tar.xz.sig

You can help improve the quality of the QEMU 11.2 release by testing this
release and reporting bugs using our GitLab issue tracker:

  https://gitlab.com/qemu-project/qemu/-/milestones/20

The release plan, as well a documented known issues for release
candidates, are available at:

  http://wiki.qemu.org/Planning/11.2

Please add entries to the ChangeLog for the 11.2 release below:

  http://wiki.qemu.org/ChangeLog/11.2

Thank you to everyone involved!

Changes since rc3:

20c0565dea: Update version for v11.2.0-rc4 release (Richard Henderson)
ac332a3c25: hw/uefi: Fix double-free in build_trust_list_authvar() (CVE-2026-149289) (Thomas Huth)
49d5541cb0: hw/display/artist: fix off-by-one in VRAM read bounds check (Tristan Madani)
4001fd18de: hw/display/tcx: validate blit source address against VRAM size (Tristan Madani)
a09e5b8b9d: hw/display/sm501: validate framebuffer and cursor addresses against VRAM size (Tristan Madani)
3792ba5544: hw/display/g364fb: validate display window against VRAM size (Tristan Madani)
b9231366aa: tests/functional: update URL to rs6000 firmware (Daniel P. Berrangé)
fe9c7fa0f1: disas/sparc: Use unsigned long for shift operation (Ankush)
5bf8abee3f: tests/tcg/riscv64: use rva23u64 cpu for some tests (Pierrick Bouvier)
fb0331402b: usb-host: Reset device state before updating endpoints (Dongwon Kim)
2f19344d03: net: Don't assert when net_socket_send() hits EWOULDBLOCK (Peter Maydell)
5b88a02799: net: Handle QIO_CHANNEL_ERR_BLOCK in net_stream_data_send() (Philippe Mathieu-Daudé)
e5eb1cd333: target/i386: report hyper-v crash info for KVM guests (Marc-André Lureau)
e4724157f0: hw/ufs: Complete rejected query requests with OCS SUCCESS (Nayeon Kim)
1ec51a500b: hw/usb: reject a transfer whose direction contradicts its endpoint (Shubham Antil)
96ac69c9e9: hw/net: at least one TX queue and RX queue (Andrew Nguyen)
572151bd63: hw/misc/i2c-echo: Fix quick smbus transfer (Chaitanya Dhere)
427cee693e: virtio-console: skip NUL terminator in port name (Manos Pitsidianakis)
952c0f483b: hw/virtio/vhost-shadow-virtqueue: clear ndescs after use (Connor Kite)
632b0c71d3: whpx: i386: do not override CET/IBT CPUID values (Mohamed Mediouni)
1ef95675a4: whpx: i386: make nested virtualisation init failure non-fatal (Mohamed Mediouni)
8717d3a18d: whpx: i386: only do partition reset when exposed (Mohamed Mediouni)
348c92bd44: hw/scsi: send error response when descriptor validation fails (Chinmay Rath)
696f0d7743: hw/virtio: don't mark virtio-crypto as secure (Daniel P. Berrangé)
e934c5d9ac: AGENTS.md: make the human part of the design process (Paolo Bonzini)
be19a63b44: AGENTS.md: let agents know what the participation rules are (Paolo Bonzini)
d16faf691c: docs/devel: relax policy on AI-generated contributions (Paolo Bonzini)
92ef6a9572: tests/functional: update to newer sunxi kernels again (Daniel P. Berrangé)
74581bbcea: io: fix EOF check in websocket decoding code (Daniel P. Berrangé)
87d784f6b4: io: fix busy-wait when uncorking (Daniel P. Berrangé)


