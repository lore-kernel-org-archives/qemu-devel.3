Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF013606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bzwrd.co.uk header.i=@bzwrd.co.uk header.a=rsa-sha256 header.s=selector1 header.b=PiqqbwJ/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaGVW-0001FK-6w; Sun, 06 Dec 2026 12:58:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <neil@bzwrd.co.uk>)
 id 1xaGNR-0006rl-NI; Sun, 06 Dec 2026 12:50:21 -0500
Received: from mail-norwayeastazon11023093.outbound.protection.outlook.com
 ([40.107.159.93] helo=OSPPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <neil@bzwrd.co.uk>)
 id 1xaGNQ-0000bW-0f; Sun, 06 Dec 2026 12:50:21 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KOqBybtNkZBdUnPQnTaqaujj3PjH4CZ8bkQGbuE1kst/qXnQJg9O+Nhi+V+N3HPkkXj3qCw/imuqWgQipTovKH8OPAB/f2/Cq0tMXyAaz3BucpQUGsMcTBYCc2KndKFbCkVMb4eSHFc+Xc3+NFgEvC/KitatnEFlg9KdOB2JRg/j2uLikXXbdAwnQ5LILaTPG575+HOi8O5CfroO8vbfOXFMDuy8k7F18bp//CMz9lmWH9HSzXVpOYN2inQsR9h8/AibejRzWz8LwgH63g3LB0YbYONCMoy+SXnrBLSJ8L4JOKtYRMJGktyVQld4hc5wnSCi0uRvBAMNtqjNksX1VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/xaSiAsDjS4uw9cWMjtZsfc46HRfkaeGJcb9UWhTX7E=;
 b=EUhfT2GaQ4AMffeiyZSvNwlq08YWkKqx0WB2/egxuBm6WyCYNP+h0wGMcP719g3sTSIp6AX6M9awPMl+5JYgvppTjdZvamf8r373WFFhfHWpJyqvfTHDCbq6DRZE5QQF50lXHthtNoxa5A7qp3BvE418I+Iax2cB6IyRySfIjGYg4A0Nan0u7BkpQDonkN7PkRjZosgI5aTMiN85zWJLfKKL/GrEdZiQHuM8JlgSYC9/oZelA5nRekIPU3hyfqapuPjmwFSHfQf9kWlrWxnOhRT4ZRXnTtcvQ8adKKReBIxLh36YB/5WLxrgzNdGwL3sAZGfIEpmyuq8yjDgwWSB4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bzwrd.co.uk; dmarc=pass action=none header.from=bzwrd.co.uk;
 dkim=pass header.d=bzwrd.co.uk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bzwrd.co.uk;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/xaSiAsDjS4uw9cWMjtZsfc46HRfkaeGJcb9UWhTX7E=;
 b=PiqqbwJ/Boitq9W53cj8/SuD8v3Ld1tTDhtsm8hQ6tgA+Fq2Fid8iyWcT1VkM2GT3v0I34zbwH6k92gtJKKSTPPGHftsCAeU+mXP10bof23A7+QNo92zEE37Tvg8RmhPinVFqPVJ5bA3OJHhGc8lfbObJE2zQgvwH+v2KI+9SB9fnxuPvyGx4nb/vUQCpY38bA6b6W4V9T+JK8SgieJ0m8B7lUbqfCODH07lKCuecslcga9H1nvaxYAOyy4OPCmZ6NJmUTlG0/4rGJtD9AJvCIMStmugMNNRlv2UrpFXFz3MNw63cClRlRR0w6izumbd0gvYwt4xjUdQro+abUFyaQ==
Received: from DU4PR01MB12630.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:63b::14) by BESPR01MB297242.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Sun, 6 Dec 2026 17:45:12 +0000
Received: from DU4PR01MB12630.eurprd01.prod.exchangelabs.com
 ([fe80::2885:dab3:a47d:3beb]) by
 DU4PR01MB12630.eurprd01.prod.exchangelabs.com ([fe80::2885:dab3:a47d:3beb%7])
 with mapi id 15.21.0688.013; Sun, 6 Dec 2026 17:45:12 +0000
From: Neil Johnson <neil@bzwrd.co.uk>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
CC: "qemu-stable@nongnu.org" <qemu-stable@nongnu.org>
Subject: [PATCH] hw/usb/hcd-xhci: Schedule isochronous TDs in the nearest
 MFINDEX wrap
Thread-Topic: [PATCH] hw/usb/hcd-xhci: Schedule isochronous TDs in the nearest
 MFINDEX wrap
Thread-Index: AQHdhamLLcgiMKXYqUWmdbo/JhmrHw==
Date: Sun, 6 Dec 2026 17:45:12 +0000
Message-ID: <DU4PR01MB12630A83E78C042EDE8F67E869F482@DU4PR01MB12630.eurprd01.prod.exchangelabs.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ai-generated: mcp-office365
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bzwrd.co.uk;
x-ms-traffictypediagnostic: DU4PR01MB12630:EE_|BESPR01MB297242:EE_
x-ms-publictraffictype: Email
client-request-id: 434b8008-8eb4-46e1-96e3-45a321439b1b
request-id: 6f58065f-a54b-46f5-8f2a-08df53c0ada3
x-ms-office365-filtering-correlation-id: 6f58065f-a54b-46f5-8f2a-08df53c0ada3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|19092799006|376014|786006|366016|41320700013|23010399003|1800799024|38070700021|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003;
x-microsoft-antispam-message-info: 0AUTfq8p3o+KkuYFmwFNsCZEstcukkvJrjeXo3zso9DB+MpxuGi4f/0JGIO/d3PbgGQHTx89OPHkFlwv9DQ8j2tbva3C8CxeOZRe0kvR3FgQYWzrzA6sqJSqdmTlhSbgSfpDwJpo8TmbW8jQXv9tKYOQbG9zyXJm58EcOTMYqWQ911hQhA9J4anc7ed3UHGSSwJV5ZIYHPnPA44qqeJOotUNY0UnGxgSh/sv9FlGKZvMYGH0WPILTyeXXZKxI9H8huxfg8hJXYKCDSAwVGpaXmfShxCGsxILLWQ15hke03TCxG1m8S3AmscGuOTRpC83poZcs1cfJ/4nfWxVDnRdx3ovJ2jNG6jJqYMB8RE0kZJXLmR/UcOyIjIVL2V1mV6oOasQVPcJIUJv6qol1Q2Vt22pTJu8pCeSg1dxV74VeMYeGmIEmMJGH7Kxm5mlw4ALC9CiVcd/agAn/eGvVrXW5HcgBAkmls6qf76Q6pwNxwKrJLMCh1KKCkoWJtVvK/edCp19KoV/4PPicy2e0+rNFjJnhr4pfVwiTgev1cmb+ecW5yLRwWT0SfPGWBZHo4zvRZnSUnnIcKAwpPEnYr0m0FazEJUqxMhJrjseHvGRvcc3d3Y6WUMUPhNnFZas79BeNAiUkGdUDAmk09vr0EwroadBA3TKe45iCQclhEbnxAvqAeo3ozdWnQjUvJX7RANktS8aB1058dFKQTcbvoeSTdGXnq3DkBq6T+meGKhpwiI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(786006)(366016)(41320700013)(23010399003)(1800799024)(38070700021)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?8YvBMzbBYEWwlsRoRsKDKZrv5hr/1vJ1+48ISWm3qgcb+wrNjU4fpMKbNdR4?=
 =?us-ascii?Q?RXNOHxOnupu7XKT8QXGrnqIDEAi/RrOZr98qrQY/9YTvKNH2fORiCcA32dNi?=
 =?us-ascii?Q?1B9sjQaBjp4gwlq386HSPeW/UwAsOtf53CpNoqylmtcoHEFLxH4xj/bECchd?=
 =?us-ascii?Q?byjiz5bfzOk7N/uxv0LdJ75HIbhFDggUXMzRHMlsV8uZOEKIX9YIJiSyZLIg?=
 =?us-ascii?Q?5hkxpeCqWHArdxtCnggIfFclR8tCKR4nNnEL7/299q3DO5Rl1JkdZvYRb52l?=
 =?us-ascii?Q?XkntzURRamgsdFy/0mcJCF6vGT2OQbHGmicIWXkMX4X/hWhXNnAsKrCFgA37?=
 =?us-ascii?Q?waV94oos6dtJWGkOuyQNOZ7wXDzSqiBDCRAK+Fw7oPyldS1YVwXp/VaTmo8N?=
 =?us-ascii?Q?g00gKtgx8siFVm1jUzmp3PvK4KbvgU7SoTThNzpDYej92yTWiBjPOKq/ZimF?=
 =?us-ascii?Q?4U0RNjaw4+nBYBks28iFbVS9gLY7wI11h8AAalwvbpmw8PvknYAuV4+md1mP?=
 =?us-ascii?Q?c++7vQNY1SdtTnY6A1VU+u/JzNp4sZyt6YrnqoyMg2eU2eSfGde1klowdfdX?=
 =?us-ascii?Q?zM1Eul7qKQYvrAm1ORVkG+kNC6MswKFctmhFEdFfbPnjdWJi7KxieWYKYDv/?=
 =?us-ascii?Q?aYHKaEJzY6/hT5M5ItaHSPacRCXRIEhUwm0yAfxYuwwxMHB4OG4J1GNm+Qzu?=
 =?us-ascii?Q?OM4yjwtyDujrycy1oNG8x9KMfpv5yv/jUhh1Y3y7fOtmTp9FAjzL075LE/L3?=
 =?us-ascii?Q?rp71/9bYBK4NNDxhgQurTB5Q8mHaAU7HyWnZh/wg5i0vE/cEFBCm6RvzJSXN?=
 =?us-ascii?Q?MyhfJXhbsFxQwfw7ei6xQB9S+9VJTEym+YzkEzCwH0qs8bK0m7vaw9Ym/lDA?=
 =?us-ascii?Q?zUFjUVTGNqAYrSP/D99RtSuqKLH0FKVHacu8XttEUx+NsrmaKxmQCL2ByRIP?=
 =?us-ascii?Q?QsW6P6OpchQOVIo/vZTuBu62C9uk9SMN5JYuqR039849VET/8BlzyQKYPnLi?=
 =?us-ascii?Q?oFH21ZboDjUExgcLYW2+MXYMOUlYYWoer8IlLVCRUV1BY/c5uiqtyiSxhu7J?=
 =?us-ascii?Q?kI6jiYYR/Elzp+bD30lMTGq2jvOjdmA18xVEFjJf4ZKDA11bM3Iciz37Yanj?=
 =?us-ascii?Q?S2XwjuLfCP6nrRqpg3GEjQ5et0Sn8p12Y3S0YvXOMrYtAAd8Lokf4vvc9X+I?=
 =?us-ascii?Q?woYe7q8Z8H2Jx9tfX52+V4Nkrm6TuvARlp43f/3l8xi3aMRtcAqtkA30WNZf?=
 =?us-ascii?Q?ZOOQDREW/g4V1Pk0E13K/aogfthukWrnNJNnGn/qo26ExOVX7GTNWMDQ40un?=
 =?us-ascii?Q?HIEpfjNAOzQpGcRFpfaTp3JX6D2MPGY2WmOPxyLF4r6MS7NAxszZV31ZDNbd?=
 =?us-ascii?Q?g3VDLn+QWY7FvTAvleSBNYy2B6p5UC8G5JwGsw2pdWi0MK1Q4Q0Kb3OYwn2i?=
 =?us-ascii?Q?kWsgsidwNTrzTvO4JCPLokfnf/1jeBD9nasFZWYAr1eiXz+TgEgpoj181nSI?=
 =?us-ascii?Q?HIvlGDfImfgNXu32UBN6pt4wPaxgGcL9JVxM8AHWOTqW3+ns6ZzNMTfsmj4p?=
 =?us-ascii?Q?QEPa9bpG+IEOn5UlQSK+Lec6HPH1x6ru/YQrLBPZaf8xeRx65+Y3XU6Cc0CN?=
 =?us-ascii?Q?e2GxWjJYTTeeMztAVceUb3tLPx7v7Kn55mjhbCVaMGKFEbhZ/oUJFeTJc0zq?=
 =?us-ascii?Q?fLKds0BDvBYRhJwPGSVoHDKEefNXMsXZwgNPn43NnuUIVfO0?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: bzwrd.co.uk
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4PR01MB12630.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f58065f-a54b-46f5-8f2a-08df53c0ada3
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 17:45:12.1268 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e0ba7aa0-5212-41f3-9fc7-e518ae46bb0d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ztpYzwQVR49sgaJ+t4gZEqFst+ht+oVxI+/+Y4vgDVWt9GQuJp5WtcQPFGqXq804NLZQPdRJOpEAklImX2Elow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR01MB297242
Received-SPF: pass client-ip=40.107.159.93; envelope-from=neil@bzwrd.co.uk;
 helo=OSPPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.01, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 06 Dec 2026 12:58:39 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Neil Johnson <jonno@madcat.co.uk>=0A=
=0A=
An isochronous TD's Frame ID gives the microframe index it is for modulo=0A=
0x4000 (2048 frames). xhci_calc_iso_kick() puts that index in the current=
=0A=
wrap of MFINDEX, or in the next one when that would make it more than=0A=
0x100 microframes late. A TD for one of the last frames before MFINDEX=0A=
wraps that the guest is late with is therefore scheduled a whole wrap in=0A=
the future, and the endpoint stops for 2047 ms.=0A=
=0A=
Windows' USB Audio 2.0 driver schedules its TDs by Frame ID and is often=0A=
a little late. With a USB DAC redirected to a Windows 11 guest through=0A=
usb-redir on qemu-xhci, playback stopped for 2047 ms every 4-70 seconds:=0A=
the stall happens whenever a late TD falls just after a wrap.=0A=
=0A=
Take the index nearest the current one instead, in the past or the=0A=
future. Late TDs still run straight away as they did before, and a TD=0A=
can't be scheduled more than half a wrap ahead (the specification only=0A=
allows 895 frames). With this change, the same device has played=0A=
without stopping.=0A=
=0A=
Signed-off-by: Neil Johnson <jonno@madcat.co.uk>=0A=
---=0A=
 hw/usb/hcd-xhci.c | 22 +++++++++++++++++-----=0A=
 1 file changed, 17 insertions(+), 5 deletions(-)=0A=
=0A=
diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c=0A=
index aac7f67..1d09317 100644=0A=
--- a/hw/usb/hcd-xhci.c=0A=
+++ b/hw/usb/hcd-xhci.c=0A=
@@ -1792,11 +1792,23 @@ static void xhci_calc_iso_kick(XHCIState *xhci, XHC=
ITransfer *xfer,=0A=
             xfer->mfindex_kick =3D asap;=0A=
         }=0A=
     } else {=0A=
-        xfer->mfindex_kick =3D ((xfer->trbs[0].control >> TRB_TR_FRAMEID_S=
HIFT)=0A=
-                              & TRB_TR_FRAMEID_MASK) << 3;=0A=
-        xfer->mfindex_kick |=3D mfindex & ~0x3fff;=0A=
-        if (xfer->mfindex_kick + 0x100 < mfindex) {=0A=
-            xfer->mfindex_kick +=3D 0x4000;=0A=
+        /*=0A=
+         * The Frame ID only gives the microframe index modulo 0x4000, so=
=0A=
+         * take the index nearest the current one. A TD that the guest is=
=0A=
+         * late with just after MFINDEX wraps then runs straight away,=0A=
+         * rather than a whole wrap later.=0A=
+         */=0A=
+        uint64_t frame =3D ((xfer->trbs[0].control >> TRB_TR_FRAMEID_SHIFT=
)=0A=
+                          & TRB_TR_FRAMEID_MASK) << 3;=0A=
+        int64_t delta =3D (int64_t)((frame - mfindex) & 0x3fff);=0A=
+=0A=
+        if (delta >=3D 0x2000) {=0A=
+            delta -=3D 0x4000;=0A=
+        }=0A=
+        if (delta < 0 && (uint64_t)-delta > mfindex) {=0A=
+            xfer->mfindex_kick =3D 0;=0A=
+        } else {=0A=
+            xfer->mfindex_kick =3D mfindex + delta;=0A=
         }=0A=
     }=0A=
 }=0A=
-- =0A=
2.54.0=0A=

