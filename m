Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D0B606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=TSmAT4eu;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=xCOEYLDt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYiG-0000al-GO; Fri, 18 Dec 2026 09:13:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYi2-0000UX-0q; Fri, 18 Dec 2026 09:13:23 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYhy-0007s8-6m; Fri, 18 Dec 2026 09:13:20 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfQRY3555870; Fri, 18 Dec 2026 06:12:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=HU5NrqrC2aaH4N8gqg/3n8z7eB4PphbHw83A4rko4
 4k=; b=TSmAT4eujttpaz0ZM/3Fbb5rDJallMyxaAGyHia/0JlqftFS9VRdD/+bV
 Y9vUeA0XRQeQA4BCJsaeMr3D3i0KFkUEqsn7MMn9Xc6dNWNwQEW5q/+kU+JUwUf9
 1g6ULkJ9oHRdRhXH26benNP0JaQxDPzjUnvyKepE4mTJSqHLQ614iixIJ9UiVpNS
 e8wCBlDLtDpDFwVyJ9cpkAugW0Yk03W8c5NMpkUVL6bjGucXgjn9Vl1jg6iuRlvP
 JL5CcL9WNu6BEdmhfBOGBdXzd9yhYNuqiYpc678w8yksJheR5U138m5XO+4ef3ZQ
 Xe63SdREz5rSb1i12kMO7xzJKVchw==
Received: from co1pr03cu002.outbound.protection.outlook.com
 (mail-westus2azon11020098.outbound.protection.outlook.com [52.101.46.98])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmckqkh35-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:12:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vWIi0ZN3mAsnzUVtiWI+/8mVhJA7LgA+vQE2s22C0MNZlraHVlMJVuo0SDNR4IxJEV9wLxC7/REMYPJHFVlo8YxNM3rTxYEz0Ek7nQZiwSTw9jnCYJi6Sd9Z24Rt3uLUVi/ASIi8NlTyuLxuA1irldTW41pbFnPrjFdDWmBNNs7O5yf84tnA80YbngTvxKSXoNV/ZEsJeZH9QwmSb9y9Du1+KebW/FAqjrfmieqJrPybYUmKJB3j2EHHfk8LGlYQ1W1qJ0/NN3V6HG8/xXtpCiwUGXie1Q1/e5ydmkfxOtGFeYdmBZ9avfNuvPn7qdG8E8zNqSUQ3iRM7CXgcJmFFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HU5NrqrC2aaH4N8gqg/3n8z7eB4PphbHw83A4rko44k=;
 b=YJ93mkLbGtK3u8TbZQPf6MK3n8RmhTDhU3Wp+C8pHXqlGrdb8yzHxZOot096W6RHnvDVinvYUh0kw2agyWZRQqh8MF+m/Q0K468AOSnM0ONhR9tqYIp6CEBR2voa6wW/gt7kDq/Sh+nlHJlxITMr6F/2bY35arwHMIeypmct8QlgjlHZPzrYBMJWXoUy4cVaSl7WLWZ4QjrB2T2RsWWjouXh33uW+Z5nlpa5I40tl3/j93SE/bdMQN4mBJNKzPgmf2EITxVtmfPO0orvPQvHDVv/TQPkc1h46XJ1okRT9TvfTfRumsC0ghkMCK8Xc8Lfc69u+WaSTCilY7iQv/Tncw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HU5NrqrC2aaH4N8gqg/3n8z7eB4PphbHw83A4rko44k=;
 b=xCOEYLDtvMvaVqBbSN2dk+78kpy5mWlmO4vkmnFXbj5ixOPWTOnOFMSNB1jlrtNovbTAmG8/HrdmrI9UoHwLlZjEmeKC7X6/EBoUUJQm3xx5HUQG++VPVUSzMVbrAmJn9zEIAiUFdOieuipmlphiy+ZMxdJtXBVBXDO68gUHDH7eA9GVzwHJHdTA+sU5SQNzzAtKiC4HYm/aaVnObHvIvFJbdVZpaWebG/lKINgMRvN/W75EvxCM7ktkt2Fl6Ntu9ezPZ3aCqEdqv6BsSNfB9T7bKa3GGVS8cINXn3FEOc9RYxVF2xEdovuWstraCuP7c08n1vWlZ0Y85B6Adb2hmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PH0PR02MB7415.namprd02.prod.outlook.com (2603:10b6:510:a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:12:54 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:12:54 +0000
Message-ID: <ff368950-f06c-498f-8954-da1c18ce42c1@nutanix.com>
Date: Fri, 18 Dec 2026 14:12:48 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 18/27] hw/gpio/pca9552.c: prepare
 pca95xx_pins_get_status() to accept lower pin counts
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-19-mark.caveayland@nutanix.com>
 <reevu.1796840255.535021000.40792.23@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.535021000.40792.23@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0159.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36c::12) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PH0PR02MB7415:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b42e7f4-eadb-45d4-bd91-08df5d110204
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|56012099006|6133799003|3023799007|18002099003|22082099003|261022105027099003|261022075727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261028144727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: wOOYTJFfpuuFbgCucfinFQHkrEPT9kSq4SyCrgeURJXJkjV+Hob0xVFs+gS0r5Jsg1Zjzors1AmEHXudbk3xZqiFwOqUZjsobJow5yp0NVXkZgmUXSbPGquLwxSzAZH5k1SQDUvDP+1OK0T6KSLPB7TT0RHzcIqVbEWrl6tQ2bdoUnI41i7hYoQIAhEpD5WQ9EA5zzHqVhYANG2uTU4U5uh9mLbZt5oefgFO0y8odK9ECOmSa4LlUqc5qXTyXNZTbxNOaEH3L1x69/OdBtZAOXh3BgmaHiwSQeJlBdjVcQ8TGwj0QfQfgak2+z1/Xo+i0Y3C90+kJpbAAIbHGeFbhjyMNT9/oC1d6+EVF4Oli5L57nHTjUMnxt5bka415GbbCpxbANRQr2Pi4IriKYDCYfgAkvG6DdTYowpuZpsEnsyOjIswNeGtk4OOHK6m4tqAxJj/Cde0EIP/WN4IAlcgnct5YOgefYbdfP7tCcZVrzfI/R83gb/onkF1qwNS7A21ZO67ZcZWQbEBFhFijnk9O9TXZQcGOpiLAoEJTsLcg+La24F7Gj2zTld69AtfjsL+OrsaLE46dgdhlPexroFAGx3usiTY3NnmVSR36+d6meHfqANV4apLOLQruZt5jzH8UjFBsmFaBh7PQ1vubarlWtAvluOB2VbzDOYB4p1BI6NXN0v/qdry7L/XQyg/VB1HoCbP7cQleUVNP4aZKIlMCzMW3PhErxUvmJT4Oo3vnKk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eUtYNlVEVHVvSjlBQnc5S3ZYNVhWcTZxeXNZL2pmNmo0RzlYZ0l1ZCtNUzFq?=
 =?utf-8?B?cUVtU29LMGt5aVBlMDc2YjNrRWxJOG9RaEI0TmRZRXc3RzMyckpSV0RMNk5Z?=
 =?utf-8?B?aTdKZFhISzNZU2tuMWRjVUpUcGlSU1JZOUwzSmYveUc4SUVybUd2V1JpVHBS?=
 =?utf-8?B?UWFpNmY1VnBkelhaM0hZTVd6aUUyeUtNSENxRW55dDBjUmozOVZyQTJpb1or?=
 =?utf-8?B?TnRVNXgyL1BVUnhsYmNsV29QUUlycmdDVUVtZ1JRdUZSQ1RPcVlTT0ZsMWxl?=
 =?utf-8?B?SzYycVVBU1lPWmpwckdMUWFQSmUxNEVibVFwNzdsODlNVlpyRldNNnV6Sjk4?=
 =?utf-8?B?Wm5CNy9Qa1NWU1J4cEFmQ2lSc0puT001Z2cvbEl6anVDRGRDcE9ydk1mZnBn?=
 =?utf-8?B?VldVenNjTDJWcEZUWTJ5ejlmKy94bE5aUi9iL2FJcWRGbllyMXBHSGJ2U21k?=
 =?utf-8?B?eWN4UUY0TUZyRERINTdVVjhqZmpNRzM2MnZxRERHclRsL2NhZVRxSG9uUThQ?=
 =?utf-8?B?MWR5TS9EYUhwQXprckE2RGtSeGlVUktTbVV6YTFjUGx3RHF3WnkwZUJDaStq?=
 =?utf-8?B?L2wzZitubkZKWUs5WVRGNnZ3Y29jcTluNXlxTXd2ejU4Z1FnT05ndFRkT1Bs?=
 =?utf-8?B?UWJwQ3BpdjNHL0VTN1FkWjV4OVFoN3g2ZkR6blRVUDlsTi95WVd5V05mSVVF?=
 =?utf-8?B?ZzI3WnN0K0s5V1BKbDVwcFc4UEdreVhSVzJxaThrRXFxeHhnbmo3QTJtNXMv?=
 =?utf-8?B?MWc1VEtKd01ldWdSZjE1MlBKdVZ0YTd6ejI0bG0yYi9POGxUS1lEVkoxM3FT?=
 =?utf-8?B?b3JJdVA5RGkvcTcwVUIyZ2dvN2JCeWtqVzVVSUQ5dlYyTHFNWHRHN3dkUTJJ?=
 =?utf-8?B?K3hOb1c2dFNIc0FyZXo1UjlxeEo5WHlaLzlaM05JMjM0NWpnKy9kVjkvYU9X?=
 =?utf-8?B?MERadUYwTXB0Vk1sTXpha1laVkE4NVNQL0RZSUdPWGx5M2JLNFVMZUdGVlRF?=
 =?utf-8?B?bDZsSVRlbFlWbDVZT1MyZnlnZDJLTVhCTHBaTGhDdUxYYk5rMndudlE2VFZH?=
 =?utf-8?B?Y2JaTmRtM1NiclpjV3VhNUMxWDhDWGpaQlZlS1htWW9ZeHEyaFd5VjFOTi9N?=
 =?utf-8?B?WUZQWUN0RCt6N0ltZ1ZvaWtPajkzMXAydGozblhnQ0c5SkJJeW9zU2FLaDRQ?=
 =?utf-8?B?Yko1NS93WU5pYnhwbGg1cmZqOFpDcUZubkUrNWhCTDQyYzMzczlwS2hId2RS?=
 =?utf-8?B?UEt3VVhVVGpJYWZSaUgvZkRqcjRVRGVWOHhSTTVVRU5mUE4ySS9hbnZQd1pT?=
 =?utf-8?B?QlJRWDVOK0ttMnpUcFF0cXUyL0VKY3g5a0cxRG8yUEJTVXMxb3UyVlZDQzVU?=
 =?utf-8?B?aDk1dnNNaVZ5L29NTFV4OGNhbDVUZUZxY1FlUUxZeTZzVExvTDJOdkxvdFBz?=
 =?utf-8?B?YTNoLzlNWDFQclFVbXdCc3pGbE0vaUZLVTZSWExVZEVIVXdMcy9mN0JhRS9h?=
 =?utf-8?B?bFNGRjFkSFF1UDE3dm1DMnBrMHA1cHc0aGRrelRMaGhIR2RKK0drRm94TnJR?=
 =?utf-8?B?aGllUVFIOGYreFpHcTR2TlIyTklLR1VWTlp3ZUlCaTBNMXg0aDZpTUpjVkUz?=
 =?utf-8?B?WWFHZGJKSmtodmhYVjZOaEZnTnVzVis2T2EvTGVnd3d0b0w5Y3R5SUd5aHpr?=
 =?utf-8?B?czdPeVJORXBqZU1HSzVMMm1UdVE1SGczSEhMbVZPZjVzWnFYbDBnZmhvdDI4?=
 =?utf-8?B?M0gvb2FIUmh0ZUlGODdxQ2xaNC9GS24reFkvM2MxZm5NdnJ6MUwzV0tkMm1O?=
 =?utf-8?B?Mkk4SnpOeHYyVU5BOU5XQmhMNHhkU2orZFhXL2F4VitRaitXVmhOZG5HczRh?=
 =?utf-8?B?ZERnb2dXVUtrU0ZuQzFBV2hmbzhvcjZXbjdLTkowSnJpUjRJL2c4S1ZtNEc4?=
 =?utf-8?B?VDNvLzg1VzkvNlJmZW5JRVVzQnJ5b0NHdVJuM3JTQk1kTEowdzdzMGRWOVFX?=
 =?utf-8?B?MjBSdnREc1lnc2NlS21HVjlQU3hwNjFXUEh6R0N6V1FNaWVpU0p1ZGdKeVlL?=
 =?utf-8?B?U0IvQzRtVzh6NnhtN0RrOU5DSUdzRFdqTE43STNlODVUWkZQY09MR0xwbGtr?=
 =?utf-8?B?MlFNMkdPY21MSlV0U3Z6UUtwNkFUcE9JQmIzOVhSUlhPR1UrVDdJY1pOWW5Y?=
 =?utf-8?B?dUF3NFpVaTBDWDdWYmRwTzhXNEJLa0VBTkZ3TUwwOTVqd0FEMjJJdlV3ZVV2?=
 =?utf-8?B?bjJZY2VCaTlyYUtIZHEzVnB2bzlWcUkvaWlFOTNrUmhDdEkyN3JTcWxqbkV4?=
 =?utf-8?B?REpJQUl6Z3hEaTR3SWFBUDk0K1BzUEdQKzNnRXJCMHFLZ2ozYVRQWTZlbGlu?=
 =?utf-8?Q?wE1GdzZBvf9TgvGY=3D?=
X-Exchange-RoutingPolicyChecked: EUfyY9Uz9uL8mCgeZHeWoF5EAwGJ/Szfvh526IeV6IMHW2EqiWDKdU38GRG2IXhEseZFtvg/B1gRJc0aO00+6a1GWenbSZLVSUAIV/lSXXao8HitYfmuSKjwfmQJBnluYHSaLQQ6DnP8AE4jcQfyIWcUOgU+HKclgO2DYjy9UC/+9RT33Rdw3wl6dOhESXgMtaSoyD/5ER9Mhk3tWj9QxJBkcEkHnSFOraJhb/gtTLqN2rGyJHStlJRX6PR6tnc9q9/dE95lPYj+BtGIAhovM+R5Lx3Q0MOdrZlQHCACjxu0CMj1XYVrkkT9ajlJFAFgcPdW5h1/7edGEfbc9fAVxw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b42e7f4-eadb-45d4-bd91-08df5d110204
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:12:54.1604 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xxxAvUp41n02VjAnVlPkdKBjg2SflBao9QyPABdhzpig0LEzufMSTjdE/+Y+ggb8NfaW8VjhOaiJqZykWMbjQPgfUzjayS4tQ1acVtA9nps=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7415
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXy//otTIHaYVs
 fF9SUxg8typ7m72cCvwBIshaMAclP6NcLTKcNs9oznj0wSyWjBO2gPyk0xG/4Yi6Stoa5Bbqfn6
 TA3MdiE+6VgSLASuwPDYNQJILG9Qotg=
X-Authority-Analysis: v=2.4 cv=Vvi2kO2n c=1 sm=1 tr=0 ts=6b253f68 cx=c_pps
 a=jzpQLMhUvwWo5cn4Ul+sFQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=qjs6k7gT4XwnnbZTNBwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 2JiHA9OB29aDoc554A5M8ZTdks3_YBev
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX6YBOUOg4pPVY
 z2I+UbcSOc2xowPUGdu5iURHJtHWLVNyBTmLNjytegP0XYYGMNo2RiYxXmyPnuSffjZ6JlDeR4W
 Cu/4SNqqYC35ChCLHs2Gevoj/Nnso3Rc+sXOkV78JSbewyIPP+i7AV/iGcMLnc3n+G3IJ8HYf2U
 knhIEVnNrU95F8BSmVGX6wlSzImXcLD969ZR5jY/KdUEJq+tgVoDSZatE0BvyMCqFuI5AbQEgKI
 R26oZtImcq/fhMzJc/F9U4O2GjnHLqX7atF3Pe1x2ESCVSyoF9EQZugEQV1uf1ZiLstcVpmPHjK
 1fPipe41xqdrfvnshHeAa+6rymBPUavcmqT/ybdvMyQegVtow+2vb5VlcaOL033HsE8UlkY++3S
 1xvkuPZMLtr6UT5iKrVxWqJfhAUIMyNEPs20ksh821cxHjdZbyNZmymWOHz6UtUcoegytfhvivL
 mFQLjkPd+bYYKA/8jiA==
X-Proofpoint-GUID: 2JiHA9OB29aDoc554A5M8ZTdks3_YBev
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

> On Tue, 8 Dec 2026 17:00:15 +0000, Mark Cave-Ayland wrote:
>> The function is currently hardcoded to assume 16 GPIO input pins across 2 8-bit
>> registers, but this will change in future. Introduce the supporting functions
>> pca95xx_get_regs_stride() and pca95xx_get_regs_offset() for use here and soon
>> in other places.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca9552_regs.h
>> index 5a6bb03396..01636937ab 100644
>> --- a/include/hw/gpio/pca9552_regs.h
>> +++ b/include/hw/gpio/pca9552_regs.h
>> @@ -9,6 +9,13 @@
>>   #ifndef PCA9552_REGS_H
>>   #define PCA9552_REGS_H
>>   
>> +typedef enum {
>> +    PCA95XX_INPUT0 = 0,
>> +    PCA95XX_OUTPUT0 = 1,
>> +    PCA95XX_POLARITY0 = 2,
>> +    PCA95XX_CONFIG0 = 3,
>> +} PCA95XXReg;
>> +
> 
> I'm not sure I understand why PCA95XX registers are defined as an enum,
> whereas other registers are defined as #define'd constants.

Here the enum is to allow pca95xx_get_regs_offset() to return the base 
register for each of the registers above, as opposed to passing around 
another set of constants which could potentially be confused with the 
offset in the regs array.

>> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
>> index 1d8fa73b9e..f1dc7ac9a1 100644
>> --- a/hw/gpio/pca9552.c
>> +++ b/hw/gpio/pca9552.c
>> @@ -82,10 +82,34 @@ static uint8_t pca95xx_led_pin_get_config(PCA95xxState *s, int pin)
>>       return extract32(s->regs[reg], shift, 2);
>>   }
>>   
>> +/* Return the stride in bytes for each register */
>> +static uint8_t pca95xx_get_regs_stride(PCA95xxState *s)
> 
> pca95xx_get_regs_stride computes a constant for a class constant;
> however, it is called many times in the next patches, and it relies on
> PCA95XX_GET_CLASS(). I think we could save useless CPU calls by
> computing this at init or realize time.
> 
> Moreover, that would make pca95xx_get_regs_offset a very short static
> inline function, as it is also called so many times later.

This should be improved in v2.

>> +{
>> +    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
>> +
>> +    return (k->pin_count + 7) / 8;
>> +}
>> +
>> +/* Return the offset of PCA95XXReg in regs */
>> +static uint8_t pca95xx_get_regs_offset(PCA95xxState *s, PCA95XXReg reg)
>> +{
>> +    return reg << (pca95xx_get_regs_stride(s) - 1);
> 
> nit: reg * pca95xx_get_ref_stride() would work for any pin_count, not
> only for pin_count<=16.

I've updated this in v2.

>>   /* Return INPUT status (bit #N belongs to GPIO #N) */
>>   static uint16_t pca95xx_pins_get_status(PCA95xxState *s)
>>   {
>> -    return (s->regs[PCA9552_INPUT1] << 8) | s->regs[PCA9552_INPUT0];
>> +    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
>> +    uint16_t val = 0;
> 
> Side note: I think the realize() function should use a g_assert to
> validate 0 < pin_count <= 16, as several locations in the code hardcode
> 16 bits as the hard limit. It might be useful to consider using 64-bit
> bitmap type rather than 16, as compatible I2C GPIO expanders are
> supporting 24- or 40-pin versions, and we might add them at some point.

Agreed. Adding the assert() will indicate that the code needs to be 
checked, however I'd expect other devices to be fairly easy to implement 
on top of this series.

>> +    int i;
>> +
>> +    for (i = 0; i <= (k->pin_count - 1) / 8; i++) {
> 
> nit: This is i < pca95xx_get_regs_stride(s).
> 
>> +        uint8_t reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) + i;
>> +        val <<= 8;
> 
> This seems to reverse the byte order compared with the old code. With 16
> pins, i=0 loads INPUT0 and then shifts it into the high byte, so the
> result is (INPUT0 << 8) | INPUT1 instead of (INPUT1 << 8) | INPUT0. That
> breaks the "bit #N belongs to GPIO #N" rule.

Ooops, yes. This should now be fixed in v2.

> Side note: I think some new unit tests are required to better validate
> 16-bit support.
Agreed.


ATB,

Mark.


