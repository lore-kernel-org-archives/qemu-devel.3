Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0791606A680
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=PshwWgDf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZsi2-0002kR-IL; Sat, 05 Dec 2026 11:34:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshl-0002d4-D0; Sat, 05 Dec 2026 11:33:46 -0500
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZshj-0005vy-Rj; Sat, 05 Dec 2026 11:33:45 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x8layR24DIqL00YiVQVhI5i/wvVRYi5AS892HllHnbURtqBbFT1SQvPgk7y9eHizjyId6K0ixGMqPY104bPm+HkhGKG4EUpB+QEyeQQ+19L52fRaEwfDusn/dsUKqZ6AtmtGG2SkTTwNqCt4ZJ6PT10bJH0wi8PvH029EQYHS/cXdiQSDXxvKKTp6huXP5oKhQ6pKbFuiialwzzhaKfZZCw9fSgAfcmyw/qol9CfD7IcHlLZzLqsk9M4SR32HOFvDcxfsynoIkqIyUVRbvATTci8TrcWRl7h4kBGgfgJrvg8jaVfWF9OE+wZDcQo0qU9CbJYDY8uoX4LhO4wIbyEhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eOKitrIL0KTMU+w5swT5ePeqMZ/f+PTGfa/kpUb+RZ8=;
 b=pWeo1z2hNaCO/xS7GLBNK756ny7JtKGWMJ/xipAub88ZXKv4GNzM5OAePBDYRTEKCJcQCslz3fL9TBm8Zw/8LbUId5v4i13rddOQVnjhyhUXERPy1WEexJRJojo8pWRuuZs/AHyGNFgWqiJOsJXSTNBUp79Q0eRjg7IyhR9aM7rBUF75cd6ycZuDtUizfRxjOB3WMHCI1BhQ4g1JZ9juGyY3mwsZz5e3wGOaxkCxGqIndBmaXoX8Vvo4+fTtIbheeODJ0BKo8r6Ulems5CT2Il5IyUrna2R1J9Ac4GCGOvwnYmwamuIWQOauVP59brRblKKYtLGF3IH1aBZVJxgHXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eOKitrIL0KTMU+w5swT5ePeqMZ/f+PTGfa/kpUb+RZ8=;
 b=PshwWgDfEaNiXj4SVrK4KWyRioo/6/Dz6uqxBStFehf00sLdf8JmXOpVi3UrcyPlFooN6jaP75jHv7dOEwTQii6s+HzvPZtbHqmaMkvET/77j8yS0G7m0eQZR+Uwky6g5oTyaPDaMXc/PM5UpeoJarD8L4uMNCL/uGLgfHcWT9UQbOaeXZ2ld2Qhqk7bg4jKM5brvQxNobMevnPfJvL1qi1wfFakcND0V2C+ACx95mjpD/KFwQiXJ+UZpt8fnvAMPbT2E5XKWK0eFr1kcRjrYDwfMvignh4IYhDLomXnD8zLqfHC4CG2STJTGVo5JyPy5HXDdJiptg3B9atAUP9qhg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by JH0PR02MB7549.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:38 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:38 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH 09/10] hw/block: m25p80: Align erase addresses to the erase
 unit
Date: Sun,  6 Dec 2026 00:32:58 +0800
Message-ID: <20261205163305.1623319-10-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|JH0PR02MB7549:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1aabfb9a-c307-4cc6-aaef-3ec5ddf474e5
request-id: 20574ea5-706a-432b-70d3-08df52ed8311
X-MS-Office365-Filtering-Correlation-Id: 20574ea5-706a-432b-70d3-08df52ed8311
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: /KLE2EHX5BG7yNSUGzUBpSv7ezxdXGJEWvcZtF23KcAK0SFGs+Fv1QiSzbXDmf/tWkDr/O6BCnLw6ZO02iI7ar5oGPmOLdFAcoY5ygKj5Mc+LVJjAQCaD7rtqFsWauamihltcI+7UazcTpcoJgTeOoHZMqVjxFOxFrwjUd4QPq2KlLdUqXZXIAT9u8ysxHr5Cze8d7zonrfu7YAMEg1njhqzknLydZH4BINy9u6LKYC3vwX2TXmb7pPIyC6FSB2Dqd/UQKJWPaWP36lvkZb2ppChwesOH1qiocQFgTkC2IqlphwG//JyFqNskzl7mDW+iRMi5aXK/PlBwnVbdFmS3M8DHwoXfMyEoPr9jKAf8q3nl2u07bRAdhENXf0y7SCSgWtwKi8CaUos8dhgpR5ixdQNjQ2HqA3ZwRm4734AeFxD4GgVVUPFRx86cWIPS7HEpI6XGY1IiBHRjMdMMU3aIl54L7jWZKHhULfhCF0EuxDCW9Pbgiix1OvJcuGuYkPzSirSdcVLBihpxsZN+AhWaGWARkA8C/5sbx7/EHi4+wL8m31HyOppet2W7/IuSAnF/RvaQXSN52rTSta3HI3WyYtENpVT2/lMD5HFkemd9sA8iNaeS8D0oc/7K1uybis/RlpvSJ5w5AefKuttt3B35CtjZrVS6PNxhPqCS6eleJk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?S9zPCtabiKFf0j5uVY5+QK80V0XK2jv+QBhPPBJalnlbjSL6LSSNsOnDU8aD?=
 =?us-ascii?Q?jhY1iTRnhZjB/XawrtltzhVRtRhN0N5jJXsMQHbaNpwhBLzCvJjTjqaABMxi?=
 =?us-ascii?Q?AvVw4Zuy5Nfs7uBVnYDpCcaWxu73iuoWBnyLkLqCfl8xGaViDNoUxckN1LH1?=
 =?us-ascii?Q?tNKUyhWKU1eAOzKX2GTOGkpvXzDljPPHpRRoco8DLA0kF+MipXEyjSssS9ZT?=
 =?us-ascii?Q?jvEPg0PyJmpn2ghZPNiYapi/z/jVGwE8DJAwRqMIXS+Xgdx/oOm3z9Z9s325?=
 =?us-ascii?Q?OeOxgyudcC667hb8l9Ltv6NRpGNZdjjCSg5Atrd/rJ7gRGdeLBwJNkIkyafl?=
 =?us-ascii?Q?UNLyxabcWb78C9P0Li7OAmgVGohZr8DiRDdRfEaRS+7AdzLAuHMMx52DK5Ev?=
 =?us-ascii?Q?kixChIQJ7SHkG/wOUJhxOMqTV2b1ztjSQrFOCMf6Yg0in6rZz7/HdB6hUXIR?=
 =?us-ascii?Q?vzpJmiFlceQvosEGEanlGLxhigFXJ8OyiBu/ixJYpQPvsG4NE8H09R7S5s+v?=
 =?us-ascii?Q?0kIf1m98ajpZvqCjOTXHTvk2MUD3eSvcOmn8Q5ClZa6aOfxRVyEL1qA/btMq?=
 =?us-ascii?Q?bZRu2aaL+GLAEIVpUBJe53QhKx0qChe29eJ3JrieSx8Pam7aoEBVBXlKo4YU?=
 =?us-ascii?Q?v2Y3USJZfzMG6b8Z96ngjvAilAYdcdi4+F69935A2KfpGlsn9kaHal8AQ3Wi?=
 =?us-ascii?Q?A7RXtB9UCiSo6WUw5/x1GXtyxC1V/pZ2G/GAiVGM1nl6BCzdV57ZiRz3G6ej?=
 =?us-ascii?Q?bUU2NCVHPKxKYzSrBxaSSunkWzNjVUcDtWguo34H1cIPm5ICDusxUbPcY69B?=
 =?us-ascii?Q?qpLZsFLq6Y5a9HTD0Aq461rf+0A7Pgm6mEF26o08YQmrdx9oxEatkK3LtrGr?=
 =?us-ascii?Q?6R5GQ+GevDFAIANKzaY5xwYAbXJpBnIiglEg9hHQRIhtahF+xEbn+o1NqLaV?=
 =?us-ascii?Q?y+ZcBLYqk0LG//MpqgUq8K7Mrjr4MI4xcdF6qY1ZYY03zcIe6rb40djMdeAu?=
 =?us-ascii?Q?6w8ipYY49FbonuaAUZGz4BAZB1TcESigtqbxbdEPUoVGYIcCGJZz9aRrqEl5?=
 =?us-ascii?Q?FL9P7RIB+ooPgoXIQgzOsH3UgReIldikxcGfkRg8wgcR77UaUPNeHKDnE0wm?=
 =?us-ascii?Q?/jqa6M5VjuKU92y7MXHe+IW7IgK5w6VQ0ReMbRQMLOkOav/l+xorgtlyLOJZ?=
 =?us-ascii?Q?PwE5hliP3U37pBq9oA4gs63xgBqZY98u9EAUeamyjmDQ3JgkL7f77Qc20RtP?=
 =?us-ascii?Q?EZJDqdy+NnOzWEI3gcvAZQmL8AEnaNnzxgG5kvFLeR5+1A/Zk3aaTc/GB32x?=
 =?us-ascii?Q?JnBbjKvGPkTmE/8/PKNAI2Iym0qdnJJaY2br0pWQPCjS+OvLStnHTNhCVkYa?=
 =?us-ascii?Q?3DYuOLDV12aKuM/6F506rlb/FQfgl6rZDj+jyVv45gD9epXgxftu1SGgqsQk?=
 =?us-ascii?Q?Jc06wmChH3nZ7tIZMzkdO4krOwW43Kc14pe0SPBPwqpM5/FpZg6x6zBSRYtF?=
 =?us-ascii?Q?UH2oKHD7jgmnNRh+M2IgmtM+ErDxeVDcvg7yhMBdJdepLWdn9KUzk2v3PZnH?=
 =?us-ascii?Q?Dnteo9KkM1JZE/ahzLBxFbD7x/PLpTK7/KcR0owJK2DDvw/lJI0hL6YXTxkC?=
 =?us-ascii?Q?a1hx5xQ4Fsl7l7IPN8UVQJvBKrRDWh0Hwe/WNYF1N97jpZDF1PRmjokKyhc/?=
 =?us-ascii?Q?U5bHWItZsgXYkuaJcvz/N35T8V/cadUVnUNiAnDMupsA4P1Bo7O5HTdfEOT3?=
 =?us-ascii?Q?7bjiG1W0PJJSyxbzCncI4bKLIyjphsI=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20574ea5-706a-432b-70d3-08df52ed8311
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:37.0501 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e5ANeq0jboDICR4GPRJ5wNSdc5Ykwv/tEyyvArDOK4EMDFQe+yJuynhy1a/cfZC8BQfQSovgBKp15gXAa23DgkeJoOyjcIANzay7w2I3Suo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR02MB7549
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

Sector and block erase commands accept any address within the selected
erase unit. The model uses that address directly, leaving the beginning
of the unit untouched and erasing data beyond its end.

Align the address to the erase size before accessing the flash array
or updating its backend. Apply the existing die erase alignment to all
erase commands.

Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

 hw/block/m25p80.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 2bfcda893f7..9981dd31788 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -647,7 +647,6 @@ static void flash_erase(Flash *s, int offset, FlashCMD cmd)
     case DIE_ERASE:
         if (s->pi->die_cnt) {
             len = s->size / s->pi->die_cnt;
-            offset = offset & (~(len - 1));
         } else {
             qemu_log_mask(LOG_GUEST_ERROR, "M25P80: die erase is not supported"
                           " by device\n");
@@ -658,6 +657,8 @@ static void flash_erase(Flash *s, int offset, FlashCMD cmd)
         abort();
     }
 
+    offset &= ~(len - 1);
+
     trace_m25p80_flash_erase(s, offset, len);
 
     if ((s->pi->flags & capa_to_assert) != capa_to_assert) {
-- 
2.53.0


