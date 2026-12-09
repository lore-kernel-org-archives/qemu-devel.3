Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66433606A339
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=processmission.com header.i=@processmission.com header.a=rsa-sha256 header.s=selector1 header.b=lXcLydN+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb61F-0002Se-HP; Tue, 08 Dec 2026 19:58:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zy-0001MC-Ia; Tue, 08 Dec 2026 19:57:34 -0500
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bin.meng@processmission.com>)
 id 1xb5zk-0007bs-Fy; Tue, 08 Dec 2026 19:57:27 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MhzPKbBqnYc20hEsQ7gGZ8dV/3Cjc80dv2imMHwya1nR7wuKfL6w6gZoButNQGdCjGXOr4ltwU6Cik4MXFDeejm4lmlYIVTIJ3mey9zKTKczjxfFsZFv9mmXRhsj9zR7bfut/f+ZyU8CKP5XwYtDcj5KgwTbK/GPdHl7fP5hnFhMnKc49gqtLpsAY7MJiHUT3hfEANlsP7hP37De2+MwyDik5+xJ8E03Q9Byh4wVdBl8Y+6K9+4Nlowsnj0P4ir1Y7VDOogAPYCpjQPWZah8P2TUSODIRdogGh8ckeH4OCvscE3UKoalgREmalPv5RFunaM9bf2aPrkBI7xpTaT/hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r8DcM7wBEfrJv0OqekeyprLQnLVwEO26Juzw3hbLLdQ=;
 b=sZvWL2RPPvydT76S002Kmx45pnOaMoWMBFV+jbl5WE0naaVaaKnUWOrLHvqlcPyy08RBeDuFqyWUMsNSCUahF8LccgGEM268jO5IQCwYL8TUR2gFKgMvCBK1bL0DIEMLiTb/W6NsP+/FEOwoiQqjJTdQ/V5Gr1dGmz1Kr2uckSWjbU6YhmtLhq5EiLI8GYm0gmokv6JL0jps7sWy2bW+Yv8EHfFap0vPtUUdnkY1rX2g5ivjoaOpjlLv9aQtuW6H3VTNTaYPo+M5g9RlGcyAPJuSG0UIezxLhOgwhv14tdv0LX6YHSEXQMeO83F8A2BW3Tf6VZ3Wu9sR8Xz4jSaiUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r8DcM7wBEfrJv0OqekeyprLQnLVwEO26Juzw3hbLLdQ=;
 b=lXcLydN+10xJrpxSUyoNuWe5EuefA8zDfel4Tgg8iUOElipl+UJfJqtcGhfgUddnNyb7JJuD8URxCV2FcFeHnM0dZ4qAoeDyjlWM3DOhqaym1j0SOpZgmqJUV6wK1hDgy8bchlJ1pS4luZ8/kol/za72hY9E7VmZmgqCDMZLS5IMQ5S7LoO0j9lLhf1aiNA3CYt1r5M8rS1CV3mIegnieemsxFeb7S4PPAo0OFojxlBnnmTnUd2QGDvH9VKyO0FvCpWJnbma7qNa6wWEnfdmeCEKH7rR9fr6g0GjXGuX/qwsKK5IEZ0i+Q68rFnqBF8zCRKnHYncZEb3uyv0gcD/uQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com (2603:1096:405:2c::12)
 by SEYPR02MB8807.apcprd02.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 00:57:12 +0000
Received: from TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10]) by TYZPR02MB7121.apcprd02.prod.outlook.com
 ([fe80::5d81:393:2e5b:6e10%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:57:12 +0000
From: Bin Meng <bin.meng@processmission.com>
To: QEMU <qemu-devel@nongnu.org>
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Alistair Francis <alistair@alistair23.me>, Hanna Reitz <hreitz@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Subject: [PATCH v2 09/12] hw/block: m25p80: Wrap page program writes within
 the page
Date: Wed,  9 Dec 2026 08:56:29 +0800
Message-ID: <20261209005639.2765223-10-bin.meng@processmission.com>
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
X-MS-TrafficTypeDiagnostic: TYZPR02MB7121:EE_|SEYPR02MB8807:EE_
X-MS-PublicTrafficType: Email
client-request-id: 69bd9780-1866-4dd9-b79a-05802135e2c2
request-id: c531f704-f774-4eb1-1dfb-08df558f5c31
X-MS-Office365-Filtering-Correlation-Id: c531f704-f774-4eb1-1dfb-08df558f5c31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|6133799003;
X-Microsoft-Antispam-Message-Info: RSYhSTEgLXIh9T76rX5BwKV62FxGI+VEf8WoVGKocIaA8SerX2HATD8oXu/yxIosZaFrxyZI921eoxl8mkbCV5zxekjRA9dAaRSf3Qs5rWltFu6DeyjWVyrFlRFjj84xmxQZUbABonDUHE/BHE6RGqNGrmxTnh3ypLm/wRP4BUD2daK07MEv5AS3odfXHGzbGyKF5bAXlpY7Y3M2tpeqcU8qzwgj5jVFq4VIsTI9v8lrYeiUhmcDZ4ekVrUmEbhfWPhpTzbqXOJ3iR4u6Ar+Otu2GA3S2Xax+rhlEkpnUn9CuiRS9KUT2XuXBBVsXFlnNnrcXF1frI6gze/8D1U0go+hI6nE0CviqcKYmfqMR/dTCmPglVyNLEZG8mVaBNdhGkvrrH5MZXxYCdugdWe0vO2pbRbrtUwMwXFOdCtA9ZKq/cQZqehHF9OgAMa80yvOWC4/DZsCYTggzkaOuza+NVClJBTTez9akHMa5pYq74R9IGeo2CEmcQT8w2po8wAqe4cPi+l0fSGcO+aS8dDmgOJtlZeeirF6QHetTg/z5suPHIhHY8wWL5I5ZhPdsmnntsdlnu8S2lKR+F7rXCjgJAMAfp+DIES72paW40iYsH8XL+YOuiVpl1RhRlb3350Kbv5TOTf2mYiETkc+cNFxFo9V9orbNFs2X5tQiW8ccTQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RUQvMVNWRGVrb3JpOW92NWtkODRvSDgxMVFYQ3pFWk5pekNIcHExRGcwMTF5?=
 =?utf-8?B?UUVCaWNKaGlFaTE5cEFTM2xobGd6SERkYllySVhvMTVCUGtKQ1lWdVkwQXBx?=
 =?utf-8?B?bGVFL21uMllJSUsvcjZaOFlwWkRaM21ONEtYU3NKWTE4MHJXMWozdDZDVVRF?=
 =?utf-8?B?cnZpMlFuQ201cGNWMDRUaDFXL1ZBcmlCeStncGk1c3dwakEvTEZnYXZucU9S?=
 =?utf-8?B?akdjMC9ZRk8vWjNVcThHZWhQekM3VXU3YWJOMThQeU1BMFYvZmJKWWZoSHhr?=
 =?utf-8?B?SGU4ZnFHOWZpNUFiVDd4dUR5OVVYRytjNVhma041c2hRNTNXVDFCUDlpYU1z?=
 =?utf-8?B?Z3dzb2lUcUlRRVBiU3pURkFpbTVqOFlMREZtOFcxNkF4aTVWaXM3T0d1RXBo?=
 =?utf-8?B?MWpYTVAva3R1aHNxVUFUd2JMeCtXRnAwV3QybmtNZmtVQUE1TVo1NDZoM3Zo?=
 =?utf-8?B?RTdyVm13RGppRHRQYUJqQ0ltWUhDUnlzcFFmTWd0bTlMbzBsd20vT2ZqY3ox?=
 =?utf-8?B?VHoyL25uWFltVTZhTEp3Q0V1bmNJRHhCR29EUUhKUXZpQ3JWbWdIemkwUkJU?=
 =?utf-8?B?SXUxR29jaDNFQU8zME5GN0pJN2R0eHF5OFN2djZuVlR6ZFFvZ1FnZWRHMEkw?=
 =?utf-8?B?d0ZYeDhJbzZqcDVHS0IzSnBjSDd6VGluQjNybHdQYlR5d2RHc0pYR3dkbWl1?=
 =?utf-8?B?WTBaLzNDZ1pldHRtTXd0M1g5VFdEUHdJeEtlOHVaU0thaElISFI4bDJ5NlE4?=
 =?utf-8?B?NEV0RnpReE52ZWllZmYxcll1TU5kMGpLVGFqR3JHUDVFQWMwR0t1cjg0NXhE?=
 =?utf-8?B?TWN1RHBscytqdTJvSTVwcHhYWUo2OVN6dG5Qb0hna3dwc2hVL216dWVpSENL?=
 =?utf-8?B?SitXMmNyWE44OTJPNEZ1dXlaenc5OVdVb1pEbGJMN0J0a3c3VEN2ak1ZK2Vl?=
 =?utf-8?B?eUZqNUR2Q3kzODhQVmwyN25sMEdEaE42Qmo2NTByeG9PR2tPN3Z6bUdwZEpV?=
 =?utf-8?B?bGg3MWFkbHQ5RU0yU2J2QjFOaU1sOWYxbFNISFNXUWdZV1V5aGlsRC8zTlZR?=
 =?utf-8?B?Um84b3JZYVZQQzlHRW9ZMG95TjRTR3FtZ1I4L242TE15dmQ5blBMREdEZ254?=
 =?utf-8?B?OHhlWGdUdGh6QklzODBaUFhqeDJoNkoyWFlKd1Y3bUUrYlNpMCt0cnBLUzNO?=
 =?utf-8?B?aW41Q21NNVN2KytFeTVFRmVmZEo5bVArL1VuYzFsUENybndZMVkzR3RZYTFi?=
 =?utf-8?B?K3F3ejM4eUJzWFhBMmYzVmkwVmhaVTM0UEdIZCtxN0lwRzkxdkQvQ3JDK2Zs?=
 =?utf-8?B?cXJ4ZGx0dVQxYjRwdHpFWElwM1hFYkNiWFBoSDZ0Y1c5KzRCdURCZUJ0eDFp?=
 =?utf-8?B?N0QxVk1hYlpNK2JkelBHcjV0SERhQXp5NlJKQk1TTTlpeFhHZ1QyWFJLZ1pT?=
 =?utf-8?B?WW1aVDZGUzlHV0dlTU9CZ2FBazdIMzlnTVBIRFBpRmtlckV1ZXNVc2tYOXJm?=
 =?utf-8?B?SGNSUHk0L3Y1cUF1K0pkdkRtMkx4ZlBidjNpK1ZlbWNNT3BYc3Q3SDRJR0tM?=
 =?utf-8?B?UlhPZTBJVmhPS0cxQnVRMjZGemFZTjlES25VYkd6eVBxd2xiOFNpa2Fqc2FZ?=
 =?utf-8?B?aTB4QkI1d3VCQWFOdTMrSlhaRDJEYUxqalRpd0hGcjQ0d25mMFdDS3BES093?=
 =?utf-8?B?NCt2Y2RYMTZhOFVUY1pTbE9uMjJNdnVIa0cyc2lENW9mTUJZRHN1Z3AyTGFM?=
 =?utf-8?B?UEJUNFpxRERQQUJaVHAwTjlQM0lJNVFxQUlJOFdSRzZkeUVMTlBuQ0RKTCtX?=
 =?utf-8?B?R1E4U0RZS1ZDb1JrSENWOFoxVkM4NHh3NGszK0gxeFBoZGFjbklMdnltRVRx?=
 =?utf-8?B?akVmVy94dFRzOVdVK01DaStEUk1mY0VBNk1jUFlMRmt3T3NocThMTSsrWEhw?=
 =?utf-8?B?VWFrdnA4RkprWEVRQmRGb0w2RExDVU5WRzY2d1Y0dVYycFpmWlY0NzZhR0Jp?=
 =?utf-8?B?NDRPUlErUFRwY09jaGwvTmk0SDlNLytSd0laU05pUktabmlJMXpuNGlRZHU1?=
 =?utf-8?B?QU8yN2Q1cFh0ZkNTM0Q0WGNWdS96RThPRko3aE1kWk0yUU16endYUzFIeEVS?=
 =?utf-8?B?THRZTlNUWW9rWXVPQ1E0Q094V00xWXcvZTVpQ2NYak52M3I0aUtLdk9yQjFM?=
 =?utf-8?B?Y1RVMVZwWHp1MkpRZjMyQzJLU2JUNFpGdTkxNG56WFNPN3ZrOXZKc2dhMmFC?=
 =?utf-8?B?Z2NHaXRTVUlvVXY5aGpXeWFDZ3lZdEVIZWtZVnJoR1Jtd2QvQmc2UDk4dUov?=
 =?utf-8?B?LzIvaHphZzFxR2hlMjQwMDQrWHhqYWoyYlRyQ3QxcVhXR0lqWW1vUHgwUjVl?=
 =?utf-8?Q?la6UdLLyitsvBke4=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c531f704-f774-4eb1-1dfb-08df558f5c31
X-MS-Exchange-CrossTenant-AuthSource: TYZPR02MB7121.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:57:12.6619 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XqbuWps3E0jWC+hDu8nbdkVarK08BjD8qpaHqnBCMXVfFN84S4DZnbfH02p/Xzz/YtwavjR1AXJc5z9OCs9TMHbEYj2k3I4q69Ykdt5Lplo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR02MB8807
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

A page program command only increments the address within the current
page. The model instead advances into the next page, so a transfer
crossing a page boundary corrupts data outside the selected page.

Wrap the offset using the device's fixed or configured page size while
preserving the page address.

Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
Tested-by: Cédric Le Goater <clg@kaod.org>
---

(no changes since v1)

 hw/block/m25p80.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 6f7a502d49a..61817c11092 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -1658,10 +1658,13 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
         }
         trace_m25p80_page_program(s, s->cur_addr, (uint8_t)tx);
         flash_write8(s, s->cur_addr, (uint8_t)tx);
-        if (s->cmd_in_progress != AAI_WP && page_size == 1) {
+        if (s->cmd_in_progress == AAI_WP) {
+            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+        } else if (page_size == 1) {
             s->state = STATE_IGNORING_DATA;
         } else {
-            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+            s->cur_addr = (s->cur_addr & ~(page_size - 1)) |
+                         ((s->cur_addr + 1) & (page_size - 1));
         }
 
         if (get_man(s) == MAN_SST && s->aai_enable && s->cur_addr == 0) {
-- 
2.53.0


