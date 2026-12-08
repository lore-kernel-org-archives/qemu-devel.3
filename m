Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F30606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=y7WwUj6G;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=jZuVbs/e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxIr-0002Dz-Ay; Tue, 08 Dec 2026 10:40:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIU-00022q-UH; Tue, 08 Dec 2026 10:40:07 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIR-0003Lr-HT; Tue, 08 Dec 2026 10:40:06 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjogD168056; Tue, 8 Dec 2026 07:40:00 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=VPokY6XjVbi57CxsGrbxkph3F9oPM5cyDw2zegS8E
 to=; b=y7WwUj6G9Hld+h/nC8q5TKlZQfRApySpZIhUO9qoqlK+n8fVOS9vr9p53
 eze4xDHTtBdtVHO1AyTFSJomOhv6dKPVFXbwRjqggl2YlQvBa0i37Z/b4rjkQmUP
 Fk7+MVhJqdeWqESlq8BQU6ydprD60S5tv5o+OkGtWP56pKc919QJy09Uh+TUwez0
 LMtG9RYFBVslSfTMemqQPS2zWEoM6S75bG9VcQTwogWTr9oq6C6CEJYBWCJx9gtr
 Z46WnXIGiQPKtoq4ju1jOav153YkjEwRtYNBRp5CBJAxCJrmAVo8tOzZpoQWQAJo
 l3KfFWgxcQTsQdr9346rIzd1CtZhA==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-7
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:39:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gL2k1JwFLV66l3dEwDIQSdgnx3JU3AzeBIhZWR+Bs1P5EQ6vkQx30fXJoRv8YTaWFx5n4S2zU9KpEI57rXoUi7B1VJg75lelJKc13dkzU5i2lQfJEXIFrgOUr2uZk8jFaxmGGZSK5Pwo4DQQu8v+CSwx/KEXgCHAanHP7Uq6u1kzKYlStcrUCZLKskfriZV+v7NZi5P07FGjLgz4JHRvnwO9ccqWM2OkqPIsXNWdBNzhNRyLp8o2VsRURufbaNZAwU3EVAuZEm8NQ419gXP4/lYGlics0P5lIcfGQt5M9DP3tnVFq5EZ2nQ4bAy38niAzn5mezev50s8OYzBnPP/vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VPokY6XjVbi57CxsGrbxkph3F9oPM5cyDw2zegS8Eto=;
 b=XMFDMRwGim8Bgap1hCbIuRhxMqJ5jlbUZkaxdgjTN5Ra7xxaA9QhViV+1ih4h5SIATwBgjePvpH89zYLrC5O/xlZwbHsB326hyxL5X2ohd/XTeahU3/hzQOFVG+b6GFwpGCuB1mIILB1xZhgj0txQB8Rci86KevmSsA6Z0g/LegglESsZlwzXJXgSVvA1rRBPks3SijgAQxpZM4Yh/N/AcMkGG3v0iC4hWrFw2y4bFg0iTjbTduaKUYI4IPH7weLkwz9ex1zDr58T4FpnGZW3HASKFGI5FAX/f9ccilTsmxKxA6uBpvRaQgI420rtsyjCdiaK1hv8UUTa/nh2GxTVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VPokY6XjVbi57CxsGrbxkph3F9oPM5cyDw2zegS8Eto=;
 b=jZuVbs/e1kCCadKmCpyKE0j5VF5X4kt+0XEXHo0W8+xNyk2Dr6sDyBdCFlo0WSwuq4MGX4j9o14aBNaI0gEgyJytFZgtXtuw5AUJaBLHAdl6CvXot+LTkE27caRmZ99/i97EtOP3dGl89lQO0i28uTMkaBC/KkWxxv8VSb+n6Ay2TULFCf0bBQH8EwY+w1YrXOgmG1VO2ykMd0kN4PFySohyhl2zo/BXk0Re+1j7OgTJt7QDIEE9FmZ8hRsZvFx81FzabLzuTkzcBqJXQfVn6IO4TdrhsrZDzPQihzBZrN0xITKE/z13v4MKNWTS2ZHYkjmQEHz2wJBCFDCrQCpl9A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:57 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:57 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 06/21] target/arm: skip creating SYSREG_ properties for
 few ID registers
Date: Tue,  8 Dec 2026 15:39:21 +0000
Message-ID: <20261208153936.1773531-7-khushit.shah@nutanix.com>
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
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|DM6PR02MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: 17c428b4-0990-4740-1b3c-08df554182c7
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: W2gb1EXWtxU3AywhK+KxMcfCpoqD3wd8r6J0MIhXYlrEESxf95rXXa8bHvZy0o0yuAF9v1r8ulxTpA9qmVZobaT3vJjzILxi+BU9ypSvYxzNh9HlHwvrCWgu9YHuhshKeYdWEQhmIPYXmPa6bKokaKZ6sZhGHWvbib0JqBZR/FCerzNXssh8rO06iq/UZbzLKvKa0mgTKhMjjGSdTLDg3yjRdXnhPaSiXQUM06C9NQqASJ/V+8l/PLnCggoVyz97zMlh0yzM08BV/jaQ1qLapuADKGtkW8zqmCiJ0RE6Xn8+0+/SzjMiKZsgbASgdf5nCWKaj6q1epN+pMRRNGrWuvUj7vcx80Pd9ZP+AXQLsI8K10Pg6igoWw67KQvFsgbu0Sf+HcK3mKeqe5LCG+ElzMmRsE+H4Q42sDcAcmGYXZuW80gZMA35SsEmeenSAbtG6kpzGK5mBgD0OOqdaL0aPOq+rIM5+ueGoQrA8VxGs26udwyXqZDla9ORjybxuBNM/3nr8EUYmX6L29bQM+OtKtlPPxGm2jV1ACwnsC+PmKwDMrnRn4lXWkpJhbh2uxR3HgPLwUOPfkFDINz6UNpgFXfb87upK1Cq91DvACh+kGJHvroLlvohmm2dqWcnNs+ESGZxi6qDLWvpY31C1O0AXhRw493qxxJigl6fnIHayCc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?npRH20x+I1bIlsmoxQ54stbUFVhP9UpLruguo5jvHZX6kLHJzU8Q9jRzhykz?=
 =?us-ascii?Q?zwlICe1tLNLTIKeRdEy3/S828BeyjbPdA/3yVco3GLspwNR1BVBVZBmFWtyc?=
 =?us-ascii?Q?ZUwz99MSrOiRO50mFt8aioAwKoVaNtaOZwmaGSM4TIV0vIduMeAcNkiwjQEr?=
 =?us-ascii?Q?3kqbGbBBMLVf2xTeLZlYzm+JZP+VaZXIdi0X3jtzKtoUX/wVs5pZzRU32kDC?=
 =?us-ascii?Q?2XafsgmjGUvXjjZ5PU6psgPvYouj0IfLgDDgwwV3qJ+7AGnRvCNQNr+1bJzm?=
 =?us-ascii?Q?vk0uOovmQziXbqES5SeGAYba2K/2DI7pXc0GbylrlycFlIXvQSZbbZa8gtlS?=
 =?us-ascii?Q?9t+MIXl8fKPdVYCpvFiiHE4GY95BiSycwoQXvoBwC+1Q0w3jHz2CVTzesAX7?=
 =?us-ascii?Q?WNqJBAhx8GX+P2na462j9vCyleQTQRAyC/rp87aoS9agpqWjn9+fCP+MQyQq?=
 =?us-ascii?Q?8F7UjKI3VeCdkMn6MxxVY4wZZGQDcFUhvpJraYkR9PCWXNgAIEaxrzXvbrZD?=
 =?us-ascii?Q?q6gfQnm9QgmJBHBQcdH+gftVuv/oGW9UfFx3wwIJejYDyCqL1+Y+nqQw8SWd?=
 =?us-ascii?Q?WNlHLVSfTLrycc2Rre4nppJbQ1oqh6qWu3Xuv3SUl5RHA1lrnNMNFIopr2jy?=
 =?us-ascii?Q?GipJzt9omW5Ttx5pveUG/m37IeFZsEMuL8+ZrIJu3Tu4pKULviR4lC7d+Ju+?=
 =?us-ascii?Q?TB2d2qkV6+IlLQHP261RJ/+eIcM0Rw9nL2j3Vn0pPcg9rmUHCL7CCYe1ruue?=
 =?us-ascii?Q?w+xxEWM12ia24FaxwE7QgpeQgFIyvloydxpIOWf89//qDClprWTyMIfDiTgT?=
 =?us-ascii?Q?Tf99ofkagXTmp7S2jXALdRASN6gYlE5k6PlP+8it8IZsL5OHwP3hpdSTHtUL?=
 =?us-ascii?Q?IMvMHjNozgEdVCRDihUpmFPAMQpKcknnW0OlDGocdGfY1BrcklLz3869x5QY?=
 =?us-ascii?Q?nKlsLG0dNZxlhjhbhw8Ftvf+UoDsv8dRwHlSE98JcoB1EEaWAbS1gWGd+xae?=
 =?us-ascii?Q?9jLINV508nhc9y+oyJ3eTand9asPw7IfouWSDTF0mC9iLCRjInixiQoFnEK9?=
 =?us-ascii?Q?57Kvfy7Pn2hJ6Z+H3aw6/SqPX+Cye07W/ndzNPS+2YBRzoDqZqBM5k1thNpy?=
 =?us-ascii?Q?IimpNDl/X9paetBSQzoEy9I3ezPOk9offk9h7yKiR8LV4m4tPfQyC+TQfQgC?=
 =?us-ascii?Q?M2N+W0GZYt6dmHrnrhlcHHpQgBRrTa9w1/Jx4q5/RHFOiBFl/648L5yHyu3V?=
 =?us-ascii?Q?xv7W+HmFsTbeDHXQ5HDj+I0lAHX+29NvbvDCMi5TE0xJYn5ign9e0faCFU7K?=
 =?us-ascii?Q?FlmEtW26Ab3FUgiCKJYMIwElFKe584YrP0UCErnV99UiNv9MT4Yojn67O7Ro?=
 =?us-ascii?Q?H4tZRefVvMvqYZboPFUL1rWwlZKd446qNzfhlheU17KX9/HldxyCnbPeyZWi?=
 =?us-ascii?Q?kUXPKnlvxohskQ85kuqmb64OakxaCti9L9ZPDPSOv09mNktN8Rh1DgyQxQ4j?=
 =?us-ascii?Q?NKa899yldZQFnIfpOwsze+5QCJ1fdtRGUqVgFEQJML52epgNC+VwxumiuqIh?=
 =?us-ascii?Q?xcdzntm24+JLq3XDSFGWR5QLQ9BtXzjForrAezrBafxhI0g/h+LjMl3vZRzH?=
 =?us-ascii?Q?gww/2cVa+uCO8xJZJzwiT5XVDdoV/h3mJX3lsBD1BoncXhB2ibgHEut2zdEI?=
 =?us-ascii?Q?3w+1leYT2Gao7hiE+j8nVZgSmuBxmbQMbMlIYPb0Dv2IzgR2ff14eV/ldot4?=
 =?us-ascii?Q?BNNKXetDGoqVsJrKDcHE+WH1Hn+rfks=3D?=
X-Exchange-RoutingPolicyChecked: RqBG6J93IyfF8gJUknIZEBCgbKFK0pmdXzIzaB9yIIUWibU9XfzKKOvcQ9UUg5kzhGqQE7zRu428d45it/ojDHAh8aevs9h8D/Coz9o/FJ1gGqVKP7xvrVvm1JPgR0FpLv91cb5gve/VKNwl2M2/z7gQsoha3o0so/X7KwaW2Kh47pM2T8byNeXE1R6w46yKWJQHIeuTnAEdg8sKbnqCDcixTVZNv3MtY+Yno7DoLRkCt6nevf7oP3BanpyBVcdOC58SGAp1hTsI85M4XFh+k/EyHbPC8B74ZR2v2YZlzMZl/2h+gpiQCBFLc4+tH6vOt/Xz11UT8a+ld0jmdls+0Q==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17c428b4-0990-4740-1b3c-08df554182c7
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:56.6337 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DpspmwchSVxF49k0giqpt4lIyzZKykp7EvH5qg8dWdvrwt/GTr9ZulbXhSF7t0dTaGzEqRfraDPLZer0S5kYga1aPkbeHf5ujW+YdF2yF4E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX7yr4dv0ASSkd
 OiPUtXibf49gIqJveVy4e9xOPGDYG5fycJ93G8m2RSodo80AuODFx6v+xl4FPkN4r0XIcZwlJwb
 Z3u0ceYa+LsctdikjJxfmAWpSkJ8YPk=
X-Proofpoint-ORIG-GUID: 3qKuGpDp6p1pVm3oUVtDfSa6igeTf4MQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX6VOUANfGPhi0
 VE8P4gQCw3QB2KzMPP/JXda3c4NK0WIAOBwH8E+kGlyBMty5SrS6p7I6/YZsgBr/NwlCN7+aNIs
 Bkw6rtCnIiqe87HbYOLMTgg7NiuXkApQ2Ux75nFGy+sE5/CXb1x9RvVJVwgKAZReg09EcTRPTHh
 gP4tw3xniu1uOBaMJOqNH73UgEUNmlevWlnvEDMHwN7EK4D/922JugPi7CFMW8tU+UaIdWi5jFQ
 r5zXHz5z+KgCFmRuxRmJ/KvZCoA8bGfzjBoiukZz67Uwuj6qX5tt5SUzl0iVC+uUd29Hqc4dhSd
 eN1GER+pqD2tKPgvoHaJJtYxBL0U1kWi4JIIJHnIr90R16ankzAEcoFCnurdcejQ3cSDIDYRggK
 3sbbHARgxJbAMEZ9bNdjwIPNs2T4mLZetv0lvlHeXHg0ZSC1jU+cLTPFVHqYc8UN2WuTy/R1FVd
 ZiFuLvYPpbROif8bzcw==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824cf cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=3gnJLs8GaULCDpSXydkA:9
X-Proofpoint-GUID: 3qKuGpDp6p1pVm3oUVtDfSa6igeTf4MQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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

Few ID registers (and fields) should not be written back to KVM as
either KVM does not expose them, or KVM own's them, or QEMU does not
properly support them.

Those are:
  - SMIDR_EL1: KVM currently does not support SME and hence also does
    not expose this field to the userspace (no r/w).
  - GMID_EL1: KVM does not expose this field to the userspace. This is a
    genuine miss when MTE is enabled for the guest.
  - MPIDR_EL1: It is per vCPU register which KVM owns, let's not create
    a property for this.
  - AA64PFR0/PFR1.GIC: This is owned by gic-version property and we
    should not allow user to writing to it.
  - CLIDR/CCSDIRx_EL1: CCSIDRx is not correctly exposed today (no
    properties for DEMUX registers and the normal SET_ONE_REG path used;
    Let's not expose them till QEMU properly supports these regs)

DCZID_EL0 is an exception to these are it's not exposed but we can
verify if named CPU models (or user) sets the same value as host or not.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
---
 target/arm/cpu64.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index f09ad6308c..b473b0fe9e 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -835,6 +835,35 @@ static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
     return NULL;
 }
 
+/*
+ * List of ID registers and fields, which cannot/should not be written to
+ * KVM in normal scenario.
+ */
+static const char * const sysreg_prop_skiplist[] = {
+    "SMIDR_EL1", /* no KVM SME support; not exposed by KVM */
+    "CLIDR_EL1", /* no proper support in QEMU to expose cache ID regs */
+    "CCSIDR_EL1", /* ... */
+    "CCSIDR2_EL1", /* ... */
+    "GMID_EL1", /* not exposed by KVM; genuine miss when mte is enabled */
+    "MPIDR_EL1", /* per-vCPU instance */
+    "SYSREG_ID_AA64PFR0_EL1_GIC", /* owned by gic-version */
+    "SYSREG_ID_PFR1_EL1_GIC", /* ... */
+};
+
+static bool aarch64_sysreg_prop_skipped(const ARM64SysReg *reg,
+                                        const char *prop_name)
+{
+    for (int i = 0; i < ARRAY_SIZE(sysreg_prop_skiplist); i++) {
+        const char *entry = sysreg_prop_skiplist[i];
+
+        if ((reg->name && g_str_equal(entry, reg->name)) ||
+            g_str_equal(entry, prop_name)) {
+            return true;
+        }
+    }
+    return false;
+}
+
 /*
  * SYSREG properties that are known to map to vCPU init flags and should be
  * pre-applied or checked for consistency before vCPU is created.
@@ -1148,6 +1177,11 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
             prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
         }
 
+        if (aarch64_sysreg_prop_skipped(reg, prop_name)) {
+            g_free(prop_name);
+            continue;
+        }
+
         object_property_add(obj, prop_name, "uint64", &uint64_type_info,
                             get_sysreg_prop, set_sysreg_prop, NULL, field);
         trace_add_idreg_property(prop_name, lower, upper, field_writable_mask);
-- 
2.50.1 (Apple Git-155)


