Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D47606A33E
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=kF9dkKwC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvKq-0004yj-Bp; Fri, 11 Dec 2026 02:46:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKi-0004uy-DW; Fri, 11 Dec 2026 02:46:26 -0500
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xbvKg-0001W0-34; Fri, 11 Dec 2026 02:46:23 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YyKuNqBCYH2Clvfb8h84oTnVUVkOY6WNLRZ7hbNQR5kzW0s9z19OkM9XaY4TkQVNKTtlP3BHeSwgenow/0MGSdUv7liNbf4NkTbjH7IJ1ouhrpFkXV9Vwc02vkib9JAWBw+p42kJ+nuRaehlaWCvSmSvW3pUPz4DxkADMXAy+TrDeN+0mi8jBHdoajI/IHJBuR4GTbQ3r8rdvsxEQOnWKyp4e0/Qq+qcbG8z9sqyua97XtYe/JBtbWiCTUY0d9p6szCmJ8B01f6lO6LY69Dr7O8qOdlpT5a1vRv7Hq30fl8TujtdYqbQTpB09heJswWD+weXMoBZvhVHFO/UiLl1Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sn4C4oNQqxfygt51oo7W4wZGWiS5aa/kE8oCdUGCK04=;
 b=L5WvWt4CHiy7uLYrAoU1jGTp40VidHk+GxKbNWQ0qiD4DQwLo+Srsln7qH5ZxCnNe8pkFj+Qb2FqxlrLf+aD10T3RiVejjXw3DJNwieJAgMV8lqVZP/dX+gpY/wtXawHs/9r36ZlxsvOsAlMQAYWnmCZzDO0qj0CFBwmegWRoJRgRL3iLx0ll9oZFoaC2GbGEgp7y8GOgI0/+knvva6dxY1E7vBYDvOdsOzRbw6J12CjS2CuecKhTrgNjoCpz8m7e2qHQPFFibkXUdxNd7VsAjB7Ng4ywFUy0wLnvivut4VNNUIT4wh4SsfSEzTNyEAiOpkdWBtM/R/Yqfd1aFWiZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sn4C4oNQqxfygt51oo7W4wZGWiS5aa/kE8oCdUGCK04=;
 b=kF9dkKwC6L4NEEm59J1KwWuvnYy67mjdUhCXVT+T3BmuwZl/+86F2oT4FO2oOkPpe78IcdIDU4PJhIAmzuVZS3EnXjJk/qEINss68eh3IciZe1YJXyBcqhYxZsWPvkkZ2xL2Y/z9Nk8gZ4ip0nU4VRD49SxA7ehWVSxYkk+8OFYRC17ekigMkq7E7FoviHqUqsnxsiCi3EjJZUW7sLEsm7qchly74Vwu4zQq35TSZAWl1s7+OmPKTYtuZcELF7hmC4xcaAd8ruWq6JIkgFOmGpGV2UiMBRgIRvyJj3GAR7zGvtLnGs1Eao1U1FKeGj7L76ez55SeC8gV8IF4+Vw79w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by AS8PR04MB8435.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 07:46:04 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:46:04 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: qemu-devel@nongnu.org
Cc: Simona Toaca <simona.toaca@nxp.com>, Radu Pascale <radu.pascale@nxp.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org
Subject: [PATCH 7/9] hw/sd/sdhci: Add missing i.MX uSDHC registers
Date: Fri, 11 Dec 2026 09:46:35 +0200
Message-ID: <20261211074640.1458998-8-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211074640.1458998-1-radu.pascale@nxp.com>
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM8P189CA0005.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:218::10) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|AS8PR04MB8435:EE_
X-MS-PublicTrafficType: Email
client-request-id: 148a7023-1cc0-461b-8c1d-fbef93576d03
request-id: 9e36aa81-6c0b-4586-dc2c-08df575aceff
X-MS-Office365-Filtering-Correlation-Id: 9e36aa81-6c0b-4586-dc2c-08df575aceff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|19092799006|376014|366016|23010399003|11063799006|56012099006|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: F2LjC5RtrXSygWHG/1qzOqcVXf+Lg4vNYK8LBhBMdpNbKJ1v90n2wIvJ++JybH5ebnLpclE13XTxcwFhaOrZyRd2UUPsVTwXpS4IDIZ1Ro2WezGoorkrHrNN4XutDUUmA4lV6AY0l4sU9wZn6RvVCojiUhtiq+nj8dwN2X73RI0wjHDufNFtMwBY6sgNtDPxDi8NDEj9dVdAmdnKmrN5BPLS5uxRpWpDbM0kv6Lr3/z/daR0VJcF8c+N4lR0gnjsvkUn6N+FQ0/ceQOJnzgb8DUktaoox28zyn5gQ9K9yg5spd9E2f0yN50ffbrgyOH70yPQKL3R8Z3jGnVBf1ZYH8VwxTEkW+VQZfuuuJdREYRYgInEw6UamfvgbOA/813cuI28g5xPvtJjg2uSyEe3crGQ/rkgfE0UYxTmiA4SeDQJXjBEXZx2fgy5XxH/Q38VDXVECsFMb7rZXEHawQukNGQmpxdVUS+AzENV6EXhOTf0KZyA6/TrOlASvNy2VyAduGQ3R9MhzKPIItMz9AuTiE9fOwwAbedYLf358ZFyoBk69Lx2V5Kk2XfoQwmAwEbqCd46yfRSOESguc9Ycap1z3YPNuePcLE26Agh4xOX3vLc72xmfpjATstxyoEse77+dpkbqoi4S+C5WIm4EKzbfsmOZTCQ/oYdBK9yTOQhYkc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(19092799006)(376014)(366016)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6AUnsIVAom/+NiGfHbF4UK6E1qDGY2VgEAqibj994X++NuT2BFo69lpCLVAl?=
 =?us-ascii?Q?vUr2ovmFHldd+8R78vcHI3u6Ak2ytgiGJBY/KPCTRoOh/B6gWh/6kTaW3Qma?=
 =?us-ascii?Q?c0mZVsWIdYKA07leQJI0e9eqajpsEYzUahme5EUDJN1OZRFislJAG8e0K+kw?=
 =?us-ascii?Q?6hiYQNDMW+rI3bR2tDrYN9dYkMvQVIzRkVmFpF9r13IYNkSpacUvO7+jIAkv?=
 =?us-ascii?Q?xi6fIHnyupDK2tC+lNLCFVmJ8gbaRnKyU6xiq9owAVcqAKMYQDtGPjlGvwgS?=
 =?us-ascii?Q?zkgMOvXUobWP35as+MFtI0VJbpJjcc2lFyj9TfVNfTSuxzDyEYJ2FsdCKgy1?=
 =?us-ascii?Q?bqmp18gk/Yvw3kUuhCNAG6yfcoD5p3pnV+oqA8azXos6oEDzfW+qCJTEsOrn?=
 =?us-ascii?Q?v6vhIDXL4sQLXhzeEsSUUHMb+Iktu91jFiFY+lxSZ9kX4MX2o3n3LB8pVnQ6?=
 =?us-ascii?Q?FaZe5C2dEr3zJtG2LeoVKVHeUBs/aJ1CdzS1D0Vqltzij/LO+N0hcON3Pc3Q?=
 =?us-ascii?Q?5O2Qi+hGKU8+kEUvVyvvfAPUyx5qoRii60BemxuvAo/g7CusABmCStFHTXWo?=
 =?us-ascii?Q?pSkPH3LuHhNrn0bLxn261Dj/4Ur2TmCD3122QjNRtH771oPd9CLq27qqLsGC?=
 =?us-ascii?Q?I36vOgHfJCyaJy9xKUovNnNhZm/tgIao73CmBgcxJyJeoP+PwvP7tH7XB/8m?=
 =?us-ascii?Q?uqAGefz4i6s4G1VPP8zqe9VwEFzM6eUignuWOK/V402Y7Jt+omUDfz336gbu?=
 =?us-ascii?Q?CVLFXR3xZHLwd1wUTDIa2RS6QD9tL5A1Rkrkqk3FrW0+VwFWXB7HewgqpEm5?=
 =?us-ascii?Q?kI9NV+EDWhsqY7YbQsrYru8mVJETB5WuvRnfe6K837its3nBBhzx0oz1SUKQ?=
 =?us-ascii?Q?vG6ql7MHcW559nxT4IRu8UKHAXYGDmwZgKid5Pq0w6htjlz6P9oyU5KuYlnC?=
 =?us-ascii?Q?uXHdhAUL7xayVfktk+c7awFP+gcpsRWAxUCv4RAQs8PzoR3gpUhXaG5dUUrh?=
 =?us-ascii?Q?2nTqx7rzuW6WogXqGrdtQRDGrly1CPG1hKFukq5O7o63cGIZ2n7/NV6AcNF+?=
 =?us-ascii?Q?mx2n+F9wDvBVe9d53NVAP1ytAcL057izmr5uukiczkCcfHmXIn7Oc30ahaXy?=
 =?us-ascii?Q?64KwrbaZ7G3tQjxPqYE5/rzlt7ez6V/jAG7K7SrxO082IYxEEJmwq0s7ZgEk?=
 =?us-ascii?Q?cSMNQYOaGTYb8SVnIcnjDK2KXljsTQlAZ4T6gqKgppUg51DH+q+z3GZMwCoS?=
 =?us-ascii?Q?0UDm8xkzrqaDcMvR989/2EAzdt3+v1HEGXo3Zt7q/kRYRceP55H1FuYjRBWc?=
 =?us-ascii?Q?ptpYLkWVx+sJFV5NAP1YvOK/P4MhZWqSxp6+W04ajzo0e5+M8c4oRGjEVep4?=
 =?us-ascii?Q?V+19CTjUy9HgVoujsWaSoI+cIyqyUWS2O95/U+Uz0tQPVSf1U3qSm6HZh03y?=
 =?us-ascii?Q?Dr5DJQubzCG5zMgWmcvZzmZgcpwj89FSJfeXXYwf0wHVswgPvmtLpNNxR2gx?=
 =?us-ascii?Q?15DnE7/OIMIX/ESBeYjKKFnhPvqwfgvk2AGCT5oyrY5x0LLxVPlQgQszb0Wl?=
 =?us-ascii?Q?k9SAzLcCCVUJuXiMEFWBstievXppekDCFdrjSuz7ei/bO9oTwyLhocTyNI/X?=
 =?us-ascii?Q?dEQ1Qf/B2eXHT2j5CES+Bax1l6C1AQxxEdoG5kwB+ou5ZjiHZFIIVTs5Sd1h?=
 =?us-ascii?Q?8gFk88LL1gC6xGrJlv5RSI6c5yHtHgvfo1nKxEWB+miVII9uXpbg4fOmasJ2?=
 =?us-ascii?Q?89EyaoV9Cw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e36aa81-6c0b-4586-dc2c-08df575aceff
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 07:46:04.2174 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9WQBHw12rQU+Czfdqr2wfR7zBcK5wW09ZmPuhlBoNEH9LskUjbgFKv2gZXSjJSdA9F+SjsC8CBZN1e22UCSolw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8435
Received-SPF: permerror client-ip=2a01:111:f403:c20a::7;
 envelope-from=radu.pascale@nxp.com;
 helo=PA4PR04CU001.outbound.protection.outlook.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_SPF_HELO=1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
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

From: Simona Toaca <simona.toaca@nxp.com>

The U-Boot i.MX eSDHC driver uses the SYS_CTL or
the VENDOR_SPEC registers to enable/disable clocking.

Signed-off-by: Simona Toaca <simona.toaca@nxp.com>
Signed-off-by: Radu Pascale <radu.pascale@nxp.com>
---
 hw/sd/sdhci.c | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index f33e2cec9b..781dedf254 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -1787,11 +1787,17 @@ static void sdhci_bus_class_init(ObjectClass *klass, const void *data)
 }
 
 /* --- qdev i.MX eSDHC --- */
+#define ESDHC_SYS_CTRL                  0x2C
+#define ESDHC_SYS_CTRL_PEREN            BIT(2)
+#define ESDHC_SYS_CTRL_HCKEN            BIT(1)
+#define ESDHC_SYS_CTRL_IPGEN            BIT(0)
 
 #define ESDHC_MIX_CTRL                  0x48
 
 #define ESDHC_VENDOR_SPEC               0xc0
-#define ESDHC_FRC_SDCLK_ON              (1 << 8)
+#define ESDHC_VENDOR_SPEC_FRC_SDCLK_ON  (1 << 8)
+#define ESDHC_VENDOR_SPEC_PEREN         (1 << 13)
+#define ESDHC_VENDOR_SPEC_CKEN          (1 << 14)
 
 #define ESDHC_DLL_CTRL                  0x60
 
@@ -1851,6 +1857,8 @@ static uint64_t esdhc_read(void *opaque, hwaddr offset, unsigned size)
     case ESDHC_VENDOR_SPEC:
         ret = s->vendor_spec;
         break;
+    case ESDHC_SYS_CTRL:
+        return 0x0080800F;
     case ESDHC_DLL_CTRL:
     case ESDHC_TUNE_CTRL_STATUS:
     case ESDHC_UNDOCUMENTED_REG27:
@@ -1879,13 +1887,38 @@ esdhc_write(void *opaque, hwaddr offset, uint64_t val, unsigned size)
     case ESDHC_WTMK_LVL:
         break;
 
+    case ESDHC_SYS_CTRL:
+        if (value & (ESDHC_SYS_CTRL_PEREN |
+                     ESDHC_SYS_CTRL_HCKEN |
+                     ESDHC_SYS_CTRL_IPGEN)) {
+            s->clkcon |= SDHC_CLOCK_INT_STABLE |
+                         SDHC_CLOCK_INT_EN |
+                         SDHC_CLOCK_SDCLK_EN;
+        } else {
+            s->clkcon &= ~(SDHC_CLOCK_INT_STABLE |
+                           SDHC_CLOCK_INT_EN |
+                           SDHC_CLOCK_SDCLK_EN);
+        }
+
+        break;
+
     case ESDHC_VENDOR_SPEC:
         s->vendor_spec = value;
-        if (value & ESDHC_FRC_SDCLK_ON) {
+        if (value & ESDHC_VENDOR_SPEC_FRC_SDCLK_ON) {
             s->prnsts &= ~ESDHC_PRNSTS_CLOCK_GATE_OFF;
         } else {
             s->prnsts |= ESDHC_PRNSTS_CLOCK_GATE_OFF;
         }
+
+        if (value & (ESDHC_VENDOR_SPEC_PEREN | ESDHC_VENDOR_SPEC_CKEN)) {
+            s->clkcon |= SDHC_CLOCK_INT_STABLE |
+                         SDHC_CLOCK_INT_EN |
+                         SDHC_CLOCK_SDCLK_EN;
+        } else {
+            s->clkcon &= ~(SDHC_CLOCK_INT_STABLE |
+                           SDHC_CLOCK_INT_EN |
+                           SDHC_CLOCK_SDCLK_EN);
+        }
         break;
 
     case SDHC_HOSTCTL:
-- 
2.53.0


