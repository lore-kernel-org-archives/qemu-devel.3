Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6259606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=QjHUXflE;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=srxeuMHR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQWX-0002C5-7L; Fri, 04 Dec 2026 05:28:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xZQWU-0002A6-Qq
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:28:14 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xZQWS-000591-Ns
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:28:14 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B45GQ3X814161; Fri, 4 Dec 2026 02:28:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=mTVpCuT4hi9iJkfLV93bWVowH8Zj6x0IJPFxFFDlg
 8I=; b=QjHUXflEDlZ4VknC9Bzuj4WrOd5tQAEyT1nOSMGfgVikvKnhFHOJBMMlG
 lN0/z9YnPkrx67k11UOyEDN7EFvY28jf8hR9G2JJZadbbVl/1BoRFSr22qg7TmSK
 x/KI6624NSCiT9z2+PNUo5MPjjg7z33jBMb2/qDFwFV3VHYV6l2lx+eUUBQGfkxj
 ZNHDCllTkadctSkaqhBj9xpq0eW7sM0AT+9i/ImHKEbTMmsVUeiDVj4tiTX1zvqI
 sRGuwTRPdLkeJRoBBiYT76ghSMkvfE1+ZAn+uWsFi5TavF8B+eBdCK5OnDmQ61ve
 slgXIsKn68z91HNYK5SU8+T5X2k7g==
Received: from mw6pr02cu001.outbound.protection.outlook.com
 (mail-westus2azon11022091.outbound.protection.outlook.com [52.101.48.91])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jbq7p0rbq-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 04 Dec 2026 02:28:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ciXpGkb0KTeAUOZG2sAvvfJm81ZqoggBOxy6K3lf56EHyp+TO7cQpXdggSVPf/e2cNCQE6IIOyNWtJk12R2DxNnk9g++fMmCsPJdgl6F6muXqJUcHKaKdUhK/RAJ3+W1wsj8fBbQtvvxQU86eHRA1tWCxp90mLzZJCpl6J3OvBaIh0QlrFkmtR9/e5HEmLYKJl5NwKJnQugUEdjpaouBi5gpRQMORqiHw7HHPdligQczl7gNZYNqMJ1vVL+c9QlwzYHNRVR1FWCtH6JFg2LPQDVWDJLU8gsnZB/Mxpznq6by5W9yMGKHVWHRbFfMsryCWME93OREJZiU6m1bZpCIww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mTVpCuT4hi9iJkfLV93bWVowH8Zj6x0IJPFxFFDlg8I=;
 b=Rry1lty/l3v/kj9ThsQ+cTqM7kNWylbfvHYQHb+rfMrle7kGHRUPKXkacvwSolwqw8Ni7hs+FxibBTosV1ZIaoU6Y301p8BNLoS3yg29dAt5y4DokuQWJ7WSpLrngyDgbFqgul5nUe8iXi/0+LusG92knnsoc6JEzm3V4IgVu1fFlG4d2f0c3fyzqYqUiG3YYqBEuOvtPf0WYT+GkeeRytwX/K8jK5xlm8WQIbTkNZRFBXGtGujHJZS/NvESaNdDq1kolzjdeve3BfhWgypOO3AMDnJNx8n7Y/OLqewI7jyHg71K+rQzWTNWg5bB0UscbdfVjutLOuE7sE/UIqXuMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mTVpCuT4hi9iJkfLV93bWVowH8Zj6x0IJPFxFFDlg8I=;
 b=srxeuMHRA488upezX3PjXcGdRIlWpby/Bfq1cye9RzEfJs4ZauSvIyBAH+8AL0DDCRM0I8g/Af+lRlaQwuey8aimusKAeqjYuvAtii9Z4IAbdDN9Wf4+gGWzFHtfXF09szgwyqxiWC/oK6OJ6Phnpmrd0ppNrHqcM3We5T33v3hlVz/lRbA7Zt9V/4aAtSw5OI21edR+RB3kqGKhr8LfQmErvC4IoXtZQZ/YxGxOOh82Kl7EGLHNvIfPS6vA09F6+kGbLX6rD9WY1G6EdMxmz12ZdRhp/OIsEgS06r+DKtpOpsgdSjdXydNhBe8vuxvV/RWMB9GvpukZJrtER3cySw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by DSVPR02MB11914.namprd02.prod.outlook.com (2603:10b6:8:420::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:28:08 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:28:07 +0000
Message-ID: <46e18db4-00b4-4727-8daa-cdf27cf21197@nutanix.com>
Date: Fri, 4 Dec 2026 10:28:03 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio-user.rst: clarify handling of VFIO_USER_VERSION
 capabilities
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, john.levon@nutanix.com,
 thanos.makatos@nutanix.com, qemu-devel@nongnu.org
References: <20261116114947.3365480-1-mark.caveayland@nutanix.com>
 <1b4341c4-42f3-4401-b3be-c68aaa220421@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <1b4341c4-42f3-4401-b3be-c68aaa220421@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU7PR01CA0031.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::10) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|DSVPR02MB11914:EE_
X-MS-Office365-Filtering-Correlation-Id: 250e15bf-554b-4f37-1868-08df51f149a3
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: haqXScbiGWCCDV7oEoTVpWwZhzME4FlSc+bu0uuseNvkIiJCwC7/88QdVTZfgZS/GOxh/MCq8c9LA80jZv2phC35GFxwdusvf5F1yxRh+g2vJwFSDr6Mgrudv+RbHvwnauIzst153Ml3TTYtQh+kfwYliqSoH5bcn4Ner2ixO+dVZBiEEF/Vh2fthaZ+Bb2bBbkv8zhaZLzYbLVeTDoomQiNE5SMmDcNzpPt421so8z8RNCwNVDdsobOi96DSUia9574Z1BpkJJt3tga68XaQ2CYO5tisOn8n/BZNNL71YhjOSAUZwSwNOjOKVt+nxiqHkvq3xXYg00S06EbAvQNEurGLZ0TTi2hg96KILw+0rqNxYAKTTj62hkvz3SAzndxL7spOvTxROCKp5I7enrJtcI94vovbrKGE1VdqMSc3kxCRWKJ4+/Q2G2PXbOE5rvZkWneL9hm8sXTLu2A8G2xVhxKCF4UTiIJpUTh3TQhl+ohVYkq+3MAZDYjzfLwFVhYnOK3oHApJQN4vSrfQ9TpPzbDe3u/xFBepD1cpjm9peeRABuWCMuFFVa3CYFe7TzQP4imk5Rg2dfp5eMQOawu1guVIvpvfOYDEsWaJGZPuFKJrP/kg7d4xCmkep6Ps5oWuXfzZ12ayrqnwXgT9om2OX2+zy+f2e/JukyRxBgeYho=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dXFRUHAyM0dVb25KYXlRM052Ym4xWWlVQ3hpOGpNUzd6b0llQTh5Z3UzTC91?=
 =?utf-8?B?Q0hWZEhwUFdVQnU4RFM0OGw1dk4zalZKUWtlK0lJYTdoRzlMaVBYSmtVT0R5?=
 =?utf-8?B?WkRPRC9DWFNHL0ZXWG9VcVRXUXR2eTBmSUQ4U3dlT3pVeWtXZHNzK0U1S3l6?=
 =?utf-8?B?YTU5WlFzRFpSWWgyN245N2owRXZaN2hnSTZpN0MrRFQ1U0NrYXg4Vmx2ZHZE?=
 =?utf-8?B?UTFnRjRlclZ4SVluZG1JbXptcERLQ0hEM2FEM05mVHlPM2lzdlliQ3k2a2o1?=
 =?utf-8?B?WXIyb3ZvSCtYMnBYNmNkVmdzMEF1V0VtUTAwSlNGRGMxb0w4aXVzR29FRHBI?=
 =?utf-8?B?ZnM3ZHBndXhUVnpxYXJib0pZQjlzcFYyNSt0czBTQTdDcUpJUVVUVk5pNk1t?=
 =?utf-8?B?b3ZHZmo1WERyRlVxWEZHZ2dndjdJQ1NJU0NxK3BzQTdKcFJ5RlJKUUIxLzhD?=
 =?utf-8?B?MHhiYlFsZHFLTktnUGY3Zit6bXVBL0F5VitFRnRFUkJFNmZKdThKOWZabXc4?=
 =?utf-8?B?cDN5QVhMVXBORzh3SHRnTE15UndzYkdxTlcrelExL3dpd0tRUTB5NDBGSzFZ?=
 =?utf-8?B?SWw5S0JWTVZHUVRQeUhjaVE1V0RzU3B2Ym9pTXN5TnM4RnI1ekRiMkNQWktK?=
 =?utf-8?B?VGd1akR2dThvMHk4MjJhTS9FcnlwaitURGUvL2JRaTBYY3Rjd0FTeU1uVlhF?=
 =?utf-8?B?cmMzN0dSVy9uZVU4R2ZTSHBURlZwSUVjUU5ta3d6WjlienhnNUlnL1pwOXZu?=
 =?utf-8?B?blZ4Kzg4RkprQThFMXJIaVNrY2I3bzhaRmI5UkdTTTRnenBWSVdBczk5Rkh4?=
 =?utf-8?B?RDVBcFZUUExCaHNMQVU0WUx3cGVGQ0ViZGplUHFIUnlUVDYvTzV2RVRjbXl3?=
 =?utf-8?B?Y0pwUGRwQmU2eXR2K1ozRm1sY2NVajBWc3o3bmJMY2YxWThkZjZvRU44WXN5?=
 =?utf-8?B?aE9DNzE3TnNDUTdtSXpodnJROVV1WmFWdnhucE1zSW8zZUg5TFNjeCtQQ25v?=
 =?utf-8?B?UFN6TG8xdmRCdVZMWk0rRjc3UmwreEp3bk5NYlR4T1ZqcTZ2c1Y3MUF2ejJ3?=
 =?utf-8?B?ZFdKMWJDVm5ITHR4QSs2elYrZlo0MTFkLy9RMDJWeUF0UGZBOXdZcUJRNGZR?=
 =?utf-8?B?L2ZkOURFVnBCbFdYZkIxWnVaS0l1VHFnVWV5ZlJNSWhnZ2RYVVY3bEtBRzFn?=
 =?utf-8?B?VGljL1QvQVFlYTZTWWtFQmx3N2FWbldKaVlIWmJhcTB5UUhoUmZJSlF5cjV5?=
 =?utf-8?B?Q2xkVU1kR2hRNHcrSHQxcGJwOGpvV1dvWjlxK2VtQ3RXc0owME8yT0FicWFh?=
 =?utf-8?B?eVFGTHQ2dzg5SkhldFdEK0FmME9QdmFreGs2eGY3UExMQlZiSkU3OTJ4ZUkv?=
 =?utf-8?B?eHVUY1prZzZnMi9QaUhVb0JmZi9LRnpTNlQ3YzF0LzlaeDdpdUg1VXFueHlI?=
 =?utf-8?B?SDNVS01kbEI5UU5qUlVYV0ZSb04xdVNQZGN6UlNXSUlEMXJVb1ptaWdvNWh6?=
 =?utf-8?B?K1Jjc25aem40SWhoTk5aOVNXVXdGTkVyVjdKdmRVMi90cUNQeUI3VmkvZy9Y?=
 =?utf-8?B?SmdoWkhoQnd6akVJV0tYOS9hcEhsUFZhK2RNZ1c4ZlhPazdkTjJtTlZXRm5U?=
 =?utf-8?B?VTFnaDdTUWxmWXIyV0pqTTI2S2RVc3crQW0vRlNJV2t0SHhPa1NlMmtVN2R1?=
 =?utf-8?B?aVIvTTZWSkZEbzNrb1VSRWJMazBsbFp2WERPdFJvSXdla0ZYRzNKTUpQM0dS?=
 =?utf-8?B?K3ZKUWNCYkVDMDQraWl0UG90bFZYYTRqeUdBSEQ0MU82Wmw0WitOdGJXcStY?=
 =?utf-8?B?YnZ2elYyWXlrYVQ3L1llb29BSEZiaUJyNDVFdG9iU2Q2TkRNNGE0aFJEclNl?=
 =?utf-8?B?TVJIaFdDNFZIVDFYSG05Z0dpWXlBdHRTTC9DWjlwb2VqSFRJN09OY2wwTk9E?=
 =?utf-8?B?YjMzRUtiMTdyc2hpQ3F4S2FQSzRJUXc0bVFaZG5uVFg5UURKWmRtelowemd6?=
 =?utf-8?B?TWRiS25CWnJRUTRoWHBZSmhKY0UySlk3ZEt1Ykh1WFdxak5NRDV1SkJkQUd6?=
 =?utf-8?B?TG5CYkVJM0pQa1pPaHNqSEUxWFY1WlpuUVpkV3lKRWZFd3JHUU9ROG1menRx?=
 =?utf-8?B?V2s0Zk5HM1BmZlI0bmpRNXNuT2J0dW9SbWFoUFlSRVFhU2cyYXhHUkNyYUhJ?=
 =?utf-8?B?bno0VEQ5MXZZVW45OVByaHFPbGYrK3crdlBzYjYxdkF2bFdZSXplU0VyekZ0?=
 =?utf-8?B?My82UjVsTXJUU3M4bmdOMjBKbE0yK3dsRHlYVnVZUzBhWml5UHVHOUxmbVM0?=
 =?utf-8?B?S2M4ZGg0NlFnWmxsSWhtUTdKS1pJcGVUcTBtMXppUHhyN1JGL09LUjdqQ29y?=
 =?utf-8?Q?R+lXswpOF9qRDn70=3D?=
X-Exchange-RoutingPolicyChecked: asvHoFcjuwFi4GspdBApUe3yAEsSWfUgTVsBLqtIdApa+2P/yNVhB1HEUwvb/vOh+LokoL37B/bNuW0C1P7wFR6w1IiuvhZDhY1ilVXmnKqy7Yu7T2YSVygB1ol69I8n8E2sb+XXqmgcQFWnSfZdLvd9A14NEp3c3TAu1lCkZg38AZtAh1BxZI/2hIMjOTBlOTrJ/Ah6bCBWzTRPf1iWDdzKEc5hCSNAz/z7c/Xq/nakBafRXUpc3XgDxPrqPsV77CJtelKgeOk1/pQJed2C9BxVs8CW5A99wnOf8keX94LwZl947kMbUuO2RchgsjjCaAGsQd8xeucVF/wSS+cyrg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 250e15bf-554b-4f37-1868-08df51f149a3
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:28:07.6086 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XJ3nrNZCgMGzogznIaRHYhdF9vpNtPiuiUrnuftAWhJTjDtV/gG5O3Src1K0ADhhlGbJiddga4lHBBrfdzJ4TM+9aO80bvZoFZ2hmPOzKtQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR02MB11914
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MSBTYWx0ZWRfX4LIrgGLq3maS
 lX9xWDgmBKX+ggOZtAH3OsXW/7GthzvVeGVQkm7QcdVyk/ZsytEzkR34SKbjccNIzt8OXTLcKAL
 6JJE505QKVwKGC2UM20cy5XvaBqfsvA=
X-Proofpoint-GUID: ygJ6Q0noKgnLm9bgrOuKezJepI7TNXvp
X-Proofpoint-ORIG-GUID: ygJ6Q0noKgnLm9bgrOuKezJepI7TNXvp
X-Authority-Analysis: v=2.4 cv=HpbjiETS c=1 sm=1 tr=0 ts=6b1295ba cx=c_pps
 a=gqqRaR/JtIFMplGXl4YyTg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=64Cc0HZtAAAA:8 a=nDpipVs5U8xiFImKr1UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MSBTYWx0ZWRfXzn4nRb7NHWdv
 AmlmWRh6/uOCF5TQUkAaEWbvN1lS/JFR70ioFduh/Ouv8wU1cNpDCtRrpltAkCdJ0tTAH2uCfoO
 yxXJ7jlctfRs7OUooLm9u1A3TIbv/g/wGUIYvHJWLK/I31WOJ3Snvi+brdfuHU74yHbEZYnbIkp
 ct13KxJJw6SfBlQ7EhT7qE4A6HWiE6ISnKQVD2OYmOLk/YSDi+TkiRHdsyJQYM8uSEEC1os+zxZ
 w75DefZNmooNfN7STuV4HF/+KacOrRrGkDGrCXmNX87NC3x8jcctZNrfzZBLR4QrySrt+8mz0/0
 FzpD4iSuLa4S9LrTien1T3PahjDPYeSiQPwqwBCur6OLBAR2q4LJLNB2ENmgi1oDAM1b1WHD4ED
 VwpdM2T6Kbt+LkT7n1zx0bq0AMVCProtaP9K7KFb+jOVz6O1/k2TgiUeWiYLLcBp3UlVbvuRLZv
 VpFC1UZlu3Ld+9+ljgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04/12/2026 08:12, Cédric Le Goater wrote:

> Hello Mark,
> 
> On 11/16/26 12:48, Mark Cave-Ayland wrote:
>> The vfio-user protocol specification currently lists each individual 
>> capability
>> as being optional and provides an indication of the default value 
>> within the
>> description text.
>>
>> Clarify that all VFIO_USER_VERSION capabilities are optional 
>> (including if no
>> capabilities are provided in "version data") and move the default 
>> values to
>> their own separate column within the capabilities table to make them more
>> visible.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> ---
>>   docs/interop/vfio-user.rst | 61 +++++++++++++++++++-------------------
>>   1 file changed, 30 insertions(+), 31 deletions(-)
>>
> Is this version fine ? or is a v2 expected ?
> 
> Thanks,
> 
> C.

Hi Cédric,

My plan is to post a v2 soon: I'm just back from some PTO and we're 
discussing some more improvements internally.


ATB,

Mark.


