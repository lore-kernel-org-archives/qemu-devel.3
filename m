Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C81606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=dqcf5itj;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=GmRVMNPH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYd1-0002gn-8E; Fri, 18 Dec 2026 09:08:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYcr-0002f4-Hw; Fri, 18 Dec 2026 09:08:01 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYco-00077v-OA; Fri, 18 Dec 2026 09:08:01 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfZ16884020; Fri, 18 Dec 2026 06:07:39 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=VKeLxAz7Akax6mgwtL2K2SMKHvkXgJrkUUfGpdh1D
 W8=; b=dqcf5itj4uQ67fK03/uIMtohVI1bFoGm4/VYSV4xf6RV90ewERjcy30FW
 nl90L+T+PjLCHfpkRIbQY0eK2QsG014xY9Szwb0G1iFtpj66HnQMJcgOF11+qAhm
 cIUT7E4lFXC3tKBBIQTFMYU7mvQpol1rQyNh1znSx+RSw9DGc/2JjpL1levk5bKe
 w2EC8ySXNsumcmRtLdWOwbQAJ9q0CQyFtkPNqDdylGGVd3XKwJCC4hxYGPdpQg8i
 uIrRKzxdYkoD8q3QjDX27NGl8VQ7FTwdcYM2MgGyRcDJ3Zq94r4nt809qn37k2fo
 VldFQ7bT9Fke1Vd9cXI8/dVpZcfgw==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022138.outbound.protection.outlook.com [52.101.53.138])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn1bfrjv4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:07:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BgK3bq1/Um2XaaDXz+LIuEROwuAev4820SVEUZEbiryw2EtfYFohmjdniulgvjt34p/Dnec31M/kc/L3bPLCLb2wJkX0/YlVUwbFyTxjU3piRAe3KRrY8MsCu8byAnkzBDsaVbmWSznXkcGRohQZgtUGLBhlAXp1S+NqhnKI4UfkrlPesdwlZdV4h1hzEddfOgyLSC6xZinBYgqz+cbObnOfXErrriRNJ2e79O1rgnE48al85ccNpgpIPPwBM9/Xn8ZNpFIEYLr3UnvR65YQibi35nJubolXKnBMtqc1aJB4LldgLBaXY3RSjM0ApGFkt9Li/1vmYWg9Pphd1Fg4sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VKeLxAz7Akax6mgwtL2K2SMKHvkXgJrkUUfGpdh1DW8=;
 b=Lh/TOg5xx1sRLqYJnbGx6+lJFZhco7x2wvKwNJyXsZxdoot2FsacEtO5EFc5SKtKWXfYDu31bhVbePKvpxdcFbWWTGDoeziOXXuRP48Z/ejR9fzL/7mq3HbXjZEtZH7HGcafq48tdrXi91tVrguCzUC4XtP04RuS0ldCfYGsaNZFgdAo3H35W+nw7vK4BSgBid3ARj12DKC4xtR9Bf7JH5B67MUhVlRWbZOTFu209NI9RYOjbfQpk8HRtw3NeCzU4TprNsBlIV77Pak4ymXc/qkcWj+aXGgcKlA9K7ClAo4oqMV0pZd5MQoUx/rGOm5iq33GnJ1vNo8lyfjCOxTa7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VKeLxAz7Akax6mgwtL2K2SMKHvkXgJrkUUfGpdh1DW8=;
 b=GmRVMNPH4WZGvKCJGq1B4JmBqNzcsJqO7zxWYxkqdcVU4SMqKin0ZJhaCrjMJ2jPJ63lEe5xs35LUi6iwoHOGD9/tgY2y4QecIWkAztFaYipllVJfJKNCrHsw935ck/wRgpXdcNdzUmhAURAykFanz0M3gDIYqPWMxcWitTZb1RPFb5SxlZkovIXWO27mPqohkzPD2WGhtRcG0Ru5xxcnHk1lMSU98SY3dH8U8VUSP7UE0n8bEH5AnuIQ6rTSMMqoE1dA+IE61QNX1UC/hNZGrwTGoIr8WqZtXNhR2PXd64EboOq4y5tnnWwCjAxN785BC9ZSmk654Kv6swijtiidA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PH0PR02MB7415.namprd02.prod.outlook.com (2603:10b6:510:a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:07:32 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:07:32 +0000
Message-ID: <403e173d-7562-4d1b-91a8-6e19f1bbe71a@nutanix.com>
Date: Fri, 18 Dec 2026 14:07:26 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 20/27] hw/gpio/pca9552.c: prepare pca95xx_gpio_{read,
 write}_reg() to accept lower pin counts
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-21-mark.caveayland@nutanix.com>
 <reevu.1796840255.535372000.40792.25@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.535372000.40792.25@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PR3PR09CA0008.eurprd09.prod.outlook.com
 (2603:10a6:102:b7::13) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PH0PR02MB7415:EE_
X-MS-Office365-Filtering-Correlation-Id: 38a5be71-b94b-4e8b-9bc7-08df5d104204
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|56012099006|6133799003|3023799007|18002099003|22082099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: jCMfz0U6Eh/YByGpp4Db1WJd1vzJkULGbbQC52dpX+uED55IHXXq30W6geNURqUtXio+oMnWN9iPHIvpk5kUOU205Bc80myTXtpFiYuGD86vd0q6UzUf6KnHFUwQeOcIKFar+MtVNkqUDmaTMyXIKti+rZVBd0spfy6sVNhUV85INcnYS1wwf3JEK6qpHk20S65f/WXRKv9Fu3cM4aQRSO+cRJq343Y8U4U1dev2qntrvbb1COyqWFVLTTRyBhb941tsj5cYcNyXTeE4RolUpEDHGbECq4zn8IhFVpIXZVj4bwEkpgWSoj4kuI7fqrAulyonwjZBaoAc8FZ9YdUMFvngFBqbCD3SyiwkDTpBtI3gjuYQewX2fOq8Nw6pZMB5uUyCwvVTNRRTFxAD4X4jNVE+d+d+VKxDkI7I+OsDLVgsd5FuN7OqfemL0lJk6OGoySTRnyjUC2/BOJpbQeoXfChQOhZ9Z+MYsjMJHYgzYVzgdl81Tb4ion+tKWya5MObQPG8oADmUH4UslK/ReVpDPcKOQuKLgBIzpfiJ/eMUDZjhBlWyJ8M+iLU2DzIrx71xzJpT1t/ZWwftHM84WaADdJ+JfamWd1n7I2UEcXPl0h6WKkfIFkz+BJDl/akuHA1EG9QQcjzEoQLBZ7F56M2KHtjBKZ9ObhMvyZMhqCC5D3oLYTES8Cdf+ZDpcnulx1eU29edcJpRZhz6THJSHHj5hJrnVWvEAUELBcQ7RetnaM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NkdDL2QrUXljZ3hOOTM4QXJ0WmRCU1EvN01kMkxwQTVsRXcrUjNwek9aelN3?=
 =?utf-8?B?NFlCT0wwKzZpUmpoTUJlcU81Rm13cTZ2RzQraFV0V2FaL3FjUXFNakRKMUFY?=
 =?utf-8?B?ZURPS0o3S3ZqVlJVZnp1M1d5dytwbU1iN2JpT0xIMWJ4UzNFcTNXNTZxd095?=
 =?utf-8?B?T1JTZXd6NVNSa1FoWjJaMkRNRng1RGhwZGsyVy95aHlISm1ISlpyWWt6YUsz?=
 =?utf-8?B?OFc0SlZrekVhY2NzL0IvSlVuS21NMzNGREJEVzBKeGNrNmQ3ZkJCSWlTemUv?=
 =?utf-8?B?cEpUakwwMmk0MFZIM3hHc3B6RkpSTUVINmQ1MEF5R0RZQUl2UkliT1JneVY0?=
 =?utf-8?B?RXlNb1RxSWY1Y2RqSkNTY2s0eUQrVWxnKzhoNTNmaXdEL0tDYTZnTlZhTW96?=
 =?utf-8?B?RjBqUGdKcUJoRDhzU01BZHM4bmZ4NGlYMXVhcmFmVFFiTmxEdlZpUGVZZFZm?=
 =?utf-8?B?ODVaaW0wcG9aU0pPL1RlUE9ac2Jkb1hkdDAwb2h5Q1YvallWZDJnbUxITWUx?=
 =?utf-8?B?U3grK3lwWURWMVVnVHJmNUx1NTA4aUpWRjJFa25HdnZyMlJsZEZwOVhjWUJn?=
 =?utf-8?B?SDJoWkZoc1FXbmVZNUVNYm9UaW1td3VpWjRKN3k1RE5zY2tWeUpIS0ZMdGw0?=
 =?utf-8?B?dHdUcjRGQUxBcU5NQTlWUTVWUFNraGo5NFJzSEYxQlJEVkR5QzduSVd2blpF?=
 =?utf-8?B?TUFXQTNGRXhXR0FrU1pxTjZVaVRhckR3SkkvbEFVY0hsenlqQmFBclEybWZM?=
 =?utf-8?B?dlU0d0ovQVZKWVpFR3BRQ25KeE9Cd2tEMUhFTlI5VlhmNmZLUGRJcmo0M1c2?=
 =?utf-8?B?M3hzR29vMFIreDNRM1ZLNkdJQ2hXNHQrelgxSEZvOThsUHkzQVNQRSttbDBG?=
 =?utf-8?B?eHZIbkZkT2JGUytXc1NpeTJ3QlBLcytYTlQ4eHJVclNPa0lIRXUwQ1dlU1F0?=
 =?utf-8?B?anUxT2JxNXNKbnRPL004RTVheDd3d3JUaW5FNjYxY0cxTzh1ZCt1d1BZTGQr?=
 =?utf-8?B?bTNxNjE5NEYwTFVyak1ySlNhMjhua1lpQ053Nk84TTZaUEZFUEJkNzRISEtO?=
 =?utf-8?B?OTVwaEYwbFF6TzhVM2svdG9UcGR1d29JWExRNUs2Q3UvU2ZQSWtHWkQrVU1Z?=
 =?utf-8?B?M1paTXNUMnlKalcyeTg3SzloOUdKUGZzQnE4V1lKOCttSm5YYkVTZVNzRjRD?=
 =?utf-8?B?VXlRTi80Ykdlelp2R080STEza2RHTHBnMGx2NlNOREZYaGJHOEczenlOdWw2?=
 =?utf-8?B?WEZQNXJjQ1Q3a0x5MC9uWFlrNWRHbFFmdWplQmVXZk5EKzdsOVY4RVdvMEtn?=
 =?utf-8?B?dXlpMjJmL3puWENNb0FsdEVhSFhJOVc0VUFtd2p2ZXVrZkRLRE1Xdit3RkNQ?=
 =?utf-8?B?UGtLc01VdmQ3d0x3MkhOcGpZQXBPU2Y1U0JrS3VoakxqK04zaHpsOTMyQXRr?=
 =?utf-8?B?U3pXTCtiNnQ0RWZxVGxvaEx1Skt0cklibHd6bEZHNElRTTF1dERRSTI4Ym04?=
 =?utf-8?B?eCt5ZXFIOUxseS9vNFR5Nk1qRW1BTy9HR3R1VVFEVWhremh0dzBselZ5Q0lC?=
 =?utf-8?B?NEVzR1NnZkdiRGZCZEFnVEJzbG9WUkxJQUt2Q0Y4ejR1QmNpbkNXWkw0alFp?=
 =?utf-8?B?Z3R3c1lycVI5ZEp2Q0JWSHhpZC9EZWNsY2NEaHB1a1RGdWY5MDNVZy8wK1Ev?=
 =?utf-8?B?dXM0akMyZmFRV21kZGdjc2ZNKzg2MC9ERzAzM2VLbUMzM2crWDY1Y0VqRGsv?=
 =?utf-8?B?eU5zVTRJMVJsRUR2VjRYWEhSNlU2eVZsbXBqN2lRUzBPa1ZQSlc1ZXpOM2ZJ?=
 =?utf-8?B?bHNDeldjdXpsVmZpR2xqUnQzYkVYQUhKci9mRkxXZEEwaUlHUTlqQUJiam1z?=
 =?utf-8?B?M0NDVVpoOUVnRkMwZDRndS96ZXlCWUNFSW5aVHdoQVBwRk83YnUvNjl4U3lz?=
 =?utf-8?B?ZGl1NGthQ0NlRTIva3JrekxwL1V4UmFXc0dVS2NLb0NEckFLNXV3NFNsTnBv?=
 =?utf-8?B?RVBPaDI4RnliR3FBRVgvalMzUGNTR0RPQlZacFdvbjlhbDlRWHlTbnBjUHUz?=
 =?utf-8?B?eTBEeVFoMlhrR1VVNjIxWC9xcEY5T1I3K2hXVTlteURROXJ1RmZEeVVOUE1O?=
 =?utf-8?B?S2dGK2ljU1RGSFhoaGlSQnMvbzV0UWpscFRRY2VCR2N6MXBoVklOOHEraDc1?=
 =?utf-8?B?c1Q4NzByeHE1SktQWEZOQkdHNHR6cFRYenhpZitIM3pMYlI3dDBQVDhrK1F0?=
 =?utf-8?B?dWNwaU9ocWdPT0pRdThobWFURWpYN25nS2VTSGhDc1lYdmVjT2lPQ3dheEp6?=
 =?utf-8?B?VkhOTEdHL0NJeC83Znk3V0JYK0k2dlo3WnJYVHRISkZHVk1vZzVkRkx0ODVz?=
 =?utf-8?Q?J2ckZkRb9z1mvaVw=3D?=
X-Exchange-RoutingPolicyChecked: WUMAwCLyc3bsZatD/bfYSgplQ7Ht/fuwdcSidZ41in5qvkj0WKq3jv/+6ZIr/BWtRfS/xZWTa+5aurjpDOaQVTLiVcXtA0/RAuWK4ccNa9hDL7+L167+iszyq++klpHgkiTED50Xo7f1p+jcDy3LjClxhGWy4Nkot+1WqLvePn6ZtdwPRE/rUf5UDUAATGSLnWxE0phTtEIMjjWQTVzYSWr3xTGb31iGmKk+nWv2bBs0uZnk6ent6oqM2gG/bR43Iesk9Z0idgSZcaKSH31oi84ziluQdCIuJL4fk0Pq9Nkz98neGfuI2wWl3tneDF4s7Cw1MfPCjyl8myl2Qw3kMQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38a5be71-b94b-4e8b-9bc7-08df5d104204
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:07:32.1069 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rQgTf/p9vTjTcdYcnMpDVsOsqCDL2vI6Emezdnk4f7hSfJ34R+YtUoh/SwIyaZKP09YU3CeosjBjO3hRUdtDqhMTO2H0xrjhYOvNQ6FeKk4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7415
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1xBHTmENDL0l
 IduvjEoHOB4LKD0a4lhTmvrLDPH3tsjCTp0JXoD/Ds1uIX9Qjry7DKhFhSu5LPBbIYic2f+fl1J
 cCvSldLrFFB1+qDlmR3v7IuMAPyl8iBDPLCg4q5BxbFCo3GOWZW8CmqqNgESaQ0tMMD8PABfmTM
 B3r80A/Byt00XQHaaRkvivVFcHWfsttdjQyLgUAz8j4OhtweY3Ubfo2lJg9xuCcvw3lYnSgW4zl
 eM+sKjBjdQovxgL8WqX8Dqh201UUtmIDWMrHcnh7wyTp63+plFuwl9r7Fq4Rp4I4sbN+WT/gxGt
 y+N11z6ViqhI4qh8E2jzydxYs43Vz6z2F1oJ14ZwvyOoifnQTeCLMOJ5YiBhb9THU0EcnN8vcyn
 b43avkJubQ62U1cygplZ9iD9GASz0+d9mUXaq3gIZ1F8taUqTOw2KvDl5DrziPyLDC8bysAYKXN
 Ed8Vsz410kmqfamV1nw==
X-Proofpoint-GUID: ie9dNR9zCYxIr4yT5peHbZHzNjwVK97L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXwV4ECQD1TgtO
 ItAcnK5a4WbXjLveZ0V+7RicVnETChcQ2AKqAa0jB4BLAgUtXqAedDfQV1Xa/U1P1wvBRwTMx4O
 FppfschRQXBKPsAxt6KxzNo0oTO/k6k=
X-Authority-Analysis: v=2.4 cv=PugG/AM3 c=1 sm=1 tr=0 ts=6b253e27 cx=c_pps
 a=xT6463nTkSV8JPoIR211kA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=a5QCHlHSldfFogJTsoIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: ie9dNR9zCYxIr4yT5peHbZHzNjwVK97L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:17 +0000, Mark Cave-Ayland wrote:
>> The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
>> registers, but this will change in future.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index d6183d5f83..c40cc1502b 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -489,20 +493,30 @@ static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
>> [...]
>> +    uint8_t pin_mask;
>> +
>>       /* Handle read-only registers */
>> -    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
>> +    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_INPUT0) &&
> 
> nit: see previous comment earlier in this patch series about
> pca95xx_get_regs_offset()/pca95xx_get_regs_stride(), which are called
> many times.

This is now pre-calculated in v2 to avoid the repeated class lookups.

>>           return;
>>       }
>>   
>> +    /* Variants narrower than 8 bits ignore the unimplemented upper pins. */
>> +    pin_mask = (1 << k->pin_count) - 1;
> 
> This brings in new behaviour: data written to every register is now
> masked to pin_count bits. The commit message describes the patch only as
> converting fixed register numbers to offset/stride, so please mention
> this change there.

I've added this into the commit message.

> nit: pin_mask assignment might deserve an explicit cast (uint8_t). Note
> that there are 34-bit variants, in which case this syntax would not work
> either. For sure we do not support them now, but it seems to be
> error-prone / easy to miss the way it is written here.

I'm leaning towards adding an assert() to restrict the number of pins to 
less than 16, so at least it flags there is an issue.

>> +
>>       s->regs[reg] = data;
>>   
>>       /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
> 
> nit: no longer dedicated to PCA9535
> 
>> -    if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
>> +    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) &&
>> +            reg <= pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) +
> 
> Off by one. The last config register is CONFIG0 + stride - 1, so I think
> this needs to be '<', not '<='.

Fixed in v2.

> The patch adds data masking not mentioned here.

ATB,

Mark.


