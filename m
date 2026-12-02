Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B005E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=mETH7EnA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgZe-0000eH-3m; Wed, 02 Dec 2026 04:24:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYgZO-0000d2-US; Wed, 02 Dec 2026 04:24:11 -0500
Received: from mail-northcentralusazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c105::7] helo=CH4PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYgZM-0002RB-5e; Wed, 02 Dec 2026 04:24:10 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V7vhWC6hatKXF1kjgkL5A8IROHOmZcsNGYenj9Udyno8NMDwFKo/ZsLgbqH2x+w2k3iMGDW0gNQSHtPfoGHp77EyGSWG1/gDc7nCr8TWcdxRNAFbd238TB5ECqRKv2huKbxCTbFdJjpOKUcTuYRtK5aBEC2kcZq9SOpUpm+V2NxuTWjXxzRXtZmresr6C4KZTnEE09KWOiCB+81nKQw+VpskkJuuGKhL1QNC8XYTa2BmKL8DFMI3Ixd37X9Wj+ts/S5JTzHuJzRZx/L/v/RXMkqKnOgRYa4k88ZZvDucwUaWbL8MVUqhLZV448+Pdn0PViXH60WeOgDRAA5sxDU/4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eM2wcHT+yh9DRQk+qf9cSW8KisusFiBypMnz6Nrlr0U=;
 b=AQKshAvPbGFZHDDdhuglw0Vtq0J8JIW6hx+x0IYuN1Uhww8GSdfoxFhlB7uYG/kYyt+rCQR1D82Rjyh68025WtjlH+vAKKgKGISBICLUs3uSpfkUTrF+m8jPmZGdPl661VWgbEhgWTwFvVnjsqnXvxsfKwb38aDnDBZjHyfCeVEyYF0WkFoiS+gPC0xTT6g6pVhHVAxtD35UTr6uAn9AJzv9RRC0lJ2X89sWFwxUc/yG4AfUI0Swe1nUCiHWzShByFVbcHvBlQ6w9Zox0NLB1eRa0kL5Thlb06U8xx8Feh2xQ0pA22bNj+zu2fTeYB/5WB64lG9BO4FbaLhiSkMz2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=alistair23.me smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eM2wcHT+yh9DRQk+qf9cSW8KisusFiBypMnz6Nrlr0U=;
 b=mETH7EnA3ftBqpEMgCTicize7zFSTf2+x10mU718flzA1dbBNW3x1BNCOYduI7d7yZhY5CRCjZT6R1Q3BdIwsDttwlOvMCg8hoZNFyMMJT5lPNndrtkt/CHwQG+W1kI8FBe2KF+TVMIQ09qp5bxEBS3MgVcUxS9IR9QICEeJ9pj9Wmd0VjwztefUhdm9osY6wRPK32vDXAEglni+dVPxPer7wd7KEGYykGPQn+WgjF4BFXi/LEEqCziUPj7aGBGMpEeQ/IzC6wRwDceIxbGXokP0OisnJydgoSFI6QWUVQKO37vFy+v4DUH+iBjlWLJchau0vyIPCFjWSWcSJP347w==
Received: from CH0PR03CA0280.namprd03.prod.outlook.com (2603:10b6:610:e6::15)
 by SA5PR18MB927600.namprd18.prod.outlook.com (2603:10b6:806:474::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:24:00 +0000
Received: from BN5PEPF00046987.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::7e) by CH0PR03CA0280.outlook.office365.com
 (2603:10b6:610:e6::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 09:24:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114)
 smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com; 
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BN5PEPF00046987.mail.protection.outlook.com (10.167.245.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 09:23:59 +0000
Received: from axiado.com (unknown [10.4.1.32])
 by smtp.corp.axiado.com (Postfix) with ESMTP id E90844186B52;
 Wed,  2 Dec 2026 01:23:58 -0800 (PST)
From: Ratan Lal Dondi <rdondi@axiado.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: pbonzini@redhat.com, peter.maydell@linaro.org, pbolisetty@axiado.com,
 kchiu@axiado.com, spothuganti@axiado.com, komlodi@google.com, clg@kaod.org,
 jamin_lin@aspeedtech.com, nabihestefan@google.com,
 edgar.iglesias@gmail.com, alistair@alistair23.me,
 Ratan Lal Dondi <rdondi@axiado.com>
Subject: [PATCH 0/2] hw/i3c: Add Cadence I3C controller model for
Date: Wed,  2 Dec 2026 01:23:18 -0800
Message-Id: <20261202092320.1026213-1-rdondi@axiado.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF00046987:EE_|SA5PR18MB927600:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 93395828-8705-4713-e42d-08df5055ff87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|261009223027099003|18002099003|13003099007|10067099003|260925021311599003|260925022911599003|260925021911599003|56012099006|261022115727099003|261102123227099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: y01EkiHMOO7RttcjCLmI2Ll5kml3wMKZde0/U+fN39Nhtyfd2L20Lz6tWyKVRO+xzEYQBanAj9FIaxkMNmWfVCpllrOiicoYWSr0+cYPKBzWTP2BvKmoUjEPFcScT8vy+rTpnY278DSj4H7z8VloqVIy98YKbGSp2jsUc2yb9edTT7iNTlrCWLdbCl3nifZGn34za1CcIbQWmLZie6TfAXW9NcCQg639YzV7c206sI8XpJTxcQ53kvjqBKT2lpa+fQIMj6mRWIO9zpRU9QYeYbhVJZQw0OsauCn2t0S9eIDigZUwGnqbflWUeDNb6PweMvZ8ahx1wEDMjd3JA4WWI6EeqAhmQdDk1ruqnsWkmfDabnReANrprtQK+qliHItA3FC3IxDg4nBGtuZjKKe2jOpGZGMAYmiLsLUoBL8YttszQ4IMvCvBAx2X+wynrxHaIEXK6ZG7KbbENwTd3EyPRgu8fTj/dlFgfHnaIHGWxsqVlecISIpJTSEMBvqEdMLS/iMAe+QpvvMOiVuBukNZqS3ZXpWE8jKvF1tFqUP34th8I/qvu55HlZWRbnUkVqr7A/e2/opA8mXesSZh8y6pyxxLLf+eQ3SftxUyn+Kd12DlsMRlTqyI2iR2DWW0EqW5PSHMcjR9rifYgW4ukbr6jg==
X-Forefront-Antispam-Report: CIP:64.62.143.114; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtp.corp.axiado.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(261009223027099003)(18002099003)(13003099007)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(261022115727099003)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8PP3ayVMzWJmIH73O7JDMFWLa9xuqiI9DNNpO++UGeTYLsAPfcIqPkIPHf41T/6yBxMYn4X/unwT/QsqhgdsPLvdAoi0jRF7zLZDS6pkXpHDDLLxhVHhIKufzpcq1zbt+fKMr1PfWUA8kf2OgGoLaYcFdRNgiza2rUP0JNwqDB3rWsw4ZZj3NwNZ3iOC2NggwiGLtVO/sRp7r3b2AwNvZ25XEQZSlhThk3n7gfZEHF65k2rvdR+TjPPe1SqwL1ImEShZ/IdJAkTWPIYe/XWVUPO8AukZyCmtsFkXMv47wFEdhDOIoevPPWwkR/ANrXLArpsaWJ9DEabdb5erNSSEitWuCw40VbH29nO/PQ0EBfgc+Ld0ZIyWCn0/wWufxFrV0vSPIJXtumXLE4HWryXZxtUMJZ6mdO4ox56n+JDkAhIsjEEUrZJ5Ky49haicGXzn
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:23:59.7760 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 93395828-8705-4713-e42d-08df5055ff87
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7; Ip=[64.62.143.114];
 Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF00046987.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PR18MB927600
Received-SPF: pass client-ip=2a01:111:f403:c105::7;
 envelope-from=rdondi@axiado.com;
 helo=CH4PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patchset introduces a Cadence I3C controller model
and connects it to the AX3000 and AX3005 SoC.

The model supports native I3C and legacy I2C transfers, CCC
(direct and broadcast), ENTDAA dynamic address assignment,
the command, response, TX and RX FIFOs, and the interrupt registers.

Not modelled: IBI, target mode, HDR

Refer to the Axiado website for more product information
https://axiado.com/products/

Testing
-------

Linux probes native i3c and legacy i2c devices (tmp105, atc24c EEPROM)
- The tmp105 read a temperature from hwmon.
- at24c EEPROM read and write operation work
- mock-i3c-target device read and write operation work.


AX3000 (axiado-scm3003):

qemu-system-aarch64 -M axiado-scm3003 -nographic \
    -device loader,file=u-boot.bin,addr=0x3C000000,cpu-num=0 \
    -serial null \
    -serial null \
    -serial null \
    -serial mon:stdio \
    -drive if=sd,file=obmc-phosphor-image-evk-axiado-qemu.wic.qcow2,format=qcow2 \
    -device tmp105,id=tmp7,bus=cadence.i3c.7-legacy-i2c,address=0x48 \
    -device at24c-eeprom,bus=cadence.i3c.7-legacy-i2c,address=0x50,rom-size=256 \
    -device mock-i3c-target,bus=cadence.i3c.0,static-address=0x30,dcr=0x00,bcr=0x06,pid=0x0123456789ab    

AX30005 (ax3005-evb):

qemu-system-aarch64 -nographic \
    -M ax3005-evb \
    -device loader,file=bl31.bin,addr=0x88300000 \
    -device loader,file=tee-raw.bin,addr=0x88400000 \
    -device loader,file=u-boot.bin,addr=0x80000000 \
    -device loader,file=fitImage,addr=0x80100000 \
    -device loader,file=obmc-phosphor-image-evk-ax3005-qemu.squashfs-xz,addr=0x80B00000 \
    -device loader,cpu-num=0,addr=0x88300000 \
    -device loader,cpu-num=1,addr=0x88300000 \
    -device loader,cpu-num=2,addr=0x88300000 \
    -device loader,cpu-num=3,addr=0x88300000 \
    -serial null \
    -serial null \
    -serial null \
    -serial mon:stdio \
    -drive if=sd,file=obmc-phosphor-image-evk-ax3005-qemu.wic.qcow2,format=qcow2 \
    -device mock-i3c-target,bus=cadence.i3c.12,static-address=0x30,dcr=0x00,bcr=0x06,pid=0x0123456789ab 
    -device mock-i3c-target,bus=cadence.i3c.13,static-address=0x30,dcr=0x00,bcr=0x06,pid=0x0123456789ac

Based-on: <20261119071355.3520249-1-kchiu@axiado.com>

Ratan Lal Dondi (2):
  hw/i3c: Add Cadence I3C controller model
  hw/arm: Wire up the Cadence I3C controller in AX3000 and AX3005 SoCs

 hw/arm/Kconfig               |   1 +
 hw/arm/ax3000-soc.c          |  42 ++
 hw/arm/ax3005-soc.c          |  28 ++
 hw/i3c/Kconfig               |   3 +
 hw/i3c/cadence_i3c.c         | 769 +++++++++++++++++++++++++++++++++++
 hw/i3c/meson.build           |   1 +
 hw/i3c/trace-events          |   6 +
 include/hw/arm/ax3000-soc.h  |  40 ++
 include/hw/arm/ax3005-soc.h  |   9 +
 include/hw/i3c/cadence_i3c.h |  57 +++
 10 files changed, 956 insertions(+)
 create mode 100644 hw/i3c/cadence_i3c.c
 create mode 100644 include/hw/i3c/cadence_i3c.h

-- 
2.34.1


