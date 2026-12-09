Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DADB606E256
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=k5epHRHI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb60r-0001Ye-B3; Tue, 08 Dec 2026 19:58:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb602-0001Mw-HZ; Tue, 08 Dec 2026 19:57:40 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zl-0007Sn-NC; Tue, 08 Dec 2026 19:57:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l44mTYZKynOuLAnE/Wrb+Ti7xOB/FSk+hnEoJ8HxtjL/qLntn+wjgpHJ3BWfdiSgov8DayW/k6d0TRouncEr8isDI0YAziIziw+38j0HFdNFU/uL01W1Wr3C0lzNWC2LrOd3WpYqaTynwTDyqOoaHMc8BboLf+cf1TS/sHEqFc3yhgKRUJijf3xIOOqyJDoNfWkB/JMZ4SLnirtb0A7JCNq/fW/17vEg4aTlKF7P+jD8eLMVBid8dbH3apNgqTiqGG84wfANVaeo+dT4oxUn4ixWunDYGY0s9r9DrLdQsCiD4xX52eyV5muuHUpedm9KC7ry6tM+4W24orMG4V+UYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n9Cn2nf6LYQPIyYUhMLQftSeM9SNCYrRsLZqqm4UF7I=;
 b=fH3YC/dDKJq71P+KdaCCqn/PNojwhge0wOswu5wkNeRTQPnPK+eszR94/jSDKFFNMhAdfaVIS/blB0ncgGT4LKYxHV6bWNiNp3VDggavS9Y5SnxMlU2NQq10j+fuOXJT8w5E3oWkPYGVNxJxfVwfhVe88A7HgY1z4BMqHnmdkOVOc1I2do1EtcPjxvw7AkWEE7rOtM65rfCQ/Q1+/Z0m+yz+FezusMKbi2dY4ALsgpHNw6w83WkvhD8fJgcBLDcvC8NvMF6mVlmm7C1cA4io4ZsaN24P3ahQKbrn35+icSvCGDuv9P9KPVZRlPHj5uV1r9UdT3ZVo/YeCWDuBa7yhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n9Cn2nf6LYQPIyYUhMLQftSeM9SNCYrRsLZqqm4UF7I=;
 b=k5epHRHI1kItzRXBLVFeOy9KfALyjaUyU8PWP9wRgYCBf4K0QfKSeTI2qIwirbIyp/jR75kOHxuQchv/mCra2OgGrrolj6SA/QWVpf7xESS0fkl/LMFslAL0o2Ejt4uKX2Wj35/mpMhMmlK6OnNHKmsm6h6EXEO5cuVZof3xrP3rv27o3GM0X4s8Uw7YvOGPfMElMyDbgpTRRzioo18TVFYr3KhWr9SkV6gvJzazTiQNWeFw5c9HZnEU5opjA2SgA3q1jeaxcOXyCN73Hx03q6j0kZ+Sg+3Ye6Yt6JN7BwIeJn62vxfmnzRyH00FmuruF0PQbOAY5M7fxuflBFF3pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SI3PR02MB9507.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:05 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:05 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH v2 05/12] hw/block: m25p80: Limit Byte Program commands to one
 byte
Date: Wed,  9 Dec 2026 08:56:25 +0800
Message-ID: <20261209005639.2765223-6-bin.meng@processmission.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209005639.2765223-1-bin.meng@processmission.com>
References: <20261209005639.2765223-1-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TY6P301CA0023.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3bf::15) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SI3PR02MB9507:EE_
X-MS-PublicTrafficType: Email
client-request-id: 71f9ed08-1d66-49e8-8b2f-32bd723b5d2a
request-id: 9ced1abd-2e17-4999-f7a0-08df558f57cb
X-MS-Office365-Filtering-Correlation-Id: 9ced1abd-2e17-4999-f7a0-08df558f57cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Gnxgoik6S9FfDsQmJhl5ccalfUBS2SkDhAyiLp8EbDXp6hlajzC5djUS8VXgqyDIX1aJViM9i+PJxBvvLb+K/hsIhgnBS3iyOnhiyPvb96uU76+7WqLPSH9h3l22FKnNUMKDVHRcuiF63WFA+zlh8jUtAsoVVyDcGV+YpKLt7iJdS1s5pPYUpgu/p7AW2XxiJL5sBdze4IM2j2+W4GWs1+fAnd7NTjZbhbQxwC/loiN/BQPTYhbYCtJ4Ovv5OQf0ofH2VAyeoH3XfXroSENJvYFc1hvYInrVQxir3CSftgW5a2se4ChQuKwesIoKo4M7BidkmL3evuIhJu85lwdqTauARd3Cn9TKDRBpPnc3GHLJFHCj/IdxkJymx5vOTw722/liIj2OO8vpoTYMHO/EAyoe8ytryckGbvilV+E2TI9rUvHlM5qOqzRmEdvV3/hzfRTdHam6keNdVgIVMjHgSQf+rN00ecgEubTh33CDjKx1pVk/KlhJ6qY4fmw+5igq7NC/hHlze9rPsQf5fEe7xZ8cZS7OdOvA//3BgUWLrSSNQGTxu9C0YAfutGw7KwXdK69Zfb1osu/nGtOVgsS7DK2/yoNXZEnAm1HZtUS+8sFsiHJ7jjmGr+o6lb0s7xfxXyBlziWNUTdjkRXcCr1WAV+MSPgMOdupdlVwIznrG7g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Qmp5bTZzOE5pbEFxU2Z0VmN2RGxtRElBWUZ2QXpzSlRpaEZrK0ZBV1M1aElv?=
 =?utf-8?B?cXVubEFJaXE2UFBOZ0FxdnVreC90ZVVuN0MyU0tGMFVYdGlPb3RHS1BuNWtY?=
 =?utf-8?B?dWhub2ZncTBpMGdkY0tJZmIwNzJieUh1YnQ4MFZqMUxmNjBoOERlNHpnVnJx?=
 =?utf-8?B?RFY5UjRJTmxYTm9lNnlVblFMNUR0R0FJMGRZNE95SVNjakNiTmhsODFweXNZ?=
 =?utf-8?B?MndHdi9vY0c5UVloMUt1UFNrdFBTWUhlYmhWMXdKK2dnVW55NWpzOWJHTTF3?=
 =?utf-8?B?TTd0cVZGR3hZNlIvQWhlK1Z6S2NFKzk3Z3dNOXQ5ajZiL01tcXYzTitPZG82?=
 =?utf-8?B?d2dveTFCc2cwc0lrQ2lyK1pVcDNWZGZaOFo4OXFlTDkrU2Y0WUV4eFR4bDVa?=
 =?utf-8?B?bS85Z3dIbnNWMFVxU09zMisrZ3hQQlNSamlZdEdqcStUL1htSllNRUIzdWQv?=
 =?utf-8?B?azBFQkFNakhvL3VOb3lSYjVjQ0dxOXgyN1pEQzVZOVFsVHBjS3BPRnVaUVJr?=
 =?utf-8?B?cjBZMG9LOU9QdTBYTnR3cWx3TDhnc3Y5dVptbnpHOVZ0c0Fud2MzaVNhd0dP?=
 =?utf-8?B?Wnp2dnpheDZDTHBZaEtHeWhTSjlVZy9qS3JIa3UxNkdCcGMvOXE3ancyak11?=
 =?utf-8?B?dlk1bFlidlVGUXNXc0x1TnNpbGZvSVh1SVFuUHhKYWFWdHFzQ2oxeHhQMm1S?=
 =?utf-8?B?RTRZSmZnZ0o5UnZhQU81VlpNM1lRbjROakJmR1lNdWZ6MDAxMUtOU1d1TDZK?=
 =?utf-8?B?c1BpNVFWbVNTZDJ5YUg5QzZqNnhIdXN6SStVOUdxK0RqYVA5QlErSmk1aWtq?=
 =?utf-8?B?TVQ0RWxPblIvejFJNEp5bkFzTGR0My9MQkNnQ3JDM0FKWWxCUDg3VkZDU3BD?=
 =?utf-8?B?UkxLeFVEMmV0a2lMR3M5a0dzdUp4OE03aXVJNHVCKzdtc1VTbjRuT3hhdldi?=
 =?utf-8?B?MWtPNmVDdXk0YWcvQVpWN21IdVh4U2UyakFKNFl6bHZFNUhhSjlTbWhPeWdY?=
 =?utf-8?B?RmROSE41S3NJazhOS0p4UUk1ckJiQmsyb1NDdFpYUHdrcWtBNTdSNzVaUmZp?=
 =?utf-8?B?RWh5SFRoVWVIdEt2Zk4ycnRuR21WVTdvLzVOdWpaVzczUXh6UGdDY2F4MU80?=
 =?utf-8?B?WFY3TjdYZ2IrZGhPQ3dHUmN0Vmlsdi9WMzZsOUJyKzRTTGtucWwrbE96TkJq?=
 =?utf-8?B?OHN4MHd5UEQxOW8yL2JhMlJJMU9BSzZ1ekZlVDZyYmY2eGovNkRCN0taay9o?=
 =?utf-8?B?ZVNLWjFTTjZEQk02SHFnQjdFeVd2akw4Y3pPSG9SbXo4ekR1S2hMYXR0cFdW?=
 =?utf-8?B?TFMzZ1RURFdZUzZ0a1Nud29pWmtmcGFaVTZrVEg5M1Nka3VldzlTZGdNN043?=
 =?utf-8?B?Uk5yOFNEbit0VFBHdzB6TmJTZk5DVEY2d3JNVitMTmVBcDNmVHlvV3ZwYSt2?=
 =?utf-8?B?b2MwczRlell5ckZNWmlLc0g2K2N3OHo0NnpRQnFhTG43Q0pjNUhmaStBTnpS?=
 =?utf-8?B?L1hvWEUxelBBSnBvZ0dTZlA4WUJ3b2VlbGR1Wmt3UXljN2lRNlpaYldsOHFy?=
 =?utf-8?B?cHRjSkF6bWllR0I1MXZ4MUt6V1BWSkdtazBNV2d0dkc2anltaDJWSjVmbUxG?=
 =?utf-8?B?VERBQ21HL0ZMMndPbFltcW45dVp3a2F6VXZ3V1hVV2NOZE5YQlVOYmRmYVpM?=
 =?utf-8?B?ZCtkWjlibG9mVXdpMklKaWtoMklINW01RmZrbE9aZGtlejBNQngzRjkwcSt3?=
 =?utf-8?B?elo0WWZNekhpd0x3VC9KTUpCWGpQcGVOVU5mUDB6Snc0UEJPanlHSkJuZXdo?=
 =?utf-8?B?Y2kvNnpnNmRBbkxaYWNyQUZtamJPc3piMGprMVgxdzVmcVJadC84NmRxb0FE?=
 =?utf-8?B?R2hqc1dOY2JSVEduM1hnaXRvZW9xV04ycjJnUiszR3JiaWVrZ2hDcVM3TFA3?=
 =?utf-8?B?bUdoa1Rzb044RHZiYlg2VGpEWEk4TWU0cXR6eGhUNnIxT1l2MFcrRjFQU2xi?=
 =?utf-8?B?UDdoQWFYeDQvUURBZlpVbFRaTEZnb2lBQ3JNR1ZMK2laSXUzRFFqdGdTbk9E?=
 =?utf-8?B?TDlOdllWQXFUa1F3cXBvTGhWeEsyMkFMUXA2ZkZtRmlvMnppQWFGaDl3K2Ix?=
 =?utf-8?B?VnBNSE51UHZMZmpBWEFQMHpLUHQyQTB1MEk5blJ4RzhzSGgvNFR1Yzk5enNp?=
 =?utf-8?B?NTVxU0Q2clZ4RGMzQ1YyL1QrSGUxWE9Za2RRb3pVYy9OWm5Ba3BDekl6NEpQ?=
 =?utf-8?B?NVJPV1IyQVZpYTBremR3NVVkKy9Dd3Z2bml4RFJxeitEbVdFNUVvNk1YNkcx?=
 =?utf-8?B?OVpJRzlEc0pSQkw2bnhjcHRYSkZuMXJzTS9WbDF0M1lHeW5uYTZFNkc3dGJD?=
 =?utf-8?Q?bQTDhA5EuBt9IqqA=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ced1abd-2e17-4999-f7a0-08df558f57cb
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:05.2622 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6FV+ZmKVyHPXPkWfB9S18GH3V4PrgtDUbTlGnp6n1LxNN6Xs412u5732hbUKvKFM2ImB4YC8qETRRaN/YIcHCzAA+uuJGvstvBqJ8UgjLUA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI3PR02MB9507
Received-SPF: pass client-ip=2a01:111:f403:c405::5;
 envelope-from=bin.meng@processmission.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AT26F004 and the supported SST25 devices program one byte with opcode
0x02. Treating them as 256-byte page devices writes additional payload
into neighbouring bytes.

Set their program unit to one byte and ignore remaining payload until
chip select is released. This follows AT26F004's specified behaviour.

Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
Tested-by: Cédric Le Goater <clg@kaod.org>

---

Changes in v2:
- Clear WEL after byte programming enters STATE_IGNORING_DATA

 hw/block/m25p80.c | 43 +++++++++++++++++++++++++++++++------------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index f534c13da9c..ba8923ffbb0 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -183,7 +183,8 @@ static const FlashPartInfo known_devices[] = {
     { INFO("at25df321a",  0x1f4701,      0,  64 << 10,  64, ER_4K) },
     { INFO("at25df641",   0x1f4800,      0,  64 << 10, 128, ER_4K) },
 
-    { INFO("at26f004",    0x1f0400,      0,  64 << 10,   8, ER_4K) },
+    { INFO("at26f004",    0x1f0400,      0,  64 << 10,   8, ER_4K),
+      .page_size = 1 },
     { INFO("at26df081a",  0x1f4501,      0,  64 << 10,  16, ER_4K) },
     { INFO("at26df161a",  0x1f4601,      0,  64 << 10,  32, ER_4K) },
     { INFO("at26df321",   0x1f4700,      0,  64 << 10,  64, ER_4K) },
@@ -315,15 +316,24 @@ static const FlashPartInfo known_devices[] = {
     { INFO6("s70fs01gs",    0x010221, 0x4d0081, 256 << 10, 512, 0) },
 
     /* SST -- large erase sizes are "overlays", "sectors" are 4<< 10 */
-    { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K) },
-    { INFO("sst25vf080b", 0xbf258e,      0,  64 << 10,  16, ER_4K) },
-    { INFO("sst25vf016b", 0xbf2541,      0,  64 << 10,  32, ER_4K) },
-    { INFO("sst25vf032b", 0xbf254a,      0,  64 << 10,  64, ER_4K) },
-    { INFO("sst25wf512",  0xbf2501,      0,  64 << 10,   1, ER_4K) },
-    { INFO("sst25wf010",  0xbf2502,      0,  64 << 10,   2, ER_4K) },
-    { INFO("sst25wf020",  0xbf2503,      0,  64 << 10,   4, ER_4K) },
-    { INFO("sst25wf040",  0xbf2504,      0,  64 << 10,   8, ER_4K) },
-    { INFO("sst25wf080",  0xbf2505,      0,  64 << 10,  16, ER_4K) },
+    { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25vf080b", 0xbf258e,      0,  64 << 10,  16, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25vf016b", 0xbf2541,      0,  64 << 10,  32, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25vf032b", 0xbf254a,      0,  64 << 10,  64, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf512",  0xbf2501,      0,  64 << 10,   1, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf010",  0xbf2502,      0,  64 << 10,   2, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf020",  0xbf2503,      0,  64 << 10,   4, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf040",  0xbf2504,      0,  64 << 10,   8, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf080",  0xbf2505,      0,  64 << 10,  16, ER_4K),
+      .page_size = 1 },
 
     /* ST Microelectronics -- newer production may have feature updates */
     { INFO("m25p05",      0x202010,      0,  32 << 10,   2, 0) },
@@ -466,6 +476,7 @@ typedef enum {
     STATE_COLLECTING_VAR_LEN_DATA,
     STATE_READING_DATA,
     STATE_READING_SFDP,
+    STATE_IGNORING_DATA,
 } CMDState;
 
 typedef enum {
@@ -1610,7 +1621,8 @@ static int m25p80_cs(SSIPeripheral *ss, bool select)
             complete_collecting_data(s);
         }
         /* Deassert WEL at the end of a non-AAI page program */
-        if (s->state == STATE_PAGE_PROGRAM && !s->aai_enable) {
+        if ((s->state == STATE_PAGE_PROGRAM ||
+             s->state == STATE_IGNORING_DATA) && !s->aai_enable) {
             s->write_enable = false;
         }
         s->len = 0;
@@ -1638,7 +1650,11 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
     case STATE_PAGE_PROGRAM:
         trace_m25p80_page_program(s, s->cur_addr, (uint8_t)tx);
         flash_write8(s, s->cur_addr, (uint8_t)tx);
-        s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+        if (s->cmd_in_progress != AAI_WP && s->pi->page_size == 1) {
+            s->state = STATE_IGNORING_DATA;
+        } else {
+            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+        }
 
         if (get_man(s) == MAN_SST && s->aai_enable && s->cur_addr == 0) {
             /*
@@ -1708,6 +1724,9 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
         s->cur_addr = (s->cur_addr + 1) & (M25P80_SFDP_MAX_SIZE - 1);
         break;
 
+    case STATE_IGNORING_DATA:
+        break;
+
     default:
     case STATE_IDLE:
         decode_new_cmd(s, (uint8_t)tx);
-- 
2.53.0


