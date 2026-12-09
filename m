Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20411606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=JSYLyZLe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb60t-0001ZW-59; Tue, 08 Dec 2026 19:58:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zw-0001Lo-RZ; Tue, 08 Dec 2026 19:57:32 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zl-0007St-1H; Tue, 08 Dec 2026 19:57:27 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VR3jUaID4aybwZNtC5p39vAE9hCOSQ7Cp2UF34nKRnQkqRABLevIjH2fa0V6fYw3pbNZ4Ty2mcX/li0l8JU47FEX4TOczTwDci/BE2MIw6+iQyn4ttubVnMqYv/6tNtZjqgpyLJHKbIFIKql/CPPLeBqgV7JkiVViRFoIwdHxGSccM+LRA75i6uGZF4fq4ZIFsI1S6ZfxC5jK74fs7PBa1mdllU/UYKbIZrNG2zHk410i6mHm72xWVvp4CuhL2tUgtxZhDcXRd5dKFGgrxGzUUs6XeOFnRGybVfcj3dEBuNFTt6ryVhkiEYv8oujsZTULEQ8/ysQG/XVZMldJ7TUHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yth6JMQ0UmhrfT1vBtrdogDw+tWNjARR4C7y6f0dQcI=;
 b=uxtj6nl/M1s3QwP89AGojxLjpUCPUe8D3mHg3WKiqZtniXqKy7gS4p5E1DjbCPGoxn9S725RBVgdVZ/BPXNyfsd0QrmMJCIReHjPcRCbKVZcWqCk9ayfmWBHht3/bQHsjWQ8gGRXB3ZjIHQoPkdxhdmLZQg5zRXyfZ/sKOL/dy1+UWda1REf56Uo4ruMjW5lRVpnkv8fMQrK7i/3KluS9h9djJW1ESjhoK5uRS7jNNbn6FKM+b0jTtbeAPGBIM4cttQxQNMNpvpqUeRv29mXhWcxwIzhOF9Oy5a38rhQJ35O4aN1KiTC0hue298hEpatebCV05tNfPG3MPTfD5lt5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yth6JMQ0UmhrfT1vBtrdogDw+tWNjARR4C7y6f0dQcI=;
 b=JSYLyZLeBGvOKfN6rsI3ZfzN0Ph+LFZbMrBbiEKlMfzuV5sJYJeMRaGqaVrlNgHelSAfwQtFnL40j5PcJprSoC9pKHdoSAqZIGmGu6AxLNg15wotXcO7bDd0rrp/Tuf+a+T8EEXcB35JC/mYXwgdtYr+50XVjkY/ipQjym2cTxWUy5m3miZX6s1SmQzKNBYe6Ky01tdI+EdI1GcbyPD5YL33KUUqu2yCdLfaEOACxdGw4xLYARqvt6HB6tFTwN0534MjnwtIRmWddjawtlaWxi5v+dJDSU+YKJlateHEur/0F5xnhWeChdUn43S6jgk2X6EYX3nQDdRddTc2jrxRbw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by PS1PPF7E1D7501F.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:07 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:07 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH v2 06/12] hw/block: m25p80: Derive FS-S page sizes from reset
 configuration
Date: Wed,  9 Dec 2026 08:56:26 +0800
Message-ID: <20261209005639.2765223-7-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|PS1PPF7E1D7501F:EE_
X-MS-PublicTrafficType: Email
client-request-id: c4e466a5-7aab-44c0-b511-5f7f8e62581e
request-id: 3fa8d4d6-5c0e-44d2-a83f-08df558f58c2
X-MS-Office365-Filtering-Correlation-Id: 3fa8d4d6-5c0e-44d2-a83f-08df558f58c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261009223027099003|6133799003|261021123027099003|261022105027099003|261021121427099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: JQAEOOJ0ALY7OvTDqNuOjR/dDaA+iXUgf43xU/ZCj/J+IlNO+vibVmkRDT2wzJkkbXPhvQRb4pngwT77yIwZhHR/2R9POd0+OX+DFQbF4mfjXrB/qz/CK11diEQ4UfJGNs/KgkErNIp/73xZ9ZBIbWV0HofjFHYYkTESQGzUAixh/akUm6tA8YgwTixZvdJr041ZcD+TU2C4Qnufag+YWkSrgM3EFx1HNPMF4PXblNTyQXvHv9JQTyV7aa6zrJ++02rrnLI23fNB/VFG2r/AgQ0Hhv2w2eSkFXhYnIRkcrRW71XDqkauDloag45OMGY0W2mZMaRrW4UyPy/lKd74dhaTqnPDzFUcHMjmRb1M5gAKCv3f3RiMo1F0M12twOfq+icJqTAGwOR7OSUWHrGUZwbvqwezPJ3RajaiFkqDJf3glAuNg4EcKuhKU3GHX0JDdd/PjIcg/ykpP0XjGOZ5MuR/+n68l/bRQNB/bG3B5Ue4v5t5IYfMN3PtvDMLbMZfULDXfCmSTdLtp9XEphaRSScOFqgsEcGLHbZnXyBSbsXT0x9jkww0f+SN5fJXh8oIJe25555mpc4JPwG0wuZYNAGve2bCA7PZLAmuUe6D1z1eekTo7FspofMTJbzqj++FOTbheLwGZfP8WjwKlZllk9x7+gTJqAGtNbU6kj+EDQs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(6133799003)(261021123027099003)(261022105027099003)(261021121427099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102123227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NmpuVXdhenZGNlpzMk1oVVdnM3krbGs2T1FwWjNwaGVTa0IzV0FCNWJvUHJx?=
 =?utf-8?B?YXltdjhjMXFKNGEvclVtNEFIYmFjQ2hjbkphaVppSkdzSldGQi9GRFoycUNv?=
 =?utf-8?B?UW5WSkRkcFZveSt3aU1EUmRpT0tNZ3pCUGYzTWk5TWlBQUpmMFZScWxCN2tD?=
 =?utf-8?B?UFRXUmw4ejNyM2tWbXBiWkVFSnZSQ3h2T1ZEa3o2Nml4MEdEdDhLVmFkSmwz?=
 =?utf-8?B?L1hZMHEwMzYvd0thZXUydjlidzZTd2RNUHRJRytwdVhvU3VwTUk3U3dMY21D?=
 =?utf-8?B?SGZMMWV3Y1puNUc4YXRTTDc4aGoxRTlMVkRpSXF4blJ5cEJ1OGx2SSt4S0JW?=
 =?utf-8?B?QUhON1Zxak9FK2MzYnBqeHpMaHVHeSswUE5KTVVkcCs3WWNFTCtDcWMxTHhP?=
 =?utf-8?B?YzlSaW1SaVJtaDFOc0c4NzJSbnJiSS9IUzNpYmwzdHd0cDhFMkJCQjF1MWFI?=
 =?utf-8?B?aDRkTDFteEtsTndDaXA3VjY1K1lUOSs2dFZhbzErSGFSdk96Mm1HNkpyczBO?=
 =?utf-8?B?QURPdWtSYkJWUWxVWS9XRXdLZTF1ZnZibm5kRE9nSkVoNFFPL3pVcUcvY2or?=
 =?utf-8?B?UHlVVkZZNXZwY2V0ZThPTnJwa09wV3JHWGJVYk5YczhrdjFZRk5nZ1lRVlAw?=
 =?utf-8?B?N3VMY0tnOGVScFUxQUJmT0hGemVtVnZ0RjA0YzJzTjh6Z0kvODdSL0h5Vkt3?=
 =?utf-8?B?VGJLRXJKdkoyVFI4ekJJTkdOYTZuT0VCblRZN0d2aGVFbzBPOXR5WUJFeG1o?=
 =?utf-8?B?eks5Rk5KQ3djTHZqUWlnSjdWQVdsYWFzY2l3TVlCV0p3OG82eE1tMVBTcFVK?=
 =?utf-8?B?Q2NzVkM3eGdsb3hlZ2g1bEtTKzJrN3dlMEZKaTBkQXpzVGUrVWpvRDRnb0tL?=
 =?utf-8?B?N1dwWG5NUGZmUjVNUS9sa1pKUmlxeHJXL3RSblVCdGtQaW01VFA1MEEyOW5x?=
 =?utf-8?B?YTR5ZHFseFBXZzhSbVR3T25mQ3llSW5yT2dyTVdNSjBOMHVsejNSU21waDdT?=
 =?utf-8?B?Z0hvYWEvUkliTFg1djVMZGlvRC9KMU5vMnkrRDZ0UFNMZzRwTk8rVTNoVU9W?=
 =?utf-8?B?UTVodzJyc1BwSjgyelZqbFlERWk1eDgrSHR2bWx4cldxL1NReVJqV3Z0bUow?=
 =?utf-8?B?SmI1dXhsQTlyV2lyT25DNitwRGRSY09nUE9tTSs3WTBncEwxbEV6SE9lUXN5?=
 =?utf-8?B?Qnl0UmtWMjRTL25RamE1YXdOaFlvVk9YNUUxdFkxUjlwdXVRbHB4blBBTXBV?=
 =?utf-8?B?a0tsVmF2MVNOR2VWcDM4TGVPSGJEVWN4eXJtSzNVQUJWNGpDbkk1aXZGZ1pj?=
 =?utf-8?B?VzZ3ekI4SFBOWDFCUTR2VUhJNFNxNGhCUXdtNzhWOVdhK2FuZGR2eVIrY09G?=
 =?utf-8?B?c0xsYWk0ZkVrbHhNdHIybTVXT1dHWWxBRG9Vdkh5cFNMUytnamVYMXZXWS9Q?=
 =?utf-8?B?a1hnajdBR0djUlFtMURsWGh3SnJZYjg0elAyR25TcitjcWNXelFxSHlSMjJR?=
 =?utf-8?B?a2hnbGJqR21CSEpWQzlEMURaNGVUMHc4QllKK1lvWmVGY1Q0UFlMOFVhTng0?=
 =?utf-8?B?cWhaTldyWkl3aHNRZWNKVDUyRm8zTjcxMDl4Z243YWZXYWxGM0pWUmxCZFJm?=
 =?utf-8?B?QnlEYnRzRGMzSUczVEhVMXdpTjdhTkFjWE51TjJPZmxzUlpsN1hORXR3YUdC?=
 =?utf-8?B?MFMwdkJUcDBmaE12MGFTOVV5b0syQXBPNTA1Wm5WNW5IYU1WV3pRU21Tc1VX?=
 =?utf-8?B?aGkyWkFXUjhPQlcrNVdISi9HcHpoS3JYSUtOWkFDUExMaFJINVhGNjBmYWR1?=
 =?utf-8?B?eFhodHc1Rkg0YmZYWnk3MlpBY0kxVDFBWjdVTGZ6Z2ZCWWRaa1JGUFJYbkRM?=
 =?utf-8?B?Z0l2TmRFdFVUa0lJc0wwVWtKc2p2eXdKMjJsMHRIaXJvSHpuZDBCTFVrMThu?=
 =?utf-8?B?dE1vcm1aWjBLbzFRY3RjdHNzU0VBT3ZxSmlHZWNnMjc1clA3bWNFTHFER2p2?=
 =?utf-8?B?cmdQTWpTeTU2QldUbmc1eEtmSkxVYjUyZ0lHK2orMFJCK2ZDNHkwTlIraXh5?=
 =?utf-8?B?SjNTMmxxekJrUVkzOHB6V1FDemJrM3k2UkMySGt3dGp6R1VEcHdFUDRGcTV5?=
 =?utf-8?B?amNsUTVhb1BTZWlPMXRyY2UxNzZadmxtVUVFL0tTVXVuV0NneHN0bnhETjdt?=
 =?utf-8?B?bjBpbngvUUU0TGNCU2VuMWl4WGptZ3V2UWM1OW4xQkdWT1g5R2JpTnhRdkty?=
 =?utf-8?B?SktTR3JqZzlpMUJnZXVHUUdUeEIrZmdqa1pDUm81SWJBMVdrMjdQTkhnMk5V?=
 =?utf-8?B?ekN4SnRNOUlJMXJxNy9MRTZPMFdGQ3FlQjZaVkRnRG43YmZaWmNNWllGdzQ2?=
 =?utf-8?Q?GTeHSEjcq649N4rA=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fa8d4d6-5c0e-44d2-a83f-08df558f58c2
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:06.9234 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 80xfnXJjui33fs0iPxY6/icCdGEbRDgYxq4OBjRPk3XsJS0atG/ojjCUusDQjTYlkBOlxCS6nlfMdY+mr/4iErs5TnSvZTIHE2rrLf8KSGQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPF7E1D7501F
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
Tested-by: Cédric Le Goater <clg@kaod.org>
---

(no changes since v1)

 hw/block/m25p80.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index ba8923ffbb0..6f7a502d49a 100644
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
@@ -1647,10 +1650,15 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
 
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
@@ -1667,6 +1675,7 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
         }
 
         break;
+    }
 
     case STATE_READ:
         r = s->storage[s->cur_addr];
-- 
2.53.0


