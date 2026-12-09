Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B49E606A336
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=Qj995T/8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb615-0001qQ-Qe; Tue, 08 Dec 2026 19:58:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb602-0001Mg-BA; Tue, 08 Dec 2026 19:57:38 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zl-0007lr-FE; Tue, 08 Dec 2026 19:57:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TDAY2T5k2OBaKwZHChIOMKvAs/ukcbHFnvFESQRQ8rDNEyvuHuDL8bP7WKR6Y3qYNPCQfnT5rjyIWT8oImAFgXLoDYtkrgb4taj1lJtUImw7/tGWN5Kyl32ENgzuhQbrkwsgaswPnomVytjd0nyBwGWCGwS63URCN6imux81kLRmN/tVlCSEff9cAYA3dOB81VEr/jv1GNWvYuPc8JAxd6J4c+RLUu45SjL0iEpC3O/LrduHOfuRqnW5pW9SeO80n5/uA+zACzq1cuTlr9MnzLsiGiIihmnQ8L7mZEkdKnPhwIje51bl781zivMBYYO1NCZVrEpu5XeLZ+QYvIDwVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zjhRcg7rcL4c5j++0lYnhfUagevQ8jRBoaPKhaX/cvw=;
 b=fV9eghZD13L7sEQ9Ew0MqkL4bYtf3yngILi2Bef9mdkPx8ZSoFG3aApLpzC+sKIqYBnaAES1KPU8s1deEsZgahrCyDMipCShFNosPoX1Y+teIyLvdvsgiPtv5ERqBsfhkHxVDuv/bYa1hpAqF5D0KPQrNhITyOmZZ1YmRETHbszSg8/d/8Wy1LCZNi2bywXg8yJL/G8lDg7D4g/CbQPaU/V4CSdJjTq3tqpWf7NASD//zbqJz0y98g7azK2SDy0sW8lePPk5jjhx8R+BkHjjdcz4CGxZvw2xCidUg2YlXXV3Oe+4ZDlVSM/GTlKYXiw6IQRaWiMZ0W3LJN/zpVzCSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zjhRcg7rcL4c5j++0lYnhfUagevQ8jRBoaPKhaX/cvw=;
 b=Qj995T/88iqLTNcaYwAHpHZjcnW6QlWUoSvUqtnye5IWkXdMR7lT2Og3qrjx8oZOEuW1STC3lECA4g8IF1GN/gcUrMX4DWLeMS0tI8sqNxgMoH+bm1Vgf/Kq63jdBs6uEBoxcwUwC86Tnv7jKcWpq1kJ8pusqv3O06ifRQBeDgKf0d3PPZHodz6wEk4GKccKtx1aZbnUiOmAulK3lNeVfzBWWePbFeG3ZMi8HihDolBJhPkF37vzFdRQW7bfC8UPoP+FCAc1tzBPhaarqNmY6DlUBCIBNEEHnYCtgjWbOMOW3gryNfwmchppCu28ktSg2Tt4BCXPO43l3e2jb+AOgQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by TYNPR02MB9203.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:16 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:16 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH v2 11/12] hw/block: m25p80: Align erase addresses to the erase
 unit
Date: Wed,  9 Dec 2026 08:56:31 +0800
Message-ID: <20261209005639.2765223-12-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|TYNPR02MB9203:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2c0134e5-877b-4d1f-8c78-d744431932ed
request-id: 198d41d8-a34b-4d99-4df5-08df558f5e69
X-MS-Office365-Filtering-Correlation-Id: 198d41d8-a34b-4d99-4df5-08df558f5e69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|10067099003|56012099006|261021121427099003|261026121527099003|261021123027099003|261009223027099003|261102123227099003|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: FyEqozP8nB22oaO2mo8Gw4sFqK46FXCH6IFkYHe6XyEFbxzfXz2+TKtB+Uqxi1Oe7/w8Ezey8EzGeKB0uzHCexmE2E3vAAdpK95lM+6TxUxCW3IXAkm51bG2A/opUnLdrwrvSvVk54nsTXybd7gaondKhF2dfl+Pj+32+kj0aprBJs1R6BZoeqtBuaQZZLg6d0ADxCp354ekiSQil6ObaNyFnnTqIHJDuasiKJpAyN0+82/iPPPObYTuA3soDV4lLKmUxaBOBnUTbSSt8qAiuBeTGDAcBVA5skoQg9AYE8jZCk0xZSpMGd8fVJDGTVX7TBN8/RgEZjl3a3xkAmxR76QjU9LI0DYc+0V1nyo81zd+gyc4eL0sPbDI5yMcD/QtcEb4s9OFjMqRrP7xflzkaxWNjRwIjPivmDTErm9vtMiVH1BM8JEVyQ3e4xAEQhj4EHKAoW4FKq1WIwUAhLrRVszfFWSbvc6vqmbJ/lAVbcQGcY01HMZk3XPbJm3FT24RYYnB0pyZ9XLdR36EusCBXkxuTEsDo3rfO7rHcEJJNV5eqqoFDiGVBOiCz/Pp4VeWplpXTPSvQ/AE4KAmq8ptgFfnDAR7tVAfessa+uYm2fEBtGKIkU+9eAjSgZZwZDFFBVJnuq31jQLWTE9CkK5uYLLlVCRRVqXMx9ygKoYdoJI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261021123027099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2ZDRG40MURjR05ad0xlaVdyVVkxU3Qzd1g3azRBei9sQ1puSUovZm8zVXdI?=
 =?utf-8?B?YXJyMFRLaTYyOFVGbjcxakZRcVRha09pOXpEZWE2QjhudVcwQmhRNSs0NU10?=
 =?utf-8?B?MkZHcHByYXhtbWJETHMzVDdNU3MyZ1BSMXpORERmRFl0YzdSNm1xVzJ4ZXFB?=
 =?utf-8?B?V2piRC9RaVZ1aVJvdUppZTlSUHJFMVpyUUpsNHRPOER3QVppcUFjbExTeE9M?=
 =?utf-8?B?bHlBNDBMVzhCbkZYK0wxeG5Dc3VaSUMxaHZ1blRiRlRiRVl6ZFYrU0FSMlF5?=
 =?utf-8?B?RG1tTDRtZ1NtKzRZOE9LMld6WklXdVVBV1o4WFlCRXA2cm5nTTIzUkZ5eEJE?=
 =?utf-8?B?dFloWU14VExVNzRLY3BvU1BHVytlNmpnWkowcW0rNUx3T0VOK3AyUFpxU2RX?=
 =?utf-8?B?RTU0eTJrTVlDcFFUVnhqaEp3Rld0eFl5ZkMrTGJPdjZEa1dPYWtDZ2NGdWw1?=
 =?utf-8?B?MVI3aTdqdkt3WlE2c3FtM3c1UU9BVUt0dWYzSUVGUFA1ZUNnaGxvRUNSVTR2?=
 =?utf-8?B?emNSSFM3RVp1dDZ5bVNhRVdFY2w1ajlSUUlMa1ZFOUJ2OWJwNTBDdERMTkVL?=
 =?utf-8?B?WTVBa1NXdDFHSGVGRGR6aC9oRmRLUzF6bHo1ZitJYm5telJwcVJYcDZLeU5Q?=
 =?utf-8?B?cTdYeVhKZHR3Vlk5d1BBUktTKzBGRVByeTJpTHpIaXJrTCtxSjFkZXh3a2hs?=
 =?utf-8?B?NEx2S1NUME04eXdzM203TUJSUUlySy90U1NHS0xpRDFTRGdKYWNKeWNxbUkv?=
 =?utf-8?B?RUNWeGh0VUh0TFFHU05wcmN2VDk4dEVKODc2d0ZzZ1hDeTY1b1MxSVJRaERr?=
 =?utf-8?B?aXEwREQ1UTNLMDdvcTNLelRlUUpMVkVUZlpkelFhTHNnSncyZEZzdlA5WUNF?=
 =?utf-8?B?OE81REIzNjlOQ0srK0lRbzVmRWFVam9OTUVSM1FtaXUwT25WUWh5TVNiQXVj?=
 =?utf-8?B?OXNocElNdi9wTE1rRGJ5SVhuUmFlb1hTVzJKSXY1djZQT2hjejJFY255Ymo0?=
 =?utf-8?B?MWNJL1FyU3pseUg3MDFCbCtnVk42U3FtNk1ESkdFT08zaDhGLzgwQVVYK1Vk?=
 =?utf-8?B?bEErZHVuakRmek0vUkhIWkRoQXd4akI1SFdwQ3NnbkkyTHZxZk9qeWhZQ3cr?=
 =?utf-8?B?cjczRGVTM0ZOYngxTXNRV1JHbEd5cGt1Z2liWDVQR29CRjlHNFhBQU5aNzFE?=
 =?utf-8?B?K3l2cjZZSTlidzkyeXEzMEMwVVl0dWkzREZteDB3MzRRQisxUkFZdFBDVlg3?=
 =?utf-8?B?LzIzc2w0YlJrRXBVeUhWcFozRERHejdLejNhaGNnRWNub3Z0dTdVcnZ1aVRw?=
 =?utf-8?B?OTVLVW8wM1VleWFjVXhQNnBybnhIRS9ENWwvN2trTWFBMm5VQzloOXBoazZN?=
 =?utf-8?B?RHpBMUl6VWtiUmlBdzdXRVR6QVNtMW9EblZaa2hZMUhzcEdjYzBYdGQ2NEJ1?=
 =?utf-8?B?RnZXV3E4Uy9YMlRtUmhlU0h1Ui92RVlvcDNTblQ3YjV2OFhHbG8zOW4yRk1H?=
 =?utf-8?B?ajJhWTFiT0FsOU9sZHoxY2dsWHJRdFdmVUlRUkFnNjRYZVV1YmxLRGk5cmdB?=
 =?utf-8?B?aU8wWW9hdmUweW5YNlFUUVFYL2ZvY2NRNlNDMWxCZk16OSsvVHdqdC9abnY1?=
 =?utf-8?B?T1N6OFYwdDFlUjRlcjRsb2VqR01vQzFDUlMreWxXOXR0cFVBVXd6R0ZubzNN?=
 =?utf-8?B?VWhWckJoMFZKOFptV3gwYVp0SGZqZE9ad3ozWW5WejZ0aHVEZHRPY216U1hi?=
 =?utf-8?B?Q0lyaGQ3cC84RlhTYXpMQUhIbVFsV2dVdWZ4eWdveDkxci9VU2FxYTRRMHhC?=
 =?utf-8?B?S1dFUHNJQ2RGN0tCWWZQRWp1YXFHNWlvNm9XZ3Q1T1FHemxaWHpibWsvN0Nv?=
 =?utf-8?B?RFd0WGJLaURwUWM3L2ZPVWtPUUVlN3pxR0UzbE1NQXBNMTE1a1FsZVZ3bjU4?=
 =?utf-8?B?WHQ3Tjd2MUZ2ZGdwckVuc2NyWEwwT3E5ZTlTT3NqaTNlTC9UWE5zRmhGZzRr?=
 =?utf-8?B?UHlDd3IrVkNzUVVjNlc2TWhBN2xsN0VpeXMvdG1RdkFHNTVqdmdxMy9mRFZU?=
 =?utf-8?B?WFFGeU9aNTNXQks4Njhlc09lc2NkcENXVitKcitVemk2bWJQRFlGVkUzR2VR?=
 =?utf-8?B?UVcrV0RGWXlWdHBubVgyZk9wcTE0VklmYUcrc2ZUVDFPek5PQytkNXVTY25M?=
 =?utf-8?B?UkxuYjZjbnBuT2VxZ3M3Sk9ncVlCS1pCNFZWTC9IbnZPaGlGeTBhcVk2ZU81?=
 =?utf-8?B?K3ZWMEIxc0hMZGxmYTlMaDNxVEtMSTRJSDExWUpmVXVaK2FkMzlNcDNkUUQ3?=
 =?utf-8?B?d25MaVVreStKYU9QTXRhUHkxQjJnTW05ZFRxT1BNNCtvcXd1QWl6M0ZDK1Ev?=
 =?utf-8?Q?dRZe9Li17w3yYbUs=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 198d41d8-a34b-4d99-4df5-08df558f5e69
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:16.3359 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: piaVuUajcdeiywNLRi9UnncAZmGPMPpLCJgcNYgXm7zIUASdraECCd3XUBG4ziij7R3UctLMl50faJdrM4KG3dDcu4nSQfuEzCeOX1D2o7s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR02MB9203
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sector and block erase commands accept any address within the selected
erase unit. The model uses that address directly, leaving the beginning
of the unit untouched and erasing data beyond its end.

Align the address to the erase size before accessing the flash array
or updating its backend. Apply the existing die erase alignment to all
erase commands.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4049
Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Tested-by: Cédric Le Goater <clg@kaod.org>

---

Changes in v2:
- Assert a power-of-two erase length and use QEMU_ALIGN_DOWN()

 hw/block/m25p80.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 61817c11092..000e5990ebd 100644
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
@@ -658,6 +657,9 @@ static void flash_erase(Flash *s, int offset, FlashCMD cmd)
         abort();
     }
 
+    assert(is_power_of_2(len));
+    offset = QEMU_ALIGN_DOWN(offset, len);
+
     trace_m25p80_flash_erase(s, offset, len);
 
     if ((s->pi->flags & capa_to_assert) != capa_to_assert) {
-- 
2.53.0


