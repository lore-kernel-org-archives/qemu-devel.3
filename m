Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F1E4606A689
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=SSWk0RGt;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=hcdb79Xa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJF-0002fR-BX; Tue, 08 Dec 2026 10:40:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIn-0002E8-JC; Tue, 08 Dec 2026 10:40:29 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxId-0003Zm-KU; Tue, 08 Dec 2026 10:40:19 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekv7t540495; Tue, 8 Dec 2026 07:40:12 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=c5jNfCfhgLXi0+HrYIeAjglTKwUWNHu8fIWqVWWu0
 Ts=; b=SSWk0RGtYofdxUvrgRuvQG99yL6z3IXtv5tpzN+awjV8zau5H2j217vQU
 LVU9z7oR3A9xn5aIk+VKiZWJMNB4R2fDdyklzwUggNbDImW4S+gNoY2CUJHuRHvN
 GaMa7K80OtHR+2KCHAQtYF4HDLD7AovvmMLU3iw4XQlcktgJ/8ZIqqdF0viLGixn
 S9s0kkIsR82f4DbPpV+dGCF4ETmphrs1pUvz+AFciL1edgrhgG28vRjGdFEnzESq
 eovAWIPAeyFbpFlcp+zwQwiAHCHXTlS8y1K20jjUYUCivUjFGdxjTY2VbVmRKY2y
 KLuL3XT7ugp4C5IG2F0Z6eLPyChjg==
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11020136.outbound.protection.outlook.com
 [52.101.193.136])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfgm1m-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iQEH1RRpr1N9iQEfcMM5gUdxE57a3gxljeEvd3hNaffMlwl6j4mh4J2cURQNv78joM4JtEOPoV/9JnfgExJL5QQdiSvVIhiqLp1Pf5YYqUY2DmMyqk23kLJT/6W6XiJEyUvb0cDaxXxOaC6gZ6bvz6gvqVa9cENs4Ib134n9N6jBENmnQRjuoUsiXOAPvOecMx8ld7Oq+mXLFNd9hMsC6koztuFL0t0kiLzA3ZHIKxLtkvBMZ3ajr4PN64dgOgtsAW+JoQGOaUe5GIirVMLxPvu3NP0Cd+pfcPKruF4nb5fvAziUc7SPa5nr/47aYTkb3kitkhv8VziMOyohQydY8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c5jNfCfhgLXi0+HrYIeAjglTKwUWNHu8fIWqVWWu0Ts=;
 b=r1wNfDrO/vVBgQ6/VM4k0nPBivIMYuxN/uzmsJqopTieNfkrOIc2jvuvI8aO8zfDE85O6q8d1PW8gSfVlVaZZfR4pRc4qdJQ+JiaCAsEqvpQWtKgdNelu4qg2A8ouQTgfLZyap7MzK0fQjvSofp23jXYqgZi4NPLwWfvNqTM0fTiP5Q056BNc4Rbsd2ZfQz4mGZbjX749V72GT8jztcO64kr4QOhQgJceLC5uUhOfWV6mtS5gNWTnkp3tXiVfU94HnH8c4h/0PIpTCIjc6+GahyHtWmHxlUxrGZiPNJYXFRoDZp59gfOdUogmuzHsjvZkjREqlfeSYL7lwHNJModgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c5jNfCfhgLXi0+HrYIeAjglTKwUWNHu8fIWqVWWu0Ts=;
 b=hcdb79XagYjk2bjMrFGJSq1KA61DD0uKv6FoEa51GnxbOB1k+5lHYs3eJY/Fl+uTR7VhypBb58LfSbYsbzp1kGXqooc8d8GtfSZ+ppZcVoptxrIbm9EQz6kK9Sp7bI+PGcb6mzPu+mr2XQ1PnS8TYwIfROExL1ZNiJSJDgmMrnHWo4u0pTKCN2rZC9nM/M9g00QlwRjtPjyBWVl8r0Gh8voTHhUC6RG/EkG9fARFg42Fx9eLlsjynhS5h5HzAglc42Hyrxn17GMg5tL35UP/xrnh3xtCLGwSdhjq/0b0vKjUw0RvWY8NflaGPF0JIBoMx5uo3tYeGs0NJuVU7J2FJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA0PR02MB7337.namprd02.prod.outlook.com (2603:10b6:806:ed::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:03 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:03 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 14/21] target/arm: add grace-v1 named CPU model
Date: Tue,  8 Dec 2026 15:39:29 +0000
Message-ID: <20261208153936.1773531-15-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|SA0PR02MB7337:EE_
X-MS-Office365-Filtering-Correlation-Id: 5278a6d7-630e-4136-79bd-08df5541869b
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|261021123027099003|56012099006|261021121427099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|261022075727099003|6133799003;
X-Microsoft-Antispam-Message-Info: X2Clku51Fee/uVBHvYQnwZXVxZ0mpyHDhPQZfNQCUyQ4jQziqfydOOGr5SxtfghZBNdBSI10sAjWEDt50ZybYqExYnVwudKhzOcx4avzaUrGxQffVEY2AVa3tX0+xNKK+Gmim7k71UOK60QnzQH429ZM7fN1r1d4PRe69v9u2rKZWZ5LLPB59JyVjk7a07IRLLhYacetAnBPtzPsDtqdOBkfToL2x3c2rsje3q5ABP8Twwb7wfVXhc90WMgrRpyhGnvP+heKeh+1V9LM0rQMtl2+w0yqJkHig4oFVEzSy9i21/oTQZSDg+tJf0LbiGmaMko2g7IJJRagbWI3UDaFu2SJudMqyzt3uLs3+7ahm0mLIvZnm7ieW2NptZyCij2FEvfLJ3L1o40R/LSvKXCVmFfVeUERLjpBcyiK7o+es7gMhWv+cNDLZczPXRCnLNi1fZybvUnRBsVxcOdjIIG1JlkFTBTY6dQuwAVF1oOfun6R8D00wdrdpdyJR+HLQhDXQHpljzKqMeAzU6krBhLOtV4YAwvp64s5S9VJDDjcztgJoPNqwHY/dpcLY1LE02wNVO0fiL9cJMGXjK6+n5vwzPDrMxIuwhIE2KnxNqwqkbBHpx1zpPXcWJDby6S4vicuXFdSGpFjurXLU4CgR67Gs6ZtG8dnwvrEAykN6UjcqRQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021123027099003)(56012099006)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261022075727099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1K29UhwCXoswQUqgw9O4yN2x1SDAKs+AdMIoFTPc6c5aKRXN7enRhyoZFOeO?=
 =?us-ascii?Q?rD2gJsWhQBOTG1bl7jSb7aMj3/+QyvYpN0345KejDZqNY8wOASuRqs9LKHFz?=
 =?us-ascii?Q?AUpAXvXPLSV7rYslw63fruYAPRrh3HnousNtehqd2UZtTdVidEU/c4OOISsY?=
 =?us-ascii?Q?hDQvER11+zkyMZJjI4bAHQYFK2ZyF4T4fZ5syoj4XoFzWrO7GVPx1mqHoALj?=
 =?us-ascii?Q?URyhck/S3+ayP+oI31+Z2n2G6ZZWAOPggwKhu5hbhX0zfaSuxvmGYY8E5d1K?=
 =?us-ascii?Q?puVIvGIZQkXl2/VUiHfpnuYTn32ay57bYjbPBhJ4qJy59+BXOo3VbLdQdQTb?=
 =?us-ascii?Q?sTxMCeHfiDSRS+NWR2xBczFaXdqeQrn2Wglt+y07Icad6Ha1KQh/kNoLqC3b?=
 =?us-ascii?Q?ExE0+JdcsuBXqeq0Rz6+CYcC72ijMobgQMVWPnjyL34t8DIFAiAHel6JN6XY?=
 =?us-ascii?Q?yii3S+zUgdxwBsY8G7f6F9ZveA5CoWGpc7rFVlrviNlDhyVrzgMcxKyTDH+m?=
 =?us-ascii?Q?/oh/bMcvksZipW5e7AfgKdhQM33JGfEN35Y57zgj+l4KoGcEitPb8OmXq0sr?=
 =?us-ascii?Q?8+Hw6UaP/JCSbyC7uJnGpFYR9HhDnoz4XteLRa+r8e/kwPocUk7rp0VCOjmE?=
 =?us-ascii?Q?sLeu7QKYkTpU/pbnujE62RvRzr01lVkaaa/60j7Z0k/1PjANDR8l5dP/WTzc?=
 =?us-ascii?Q?mBjUap1eHYtYzzVnm6QHIggozhV12eaXkS0wp42KXxdLFGG99vm5egFvDBcU?=
 =?us-ascii?Q?ENEVcbCN8t9hNd0jGGJ8KiCBIPKGRodRywOjsrQ+XfyiobE+Mw1ttZvig8iy?=
 =?us-ascii?Q?pvizLlUNVpQQUKdeqDyBROOWGHPGhdGR1QGvgljpeTPySXLvGsRDtPFHJ3Vf?=
 =?us-ascii?Q?MnH+aKsbMpt7UlnvUQrXTBRr9uL69Wm5bUBXspj3VgpFXmuQjStEwzayeo3s?=
 =?us-ascii?Q?dcVyX0zFHdkRifDvyZbXwaR7OfquLIiXSfXKC6TWXDHl6Zb9FOIFdTu3ijZv?=
 =?us-ascii?Q?Xh0L3EuWP2xtIBL9r1lPl25s+lz2IOdKcOsrsQMPp9dIs5vupKBpCJyXeI3m?=
 =?us-ascii?Q?uwzqz1/gCEBbMXuLMfMwiX8BQsSmkfxP50RmDlRApk1m2yG4dqKZEpDX1Jet?=
 =?us-ascii?Q?8USToCwF+YV8esGXavzWMvdW8Mu0a0H3lgWBVlJ/hsxApEe0GP+DtTklrvNr?=
 =?us-ascii?Q?c+BuQ5EDcpRelSCfCx2T9EBmRUFRMKaDTXccVV7gXUrMuFaZIxd9JO004AsL?=
 =?us-ascii?Q?zb7Oot9nvsY9kdjoubbbKlC6EdqVSCEzprb0OO3R6yjmvnZyiBrjcnKVu/xF?=
 =?us-ascii?Q?eKbtv5AI8ZoNqPRpjXZVSbjHdCNHmYMED4zXpPnhb8mtktNRx1BPaFnRZN4c?=
 =?us-ascii?Q?WXAWMv9lWAgQBgMyRhf8IYKn3UKgEG55oyOwljc4FYfjrWtju28UrEo9cUaM?=
 =?us-ascii?Q?ac35QJL/XUnEvJ4IdHmU6+LzU4ViT6tUYs785xiHg6TFSNx2vvxMyXfGg4bi?=
 =?us-ascii?Q?ohqjW6zLdKpe8mtA0giFbNvV6Gnyl7mOYRPOm3AW9qr+PfuP5BAIYDmx0h/3?=
 =?us-ascii?Q?5Gei2NDoNApIxDe9xTJNqwEZknJiv7PW62qqdreJEi61na9DUSKkZ6EPYvK+?=
 =?us-ascii?Q?g9jtRV265IertkSnWmV0u46N0JvuJGOs/+kAp6FA82oFgai+s7sP2CYoH4mO?=
 =?us-ascii?Q?CBu0dvRgNkWBKWwmIh8gR+3eDjRcbADIMXDOgTk1dficn+NDBq4d0QYDVsgX?=
 =?us-ascii?Q?5HIs0c/VIzzFiYrrZPTEhcsVeXin0oM=3D?=
X-Exchange-RoutingPolicyChecked: T42C1I0z6F2+d971QAr9osYOmmYL+YDLrgIlFn+Dw4FVwRrO/6iR3Jt/pndRjkxB9eiAXqNVNvjTBr+mkSsPtv0RRey1jidJBaiXyBaXkmWVVZ15cvnGhU6gNO6iP31fA7DxUn+7rLqudEnhuQ0uibsfdZYHpYF8Wbq9dFAMiun6Luz7RmEQmecDc2PiDVCJLKq64eDZbSLDZ3EMrfgrEiKowkSqa04VqnGfF2+8t5i8Aj4/hxlBOYF6SBIJM5R50I75Ezh3K+AC+bQzA6ojk+5YBRCceMbUZ57xWjVbxIIWuak4kROXNzJl9dVk7ONwDNSLOdApPDSjceKMh7WZTw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5278a6d7-630e-4136-79bd-08df5541869b
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:03.1521 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cwSu/9RAWEww8mCoTG3jJMWXUMIQGWKdoxpBMULoLO3SU0g2LhJO92jmkZQoI2apbH1jtBRJ46WZIRNOb/j2Un+YnMwV5+fSovw01iWcJyc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7337
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX6o8wPqIGpX0o
 NDtpqU8bn9+UYYSGkVCr3G1jGVc8AojK7wRG9YC+48C30J3EJNRtCTROFKLEPa/Y5TDKWGLBJMk
 jKvWwWbKGOCjmBiiWrYmBUyGxhxvrW0=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1824db cx=c_pps
 a=7KKYEoKmDP67vAiH5G4Tpg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=irvVlNVXBIsn0KuwmqQA:9
X-Proofpoint-GUID: 1FpPaEAW2HewWVLgCWSiNJxXXYX7Vl_q
X-Proofpoint-ORIG-GUID: 1FpPaEAW2HewWVLgCWSiNJxXXYX7Vl_q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXxjMdRjY/b6pW
 M0Jsq9f87EC4okOkz+5tRwIwbm+kWovJPPxxYhPj4UFvG03hYy5A5wOE5///ySqebu8x8aI7L9g
 vMiyBsZAAHqC7JKauGLV1J3+n1/CT+Jk9GglkvU4EP2dFgH/V3vOoZ0uCzxp8wAefbEqSqxE0FX
 D5iH+bVRMeuxiCy2oR85ceDVdCPe+mRGYBbURZXmf7dlR0asdKBs5Y5GNU4hC6Y5X45RbfeZv8W
 ga8wkI5W+ty5v+R70VyAZ+Pylprt8ay7qDHu4ZajOUJlzTwGg+V+nQUOsQoGUEvqryn3PSH9lVG
 DMPMNF86KhLwdRS30H/ww5ABHGOrpV6yipr8D47D0cxbApV65e7jLdBwHI1sJ+lhAo5mAYiDJBy
 EpZ9zM99AR5kNTPZlw+SmjYMlzzLMuUahiUR2ZQuen5qi11a3MKPTOrgGoLARV8R3lJXmiRk02B
 iMcCZm5Sw0dYEura6Tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a KVM-only named CPU model for NVIDIA Grace, inheriting from
neoverse-v2-v1. Because there is no public Grace TRM, this model is
based on ID register dumps from actual Grace systems, which appear to
implement Neoverse V2 r0p0 with the SoC crypto opt-ins enabled.

The extra properties are SM3/SM4, SHA1/SHA2/SHA3/PMULL, the matching
SVE AES/SHA3/SM4 bits, and CTR_EL0.DIC.

Final ID register state requested from KVM for "grace-v1":
[  0] AIDR_EL1                 = 0x0000000000000000
[  1] CLIDR_EL1                = 0x0000000000000000
[  2] CTR_EL0                  = 0x00000000b444c004
[  3] DCZID_EL0                = 0x0000000000000004
[  4] GMID_EL1                 = 0x0000000000000000
[  5] ID_AA64AFR0_EL1          = 0x0000000000000000
[  6] ID_AA64AFR1_EL1          = 0x0000000000000000
[  7] ID_AA64DFR0_EL1          = 0x000000f010305009
[  8] ID_AA64DFR1_EL1          = 0x0000000000000000
[  9] ID_AA64DFR2_EL1          = 0x0000000000000000
[ 10] ID_AA64FPFR0_EL1         = 0x0000000000000000
[ 11] ID_AA64ISAR0_EL1         = 0x0221111110212120
[ 12] ID_AA64ISAR1_EL1         = 0x0011111101211052
[ 13] ID_AA64ISAR2_EL1         = 0x0000000000000000
[ 14] ID_AA64ISAR3_EL1         = 0x0000000000000000
[ 15] ID_AA64MMFR0_EL1         = 0x0000011100101125
[ 16] ID_AA64MMFR1_EL1         = 0x0000000010312122
[ 17] ID_AA64MMFR2_EL1         = 0x1221011110001011
[ 18] ID_AA64MMFR3_EL1         = 0x0000000000000000
[ 19] ID_AA64MMFR4_EL1         = 0x0000000000000000
[ 20] ID_AA64PFR0_EL1          = 0x1101000120110011
[ 21] ID_AA64PFR1_EL1          = 0x0000000000000021
[ 22] ID_AA64PFR2_EL1          = 0x0000000000000000
[ 23] ID_AA64SMFR0_EL1         = 0x0000000000000000
[ 24] ID_AA64ZFR0_EL1          = 0x0000110100110021
[ 25] ID_AFR0_EL1              = 0x0000000000000000
[ 26] ID_DFR0_EL1              = 0x0000000000000000
[ 27] ID_DFR1_EL1              = 0x0000000000000000
[ 28] ID_ISAR0_EL1             = 0x0000000000000000
[ 29] ID_ISAR1_EL1             = 0x0000000000000000
[ 30] ID_ISAR2_EL1             = 0x0000000000000000
[ 31] ID_ISAR3_EL1             = 0x0000000000000000
[ 32] ID_ISAR4_EL1             = 0x0000000000000000
[ 33] ID_ISAR5_EL1             = 0x0000000000000000
[ 34] ID_ISAR6_EL1             = 0x0000000000000000
[ 35] ID_MMFR0_EL1             = 0x0000000000000000
[ 36] ID_MMFR1_EL1             = 0x0000000000000000
[ 37] ID_MMFR2_EL1             = 0x0000000000000000
[ 38] ID_MMFR3_EL1             = 0x0000000000000000
[ 39] ID_MMFR4_EL1             = 0x0000000000000000
[ 40] ID_MMFR5_EL1             = 0x0000000000000000
[ 41] ID_PFR0_EL1              = 0x0000000000000000
[ 42] ID_PFR1_EL1              = 0x0000000000000000
[ 43] ID_PFR2_EL1              = 0x0000000000000000
[ 44] MIDR_EL1                 = 0x00000000410fd4f0
[ 45] MPIDR_EL1                = 0x0000000080000000
[ 46] MVFR0_EL1                = 0x0000000000000000
[ 47] MVFR1_EL1                = 0x0000000000000000
[ 48] MVFR2_EL1                = 0x0000000000000000
[ 49] REVIDR_EL1               = 0x0000000000000000
[ 50] SMIDR_EL1                = 0x0000000000000000

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
---
 hw/arm/virt.c           |  1 +
 target/arm/cpu-models.c | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 426c9c1514..0fa58ac8d3 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4157,6 +4157,7 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1")));
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-v2-v1")));
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("graviton4-v1")));
+        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("grace-v1")));
     }
     if (target_aarch64()) {
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
index 6fb3fc63a6..7657d3b2c6 100644
--- a/target/arm/cpu-models.c
+++ b/target/arm/cpu-models.c
@@ -17,6 +17,7 @@
  * arm-v9.0-a-v1
  *   neoverse-v2-v1 (r0p0)
  *     graviton4-v1
+ *     grace-v1
  * SPDX-License-Identifier: GPL-2.0-or-later
  */
 
@@ -252,10 +253,32 @@ static const ArmModelPropValue graviton4_v1_props[] = {
     MODEL_PROP_END,
 };
 
+/* Based on neoverse-v2-v1, with opt-in cryptographic features. */
+static const ArmModelPropValue grace_v1_props[] = {
+    /* ID_AA64ISAR0_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SM4", NUM, 1), /* FEAT_SM4 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SM3", NUM, 1), /* FEAT_SM3 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA3", NUM, 1), /* FEAT_SHA3 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA2", NUM, 2), /* FEAT_SHA256 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA1", NUM, 1), /* FEAT_SHA1 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_AES", NUM, 2), /* FEAT_PMULL */
+
+    /* ID_AA64ZFR0_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_AES", NUM, 2), /* FEAT_SVE_PMULL128 */
+    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SHA3", NUM, 1), /* FEAT_SVE_SHA3 */
+    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SM4", NUM, 1), /* FEAT_SVE_SM4 */
+
+    /* CTR_EL0 */
+    MODEL_PROP("SYSREG_CTR_EL0_DIC", NUM, 1),
+
+    MODEL_PROP_END,
+};
+
 static const ArmNamedCpuModel arm_cpu_models[] = {
     {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
     {"neoverse-v2-v1", "arm-v9.0-a-v1", neoverse_v2_v1_props},
     {"graviton4-v1", "neoverse-v2-v1", graviton4_v1_props},
+    {"grace-v1", "neoverse-v2-v1", grace_v1_props},
     {NULL, NULL, NULL}
 };
 
-- 
2.50.1 (Apple Git-155)


