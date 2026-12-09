Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E93606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=aagewo0w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb60B-0001Ng-L3; Tue, 08 Dec 2026 19:57:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zs-0001LW-Vo; Tue, 08 Dec 2026 19:57:30 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zk-0007PW-2o; Tue, 08 Dec 2026 19:57:23 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hj+ArpYXpAVB8f9hljF2xbu4U8l7cRQBfvuOgaVSeo4FkKCumBmYDOGwnEe2QpyGX14fPBa4jCBxxAzBWzWSLYbJ/ltmtFAJuHpzAeqH1dlEoTMNgY5KMglATJdGgX2wH3ZzDDrU1i3oDc8qkBAWVig+sKvCGTaD3RIqIbVH+cXCp/xmwidOPnFg9hwxrnC7jqehL7OlfSrPG4qSuuNHzoNReF7owB/9QdhTE9qQw0Wlx85OiK0Hpvg1C6uuqqV87txUDtO0f1QXi1cwZfSRXrLnYvRcUSOyCy9YrL0zRyMeSbp+mV18JgoJ9YlvGlw4XfHXmNvk5UNS0nsr1YcASQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zK+C4a//9nut3vo0+siJuURaK242BoCuU27vkBtfeYE=;
 b=kdyDDaXm4IDAGdR9u9+9DsQJxiIBrw96fhSpI+NVQq9W8k+Gn/i9cYI236n4vr6FrLszeZeHASW/NqZKS3DBqqGVF0gc/rIhbPejdBzHAxRPGil16rOJ5wHqyw0zPZ+0+QpjyQCfFgJZDfinHYOvqRJ1ERXp1tUxyTpFyXvZ8p4HLF3pw+MLP6NnsKJPAulS6VBeh/c4y0nKq3shMzNx/DPR0cp032DCQR/jBmiavz9dA9+JaEmNjHXhKOKRppmk+P5o8381fWOmhRFbOOFYTgQigt8QxLDQ17Hn2YJQk4bV43IsZ7otHjKni5dtt217l+qTcG58eQ1SwF06QqDAgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zK+C4a//9nut3vo0+siJuURaK242BoCuU27vkBtfeYE=;
 b=aagewo0wyuDSm4iM22gcgL6A4byJ6jy+7Fz1xLupOMM5ZISYT0prrb0k3j1fjpbADvAFtXS9Me9oi59N5QwNe3Cs8YSRfs99jWXT9pk1+sM3TsoftxPbuW85y3KJ7cWSxA+zzNk63WxtDf4wBSX7EPJefuaepINrRFZJcg+LG3M9pwTVlAC4PGGC/KxWrRoZYxztGKrTy1VXRbrVJM7F2WkClY01dSOPEZzgrYciYq3QV+HvtPf8AI0fhYmufcnWsxV3cxZl5eFVpAzFw5BUAEVzRAiyXVnKxX/sL2lASBwavDP9ZxNTNIm52ZMfWng/572e5oyLO/GI07Lp3WpkeQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by TYZPR02MB5810.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:02 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:02 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH v2 03/12] hw/block: m25p80: Use 512-byte pages for fixed-page
 Spansion parts
Date: Wed,  9 Dec 2026 08:56:23 +0800
Message-ID: <20261209005639.2765223-4-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|TYZPR02MB5810:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5d86d327-7399-405c-ab6a-871c2798cb94
request-id: 683aaeea-811b-4258-098c-08df558f55e6
X-MS-Office365-Filtering-Correlation-Id: 683aaeea-811b-4258-098c-08df558f55e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|261021123027099003|261021121427099003|261102123227099003|22082099003|18002099003|56012099006|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: sHHeguuUK+0KI3xBa3QmJsbQOmX8ZZtolDoZk/ovuv7G6alAW5voMXD2JhtqZse1qAflr3q9yonvO9yIEolEnJM/Q8VMT59uboaAPc8TibPkoewm1HUJAigSOP8zSlJ+w0ZFdtUVPNbuzeN4dzsHIZfB7QdUh0GJLJmwH4ZFlLXRUY0SUnkgmaE4kLC/uCWvEdLTI1NPn9BNKJxBvAQI7abIRSOBXsPVbC4AvBFxD+ci5yW/tbFBEo7SLNPisBnN6trC87Vl+UwD1MXxZzsW5O6IGknR5CJWXR8CDiEGS/KCqp4Bblh4zyt6y11DTJaCICvhmVxHshXiP+g+uNFRZdRBFPOzx4ouRwMSRpA2u9xlkP5E8rkCIZGPaAtQf2tA8i68QNGPwPUb8JcWoJN0DT/m4zOFrCDt/thU2SbYANsGRL8aH9daWlF7zSrF56NwI+QLLRPpPN64DJxbS9kz2gDym5JhmsfW9BDX1GQcR+663Gtn9JTkzLNCSdHJI+farZubiggQcRM6HfETWMd27RxAmBq3+vFHJq8M0GxZQYoJBiPYB51amg1YKEZMTjvTD+xotbwDiHvk79dqCRpgeWDruE46gPITlgSdD9af8tfB5b4xSrAG9KQiZBAPF3X3SRP7yOJb0Ian3ovHcTMZDX1Gy5iKu44Vg9S+UOp6AmU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(261021123027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NmFXZ3FTWDJCWmtwdzF3RVRNUjJncTYvZHR6aEVLUXVyd0FZQ0xvZG93WFY5?=
 =?utf-8?B?WnNxL3duUThSTHhoTVVYWWpXbHVpVlU1a09rWmhZVzkvRWk5WWVLbHRReUt1?=
 =?utf-8?B?NkhBWktZcjFjamNzVE80S09kc0pPVGlZaUgrRWJWcmxpRVNGd2lFdGI3eUJO?=
 =?utf-8?B?eVJpTlR3c0dxZHRVMVdmNWFDL2FxOTVWUVFVSlRqZXh4d0FJNjl2dUluZlRB?=
 =?utf-8?B?TE8wYjNPY1VpcEZTU3U1bHNKNTBwZWs1NStodkFGRHI3SU5PeWJ5QWFtb21W?=
 =?utf-8?B?L0R1U1NCMTV5S1gzaEVTOEYrN3Q4bHU4OVpzZ2grTGhSUGZLaE1LNUtvNGRj?=
 =?utf-8?B?c1BvbUJCcWc3THFsWndJQjJmK2hkeFhHcXpQMkdXWFhjNnROY0tDdG9JT3Jo?=
 =?utf-8?B?KzB1cS81Z3MzbnhyZ3RVYytLNDVDSjZEKzNOTkIvcnQrS1ZYd2t3VDVLa0Q0?=
 =?utf-8?B?VDgyZHA0VEQrY0ZHSDVHS1RBSHdQeEtib1pvblMvbTh2NFh4aFZ0T2NoQjRk?=
 =?utf-8?B?TlRpN09WTVBsVU5vU2JJUUhDQXcwb3VvMkNxdytZRGJGVHNqV1FEb1c4ajJi?=
 =?utf-8?B?cGpvS0J1bjh3ZUZqMzhFR1BvVzRubW54aGFzaWFNUGYyUDlIeU16UWF1dUNs?=
 =?utf-8?B?WWdodG05TmYweDF0dFo5MTk1Vk0vNEZxU3U1TytadzVsUVlkVlFVSy9XaDht?=
 =?utf-8?B?MXlzai8vUktCOW5GUEZZc2pxbEd1SlhXU2Z6eGsyVU92N0hLM1FZM3F6Uko1?=
 =?utf-8?B?ZXNrM3p2Y3VQWkNGUDltam5zUE9LU2s5M0hKUGx0QWEzN09xbnZBSkRMVFdM?=
 =?utf-8?B?UjFmZGhNUlNtL2xoOXJOSEFvRkVLeWl3NlRvWFBuNlY0dU8zMklKRmptL0xn?=
 =?utf-8?B?R2tpVUZJaTlHZjd2bjlRdVRHeURidWNRa1hmUG91N3pMR21NcXdCeG1jM3lF?=
 =?utf-8?B?ZEw3Y3hmMWZNY1VkdGM3ZGhKQzJoRTVCRlVxVVFGQ1ZWNDBSVFh6NU9nSUVr?=
 =?utf-8?B?WXFiQkwzSEpONzhOVTVtdHBqT0RlMkwvb0dkK0R6K3ZwUGoya25FMWpXQWVI?=
 =?utf-8?B?SGdNcnNJYUZnbE1DYmFTRC9MWElmWTF3YUprT05CTzNEVjROemoyc1E4MFBn?=
 =?utf-8?B?UjlpbjNobk5GWDc1UEhicndwK202dGNVT2FrK1lMQlU5a0dDQVpQcnRBQjJB?=
 =?utf-8?B?OHV1UDljZ2hKWENEWWlXNzhKMFo0Wnh5a3dOWkZuamxYRHFUSEJMZ3c2MkJi?=
 =?utf-8?B?MlB5N05XbXZzcUQ0OGwzdEdnY2JVQUhRZ3l4Ym94QjN5bVMyODNPVG9hSDhk?=
 =?utf-8?B?R1FyY1FZeEZzWnVTRUpDSGRNd0JqN0xZUHhuTU9DUE0xUG9rRDFoaVRPL0Nx?=
 =?utf-8?B?Z2xyWlNZYjlkSVdyOC9VbmJ4clhqMERuaG5uQzZySkdyWi9EMlArbSs1YkQw?=
 =?utf-8?B?OGpCQ2krMFd5T1BTeGEwUWNuRFphUXJ1U0NCOTdrRmRIdmtLMy91VFJBT1ZF?=
 =?utf-8?B?OEF5YWZVTjRZZ0pZdzVpMWdPQVo4allNazh2NXZnME1abDRldEZFb1VKekEy?=
 =?utf-8?B?SDk0bFhMdkZDdDZWYSt5a29XamRhaHJjRVR5WmE3dUNXMG8yZ0RHb2tYWElr?=
 =?utf-8?B?V2xtNFpXdDlQQWIzd2FTazRrWnZYN1RkSnpZVFdTU0NadTRZUEUxNHUrZzkx?=
 =?utf-8?B?NHBqcUVNWTVPdzl2d2lwWktwTmh4M0l3YzBrcEZVYnpmWS9UNlJtZG9mR2VO?=
 =?utf-8?B?Zjg5dXlmTys5OTRBeE9MSkYwaVBlcVdLUjhuNTROUnN2VFYzbUhrTEhLT3or?=
 =?utf-8?B?aFlybjZyY09aOGtOc3dnNFZFaXNGcllHdzRXYUVEMnlkMERQaUpIZlBXeWlU?=
 =?utf-8?B?VCtuT1Nna2dwckJqSVdSOW5KM2kxa2ZKbElxTmdyTkZQb2psUWcvM1VlYUFL?=
 =?utf-8?B?L29vWXh0ZitnU28xQk41bFFkWkx0TW5aNlovSFd6UE0wM3JaRDRWb09WNFlv?=
 =?utf-8?B?aE42c0E4UUtvQThHbkpaMndsYnIzTTFtTmE0NllXTEhsQUFqbzBzY1h1NGxX?=
 =?utf-8?B?a05hVDgyK1Z5VStha0lZNEg1RUtNV1F2dkIvT2drbGpZZ2hobVQremMrendm?=
 =?utf-8?B?cTlzbEE3UUF3SXVYUEFiV1VGVDJOTjFtQUR4eWl6QXFybnVmQ3MvZVNrUUtJ?=
 =?utf-8?B?NnQwVTNJVDZrMjFiQmc3bXkxQzBSTEtvcHFsbXY3Tm0yVElQcXNGbitkMWhw?=
 =?utf-8?B?MjhsYXJTZUlRRTlWZjZ0WVZpaEhJME1mOUdtaDBjUmowajE4WWI5eGhycmp3?=
 =?utf-8?B?UXpENS9IeTgzL2x2cmduWWJldWdFYk4vTjluZmxpaHNXVWJ2YzZlSmwxM0lG?=
 =?utf-8?Q?8KMmR/yEV3NhwxFw=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 683aaeea-811b-4258-098c-08df558f55e6
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:02.0597 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xZLt6dfCCnm8zXxTB1waJ+Y9QFNVQFq6bLJ0y+Nn9Z1e2V35PyIag91jxpf9Fyt2C6zaxNQr9hUTDyjkOd9dxOdflgaaUgA1Fg82GAJUZ+o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR02MB5810
Received-SPF: pass client-ip=2a01:111:f403:c405::7;
 envelope-from=bin.meng@processmission.com;
 helo=TYDPR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

S25FL256S, S25FL512S and S70FL01GS have 512-byte programming pages.
Their device table entries have inherited the default 256-byte page
size since they were introduced.

Set the page size for these three parts to 512 bytes so page-based
operations use the correct device geometry.

Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
Tested-by: Cédric Le Goater <clg@kaod.org>
---

(no changes since v1)

 hw/block/m25p80.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 962c5b35e7d..7a57a988c71 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -289,10 +289,13 @@ static const FlashPartInfo known_devices[] = {
      */
     { INFO("s25sl032p",   0x010215, 0x4d00,  64 << 10,  64, ER_4K) },
     { INFO("s25sl064p",   0x010216, 0x4d00,  64 << 10, 128, ER_4K) },
-    { INFO("s25fl256s0",  0x010219, 0x4d00, 256 << 10, 128, 0) },
+    { INFO("s25fl256s0",  0x010219, 0x4d00, 256 << 10, 128, 0),
+      .page_size = 512 },
     { INFO("s25fl256s1",  0x010219, 0x4d01,  64 << 10, 512, 0) },
-    { INFO6("s25fl512s",  0x010220, 0x4d0080, 256 << 10, 256, 0) },
-    { INFO6("s70fl01gs",  0x010221, 0x4d0080, 256 << 10, 512, 0) },
+    { INFO6("s25fl512s",  0x010220, 0x4d0080, 256 << 10, 256, 0),
+      .page_size = 512 },
+    { INFO6("s70fl01gs",  0x010221, 0x4d0080, 256 << 10, 512, 0),
+      .page_size = 512 },
     { INFO("s25sl12800",  0x012018, 0x0300, 256 << 10,  64, 0) },
     { INFO("s25sl12801",  0x012018, 0x0301,  64 << 10, 256, 0) },
     { INFO("s25fl129p0",  0x012018, 0x4d00, 256 << 10,  64, 0) },
-- 
2.53.0


