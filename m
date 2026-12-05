Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AF1606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 16:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=hUDRmcP7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZsmS-00076A-3B; Sat, 05 Dec 2026 11:38:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZsmP-00075V-QP; Sat, 05 Dec 2026 11:38:33 -0500
Received: from mail-japaneastazon11022128.outbound.protection.outlook.com
 ([52.101.126.128] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xZsmO-0004z1-AZ; Sat, 05 Dec 2026 11:38:33 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FLBYUjqhcA5C28AWqig+Qc3TB2BK0k29U3gDzFHD669YKVzhIrJcAo/J+MEKM4u8fu+6EpEhEapCnyzwyN43FlJmKDyUjFU4sa9ucmXIcmi6dL6P2teyNPtQLh8XQz0HOpLtvr2yWVZ/7lv0JGxVYP2Ov0dUdZTpXn75mGqjq19Pu7SUYcFqMbe51YAoUghRQNMNUle7TuZK4+dB9PTCh8MNVmkMTIzvLxkqy74doZlGkw+9jyJqg7u/1ne9Gz2G7POXzN1Z80xQG9/nHdYgyAW3jK1U5LQrD7Y/8hHnJ8xznqxVSbiAWg9zENlZ295th7MEPEG8AoSOFuInq6rTgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S1smsaUDwdRxXbAZt5LIFRSIoejEZeX94Tw+3OXhuwU=;
 b=g+juayAvKDl4qQ9CSa9P93f4DfIWe4eJNAiHFdCLBfOKe71Oi86F5gm1OeOXzWchEp+Fc8a6XLo/ZZJmW0LTb5ZZK8sunz1gZNkO3ZTAbjLuqRoEUgaxpxnQWukyPekOVZ5YgkBshm0UtRMTVLvsxF2nbLGjS5rAutbWYLNpuRuo22GORlJeZ+82GlE+jfSArF1z2MxpWQeC7uugYvNqw/QzJXDUnrnVDrrZDUQDVxSWDgIfstz8qkZLtDMGX1TSTrsRi/fXszMeHSdzv4rnfjkMKl8+0XO+46CZNw+YDZq4/O3qbZjdd7iAL9iIiNpEDHTO3goQdyU2WtYmCfcs/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S1smsaUDwdRxXbAZt5LIFRSIoejEZeX94Tw+3OXhuwU=;
 b=hUDRmcP7Xf8NPiqn96Bfn19pZaGnLahYaZ7K7njGFzjxDWcU6tucBOJ2sNr9FZzMGshoKtocamG/HMkaID+MjBmbO03Us+rtnDuLieoTMXG4Q4gdWUBrzpJDoYtCjrn83mBfOBfC0W9+VzrZJX+Wn0+PWTVrIgpHSJ5D5PcjLTF22xfbO1NvEHeSSoZB4/0fMAZZh8aCTEvlXYwMnS2jJH3jRJ9UfXBZIKCW2Fjp9xeEWKeYbW+yHyBFEbCo33ym54JX++APNFaRn7F3ctW6PnQk65cCDsIOVSCWJJmljEkawcqeMJNyT9cSbj5qsmw9TlN8tj6wATAutnQyBYiOEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by OSQPR02MB7928.apcprd02.prod.outlook.com with HTTP via P2P;
 Sat, 5 Dec 2026 16:33:24 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 16:33:24 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH 02/10] hw/block: m25p80: Correct AT25 EEPROM page sizes
Date: Sun,  6 Dec 2026 00:32:51 +0800
Message-ID: <20261205163305.1623319-3-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|OSQPR02MB7928:EE_
X-MS-PublicTrafficType: Email
client-request-id: 76013d37-47cd-4f66-bae3-6c7720aef460
request-id: ef192658-e854-4bbb-7589-08df52ed7bc8
X-MS-Office365-Filtering-Correlation-Id: ef192658-e854-4bbb-7589-08df52ed7bc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|261021121427099003|22082099003|10067099003|56012099006|261021123027099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 6qNonwcpcgxr3iHvK2Cm9T0iua8W0RS4eg2uPNbbFsNCU46d+YdImL+1pehh0zUKUfyU84NnO1QxyVz0s6mG+6S+CaQRCrV3FF0kphHD5SfcguZjMhr3BfpJQ6nPDSnUTpp2v0p9JVZITrCinXcxGN5QPYlb+tu9Amsl0WUeKyb8jMsQ7guyVY4lDInMXfo19NziiCnTE6tqFnr9eTkFTS7PnrawSlmLsKyFmKXwIoCPsuh9hA36BeV+1pM0HPyfr1I/LUoMbNszOEtfIQ/64gcQyACFZjOfSwLNrWKjbM/4aeOB11HoKQJ8DLeFYDA1SeLW2RGbSxBQZVhgvQX9ZIwGn/Yl+yYWB3BjPQI8l3F60Tzo4ER+5mTlZaUKOgancINtv7aZg2aUGGt8E7EwVfEqYA/oGC74t2LwG3UXkyMXOGhT37WuuzfVJ2++7z76gjatGFFXPFujiKAFC4AhFGisVwlOA4sQitw75DjwuriYG7jtdappzvsz6end7bzd/oDJX2FUijqw5kyXdf3Tczhdtx/OHoE7gh3KcSlNBLFtaUHb3nvw6p4k/IkM3S0czqiUZKLFHLklpg7gAgXp2fcjFTU3oUhYXqjXoJY26PpAGl9O1lkjZeeDXbsKWXocjoY2K/HFG5IqtzoDa2mxfoEYi5vKbkgCKbYe6rdVM1U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(261021121427099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qf+dxmyPm2Miw3TgWte2pz5CFdEON4TmfBCaauRH/lW13f7Zb6Zu/7gANc2s?=
 =?us-ascii?Q?MFmlNFBaXdHwb75AUjmL5dRVZj93iYG5gGHv+C3H6ODVCto6+j9p7DWvT1j+?=
 =?us-ascii?Q?drG9QvZKc1Js/bwnlGDDyET78swxDug51adkOVaemd3vaEMTbnLdDcBi/DoM?=
 =?us-ascii?Q?uk8W6mHX/GEulxi6gFemJfy5MNHcawEk+X+4OcP8O7Rzv/AIXhO+/lyeft+5?=
 =?us-ascii?Q?1pMP0i6ZdBCFpBJrUQpoDLxm9WYloRwEpXqXnkE+lJgRXUYYJfvUL4ZTvvLn?=
 =?us-ascii?Q?0gBoViTppBiEO1RfXQMdasP6r9MzhY+bxd8XB4qEP79E6uzD55vpJLuNUE5G?=
 =?us-ascii?Q?cGN2BsKVcrcYKsx3SJhiVxv1EDXRm6JhwinBMgHyZ557JlTNYxbh5qSYO4J9?=
 =?us-ascii?Q?gbixzKVY3UtAwcWNxxKArqqmPiWKcDF4QuMjIiQNOu3Wi2KgzEa7H121RPZ8?=
 =?us-ascii?Q?psP3QjL6WelRoOYkcD9KbhGAJ0Y+Veulc4lL0GKoKSIn0gNJhqcYElBjNZn5?=
 =?us-ascii?Q?tZAB2Tc4qDUXhhP2aGVHmy97E5Slz3yESfvlk3DzUo/Kix/p9TugG3EIvDzu?=
 =?us-ascii?Q?sJyFxqTpfZuM+vxYCKb+M0nGhRALi08zEUkSE4nWpb696v7ldsLsrG2NrLRR?=
 =?us-ascii?Q?e/5kZBC3eDE+fPwzmmwV3TzNIf1kAsU8qhSSDu67FMB3skVRCj/I41LiITZy?=
 =?us-ascii?Q?vxJJIcjWoG5i10RDZu54TMfILNW4bK0BcKad1EL3wtPQt78zVe2EtEFmU4SV?=
 =?us-ascii?Q?0qMtDI/v5+aQXhJf4/2BNFzaV2xCK/ASTA9M1l9t0Ar46ouTI2LsXvtaAnQa?=
 =?us-ascii?Q?fjz0Nu8ujRslmCsmDorFVp+nf41UmjW2T4XDxrNEH2ljc3AtiDvdPvOaIDee?=
 =?us-ascii?Q?j6fuZMN4RCgSGHuDOWzZDfi9ZVmYc/s0gJjThUgKHfp6qFDKGwH+d11pSoPA?=
 =?us-ascii?Q?MlOZsv411QUEIPF7syReYMVuwxrfg3DG0hc8ummn9wIF4HliWsLhzfboFOqH?=
 =?us-ascii?Q?5Nwu0eH/fnrEz5aUEHGvwHG6bU4XGIlzPYwkA85kPNLtyAY/ejFthpPIxG5z?=
 =?us-ascii?Q?hv3V7h0J8LjTc1BF5nvCHd/TFIfy3+sWmW0yRSU9eJaadE/mXAdbTeNzQHQo?=
 =?us-ascii?Q?tu9+3tOwoG/Rsr/ydbM9gecfd8HeXyJRmq9eH3aPg37z+KbS93EgXDvgUbUl?=
 =?us-ascii?Q?f+qS+HlzmWOTpLbqDXg62wUPxkXORzuSJrlGKNtwIHVBSVFFrg+K11s3uu9j?=
 =?us-ascii?Q?bJNjz++OfDYMkhNkWpPzKtQiX7uqzJUPGejc5zM0KkipdfH4RFdw2bOORtHn?=
 =?us-ascii?Q?1ldf6lOfDH5ZH7+Y6eUtbd2j10oaEqcbvTaazbYlzEiqaKPOdHHF5G8ucWg7?=
 =?us-ascii?Q?6UbQXaOp0SySICIFCn6ZXZDgYi7x3/ELvWK7w/DlIOysICsNGjQxuVxq6453?=
 =?us-ascii?Q?wwoJX39NTjWKKkfb0IKE0mwgHukbiVMxsG4BCgGKma1dUo36Xhrh9EeRqlVx?=
 =?us-ascii?Q?fX+tbHB99eoermb4EcCpcAlRh5ttFn8njlvVYhrE2E/hqq8WYiOlMIgs3W7y?=
 =?us-ascii?Q?WnBY1Tznl12g97wf0d2d1JUTiuQIhpfwWmN05njCyL5kWXXByKLLh8V00U45?=
 =?us-ascii?Q?QnHplL5qeOqZVdvoOKNHq3NozEHW2M3JD6K6YRs3XCA+EOpomIJ4JaGWhWyn?=
 =?us-ascii?Q?d/Vyh4OuMU8mAIngP79S/xq4m6Lgznh4QEq+xy2x7+ElCfyixDVbu5blVt0e?=
 =?us-ascii?Q?nDc7wQ95UAiwFvlFcvbXJv2i5TtKiA8=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef192658-e854-4bbb-7589-08df52ed7bc8
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 16:33:24.8283 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YtDQnN15Rm9yAPLKxo65zO67pPiomjH9RTTFXcfbcIulgVqy15DFep4m3e670fyA/x2AlLRuEubqJm4TaF4148JYALG7MO4EOmvGKH6nQV8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSQPR02MB7928
Received-SPF: pass client-ip=52.101.126.128;
 envelope-from=bin.meng@processmission.com;
 helo=TYPPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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

AT25128A and AT25256A use 64-byte WRITE pages, but their model entries
inherit the default 256-byte geometry. Set the page size to 64 bytes.

Fixes: 1435bcd6122d ("block: m25p80: at25128a/at25256a models")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
---

 hw/block/m25p80.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index df26a993054..efb8f4cdcc7 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -194,8 +194,10 @@ static const FlashPartInfo known_devices[] = {
      * Atmel EEPROMS - it is assumed, that don't care bit in command
      * is set to 0. Block protection is not supported.
      */
-    { INFO("at25128a-nonjedec", 0x0,     0,         1, 131072, EEPROM) },
-    { INFO("at25256a-nonjedec", 0x0,     0,         1, 262144, EEPROM) },
+    { INFO("at25128a-nonjedec", 0x0,     0,         1, 131072, EEPROM),
+      .page_size = 64 },
+    { INFO("at25256a-nonjedec", 0x0,     0,         1, 262144, EEPROM),
+      .page_size = 64 },
 
     /* EON -- en25xxx */
     { INFO("en25f32",     0x1c3116,      0,  64 << 10,  64, ER_4K) },
-- 
2.53.0


