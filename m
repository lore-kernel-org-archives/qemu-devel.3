Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBB6606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=EdVcv5jp;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=OTWKUrBC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaygM-0002ff-QH; Tue, 08 Dec 2026 12:08:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycn-0006QW-SR; Tue, 08 Dec 2026 12:05:10 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycg-0000rk-Sg; Tue, 08 Dec 2026 12:05:08 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkvKJ540495; Tue, 8 Dec 2026 09:04:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Cu8as72jQvjhKDf3gL2Sv8iMllbAXS6S2Mvv+Jza3
 Gw=; b=EdVcv5jpEX+px7JL7Bmv0uJCBDdiDvxHvCIGw81uvf3RT7Ql9ZGoOVhJs
 GoWV7f8gw/VPQBiksNv4mF8WsMS577gCtIbwgeCQbvdOyppLdKMNr+ZfaBse6pDh
 svx8jej0ACf7fviGvqixQ7x5JYHpV6n9LYyg0icl0rm9nBqvvHABKXFEnd/6n1Uy
 pxuvOTU7s+N+W5AHo9rIMr4xAUJ3T/TGF7iAKjI7N4TXTVLjQgQuNHyuELtpSK2R
 /RU/WtOJeH0BKQNZMK9aKTk4TZqxAIjsfBhrGErIGBcTnV9k1UycAwPzqOQ/VLlI
 rOZJERoW0X5Ur4ZDDUsEu9BxK+/YA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023122.outbound.protection.outlook.com
 [40.107.201.122])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfguc0-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=McyHKgTnNma9WE27KWvuShgCqCcc2pcpBtiTkucx5lGQU25ZG00iVEnDEvVG6DpLwOpGvzSYK1SNXAYwgPCcX1SalxOisdElDZovQ4FILVbj4ultMSFmicHyfyGQTjFEPjI/Ycdwg1IZ0ODhb7oEdQ2ZC9T121ltC4Z65IX/MdOW715jC7Exhd2X6M9JIGlFBxwNoOja7UAVpoLdP1CpOUI30p9sIr8QczRGLIHOFQbe0Gei5J5GcUt4D23agKfOaGVS8Uwji1Czlfq5Owb7sV2EJyUAxoGQLWJrSYZbDARQunSQTlL23EkJ5+xWvqujhS50DXFmPB+F02UcIyTxIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cu8as72jQvjhKDf3gL2Sv8iMllbAXS6S2Mvv+Jza3Gw=;
 b=MJOLjixyzrsZ3RCAQ6fIeQ8BwZEssBItdyVKDM+TRx0qDeC1sCrxmtrUIj8T0aMIc+61YEgBV2S03Fu4jo35UyVe2+iJt2rf5K60e92xfc8XUkfG75GtYon0jZ4L9ClTlmABovOGOE0RBpJAvCWoYrfOqvQjO+GCKKfsrSF9KA6nEd0EeCO6p2/jhGZ1oOOsNFzsMuepjVGAWzH2VbYwoFnGV2d839g1SRWJdQYy7tTDMC0qCD+gm1kKMGvEMj46zuYTHQ8Az2GHbf/TlynqvDkQZmG+A640w+WotDs6BdOIHKaZm/blM7pqdCZ0hL/Gh2zENj9dznZOFLTNpVtMxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cu8as72jQvjhKDf3gL2Sv8iMllbAXS6S2Mvv+Jza3Gw=;
 b=OTWKUrBCqoDhEY1rRReC9j5PLKYXe5pSAUO5M8g/E4Q+hdiHmUAAnyRg//clhwb1aYQT5ko2+p8cgVRPd1yQAKFkDvp0IHEvI+lyVTqdRshYOi88cBA3JhyQhm02Zd9YzW83dX59G4JQ0bU0I++01GlnGG1IVrKC90CRMCYDP2wFdULggmRt+tN3jJMdlJUK+cvf92M8LD4FwDaQ335NjO11TqFjX7c3tt8gf9sM17YAd9i6lm/H/eERqCVD6I8xq7INFtmuJv+dYkm/y2mN1ITPJVO+gc7SSSpbecz19hdmwE+2xwz4JkgltqDRXy6KJbHjU9Kjl1ETz2qgsIvZnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:04:19 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:18 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 14/27] hw/gpio/pca9552.c: change pca955x_ prefix functions to
 use pca95xx_ prefix
Date: Tue,  8 Dec 2026 17:00:11 +0000
Message-ID: <20261208170322.2021845-15-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0032.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::7) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: c4474454-b612-4400-5309-08df554d4bd9
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|7416014|376014|1800799024|6133799003|261021123027099003|261021121427099003|261009223027099003|3023799007|921020|261102123227099003|22082099003|18002099003|56012099006|261026121527099003|261022075727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: BBV3b6PMNSEnr+YoTKeqjxk2xgfMS2GKCmvSllPBbSyj+4VhrjzgeOWbpAa9zTUK179eUDXNFgbc6SJngZpVGg2cXsT4y+ndhEmJ09V7bKcroXvC/YPKoNBw2pG4uie9VbGdd7fLI9PXRI4rA52bRK3fsPCfLeCgZuDgY4R7ByVSvpC0zo79MKL4f3yUcBGMDOssHX8Ac+u42cZ1tq80UMEUJy+bjIKnPUapaWlEUQSP08j1xy3pKgTiaIfeoBKdZ+MAOhSwRUMUG+tdFXU3ir9eE/i+Wxq9aDU/rgQr8NTRNZVK/hxCN4VOsdnrUlKlbZpJJnrqkEyNEJ5+9vvzkS/h07zq7tAB1HuhbCZCVgTNgfmRpqMKmeLxj0uIS5d0yoj+kgNwVaLynhy6wwdgimUFKKufsprl5lke5w9mK9dZ9FKdo4aD9dcNgmdZ00ncf3GlL9zYer5RKpCbNPIngkp+jtzucoP8gMlzZkg9cTmyC7pehqgwmX11UoqeR85q7nhjBljDEJZ7W12rssP8EUQ7R912TjOfZ57NXuKW2B+/dtKK2DWosJh8EhN1opON7egvVrLyiTUuDOj/CZWlTDnNQDd6a1i0Pk3o7xFsaXkA3CPiXtQKoqby5F3rVuwH4Qqjx4ybVhAL4G6jZDf4DiInkojF/RYkGuYvVrCG8qfMqoynisFuuVdr2A9zY38SPWFEkLbbJE5/DgSG3FPNSfg92f5I4JGVU66XyCICPapXeexhlJAv1PN7xA9mprpn
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(6133799003)(261021123027099003)(261021121427099003)(261009223027099003)(3023799007)(921020)(261102123227099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261022075727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zfGJRLK671WaM64jyXtiqvnfaqL8nXcQqmYBpfRmnB+XoQHoVMxBxo5VUWXR?=
 =?us-ascii?Q?1DbKM6Mseum69njRt5rEhGv5dUK+kHhPVaFrfOQo5HBegjXQwyxcSSvJ3W/V?=
 =?us-ascii?Q?sdS6mjo41xM7QHE1SXXBhYvPPGd3RTczRI/O3bA34JI9MefIA7aWVNxuSbTg?=
 =?us-ascii?Q?/ZbV/juHWMWUGlqKVo9IdrwGdR84bCLKi1ao9tyBF5J/9yS2/V++TnKAf+WS?=
 =?us-ascii?Q?LpAu12tgy9OnHUybKT5pPoWGGcrZKMRGstxgKYgXbCLUW38dlB5PoOFLAKgr?=
 =?us-ascii?Q?UNik1mrbS1wlsZ6lkEYflbzxJtwiBKBy6d/f/khimA5ZPVBz+b2mzyV15at0?=
 =?us-ascii?Q?HI3dW9MJxGxyOKQqDvIMyd3dBigMYYxiGkGjhJo4+yAG7hK9vxxbIPWqEQQ7?=
 =?us-ascii?Q?M0gbmv1yIlsyRAE/K5tsllukDl+u7w1mg6QS/uhyPiWxuMrRTeH7pVyKhvlJ?=
 =?us-ascii?Q?s0NLdhB3OwYexyFH8MYExtbCVnVkljJAwZhS9/JHEGnfeG1dOiPzP8syEOEx?=
 =?us-ascii?Q?tAEPabpwE7JwalJ1owrvVt6hed0nPsLQkQc3WedW1voGPv/1+2/oRu9faDjR?=
 =?us-ascii?Q?lKca0kSgGUzmEggiHsnQ3onsa7BS8C9xD1L6kLGT2h9fnNyhnGHGLqGtOJAU?=
 =?us-ascii?Q?LBGpMD25v25gPkDkvzpQSyCG9KrS8i1OIYKiO2euC8mWDWZzZb2P8eBW5LYn?=
 =?us-ascii?Q?7EUjULjwPfNXo8moyEG2NwQE1TTtn4EZwpTwwyXpaBk1ybZ5rrl2m7CeI6gv?=
 =?us-ascii?Q?aGrTDVIjI6SXeiEuWY96THs6YgkULcThiY1jjF1OzEg8stMykjvlRG0IpRax?=
 =?us-ascii?Q?93vFqzv6/PpbgglkkVTr+qZgftv8BUhvNM869OmNpPiFLWJBykxmrZy+Vle2?=
 =?us-ascii?Q?IATLwSKViimrCRmeHM0n/v8qWmS8v63SXl2Ilm456aufCRcHDYUIDgi0ukO8?=
 =?us-ascii?Q?3RFMUH9xJIfJCjfSL42PV2aY0kWVUPidkvRnr1R5mEMFZmbHHF1mBLYMFIOY?=
 =?us-ascii?Q?C7awCkkJCYCplfaOWVyzS17qukPXb/HWAFuc2RuOU4hzeVzvDH+BIoOjAaE3?=
 =?us-ascii?Q?EFda4pzLSJgpXOipL+Hufx9dTldXgDbY7iiTcABAXxexHVlQJbLMQVoHeIzi?=
 =?us-ascii?Q?bVK37LERPN7bTtjwCnKjPxYJrS8xU0FxaoJFYf0BoLFGyzeyLFkrLvSd/wQd?=
 =?us-ascii?Q?0p59kp6s2+GaQGLgj+pAhL19uuWuuEXqEh4ZuixcZeIXb9o++/bwMQ+l/b8S?=
 =?us-ascii?Q?8mtYqhX4PHXjFVx1URdbhx318SjfYmsOmVzbZgc7bbCUz+ZEUR7V9PHrShlA?=
 =?us-ascii?Q?b1OI4M/aS2o5qusRJORLemahyVcFfri1OK1ZbxKcxfCqGCaoXPMBMDOULOib?=
 =?us-ascii?Q?wXEieAbYK672NfIZroif/7GjPX0Yy6dqhd9ySRuUg4YWOlnwArDBLgAvDATw?=
 =?us-ascii?Q?5LXSmcEYJYoET1nISmdG/oCWeUugjiRJ8upKKGt4952kFkqeYJGVJN/CyJOP?=
 =?us-ascii?Q?zFjZ7by0C4w2FiGS2v+IJb3YTp8cfsvXtBe+2WSn9a+qReuXelZt1vPZlEpl?=
 =?us-ascii?Q?zkDZD+hWa16UZQrfTDV42acgVb4RAQT1PIA2G4/DIdv9hXd6doEVXUedCE91?=
 =?us-ascii?Q?nS19Hn4MSXTKTG3xOHNUOYXOS6N6R7cEm4JrrWy6mWQKoDvA8yzNdAF/hFiK?=
 =?us-ascii?Q?pAyEAe+KTnOel+OKf16CVK60/XEcY5EnjMcujngL4G+aYcp3lKW5Z/mQ+3oh?=
 =?us-ascii?Q?W9eapDIkeWzYFsZuZvB03YrukW8a3oM=3D?=
X-Exchange-RoutingPolicyChecked: WvwJIJygeEwGtOcbmNVA+cDa/mJn6DSkXFZRwKJtipq5XNgPIO+/4Jnr2l0wye0k3YdQA/Gr4bSpZjMUmKgc95MPkwrzf2etjm5n1I5gqhK5A1K/bbOMyG/Fv1dEl1pp77e/8WkmeFnGVii8n+49yXWn+RGXRR/I5Sa+Fo71obFwOqSh3Tfv6po7ADZ0xqmp3EBvV3RxgJ3fkb9cIpeoas4+eHFEE0hj+QYtyeDge99HBvfO9kPu1lr9S9K6UdJDn+5fo1vjpsDGdEf0BUuxm8pW0qA4PvzUYrNe1Hzhkq0ARvu73HNRdz41YiA/RVO5ZCE61JANdAmDLrJjDN7ziw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4474454-b612-4400-5309-08df554d4bd9
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:18.5712 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SZlxFriRShNnDLERbMq3DX6ODk3n9ognLrbSKOSV89i1S3v1arHeGdFXKDCh4PVAHgl6syiZs6UhN27j4qyoOL3M/v/AIUaKuf249QactvI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXxAJ9NWypsrW9
 Jgx9f2FsMrRHP8Bs8oYwpaDVbo/OUh1b4BUj/3loNEQqvb7lm7E6sBuqCOJyu6VFdWpjq/icK6Q
 ZUOtFpQqUYbntQ/LnLP6r0u18KxMbC0=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b183895 cx=c_pps
 a=1IaZlVIhgsmdv03QAtF1KQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=GRpKNUq0jMqIA7Fo8aAA:9
X-Proofpoint-GUID: K-vZ75aFVvYA9FmWxsNBt03sPFFiB4aK
X-Proofpoint-ORIG-GUID: K-vZ75aFVvYA9FmWxsNBt03sPFFiB4aK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX6LvGR4F4wTog
 RR3P8IZES0czI2UBpvUrLDeuTt+/9KsLJEGu8SOevofsN8n+tcDRnAs3Lrs69Mc/RT2TsZH0/IL
 t/L/ueMkAZZDnmPp/pvNcd3qPMZtydnOnZRjLLt+akrXB6jHcEtJbHqqlJiUr0FujQRVCuCtxt1
 Wx/zO8OVMoZQ3pe5C5k89Y8zYoOdmh3GBGDjgWqT2BTwZhpORTouBE0alhJV5FMktcrnkecsIEu
 mVRscD/I4/KYyOdG8nZzdTllrquBJqoadqhyg26RCrPyTKQkeecf0PxVcPIojYSthwl2llQ6kfr
 eiWrCFNVQSiuN2etJDv3QKz4ROtdLYu7Pe/hHD+IpAjrBo3lULHd+dVG0a/xXJn4+gbtBJmOKQh
 4REgVOWY0/Vj85rqQtXS9s2v4YZ6hFmIbykB0S/AFQG0d/P85noIIjBzw16xj0gqGI9i5tpYhdR
 FQ16AziG/QWXW6JdzrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 52 +++++++++++++++++++++++------------------------
 1 file changed, 26 insertions(+), 26 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 201f3dedac..d35b566add 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -83,19 +83,19 @@ static uint8_t pca95xx_led_pin_get_config(PCA95xxState *s, int pin)
 }
 
 /* Return INPUT status (bit #N belongs to GPIO #N) */
-static uint16_t pca955x_pins_get_status(PCA95xxState *s)
+static uint16_t pca95xx_pins_get_status(PCA95xxState *s)
 {
     return (s->regs[PCA9552_INPUT1] << 8) | s->regs[PCA9552_INPUT0];
 }
 
-static void pca955x_display_pins_status(PCA95xxState *s,
+static void pca95xx_display_pins_status(PCA95xxState *s,
                                         uint16_t previous_pins_status)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     uint16_t pins_status, pins_changed;
     int i;
 
-    pins_status = pca955x_pins_get_status(s);
+    pins_status = pca95xx_pins_get_status(s);
     pins_changed = previous_pins_status ^ pins_status;
     if (!pins_changed) {
         return;
@@ -291,7 +291,7 @@ static void pca95xx_gpio_autoinc(PCA95xxState *s)
  * the GPIO variants only decode 3 bits (the command wraps into the 8-register
  * window).
  */
-static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
+static inline uint8_t pca95xx_cmd_reg(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
@@ -304,7 +304,7 @@ static uint8_t pca95xx_recv(I2CSlave *i2c)
     PCA95xxState *s = PCA95XX(i2c);
     uint8_t ret;
 
-    ret = pca95xx_read(s, pca955x_cmd_reg(s));
+    ret = pca95xx_read(s, pca95xx_cmd_reg(s));
     if (k->autoinc) {
         k->autoinc(s);
     }
@@ -322,7 +322,7 @@ static int pca95xx_send(I2CSlave *i2c, uint8_t data)
         s->pointer = data;
         s->len++;
     } else {
-        pca95xx_write(s, pca955x_cmd_reg(s), data);
+        pca95xx_write(s, pca95xx_cmd_reg(s), data);
         if (k->autoinc) {
             k->autoinc(s);
         }
@@ -358,15 +358,15 @@ static void pca95xx_led_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
 
     /* PCA9552: Update on LED selector register writes */
     if (reg >= PCA9552_LS0 && reg <= PCA9552_LS3) {
-        uint16_t pins_status = pca955x_pins_get_status(s);
+        uint16_t pins_status = pca95xx_pins_get_status(s);
         PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
         k->update_pin_input(s);
-        pca955x_display_pins_status(s, pins_status);
+        pca95xx_display_pins_status(s, pins_status);
     }
 }
 
-static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
+static void pca95xx_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -397,13 +397,13 @@ static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
  * Return an LED selector register value based on an existing one, with
  * the appropriate 2-bit state value set for the given LED number (0-3).
  */
-static inline uint8_t pca955x_ledsel(uint8_t oldval, int led_num, int state)
+static inline uint8_t pca95xx_ledsel(uint8_t oldval, int led_num, int state)
 {
         return (oldval & (~(0x3 << (led_num << 1)))) |
                 ((state & 0x3) << (led_num << 1));
 }
 
-static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
+static void pca95xx_set_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -437,11 +437,11 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
 
     reg = PCA9552_LS0 + led / 4;
     val = pca95xx_read(s, reg);
-    val = pca955x_ledsel(val, led % 4, state);
+    val = pca95xx_ledsel(val, led % 4, state);
     pca95xx_write(s, reg, val);
 }
 
-static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
+static void pca95xx_set_ext_state(PCA95xxState *s, int pin, int level);
 
 static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
 {
@@ -473,15 +473,15 @@ static void pca95xx_gpio_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
 
     /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
     if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
-        uint16_t pins_status = pca955x_pins_get_status(s);
+        uint16_t pins_status = pca95xx_pins_get_status(s);
         PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
         k->update_pin_input(s);
-        pca955x_display_pins_status(s, pins_status);
+        pca95xx_display_pins_status(s, pins_status);
     }
 }
 
-static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
+static void pca95xx_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -508,7 +508,7 @@ static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
     visit_type_str(v, name, (char **)&pin_state[state], errp);
 }
 
-static void pca955x_set_pin(Object *obj, Visitor *v, const char *name,
+static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -549,7 +549,7 @@ static void pca955x_set_pin(Object *obj, Visitor *v, const char *name,
         return;
     }
 
-    pca955x_set_ext_state(s, pin, state != PCA9552_PIN_LOW);
+    pca95xx_set_ext_state(s, pin, state != PCA9552_PIN_LOW);
 }
 
 static const VMStateDescription pca9552_vmstate = {
@@ -619,7 +619,7 @@ static void pca95xx_led_init(Object *obj)
         /* LED variant: expose the LED selector state as led%d. */
         name = g_strdup_printf("led%d", ix);
         object_property_add(obj, name, "str", &str_type_info,
-                            pca955x_get_led, pca955x_set_led, NULL, NULL);
+                            pca95xx_get_led, pca95xx_set_led, NULL, NULL);
         g_free(name);
     }
 }
@@ -635,30 +635,30 @@ static void pca95xx_gpio_init(Object *obj)
         /* GPIO variant: expose the pin logic level as pin%d. */
         name = g_strdup_printf("pin%d", ix);
         object_property_add(obj, name, "str", &str_type_info,
-                            pca955x_get_pin, pca955x_set_pin, NULL, NULL);
+                            pca95xx_get_pin, pca95xx_set_pin, NULL, NULL);
         g_free(name);
     }
 }
 
-static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level)
+static void pca95xx_set_ext_state(PCA95xxState *s, int pin, int level)
 {
     if (s->ext_state[pin] != level) {
-        uint16_t pins_status = pca955x_pins_get_status(s);
+        uint16_t pins_status = pca95xx_pins_get_status(s);
         PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
         s->ext_state[pin] = level;
         k->update_pin_input(s);
-        pca955x_display_pins_status(s, pins_status);
+        pca95xx_display_pins_status(s, pins_status);
     }
 }
 
-static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
+static void pca95xx_gpio_in_handler(void *opaque, int pin, int level)
 {
     PCA95xxState *s = PCA95XX(opaque);
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
 
     assert((pin >= 0) && (pin < k->pin_count));
-    pca955x_set_ext_state(s, pin, level);
+    pca95xx_set_ext_state(s, pin, level);
 }
 
 static void pca95xx_realize(DeviceState *dev, Error **errp)
@@ -671,7 +671,7 @@ static void pca95xx_realize(DeviceState *dev, Error **errp)
     }
 
     qdev_init_gpio_out(dev, s->gpio_out, k->pin_count);
-    qdev_init_gpio_in(dev, pca955x_gpio_in_handler, k->pin_count);
+    qdev_init_gpio_in(dev, pca95xx_gpio_in_handler, k->pin_count);
 }
 
 static const Property pca95xx_properties[] = {
-- 
2.43.0


