Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D32606A330
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=k5hYltTd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZshm-0002d2-BD; Sat, 05 Dec 2026 11:33:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshd-0002ag-TN; Sat, 05 Dec 2026 11:33:38 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZsha-0004Lx-I2; Sat, 05 Dec 2026 11:33:37 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ITJVEc9gn0MT8GeNPIKq68ZHeuB59IjG2+prMCZh4j30csnIB0YquxISIRMapfNJo9BvAbz7mUwtNOR0AVTbb5pjmLoreIHpy9KopgRj9sZ2A65f21EfWlYSJ5x1k0Jzu1YNHwiUEtpQmU1O7QlOoKIPxXWb/fthMMeTmMVbH+sXdyYfgaZZMMff0wDOoEQ7U9o3iabt0Vv/x7gnwwlM2FYZVjROhU0r24cv/GW5Hdlt/DUeX2AODnXNE6CwwGjisavvfjAm2L26cF9yrRaF8Udv2d9cQUf0oj0CMyXl4N4liiGNOQBpUqpxcDLUwoU8N6T+106aczwlZ8uSxmitSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m/hMYEr2p7o/NqQAHIGQVEQfWB+i5ZgUd11+PYVTos4=;
 b=WFTVB6NAeKgnCsUtgxoueFcnsNhFa8AOVa1oY42oxbLL0Y/YjVO8OHb96qYWDj44ETewvlax1yBHuVj7L1o8Thxe+dPRkLS3T1aijFnHlBuq759IkAQ8q8aAugk537mSncFT3+BwuQabdKJu0LTORKKMZO3S0wN2sAjA779PUWWSq2WSNBe2QWJKtiPCfau45bWpm8e89pW+MrnZSU1lmBFVaHrUal2bNHj/L03Tf4QuvGHtnGLqwTTUzCHLMntzi2ZEa4gU8Ddr90vRixVd8AYmOmRzCO7k7CMVpvNEdJ5W8PSA5C7N/d7X3VNbICgifEygrxlxr/hERUL6fSI6QA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m/hMYEr2p7o/NqQAHIGQVEQfWB+i5ZgUd11+PYVTos4=;
 b=k5hYltTd1p9NlCy/ESrr2vC7Wk/mjP/uWBkN9kVrh4gjzVdCsjZwIBEvG/+MCg9r9xAJX+RBMimscHE3oRNaz/H1j3DRsB2RD40MowrzbvRraCRgvEOdUwZDV2eI5hqMbP0RSVTxQ2ElpKyKCtHEfh2X7h5GQtBa3Ud38sLQLnl/cj3T6j8qK2jFlzRsMeqOfh26IZpNgU1k3mJaj9Dz/djNKacEWLYwJp1Ksj6A096z98OZG2qoqHCYCxZWeBzxco0e41MUXfKn+jt50E+C2wKt5VGLpUzj24gW1HLezSECo8aFM8+/opcfRcqO5v6kL9YqhvjPUR+ixFasI4LLaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SI2PR02MB6072.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:28 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:27 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH 04/10] hw/block: m25p80: Derive FS-S page sizes from reset
 configuration
Date: Sun,  6 Dec 2026 00:32:53 +0800
Message-ID: <20261205163305.1623319-5-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SI2PR02MB6072:EE_
X-MS-PublicTrafficType: Email
client-request-id: cde2de34-ab6a-4e44-b5e4-c28258aae029
request-id: 44743637-c338-42f3-c91b-08df52ed7d92
X-MS-Office365-Filtering-Correlation-Id: 44743637-c338-42f3-c91b-08df52ed7d92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261022075727099003|261026140227099003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 18W7PWWt0O8cY/WBQt2UFSy5aE8GcDJI4d2bA75F7HXJf5zoFkglLqQosNzOvJ9EulX16lleji3DiwPu4ufDmdFbGkA4erRRz2u1hQhrY4vo4cEcQfXkh8F8xhK10lh45v9rdj7qcPQofwUOlxvHwmI6XgCwFd/I/BTFgHOVqshxEbo9xlZ7O73axVmZQnMLMayUSCtdmQDvLnlcWznGP6odjjfE9zt5Uc0F7nnTtlLk3v8YZbl8w5pXwUBvKL1cwB7Wp7fDApiPnkVAH0rkVGxceDY9gI58Iv/6cF1LbqLdk9dkyXxuLNrI5pRzOD7dXB4NyFfkpjMZKwcAtbyyEbnHblpy0lMCCR++OA3iKRLRQBjAvUHGAANk84noQAm3AK6PW1GYVyK5lAPJFdkhOG8moADS12111gf5cqChhOEs8nGdmVwy1PQGi8lZ/uIFBGYfZzbg4AErRGduXAoid89I1OvZ15ChT8mdNOEjQnhsh7miyuAZKXYULtb3PoVjZcmqtrNFxvBo0lt4pPkj3HoZVSgl/jH1O+MxybVqZWm7LXxFu45q8X9GrqEZG0wAUfsroBK/rKad93VxTkMlyr6p3wBooLIhDCmF8shWqBrRs/G3PWhMeR2bltLcLB0Zjhr7XVOCQmaOMEQKwdFeubMOOtGnqqFWTbWGZblD1UU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261022075727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022105027099003)(261028144727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2y//a1+t5mJMPMkVHUID2l7r/J4ng3O9GmXygdyB36FaRHqwE2RMaxB87/WS?=
 =?us-ascii?Q?lyT4K74Y+AF3S5FHtD1bXlIT1AXD+oK8W9LnxoihUBq7cx1dLCNWbGC6IyB0?=
 =?us-ascii?Q?G3ThGg9LH3t0XOZUrbyTGMaxOWT9sSVarZLPWIkuUOU3joCIZ5+BBZ0b9nKE?=
 =?us-ascii?Q?0vFIUccf3Sq7g1HM6SgErj30gqtmQwzBsvDH1TBkcBPtVoa+k8NZMgA2zbjL?=
 =?us-ascii?Q?97bad3d2fc7WvPSXsgNHPR8ntGZXj4UhkapYN+fRw36b0Ihk0Mkgw2YgFtE6?=
 =?us-ascii?Q?3vkKo3jtqvgH5oB8w+L6FcIzAqFW5JKfHwUlToMKKBiRVEFKi+/3UOo7t3yY?=
 =?us-ascii?Q?WcQ11RdSQJyRxHD1tVi5/s1WMPS7K/xPfWImSsH35GYuCA/Gpn0/t01iizoy?=
 =?us-ascii?Q?9Gt81Ssgi2OnYCht+CCWFEkhzR7UWOKoKdTb3it7UtP85twJt8hElkU7fJSD?=
 =?us-ascii?Q?S/gD+hEHhuPCDb1ZNVuiWJmcGRnXKg0Iq4ILwV3j07vM/eo3i8PVzkjfsHx4?=
 =?us-ascii?Q?+Lh2ba7iVBvxJ+pgTEErOmPTQtfJkTuq9Va2kHgrRPiu4TWa7Jvudwoq71cV?=
 =?us-ascii?Q?PJ/vD+LyCFVx537smCRmViThw85dChveNbNBRsKNiy22zNmDqkM12U3IBd1d?=
 =?us-ascii?Q?pvrLdiE8ExVfoe7B1mtBnscNKDqvLsd1UGIQCtQpKoWWWDib2ZXgasyKUNdg?=
 =?us-ascii?Q?XB3nqj8By9hzJHrX+AFpAuWbkLRXC7gvhqX/PMY+zntnknv+yufgxVd46KhN?=
 =?us-ascii?Q?px3mkBYqrhSGPBDgcMfsjT/Lc3GEg96D6amnt/eOlf5h0Ph5S9LBCoKpesZR?=
 =?us-ascii?Q?kwODRV5iTSRfQUbaGxHf3E+GOncwE/puadvSRRTTLfdIZvt4+QCGOebtj1Ff?=
 =?us-ascii?Q?IhmPfXjTkHV9jUB+cNlMG42MLvTnWQrH0xB1P5FoyOzx4AnrpQRlu9mStvtU?=
 =?us-ascii?Q?lhV8wIfmnG+AThFLEiY03/3Y1xjrz3tWVVjkDOQqAAayj2CDHK/nl89EhdTz?=
 =?us-ascii?Q?mdUzU8ZKu31QXXqgv57vH7v714/Fe8w7wttclR3Wvg0MkcoVv1Y6DQGb67c7?=
 =?us-ascii?Q?UsaEyb2y3bLBp5hKuUFq9vyPid/UDepz5ojvQBJnh7LN/N1TNJc2F5gvNgv/?=
 =?us-ascii?Q?k6cK9utiQjAB+lT6UDijuakiHLagiYSqcm81rES6g6e0Y5cYzWP1z3u4QX6O?=
 =?us-ascii?Q?DLDCOn3jpeRKH3virCWGuvAyesVR3DbbXqtFdN0aH0xUbtm/3NiYol6f4RQy?=
 =?us-ascii?Q?aVZW/W6E5c1LQ1YlFfvxffkVqLf+gpJjKduCi7MLBeE910I5UkAVkWLiXY5d?=
 =?us-ascii?Q?u2tUaWvjwfsrXMsdFLV1OdpnYo3dhVYkZ9ZDezvrWZQ6usJD+pRXiIGIfgvn?=
 =?us-ascii?Q?Yh3nV3BAYSGzOgZeWTRPzk60wcz1lvIo/DVYLsN9Bit2ed1XQ5UArqUkjlyM?=
 =?us-ascii?Q?X3R+QO/Q7qXiWOiGY5C8XnLm73W6BBmETs1kNcBNNJysh23QQAQQG1RDU14Y?=
 =?us-ascii?Q?pqyWmml4JWGM0F9UWPm9t7vVXibQkuyd9HI0QfK1otYVaFVpCD9Dw4/WwXMI?=
 =?us-ascii?Q?8XtLi+Ba2GssISSpEfHO/Xl3svp8DtrMID5MY5OSQV0Ml1FeNiML9Q/fDLKC?=
 =?us-ascii?Q?paRu8z8TabyUcUp1fh8RUghyEs5nB4Sj+pNWL6aE75kJ3OS0jzCcqF15919G?=
 =?us-ascii?Q?bBoQRvlFElBnAJLZDeXgO/445ypTs5IACmeHZkq7BMiXNssK6FVpR//fd52i?=
 =?us-ascii?Q?F5v51Wg34JxzBjITGEkP4BVyR6+W/1w=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44743637-c338-42f3-c91b-08df52ed7d92
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:27.9124 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mz8gyWH/Qk9e1PGuCORgO6Q0cbpemXqUX2fPITiMojpowS754qtbv6fS6dq9mnhRRlyCS7IvuDmcFO7xvc3sq4GZiwcHesdhIQfiyOIvsnI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR02MB6072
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

S25FS512S and S70FS01GS select a 256-byte or 512-byte programming page
with configuration register bit 4. The model exposes the reset setting
through spansion-cr3nv but does not derive the selected page size.

Identify these entries and calculate their active programming geometry.

Fixes: dadb2f9078f6 ("m25p80: New flash devices.")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

 hw/block/m25p80.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index b0a42fccc81..73464502203 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -50,6 +50,7 @@ enum spi_flash_option_flags {
     EEPROM                 = BIT(2),
     HAS_SR_TB              = BIT(3),
     HAS_SR_BP3_BIT6        = BIT(4),
+    HAS_PAGE_SIZE_CFG      = BIT(5),
 };
 
 typedef struct FlashPartInfo {
@@ -312,8 +313,10 @@ static const FlashPartInfo known_devices[] = {
     { INFO("s25fl064k",   0xef4017,      0,  64 << 10, 128, ER_4K | ER_32K) },
 
     /* Spansion --  boot sectors support  */
-    { INFO6("s25fs512s",    0x010220, 0x4d0081, 256 << 10, 256, 0) },
-    { INFO6("s70fs01gs",    0x010221, 0x4d0081, 256 << 10, 512, 0) },
+    { INFO6("s25fs512s",    0x010220, 0x4d0081, 256 << 10, 256,
+            HAS_PAGE_SIZE_CFG) },
+    { INFO6("s70fs01gs",    0x010221, 0x4d0081, 256 << 10, 512,
+            HAS_PAGE_SIZE_CFG) },
 
     /* SST -- large erase sizes are "overlays", "sectors" are 4<< 10 */
     { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K),
@@ -1640,10 +1643,15 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
 
     switch (s->state) {
 
-    case STATE_PAGE_PROGRAM:
+    case STATE_PAGE_PROGRAM: {
+        uint32_t page_size = s->pi->page_size;
+
+        if (s->pi->flags & HAS_PAGE_SIZE_CFG) {
+            page_size <<= extract32(s->spansion_cr3nv, 4, 1);
+        }
         trace_m25p80_page_program(s, s->cur_addr, (uint8_t)tx);
         flash_write8(s, s->cur_addr, (uint8_t)tx);
-        if (s->cmd_in_progress != AAI_WP && s->pi->page_size == 1) {
+        if (s->cmd_in_progress != AAI_WP && page_size == 1) {
             s->state = STATE_IGNORING_DATA;
         } else {
             s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
@@ -1660,6 +1668,7 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
         }
 
         break;
+    }
 
     case STATE_READ:
         r = s->storage[s->cur_addr];
-- 
2.53.0


