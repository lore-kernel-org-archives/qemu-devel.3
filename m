Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC860606A337
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=LjOp9SZh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhuH-0008IC-ER; Wed, 02 Dec 2026 05:49:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYhu9-0008H7-QW; Wed, 02 Dec 2026 05:49:42 -0500
Received: from mail-southcentralusazlp170120001.outbound.protection.outlook.com
 ([2a01:111:f403:c10d::1] helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rdondi@axiado.com>)
 id 1xYhu6-0003d2-CP; Wed, 02 Dec 2026 05:49:41 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MBJtVsjz1H/2w/8lSe7ajEtOplodIVYn1NJhP/XkYAxolLvIm9Eimtd8fkwpG6PaQf7GfNCKGbCN+DcD25rcif+hiP8SFk1raLsRT/fpa3BN5uCARBeDJGxrnw25DmlEIlCv3gOAJHojjld/ATv6cwrYiStiUI/q7GFtNi7sebkoUuOMO9KN7GeGzksipsZH4icsViiFsUvVsEFkqyFrzDmgtFwu8M8bbF67vPshtj88beI+lZbV64KnbJwNkMm7/9uCjsVHK1xba7ERYhCKPZnFzhBP2Unwozidow7Pto9B1tXRy+7FEdC23Nk6oDPfUEBWoylRa6RWt68xUoep0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tSCPsoi7n76oZwjvaIhMOrocXbgFrBmkiT+UK1jgoLU=;
 b=rx0kMhnpX3cheGadma+nhIyKG03+EOKq5YIqiTmq2m842HMWVyz/kApUseKbKtM1OiQmx8qyECJrQn9fUcu3XjpIC6NqB8xM25rUGVPBWlVwCAVdgedDrCjfF9EesctGF4UL5Uu3SIHYoKYUu2xqeInGsWep3LIvKkObdecnSQEEOoudEM3WuE7sW6fGzHOqS8bgI4hR45e1JNkedwzSLGzAaItxrOVkF8ZMlFf/BgLP+W1UUg7FrkEnbzKp6AOGTQiWoqzXR2Rg/U4iSIkG410RI5HlQwg3DQLvRVyYhL0kcbrz7UvhMN0NzWHGFDeaxMTWgV7LPTwRSiYmlx5zlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=alistair23.me smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tSCPsoi7n76oZwjvaIhMOrocXbgFrBmkiT+UK1jgoLU=;
 b=LjOp9SZhtCuWR6n/F0ZBnli73DuBd+xfEoZxN3yAYGcrwytyQadrmjm+hhhm/jmJO1K1EY1t8iwHqSDNQxB9SDAXrYriK4q6THj01yebwu/xJlDXHQkPNrcWdjSNvm/Or7Ea6poLWfNVBW8bihaOT3CasF45PuP+wmG4XIECLZNaGBcd1p+i0IHec8hl7S50KCStRQfidb61eWy3HwYC42AzFFYafBIsCEhMsGDoZ89ZOOo+xdJEHgyToc8m/JkWjagKHx95fYTZXZ0+vBxTeaxKd3yMa5V3Lj3rdIso2RDrAMoCW42+ELZFE4JbQs39V/cLW4y3sNxx2YDbMmzajA==
Received: from BL0PR01CA0088.prod.exchangelabs.com (2603:10b6:208:25::37) by
 IA5PR18MB988726.namprd18.prod.outlook.com (2603:10b6:208:609::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 10:49:32 +0000
Received: from BL2PEPF000352D8.namprd02.prod.outlook.com
 (2603:10b6:208:25:cafe::39) by BL0PR01CA0088.outlook.office365.com
 (2603:10b6:208:25::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 10:49:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114)
 smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com; 
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BL2PEPF000352D8.mail.protection.outlook.com (10.167.254.8) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 2 Dec 2026 10:49:31 +0000
Received: from axiado.com (unknown [10.4.1.32])
 by smtp.corp.axiado.com (Postfix) with ESMTP id 1887F4186B52;
 Wed,  2 Dec 2026 02:49:31 -0800 (PST)
From: Ratan Lal Dondi <rdondi@axiado.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: pbonzini@redhat.com, peter.maydell@linaro.org, kchiu@axiado.com,
 pbolisetty@axiado.com, spothuganti@axiado.com, edgar.iglesias@gmail.com,
 alistair@alistair23.me, Ratan Lal Dondi <rdondi@axiado.com>
Subject: [PATCH 0/2] hw/i2c: Add Cadence I2C controller model for AX3005
Date: Wed,  2 Dec 2026 02:49:24 -0800
Message-Id: <20261202104926.1076860-1-rdondi@axiado.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D8:EE_|IA5PR18MB988726:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 4090e0d5-ba58-4317-3586-08df5061f285
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|1800799024|36860700016|23010399003|261009223027099003|18002099003|3023799007|13003099007|10067099003|56012099006|261102123227099003|261022115727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: /BjLcixOh7IIKhUbZSC11wvGOwIAsfIAIwBCkIHWMSY+vIExLsL+7aDSjHgIg0QrlsJT5Zs87YLT4pHC3hF4BaNL+ktk7pNS0H6OOZh2HJ4yA8dqHl7BFb8b2bkZsVsGobxxuPV4VbAqZgkrYKKRcLSiojChzAKf5IGmzzc5eoyEyzUQ6XPJA1NhgUr/Any1NtjSafiOX76Ln9LpS6B9ac56+KEnb1ORnxA/4Ef/XnImv0x3aE9e20Uoq1aZ09s5jRBOhkszaCKtRXvUN+/3s+p5oz18hXW+Yd5TmilCVFTGK08ca0kIL4pKC5hSMSqHNMiYera1n8jBaBO+ZCFzUhDTGW3MV3uBah+MXmAAjQPbp2bMtvplQD33aXRU+bt0EOgxrp2FZ+nxGMPHs4GyMkEXuzG62Cl9iLYc+o1rPclVxrsZe3AMcrJgn9o0a8ju0cHcD9zGTRM0ocNqNxaqJjvamwMkMbFYJ2cwZZp38Hc9c2o0IV9Blm5oy8RYt9gNJC6slzzs7uBLbAfFwiaM00DeEV9JJ0/pAyYaev1NkvlDYeUTBeqQ5AR8I5/Q0/kBomhxx6uvl8oZwyMgHwzuN7M6FnMSi5gNVkktC0KBOWsVoH0lwCPq7G83tsTpnPI84prwnHIKuZbza9RcFvYEqA==
X-Forefront-Antispam-Report: CIP:64.62.143.114; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:smtp.corp.axiado.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(261009223027099003)(18002099003)(3023799007)(13003099007)(10067099003)(56012099006)(261102123227099003)(261022115727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: q1SgAy5eJWVeKSEbTQqTQwLFyth46GODq0jM0aQNS1APF8Pqvq9hc3RKa99VroAvguL627GJT+SUsIcAulsLrEIe2No0qERcCdnMnKdTEe9ey7l+paJiHAo4nw9PdGSxNY9GoZoSiFici5KetmH4Npc6cD+Z+TypyqcArUUnLm8fB711gTwRhLObnlqiijy8QFdguU0gVKhQTqpRGSBKtb7CTyW7+QYZ6jaSjW900ZiF2iFkfsOxmgMepqw6p2O5bOAoe2rlKBqJbntkTmHSw+T6YwSsSVAc4nPm94Y53Fzbcj8KMXNVlCW6poEU5olZ9cXbcTzajltw07Mm0UKvaAjArq+MT1SnB92DFfwJuZPhwJk+xgsS15266+zr+azcy5w+Orkq6H/+6YJBTtFsdsPmGWpt/wV1qHhqfJLZaV2nHBEuMgonz28XNK9nGlXK
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:49:31.9077 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4090e0d5-ba58-4317-3586-08df5061f285
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7; Ip=[64.62.143.114];
 Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D8.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA5PR18MB988726
Received-SPF: pass client-ip=2a01:111:f403:c10d::1;
 envelope-from=rdondi@axiado.com;
 helo=SN4PR2101CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patchset introduces a Cadence I2C controller model
and connects it to the AX3005 SoC.

The Cadence I2C controller model is based on hw/i2c/cadence_i2c.c from
the Xilinx QEMU fork (https://github.com/Xilinx/qemu, commit da85c8631e68),
originally written by Peter Crosthwaite.

Changes from original:
 - Move the fifo_* API to fifo8_ (e.g. fifo_is_empty to fifo8_is_empty).
 - Remove DB_PRINT debug macros, replaced with trace events 
   in hw/i2c/trace-events.

Refer to the Axiado website for more product information
https://axiado.com/products/

Testing
-------

Linux enumerates the I2C devices; the tmp105 sensor reads the temperature 
from hwmon, and at24c EEPROM read and write operations work.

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
    -device tmp105,bus=cadence.i2c.16,address=0x48 \
    -device at24c-eeprom,bus=cadence.i2c.16,address=0x50,rom-size=256

Based-on: <20261119071355.3520249-1-kchiu@axiado.com>

Ratan Lal Dondi (2):
  hw/i2c: Add Cadence I2C controller model
  hw/arm: Wire up the Cadence I2C controller in AX3005 SoCs

 hw/arm/Kconfig               |   1 +
 hw/arm/ax3005-soc.c          |  62 ++++++
 hw/i2c/Kconfig               |   3 +
 hw/i2c/cadence_i2c.c         | 358 +++++++++++++++++++++++++++++++++++
 hw/i2c/meson.build           |   3 +-
 hw/i2c/trace-events          |  12 ++
 include/hw/arm/ax3005-soc.h  |  77 +++++++-
 include/hw/i2c/cadence_i2c.h | 118 ++++++++++++
 8 files changed, 632 insertions(+), 2 deletions(-)
 create mode 100644 hw/i2c/cadence_i2c.c
 create mode 100644 include/hw/i2c/cadence_i2c.h

-- 
2.34.1


