Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E3B606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=i/JL6reV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ92U-00044q-Vh; Thu, 03 Dec 2026 10:48:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <spooky_molder@hotmail.com>)
 id 1xZ8KB-00031t-FS; Thu, 03 Dec 2026 10:02:19 -0500
Received: from mail-northeuropeazolkn190120002.outbound.protection.outlook.com
 ([2a01:111:f403:d200::2] helo=DUZPR83CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <spooky_molder@hotmail.com>)
 id 1xZ8K7-0000Za-FB; Thu, 03 Dec 2026 10:02:19 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wpO2NKp0TbjwQFw/NcD2dLw8uIRRwBn11kiJT3Soc3MzIPY22kDp8spEBmeSqxYFWd4Ap6mxsuyWzEg1IwEvDR07BHbWFYL7yDwNbUNLTj4bjiYiwtFlYPN19GCgKI6yVs7cc0nam2BnmqPKMZiG2mmyZEBx9ZWe7bZokKJjcxNfQa03kvkERj7iaage+jrSdXxdy32h1StnD9M8UOQj+05/KJUdR2KkXuQ1qeMpLAQ+JjelUMzZ8Z8zPzAkcux6yBl/hV5SYZOaIb7iKXoxwpi8oj4KscecZppf5/NQrJGTxBPs2BoFQAC5Ce0rLgUsViD7c7P69TnsxByXYhcJCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WQWh2rlHOCLELpJHm3aAaruoK3qf5Eale1jiJaaqa2U=;
 b=cg1yXWX75VM/X02eMbHnv64DZF1JDaShbb1gioi1mxGRA9msSybG68jdr9NjS9crUuy8kExuwdt3utkAI3YrMVMIROT+qc6ir6qBhLJBv8V2DAHyr0Qirb5LOXABP8rugzk/50NGhA9wEHW9hIPVymJNinrqA6ay9MAmBCf8QMgwVefMVkm6TfuXbghPBfT1ihhkOJsTnbRwoY6gZ9e57EZpEgAxW95WJ4Bc3B82Df5dkFB4qVRVBGEB+YP0aBX+2TLdmm2CXkFKTghV9GbJqg3OSODWoIJRWzsgnMsbeM7FR+Py9M6VqexONHTZkFuGROatSdhINsXjeCHz2MHqXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WQWh2rlHOCLELpJHm3aAaruoK3qf5Eale1jiJaaqa2U=;
 b=i/JL6reVuUNlIc4AAFpbzI69p7c4GrbkWrm7k5384m1OtMndHkudDT4eomjy9PmThmgkY4Q3AmR6rhcxLBi1eOQti5yAgedAg6cvtBExQk2ToWbIPPN38ipB6TbNhcMTrkztdUqT4dPAQJ8HUDg1oJTK2LtplMfX9+EUNg/XrMl5pFvQriFofalsTaZ/+i2fpxOmQBjn5lemKMr2RDIwj45Z5hdkInvYJxTqjVTAvFmC/w1yrtuwCBRkiywWILD1Htm0JQzJPe9EN4rT96Uo8J6q/UY3X8A5rVXwafn/M5YSW4H07U93pyfozmoT5lXiBf9+/hgAmblUzq3h8bmKww==
Received: from DBAP192MB0906.EURP192.PROD.OUTLOOK.COM (2603:10a6:10:1c9::15)
 by PA1P192MB2337.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:44d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 15:02:11 +0000
Received: from DBAP192MB0906.EURP192.PROD.OUTLOOK.COM
 ([fe80::b788:baec:bc47:e01e]) by DBAP192MB0906.EURP192.PROD.OUTLOOK.COM
 ([fe80::b788:baec:bc47:e01e%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 15:02:11 +0000
From: DieSkaarj <spooky_molder@hotmail.com>
To: qemu-devel@nongnu.org
Cc: DieSkaarj <spooky_molder@hotmail.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 qemu-block@nongnu.org (open list:Block SCSI subsystem)
Subject: [PATCH] hw/scsi: add legacy CD-DA and SCSI-2 support for
Date: Thu,  3 Dec 2026 15:01:35 +0000
Message-ID: <DBAP192MB0906F4BBDA5B163688BD97019C4B2@DBAP192MB0906.EURP192.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DU2PR04CA0218.eurprd04.prod.outlook.com
 (2603:10a6:10:2b1::13) To DBAP192MB0906.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:10:1c9::15)
X-Microsoft-Original-Message-ID: <20261203150135.31488-1-spooky_molder@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBAP192MB0906:EE_|PA1P192MB2337:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b8f527f-ca47-449f-7ce3-08df514e68a8
X-MS-Exchange-SLBlob-MailProps: Cq7lScuPrnrlC5lHdFGci+YUsdS3F/CIEyWQFaW9tjRZZHnXqfkNLlf2AOZzIOQUmjyK5gICthPlGPrKXPdNcVyrcLWoKU4nkXbvoJtARv3lWICWFGOVY6AuiC2Nc65kTXc7CI3dpGvAkgTPoRCT6g7amPrrMJFU1UhQDXvl9k+TMASNLWFpM3+tAUY0UxQXWWvfbijoqMYGIZCjigYb0LVtdiQ9wrKHoxcTlgWZaOAhl99sLaPtYYp+0yz8XMvhBBd1y8SZuA72+g74NxlFXbGN2LLq1r/aaKea7tv5BCviKLH5cbPPpWFm3QVIa7vMXZ6gDcae4r+K4sl2+Erqe9SY9U4V595fqM4YAAit9yLBj2dNri6Coc0LkhoKzf9WbLW7MHz6OZYlZOK3gd/auij7VjGXmg6md5bKeBXAk/C6GNDefS/1r9N+CThpYwn3fR9vCzrS5TVy6ml0OnNESKRQl6784r+EkJGFRl6u2jQBf2M0Go8LV/oopaEZlCRf09E19nt/PQdvioOZajX9UDdHxawHDK4LSgLaI7Jh7KfQAcVoNX638F/X/SJ6rfRx53Fcor3v8Ye9JYv1NPixnRS7EWVOHK20PAxguu5pJ1UQUO9HoR2tMOJ0Kn566vsPfc5RUTRQjcO480Kx2GzM2kh3Uw1atnV0fBDViLefXl8iaSAIetDsC7wtrquNZhOrrDE4Yu92yE8JYJjGwDrQvHLuQgVcCF1IcRRVnjlWr/OnOoR5JQon3Sv47dqE7hYkq5cVZxy3zs4=
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|25031999004|260925184616899003|5072599009|41001999006|23021999003|5062599005|12121999013|15080799012|19110799012|24021099003|25010399006|39105399006|4140399003|8060799015|22141099003|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?tJnn9WF0qv6STwSTYHa6W+6i9UKmA4zvVXNJI021vPx2jhbg94kGvBWytV9U?=
 =?us-ascii?Q?RrNVrwuZSVIkP7WBGiabXedBeDf30wuOXpmPA9z773zQvbwnvwX89pFc7Zzq?=
 =?us-ascii?Q?CXS0Lg8EiDtvKLQ1I4oevfSyj7x60TUgUga42SeqgKxRTLVEr+d+iafojLZK?=
 =?us-ascii?Q?8v4FEJIcXrQgbon4kKY6lEG4vbIBu9Cy2liBgmM4o4OdQRGxgpB3vK4sD6R6?=
 =?us-ascii?Q?SjWuObTn4S5fedApQA3EOhb1zkvkT7NNQUfKvD3Tc8nmeFQHHE3cGRxoozHO?=
 =?us-ascii?Q?ORe9uKc+1GmCSwE9VoR4ZWJ+3Z9ADFhE/YOMZBb+u9JKBMaebKLYuF7/6egs?=
 =?us-ascii?Q?wgR+JGZ+wq8whvdM7sTUubifFj7SAoh8Nk0uzbozbj709QzkB982OOTh+72u?=
 =?us-ascii?Q?bHCRP1OUiY1FzCxFVBbMmgLo+sNZxop+d/WjEvIK+oYnHtnt3tV+So4nt0BX?=
 =?us-ascii?Q?CgpiOvIro5z8PcOBy9c3CJkBZqzlkfAO2MShh23iM2F9EsFWqTfWwkGEV406?=
 =?us-ascii?Q?YJksT0/oWAmAX+RnmEj2RkWXfCdJUyUPISst1qvgbi6MObSaF4xZ/Ozfljx7?=
 =?us-ascii?Q?Z2DMn6Hbs9MocrAXuPB1Y3WZwmjBMhc3Nof24UQFc50OnuJoYK9s5vimnxf8?=
 =?us-ascii?Q?zNxLrcPsbXHijRU2PjMGl9GtDeOvlrwH1/CNcjDoYo9ZcXrAdIJbEOD2vc2k?=
 =?us-ascii?Q?1sSLfOUsTBWIMdkzr5SDtwHAXygDlKYviNWG5r6zIkeIjpVwTj4bbGmLBgmS?=
 =?us-ascii?Q?q5+9A6MQQv+A9XNA0PjTL044msFxDOmd+/4QY3X7MFqytDO51ZtvHIWIoVws?=
 =?us-ascii?Q?2/KFIYJthrJnlN1RoencQtUKYlJWZ8BJSLR4Zr14aQL7JuyN/MTKGS287HaN?=
 =?us-ascii?Q?hvL1qZjlcFA0swIenKsXPvm+QJTyIxcz1rVMbEpyQf6ziPLMAN4W2EeZr1PQ?=
 =?us-ascii?Q?vQ4e317Ceyg79IgeYiMSS+iyn+tiT5PZqYub2wTcc5M3GrVnQChZQtcOqggO?=
 =?us-ascii?Q?uzhjffF6cnV+YWzyRjB8LrzdBDViEbK8tw5QehB3m+D7yJIjJP+Yjlkc1d+U?=
 =?us-ascii?Q?hPz3/7WcMDrf3N8EIrTOEO5VjiNQvP2vXJQ78HWGR8FDX/diplS4lT4G5hpk?=
 =?us-ascii?Q?S+RwGSaQx5v+?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?A3FO2nWoTGY5jRtvNcmXIKuqV6j6ditGQpKtQTxHdOnD3IWnYtZFoDgFsTsJ?=
 =?us-ascii?Q?WrzPC/SqxB/IIeO3p4foC2gK83/T/JR0tFlFvm6syFeR0nkxxHlLgwuxR9V9?=
 =?us-ascii?Q?5J4tla5O3yTV/RNtq4ZE2wpA4Xxg+j8RVE0h4qfgd/NU4oGsiZP+JDZc8RnX?=
 =?us-ascii?Q?NFQPFJFvU7vA76bLW443tdHVHQRiRbi7Ir7eXWi8ZoWUk+5N43ezsXJmSqdb?=
 =?us-ascii?Q?9m1p/CmbKB6jlFWs1nlaZGo0siRy5gyYoa41j5QW9nUbwxXaLDSuPejrF6+i?=
 =?us-ascii?Q?cI4La1uIIJHbhTnE/Y39mbZrRsjucCo0S0QNTDhlZpD1tfBQh7BpelluR/eV?=
 =?us-ascii?Q?dBVegJtIPTfFuc1FOOvAbw8dP5CReGq5rePiEj9huMA7ws8Yxb3vra5U/70d?=
 =?us-ascii?Q?YoxCQh5Gv9pzsKZUHgYhu3oGlNtrIoa0lcBwWR1Vm6gP5ilMpSILqzLEEGia?=
 =?us-ascii?Q?/FYWsHkAm/F2Y9Jo2y8nMtpiKx6Vwz95Ke3/NYrhYmf1/n9hFl69cbC+r52C?=
 =?us-ascii?Q?xkhK2pVPeXmZGelnsR+qBSSbVIvEJO4h0J2cxghng7lw2WFMlNU9nsTF47GW?=
 =?us-ascii?Q?wBvYtTUB0vrVGbIMJGRmc4yeznuoNXH82CHaWSFJNl/YKKPxqG2V17Lm2VOR?=
 =?us-ascii?Q?KnmnpGttxirIgqcGTslOgmm8TPuB7kyb4YO9PQCp+nCljKgWhfVxkP4DUC5j?=
 =?us-ascii?Q?X69zjWNAF7foDa+/994mG80bUhqlJxqRIjkTr+4zrksaagI7Xv99x/goD8tb?=
 =?us-ascii?Q?W1pLMumHNkTpYTXfLMiV35I6zDvC237PCYfjgfyT3q/L16jpLCcdRejoQ6Qp?=
 =?us-ascii?Q?TUsC/hgvOG2qzDuDQtGva8+7b3n1UkOl4LkNSkJzcX3A0yGjFV19POhxbWaH?=
 =?us-ascii?Q?RQQ/iXdT8rq1Uk/iO4bh8Kp50ZE0pprcvQpk4xHYgzDMbo+yvTNkR22dj7EE?=
 =?us-ascii?Q?pTiniydczLLt86hOI6o4rlly3Z46p/qKXGyHqfaamcfjK4hIhKevRbPAh09d?=
 =?us-ascii?Q?HSFx/pDBSoG/VVo2rVScby7bu+XPGAIVTGwYHs6qciUPJHR967ftrSbuJK4W?=
 =?us-ascii?Q?TvgusqsAcARduwy2sQcqCr+cssetrqlubNBwY7WzvwL5Z8U/5OblGQOIXJXK?=
 =?us-ascii?Q?C1dIzzSEqn0fX+5QsX2+TmmJPd/yGlQHRvFY84NaCOMj4ZIX4GSMFPdOrEFP?=
 =?us-ascii?Q?Me6D1Ff4Rprw1MrHSW1bR2ESnpa7z8fhc9p4na6XoCZLj/BuGdEx3YgVX+PU?=
 =?us-ascii?Q?jRAXDtmaJqul3aZ6420HyHxWNz/7uVaA2bH5Ilb66sfbyNWPOLyf00pbWB6q?=
 =?us-ascii?Q?9qI9TUgE9dHAYbh0wb+BQ4TmDVSfoTTL31s+eOCybUNzHo9kbzj1IHMoM6sS?=
 =?us-ascii?Q?Dc6zNbrK74MCB1tw0BD/xs6GANNB3S3LKrPbGu55GItrlq/Ujq4ONY4ZXumx?=
 =?us-ascii?Q?BugMl/fOkzXPDPTqUpSmHr+NMiN2Jb5jMsl6O8EoO2kdlRraA2ZsWw=3D=3D?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4fb8a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b8f527f-ca47-449f-7ce3-08df514e68a8
X-MS-Exchange-CrossTenant-AuthSource: DBAP192MB0906.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:02:11.7072 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P192MB2337
Received-SPF: pass client-ip=2a01:111:f403:d200::2;
 envelope-from=spooky_molder@hotmail.com;
 helo=DUZPR83CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 10:48:02 -0500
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add command definitions and transfer length handling for legacy SCSI-2
CD-DA audio commands in scsi-generic so pre-MMC-5 guest drivers can
control audio playback on passed-through optical drives.

Signed-off-by: DieSkaarj <spooky_molder@hotmail.com>
---
 hw/scsi/scsi-bus.c       | 77 +++++++++++++++++++++++++++++++++++++---
 hw/scsi/scsi-generic.c   | 41 +++++++++++++++++++--
 include/scsi/constants.h |  8 +++++
 3 files changed, 120 insertions(+), 6 deletions(-)

diff --git a/hw/scsi/scsi-bus.c b/hw/scsi/scsi-bus.c
index b4c38c083e..529c8acc0f 100644
--- a/hw/scsi/scsi-bus.c
+++ b/hw/scsi/scsi-bus.c
@@ -1169,6 +1169,12 @@ static int scsi_req_xfer(SCSICommand *cmd, SCSIDevice *dev, uint8_t *buf)
     case PRE_FETCH:
     case PRE_FETCH_16:
     case ALLOW_OVERWRITE:
+    case PLAY_AUDIO_10:
+    case PLAY_AUDIO_12:
+    case PLAY_AUDIO_MSF:
+    case PLAY_AUDIO_TRACK_INDEX:
+    case PLAY_TRACK_RELATIVE_10:
+    case PAUSE_RESUME:
         cmd->xfer = 0;
         break;
     case VERIFY_10:
@@ -1241,12 +1247,67 @@ static int scsi_req_xfer(SCSICommand *cmd, SCSIDevice *dev, uint8_t *buf)
     case SEND_DIAGNOSTIC:
         cmd->xfer = buf[4] | (buf[3] << 8);
         break;
-    case READ_CD:
+    case READ_TOC:
+    case READ_SUBCHANNEL:
+    case READ_HEADER:
+    case GET_CONFIGURATION:
+        cmd->xfer = buf[8] | (buf[7] << 8);
+        break;
     case READ_BUFFER:
     case WRITE_BUFFER:
     case SEND_CUE_SHEET:
         cmd->xfer = buf[8] | (buf[7] << 8) | (buf[6] << 16);
         break;
+    case READ_CD: {
+        uint32_t sector_count = buf[8] | (buf[7] << 8) | (buf[6] << 16);
+        uint32_t sector_size = 0;
+
+        /*
+         * User Data Payload size of:
+         *     2048: Mode 1, Mode 2 / XA Form 1,
+         *     2324: Mode 2 / XA Form 2
+         *     2336: Mode 2 / Formless
+         *     2352: Raw Audio / CDDA
+         */
+        if ((buf[1] & 0x1c) == 0x00 || (buf[1] & 0x1c) == 0x04
+            || (buf[9] & 0xf8) == 0xf8) {
+            sector_size = 2352;
+        } else {
+            if (buf[9] & 0x08) { /* EDC/ECC */
+                sector_size += 288;
+            }
+            if (buf[9] & 0x10) { /* User data */
+                if ((buf[1] & 0x1c) == 0x0c) {
+                    sector_size += 2336; /* Mode 2 / XA Formless */
+                } else if ((buf[1] & 0x1c) == 0x14) {
+                    sector_size += 2324; /* Mode 2 / XA Form 2  */
+                } else {
+                    sector_size += 2048; /* Mode 1 / Mode 2 / XA Form 1 */
+                }
+            }
+            if (buf[9] & 0x20) { /* Header */
+                sector_size += 4;
+            }
+            if (buf[9] & 0x40) { /* Sub-header */
+                sector_size += 8;
+            }
+            if (buf[9] & 0x80) { /* Sync */
+                sector_size += 12;
+            }
+        }
+        /* Sub-channel data selection (buf[10]) */
+        switch (buf[10] & 0x07) {
+        case 1: /* Raw P-W */
+        case 4: /* Formatted P-W */
+            sector_size += 96;
+            break;
+        case 2: /* Formatted Q */
+            sector_size += 16;
+            break;
+        }
+        cmd->xfer = sector_count * sector_size;
+        break;
+    }
     case PERSISTENT_RESERVE_OUT:
         cmd->xfer = ldl_be_p(&buf[5]) & 0xffffffffULL;
         break;
@@ -1388,7 +1449,7 @@ static int scsi_req_scanner_length(SCSICommand *cmd, SCSIDevice *dev, uint8_t *b
     return 0;
 }
 
-static void scsi_cmd_xfer_mode(SCSICommand *cmd)
+static void scsi_cmd_xfer_mode(SCSIDevice *dev, SCSICommand *cmd)
 {
     if (!cmd->xfer) {
         cmd->mode = SCSI_XFER_NONE;
@@ -1423,7 +1484,6 @@ static void scsi_cmd_xfer_mode(SCSICommand *cmd)
     case WRITE_LONG_10:
     case WRITE_SAME_10:
     case WRITE_SAME_16:
-    case UNMAP:
     case SEARCH_HIGH_12:
     case SEARCH_EQUAL_12:
     case SEARCH_LOW_12:
@@ -1440,6 +1500,10 @@ static void scsi_cmd_xfer_mode(SCSICommand *cmd)
          */
         cmd->mode = SCSI_XFER_TO_DEV;
         break;
+    case UNMAP:
+        cmd->mode = (dev->type == TYPE_ROM) ?
+                    SCSI_XFER_FROM_DEV : SCSI_XFER_TO_DEV;
+        break;
     case ATA_PASSTHROUGH_12:
     case ATA_PASSTHROUGH_16:
         /* T_DIR */
@@ -1484,7 +1548,12 @@ int scsi_req_parse_cdb(SCSIDevice *dev, SCSICommand *cmd, uint8_t *buf,
         return rc;
 
     memcpy(cmd->buf, buf, cmd->len);
-    scsi_cmd_xfer_mode(cmd);
+    if (cmd->buf[0] == READ_TOC && cmd->len == 10 &&
+        (cmd->buf[9] & 0xc0) && (cmd->buf[2] & 0x0f) == 0) {
+        cmd->buf[2] |= (cmd->buf[9] >> 6) & 0x03;
+        cmd->buf[9] = 0x00;
+    }
+    scsi_cmd_xfer_mode(dev, cmd);
     cmd->lba = scsi_cmd_lba(cmd);
     return 0;
 }
diff --git a/hw/scsi/scsi-generic.c b/hw/scsi/scsi-generic.c
index 747a0aa61b..5463de6815 100644
--- a/hw/scsi/scsi-generic.c
+++ b/hw/scsi/scsi-generic.c
@@ -748,9 +748,46 @@ static void scsi_read_complete(void * opaque, int ret)
     }
 
     /*
-     * Patch MODE SENSE device specific parameters if the BDS is opened
-     * readonly.
+     * MODE SENSE for legacy SCSI-2 devices
+     * with specific parameters when the BDS is opened readonly.
      */
+    if (s->type == TYPE_ROM && r->req.cmd.buf[0] == MODE_SENSE_10 &&
+        (r->req.cmd.buf[2] & 0x3f) == 0x2a && len >= 16) {
+        /*
+         * Clear DVD read bits (byte 11 = page offset 3)
+         * and ensure Audio Play bit (byte 12 = page offset 4)
+         */
+        r->buf[11] &= ~0x38;
+        r->buf[12] |= 0x01;
+    }
+
+    if (s->type == TYPE_ROM && r->req.cmd.buf[0] == MODE_SENSE &&
+        (r->req.cmd.buf[2] & 0x3f) == 0x0e && len >= 20) {
+        /*
+         * Modern MMC drives omit the 8-byte block descriptor (bd_len == 0).
+         * Shift Page 0x0E to offset 12 to satisfy legacy SCSI-2 drivers
+         */
+        if (r->buf[3] == 0 && r->buf[4] == 0x0e && len >= 28) {
+            uint8_t page0e[16] = {0};
+            memcpy(page0e, &r->buf[4], 16);
+            memset(&r->buf[4], 0, 8);
+            r->buf[0] = 0x1b; /* Mode data length = 27 */
+            r->buf[3] = 0x08; /* Block descriptor length = 8 */
+            memcpy(&r->buf[12], page0e, 16);
+        }
+        /* Ensure audio output ports 0 & 1 are mapped and unmuted if zeroed */
+        if (r->buf[3] == 0x08 && r->buf[12] == 0x0e && len >= 28) {
+            if (r->buf[20] == 0) {
+                r->buf[20] = 0x01; /* Output port 0 -> Channel 0 */
+                r->buf[21] = 0xff; /* Volume 255 */
+            }
+            if (r->buf[22] == 0) {
+                r->buf[22] = 0x02; /* Output port 1 -> Channel 1 */
+                r->buf[23] = 0xff; /* Volume 255 */
+            }
+        }
+    }
+
     if ((s->type == TYPE_DISK || s->type == TYPE_TAPE || s->type == TYPE_ZBC) &&
         !blk_is_writable(s->conf.blk) &&
         (r->req.cmd.buf[0] == MODE_SENSE ||
diff --git a/include/scsi/constants.h b/include/scsi/constants.h
index bb3981a779..b4d4104150 100644
--- a/include/scsi/constants.h
+++ b/include/scsi/constants.h
@@ -88,11 +88,18 @@
 #define CHANGE_DEFINITION     0x40
 #define WRITE_SAME_10         0x41
 #define UNMAP                 0x42
+#define READ_SUBCHANNEL       0x42
 #define READ_TOC              0x43
 #define REPORT_DENSITY_SUPPORT 0x44
+#define READ_HEADER           0x44
+#define PLAY_AUDIO_10         0x45
 #define GET_CONFIGURATION     0x46
+#define PLAY_AUDIO_MSF        0x47
+#define PLAY_AUDIO_TRACK_INDEX 0x48
 #define SANITIZE              0x48
+#define PLAY_TRACK_RELATIVE_10 0x49
 #define GET_EVENT_STATUS_NOTIFICATION 0x4a
+#define PAUSE_RESUME          0x4b
 #define LOG_SELECT            0x4c
 #define LOG_SENSE             0x4d
 #define READ_DISC_INFORMATION 0x51
@@ -130,6 +137,7 @@
 #define MAINTENANCE_IN        0xa3
 #define MAINTENANCE_OUT       0xa4
 #define MOVE_MEDIUM           0xa5
+#define PLAY_AUDIO_12         0xa5
 #define EXCHANGE_MEDIUM       0xa6
 #define SET_READ_AHEAD        0xa7
 #define READ_12               0xa8
-- 
2.56.1


