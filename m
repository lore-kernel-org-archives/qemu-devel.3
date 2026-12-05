Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424EA606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=XsTZMyml
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZshs-0002dx-HS; Sat, 05 Dec 2026 11:33:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshd-0002ah-Tf; Sat, 05 Dec 2026 11:33:38 -0500
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com
 ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZsha-0003mz-77; Sat, 05 Dec 2026 11:33:35 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jme6wmmq51PGYv88gttgfW+2vxNqYFTxG467+/3kgMJUfGrNlrL3FTYP4HgN6viQnrAXD32mJVR9/ZklS4po5E9OGYW+xUDo/HMwO9TIcGSdglMSFeIqe4oZBVFAu8o0YDnjRio66ZPp3knIU7NPgEvZthmK6Ub+B+0bLEnQsqGMo+4A/m/NyuKvbTeei68Ge5nziP2gISNlVJemw5L0l8/bKMPuP3rKPxvsxyzc1RGTAKsao8EQ8U5InwPj0z9MSoMyMwyEbCYcVfrtVgCbPN1vLn2hHx271cVBNBiIeN1EPJeSoAoWvMayObPL9mE8ehF7tTCawGCR6Xth0lwC4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JJqqnp2Ul2wT1eb6K5ABB3PocXlP8Zd+vRCRLj03vj8=;
 b=bqAbC+ZRmGUv3Ei4IHeo9JLr0k5odU6NQtdsrM4EgSc6ysUzQwabv+82nO3IJiaHZ/a0kFJZXJ6wzLJt6Wfk6b9CE02lPFLLvVgOh6PoBOdOy+TRQDI9wXyJiGzS6cemr10WHfygpx96vzz79uecwc6vVSYafush7td+irDl6QqboRhQYgnhgom6l0liF+Sa/Nu4CvVCfz/FRGK7LJTC1VJ1ODv1rkvbkYj14uwQB/YmUc+WdpFDtRvLoIP2yqwE1SY0g52BRLJ+hxHj/q/54AwC2H4ryFhG25c6a6IZowkEy1gCPomIvQgxyvmJP56w7t8j9g0Q0dpWeOVc1gT/Yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JJqqnp2Ul2wT1eb6K5ABB3PocXlP8Zd+vRCRLj03vj8=;
 b=XsTZMyml+dKibP+9CxOOFnnHKFbhdjd05ooIqgLAsKdIJ6SZvNdRjMnqmfZVAq6RaHcSi/iyiRTmzu76EsEHX8GzOCbpqgU1cf80Hb6/VtiuUlMVXfxaVp/P4M+T92ZrmZQn/4T58Isg41GDrGgPgE/pU6Hr74ctm6lSQydT4VhxRHfir3lguZgaVK99vw98b4OP53RABZ8yjijjbQVuffd62eX1uHgfxquvFcfclDoGWnbGsHMogh+8bwmB+fK0AIbToMIlc69kFxOLz7I27Afkm7SIzpCiBjf7ij2q/hGCa5GCJo3uJMWMlasodz1cYL2YzVK2WNoLRGWwysuMFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SEYPR02MB7787.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:23 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:23 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH 01/10] hw/block: m25p80: Use 512-byte pages for fixed-page
 Spansion parts
Date: Sun,  6 Dec 2026 00:32:50 +0800
Message-ID: <20261205163305.1623319-2-bin.meng@processmission.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205163305.1623319-1-bin.meng@processmission.com>
References: <20261205163305.1623319-1-bin.meng@processmission.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0326.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::10) To TYZPR02MB7121.apcprd02.prod.outlook.com
 (2603:1096:405:2c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SEYPR02MB7787:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5bc646f7-e5ff-4a23-9c23-f6f61ca30ca7
request-id: 430f1ee3-c8ce-4494-8035-08df52ed7ae0
X-MS-Office365-Filtering-Correlation-Id: 430f1ee3-c8ce-4494-8035-08df52ed7ae0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: cGNZ30a6S8GOq/sMaa6bqb1YHeOwN7P7uPUVtEtjfk+2pL54IHvyk4KIuphCvc76nsSri5JxxFWbLGeNiqSqrDJ4XeCyj1dFG3OeTYybjFNOmUEXWud0k+snghJTmUsYWUYO4LtrIItyTO4jYBXDL9S3PnnkdmH/niwfF003CshAGxHqV6Fa8ilIxIM7hTvavZBsyFfHjqTOAxtSnEEwBVZxNLnQ8mx4HBDtv/XDXRDJAM6EGMiHV/sgQvl8CHNwEnh+MlaUPl5Rx/2zeU92YwPvclKzmkpr9UftAyi/Lh0NOy5oMU+qWUrXIFNY84XfL4bUCQLWCjld9fCSH/aIAtvrjskNKPDoKdWWRuTxIH8Eagcw/IS+2GUqWtiH5/pSaZ0QK0pyltWwOY+JLRtoA6ZNHV/RG60VWfXt0Ayt8i8PPYqPhTXOCd6NqOBj159E3uFJbuYsw6OVC2Wx4dRfizIOqcW1z5wuwVS4tWzjT60sBRdYJlb4jWkVYJRr1c31Gwx5T4wE2K2kIQHSaaDLsLNNIbqQUQWUDIavyuNuwwiBPOfcZss8cj37j5ccdu/HcNzCJrJNhkLCHLsBp+oW2Pn+rtdTG2UkaEVtc//yOByLp4jCeu7HROxt3uv1BQVCL1jnp6tuyiCvLjP0ZBEXHNhH1vV+2ey+5oFwWDYIUBU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DmC2BiNjplc+brTOyGFstkXrbh/yP5vQt99Phaogr5NPxeewP9IzJSkATd5i?=
 =?us-ascii?Q?PzWj/2iLeysPmLCO7V88Ez0OZbWy0oCfhpqVW6VHse97WPXPOL5rDEkUh2L7?=
 =?us-ascii?Q?N5SdJSqwECci6GEFZr4X6VVemX/VEpphh3BM3hLwEj9kcQ3kLCAac5W1ktlR?=
 =?us-ascii?Q?mqjmLbYj2P8I0TUrgKPm7R0VXKit7agcrr1QRlBu5qRDjIPcL9lsDjcDlZGC?=
 =?us-ascii?Q?aa2U64FbQQHKL7kYzIPoA7HVZ+xbdhxbfDQ6E+BDyY220FFD4AfbjUppxCjN?=
 =?us-ascii?Q?GhG46WWncAJiK8N6eF7ZFJMwbjyi+Lb8ZIZltM6Kdi319UNNsg4t0STa8btC?=
 =?us-ascii?Q?TTv4LH9k6iUz6s0JWLBAN1JjtUZuroeTITaLqxVCwkBvxOcrvUKBwN+wILnw?=
 =?us-ascii?Q?kpcg2zr3F6jiMLeGsRbE2QxB78q1pPAjxVOYcB6RZScY2ZdVGzIPiFhVLxbY?=
 =?us-ascii?Q?2igcQ7p4SUjVaKT+NSd0SO8Y73eQXwAFZlox3VpRdXAyYUJQKZleFk2OXP4S?=
 =?us-ascii?Q?aA5FuTTHu+wlKWA/wWz+U8JazNQXkwRO49uXjqDCri40UY1tat9CJtaF7Jio?=
 =?us-ascii?Q?0pScF7R8zpMRTTb5afhCov/RzbnnwnLc0dT2+HveLw7t+zlrsTOLwoPQBjRD?=
 =?us-ascii?Q?yHKT6dq57KZYFCUZP0DVJ9EvNCDecnRpCKr55UODTttrEC+fbGVE1MrbYxDJ?=
 =?us-ascii?Q?YDZrFmC7FSeFpcM/wGLSNWusufCPT9TOI4xrW/7RtcUsvvwe813hrKRM+H05?=
 =?us-ascii?Q?mOoz/YFR0wZzvpf/zl6jcGSWytMF5Os8tm8uGrr1Sgi0jmVEjymItI4f+iKd?=
 =?us-ascii?Q?UL5hnPBOAJEAdjmaeRb1dYOv45YsEquEanZaFo3RJ4unyaJO+Dhpn+9VtK3g?=
 =?us-ascii?Q?8uAuAxJA6EYaCL2RqrOR8xHF1K9G4xu52C9RDljB588JSVz+PVBpDC1Gwelv?=
 =?us-ascii?Q?vc3xafZ03nd1cSrJBpMfxKyINr3o6TP9I5z7O+faI0fyfF3AautlJhKL2+0K?=
 =?us-ascii?Q?sNlgMS1hQKQNm3yeXO2lUAUQy/uR84cbAfKm3ecasQkXMwgz6T9RpDBu+7bC?=
 =?us-ascii?Q?/bokPvqe0uQPDgemxeWlTsjA4L3nLlYzPdqc4zyjyiV5CUvwlt7LYA6YIpar?=
 =?us-ascii?Q?vNIpKsxDBkQLLS6RK0mKTma15tORozPYdqQnpPHCCmaCeHPvvf6tTIkpzjj4?=
 =?us-ascii?Q?+TlsJTBFZXSjihuN/ztyLc5p6cO6BxIQ4obDixG+03at8nC6T2Wt9Tpf/yqT?=
 =?us-ascii?Q?8g1yeHNNbowfxuK58d0Ao8jaN5N4jxBZqqfRYl5G4dg0An3nK2AChCSFIahW?=
 =?us-ascii?Q?iVHRi+1NKA7HecfrMQAnOfw6TxDGBn/xv6ab0pFitEm5jfOXGEttfAl8uGH4?=
 =?us-ascii?Q?QE18RHf/DndPyrTVf4UgJ3rywUWGCQ2ZgD303q6cmvWeazLYr82ZjR/wTS0C?=
 =?us-ascii?Q?zRVTv9wpJUpXi1TzXI3dTJrpWTyYJQbx2ZZ09ZqtR44+TIEhgOWBMPviiBDB?=
 =?us-ascii?Q?N/MX2UWSGGblBSW7VC3o0WU7KHI76B36cXPflONREourLUzSNYv8SwiErDed?=
 =?us-ascii?Q?1lTKWnIiy/51JeTleHRGBHIJiTkllKsbXDiduRRJOvh6cMxp7FZBpNho5JAQ?=
 =?us-ascii?Q?PwmGHRD/hwgVgzVA69w4g0Qsx/f910jli+i1ncncVsTR8KH4X4rYy9iTmgst?=
 =?us-ascii?Q?Ut9MjaWjlB82xnhmPAeQY4CqzMo1Cm5316FvyPAU4t5MZe7ofQKKDWVLMr3I?=
 =?us-ascii?Q?t5R9EcKH8XjvyDIyQAxzMdIxXB/8Mew=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 430f1ee3-c8ce-4494-8035-08df52ed7ae0
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:23.3275 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yD3rsohRnMbOQfb52Krv7NDybR2rYWy1qeJ3efkVBlFMY23uM/Ra1BiUZVOZ1thK9r5e2j8j8bjkMIquVpR42/WP7iHm8tQncCMbDB/LsSE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR02MB7787
Received-SPF: pass client-ip=2a01:111:f403:c406::3;
 envelope-from=bin.meng@processmission.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
---

 hw/block/m25p80.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 92e67fdc5e0..df26a993054 100644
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


