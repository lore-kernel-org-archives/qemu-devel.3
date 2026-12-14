Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94035606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=gnTn0cjl;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Gf1UxHB+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd9TH-0007HK-1o; Mon, 14 Dec 2026 12:04:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd9TD-0007FN-Pw
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:04:17 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd9TB-00024k-O3
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:04:15 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGCtjv2692978; Mon, 14 Dec 2026 09:04:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=jXL0b2SeRRxlN+moLcLtbCWtRyakgN3MKB6lrwGrC
 U0=; b=gnTn0cjlJjuTbShopxeiBhz129T08DXiDa1ZiaPv7TYHe7XaxFUJCXQ/B
 YxRyoamCwExNSC1cqWiTlTVu34YJ2bTvmTpnv2AchglaNb0ESDuVvoCm/txXzbpo
 79ec1KAF7F1eBCQWCz+5FYGQTHb5P5pMDc5aRjH/XirwJK3jYeUi8M6ZkMg36qwL
 KMd4+q4iDNhjd3CdBu/08xz49LdrurE3pIaotLLWYCEhU3mY+jTGoJthE4mCYUSF
 ggz4RlyiYnt5tCvnJhEXNPFcKAEDKHh+gWIwijdig+7qCJjhCm4EIF1KKXhdDqp5
 ZgfVnMHrzQ4BQs5ryh8UWbDtJw2ZQ==
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11020093.outbound.protection.outlook.com [52.101.61.93])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh67hkvy2-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 09:04:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UB0/YRMk5borDVWBO/wrS7V2ZHn2zXP6KznsXBVFAt7kBDB7qNfKNYaZxxwD8GkryuLt/KBYnRdOMUe+DALx36s+lfOycGIaOxj/Dej58jCZaoonuwQoIo1cbMuJfhP85rLGhh3Y53Uvz5aIG+4NgDTn/55Vsj3kMZlgOjwdcWyM/t69SBrc1uGNfKMhzNWM/JMWbmvclpj7GxGqpdMgh2Aek+sMJMEDTdxRwBh+XALxg6/kQAb43mqu8/NZKgqC+DU27BG+qaOFTjaqn0kYFUTUV3lr6MHSikuvLVWuOcGSo6Y9qoSvRw9s2EU8rX9WC1Fh5hcSW+xeCBcSNPUFpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jXL0b2SeRRxlN+moLcLtbCWtRyakgN3MKB6lrwGrCU0=;
 b=tWo9GiREuezsucrKUiBlEk6dnFHLSMe1oAQSAjA+AuHEvysA07SZibN3Gj/5Psow1kLjgCFW31wXC8ZRUr4AyEWQ5C0w2Vp3cv3sm/mvhH9MjdOYXaugUWexgE/wFG8s8VRM7gsJQRn3VhJEM98QPpPkkXYDFE3LkDcwKtBTgrnmLs2hzRsRNWx4vCUMgtazra+p4Vxomnp43OCocjq0QnC7AT3rE4jqg2dlX1hOaDCl6GhOz8NCnPp8ZeHLKqyayoqPxV4TDPezt4gsWGAAmx/GgyrsGx+YzxRbgea4Uvndndo6KLyFmCyJI5oqEr7E3yhD5aTgqtn7EziQm9BNPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jXL0b2SeRRxlN+moLcLtbCWtRyakgN3MKB6lrwGrCU0=;
 b=Gf1UxHB+k4lGLxo+jwrG+Vm9b982nVRhwkNsHoI5Bj4F6iAYpGgjQQAG97gj/jges3tforGN1P65F9/xwB8C+OYBIuKBf6MSB7XkKNVp6oxIzBw9IWVybd10FqeWiCUo/8VkgzDt+SFf125CjTiXqozQW3xx0z2TEIfZdosnJBhFx3z7V0AVubxlHNd1liafTuWkSqSSBtQnUV5Rpcc32MLsS7/jKStoWTNBYiF0esMrXPl3CVgIP1xKqHHfWQ1oYKQbjFIzWs2ySqD/cs/l5O5Xrt6tLjLM5qYzxjWMvtZLgTnV9YzAM9o1CSKFL1CRmto8Jn2wXsgP+jORMdm84g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by MW4PR02MB262250.namprd02.prod.outlook.com (2603:10b6:303:232::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 17:04:06 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:04:05 +0000
Message-ID: <e2105355-c570-4d21-8687-dd3f677e0250@nutanix.com>
Date: Mon, 14 Dec 2026 17:04:01 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 8/8] vfio/pci: Rename
 vfio_opt_rom_in_denylist() to vfio_quirk_rom_in_denylist()
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214072545.3299178-1-clg@redhat.com>
 <20261214072545.3299178-9-clg@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261214072545.3299178-9-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0230.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:315::6) To MW4PR02MB7153.namprd02.prod.outlook.com
 (2603:10b6:303:65::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|MW4PR02MB262250:EE_
X-MS-Office365-Filtering-Correlation-Id: 49572579-c36b-4d1c-7bc5-08df5a04423e
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261102123227099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: 3bifXMNv4Q7A3npehu8gPjxhgsq9B8Q5eZoDKx1vjUqVpL6Zdrg7lzxqgLzOe28NR71H2xqC8WsFeTwzmD5AcYCJpYcC+uXlI/y8hw56buTHJ0o15FVXrPs2ZjkyL5yEjLY3ctZ6RQk/LLSR1Q6J+48ycZfEZboCeHCXcYzCqUGmjw6giI18MamA6qV+Y7EqvhTf/cSDH2gWXi0DQDdnpiRNfvitt0JJKSg9kgLiKaEhwV4e8DlSMpp7qi5a1QFtfCCLi6a2ZPWEhz3lVmc/GZJJamX0lmU8Tjnrxi/D6rTE4/f+UrtSM7NjbzFxzDgT1CzhtajcmHMMJDfyOO8+Su9ZirJppQzX+DjX5dgGNOSC8WA475q+hmJSMUli8gV8crHgFYp3HyS2kTv7863QuvX8tRGy2elD5LewFlwljbXweptXE3hv5oHdAMks3zBWNuahz8A/TNWpmhc23vtAqvQcGBqXB02L7W6chH4QfyzQSaGdvtt2KL2xAUgvQZE4+5auDgri8PBvfe/30YRcrN+iBXgRHdEpGFY2+Hap+ZSfgj3Tfo77TZONXUCxMTtLb+rlgoOa9u/TYqqW2za3DhZSH3/y+hBbL5QKk4Z49Q1PHtHnT5Da87szyYWLnArelQPYbdqB+d7uW3HKQCgXReWvJ2pb7JBdw+Q9zVgHgGs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261102123227099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RDV6Zm9NNTJ1TVRvSVFWaTAwQmhpcDFaVkllamM1ZFVtZkZsTExRblhwcU95?=
 =?utf-8?B?NUtGdUkxWGFXZjZxSXhrWFFjUDFyYUhTNkVJYnUyUytaOGQ0V0d5TFo0bnBT?=
 =?utf-8?B?S09tcXhzNnp0OVJHOCtxWnVVSFJrMlYwS3liRHRJN2krUTBSVG1HQUcweUZl?=
 =?utf-8?B?MXNkMDBBYW4vT2tjZ3Z3L2tQdy9LYUg3RGdEQWgvQVFVRFVZS25hY3ViUGM0?=
 =?utf-8?B?aGRWbTU4eVA5UVZZYXhNcnNTUzFNR1lrVEx3ZUxkRkF5Z2ZNVVg3cWR1ZmpR?=
 =?utf-8?B?S3FrVXU2YktDRFBseTBES1VrL20zTXNIWmJxQ1IwWEtSWTdPazlRM3M5SlRB?=
 =?utf-8?B?QWVvaHZianJaSE41cGZ5dnU5TzNnOWpYRWVLalNHWXZoOGxiS2RSQzY4Z3pY?=
 =?utf-8?B?ekZQY01jTUlQQ1NXc1N2Q0ZPSWZ5eEdvM0JwU0hDSVJqNWFuT25LSUVDSHFy?=
 =?utf-8?B?eUQvbklBb3hJK3ppc0NsSTk2MTVpL1pVREhoVCtta0ZtbGo2aE9hVGhReDI2?=
 =?utf-8?B?Z1Q0dlk1TXg1T3F1RnlUUDd4NG9oUjMybDVHNGU4S2UyUjZNZStwL3dhb0FZ?=
 =?utf-8?B?QjBoMCtsSHkrWEl4N2FlRUpWNUhlV2xWNG5JNURoT1l1REg2UW1kTmU3Y2hJ?=
 =?utf-8?B?VkFFSmNMUWJ0QVpwU3pJazEveDEzUXVPUXh6eS9ucUJyQmhxSjU2ZzlZajA5?=
 =?utf-8?B?YWhHaDBlYUFZL3dWbFNwZDVVUW4xRzZuL3lRdEdHTkZqaEVLMHA3ejhrbnRT?=
 =?utf-8?B?emN1T1BTU2dRb2NFbjRXTmRNdUZ6N3R6U05IZlB4RTh5ZTBmbnR4T2J6UnBU?=
 =?utf-8?B?Zkh4ZEVtMnRiUm1CODl0WkJiOXpXM0xVUHlHUDRxY3ROUmVwdTVWcmpJVTB2?=
 =?utf-8?B?MjMvbDZCT0FZL0NQRkxBakI4M3BCSzc4aTJTbm5kNXl2Qm9xNnFmSHArVkxG?=
 =?utf-8?B?Q2hBQjh1N0dtc3oyMVIycWNYTTRuZ0pORWE3eWtnekZkbmtIcGlmK29UL3BZ?=
 =?utf-8?B?eHJwMHdvUVJORHVndDRHZUtsdkNWbFBQUTJqYjhjdHBXSVZONlIzcFNQWDVr?=
 =?utf-8?B?NHBzWTRDNlN4eExGd3M3aExJemJjWklzSkZOaXBpd3IvMGZHMURHbWc2N3U1?=
 =?utf-8?B?S3FJV1dxdzViS1hDdU0wSm1URXdNZEJCZk9rRlI1ZzJsT3BZbUNWbUh3U2pU?=
 =?utf-8?B?NERJYWFDZkJiZzJUbkQ0cEpHQ2xGWjM5RWxvRXJWRkJjTlNleWdoVUE4cmlE?=
 =?utf-8?B?bzFYQ0xIVGU5MHlxUU03TGZ0TUJDNTMxb0NTS3BiQ09BSlZuM3dRUDNJQVph?=
 =?utf-8?B?bWRwVHBBTVNCK2d2NGhQSWJ6cnJEenp5STN6WU5IRTdpcU5ieHNvWG11Qkh0?=
 =?utf-8?B?dUF0S1hjR0VsMk1VKzJxWjVETXEvNXlObFEyWWJoMHJqVkZZSkltc3UxRHdS?=
 =?utf-8?B?emExRW5Pc0F4dE8vNXgxVVROTHZaVjdyVEhsRVI4N0Q1akZCZkQwRXNNbVVu?=
 =?utf-8?B?MlBQa3QvdFp6dTVyYlhqS2ZhZy9CaHhOSVdERXBnaklyN1JCT0ZDTU9DQ3Fn?=
 =?utf-8?B?SDA1WS9ySVZyRzRQSTdGcDBLd1VQVGFnV2liWEpUczlvQ2tCSEltRk1FVFB1?=
 =?utf-8?B?b3lyVktVWkM5N2cvZnQ3WTVFc0JzQUZyWVdYZGorQmdsanI4QzQ5YVRnbW5G?=
 =?utf-8?B?S3FrNU9PRmJ5NkdxSE45enNCZ1BUL0RJdDR0UXJiNjNGS3dIN3VCYmpDWmdw?=
 =?utf-8?B?dHBvYVV0cU45Qk9FMzhoNDZlUDBWTERPTktVUkpjWmhsYnJRM2RkbjVrSStL?=
 =?utf-8?B?eE56RmNkWnNCejNmeS8zWThmcTRLVGhCRXdrQUZzV0M0SVc4QWZOWlE0SHBH?=
 =?utf-8?B?VHhVT2dkb3hzelE3dDBRL1RYN1A1aFUyelZaYUs4aUFqYk0rRWFGbWJGckt1?=
 =?utf-8?B?NzBtM3p2YTFTcGpaQm5XUEd5UU5tcUU4VnBBWGdyT0FXcGRLcUNhWjNGVWFG?=
 =?utf-8?B?dUR1WE0vQXl2M2pRKzd5RmpaaUVqVWpqVC9SK0tPcm82bm9jYUorb3gwaHJz?=
 =?utf-8?B?WjE3cHFrY3VIWDBIaldwMDlxU3A3bDZSNFphK2FpWHFpWmNYMGF1ci9Ra3BW?=
 =?utf-8?B?cWV6aE5VeFlwbk4xYSsrSjVyeWJHUmpiRTdZK25lUlZLTVBHQUxzTE9JNTBR?=
 =?utf-8?B?bk85MUxRS3hUeTFPTUxLWlg4TWNUei9rdVk4VkYxRVFTNXBNZWxWeWZvdEtz?=
 =?utf-8?B?cldZMW5TRjdmWEVsUHpGSDRGVW50NEpWWEhGbE53K2hNRnp3czgrSWNYV2Fm?=
 =?utf-8?B?VEdUZk9PaWhTR214eTJ0a0s0OEpLaEJqWll4cjBkOG5iTk9teGp3bjg2eTNq?=
 =?utf-8?Q?DsfgnQ6f9Fw0AIFo=3D?=
X-Exchange-RoutingPolicyChecked: m0OEK35ZY2KkkUlaDTbss8xG9nUnYZ/OI98BM7G3b4MTFSaj1Ew31EXSSv3tWUonF0+JjrLi5Bb+oarDXxzAC/RVg+zK2PIA4SocTir5/aLkwqjx7/sFYhtIHuS9jApBxHdqIn3PK247SPllx9rMcAzFpoKpDjL30kGYYDK6ThePmII24Iapsj7qVbp63dvTxfQbpt+dD4DpfAP7mzGqLSGKpkEigspFsrLN+FX8qroFO0JJ+uV6b+TvVE3ctknXNDo1nZjMxYXHOodEF2PrVhW+L5/xAsjZTulPt9X7X5a7f/MED594q4JNcleaj575cEcPamUBa0Q9gBDVIXQklQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49572579-c36b-4d1c-7bc5-08df5a04423e
X-MS-Exchange-CrossTenant-AuthSource: MW4PR02MB7153.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:04:05.0058 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4AedDY8ougOIKa1zQFH30goLsVo8YMzfOcXAF/Tafx1V2p3GGXw3LjjnFWHYx0ndNHGE0tpWfbqya6KxEdiqbanf/ot+SGHhsh2bgu3ZBUo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR02MB262250
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX2zfW3n6I9g/x
 Pcmz7kxjp7hifaMgJ0RdMXPM+YNN+G22o0cRGW7uYY3Tsw+rhHLNr6enT+oxYaFkqR1xmXpSESn
 ZxRb9TbI04yi6klJhfHsY29nOwsY5z3t3+jM+I0Jtr/g1kXsGeuyQ39ar/tuIwEfIzjaPxAJqL9
 FXttwD6jGC6YkfHh+l6JFIY1FdbpzS93C2/9ewLFte4Ur+rkIFra8bK33pEJqIYZVsBoAXaGY/9
 qE6OYCpfkn043fPt10x6+UZR6YVyzkPC+IDKSn8s6ZWz6szP8IQKkibProdEl/NGQzYtOKBbU14
 4txUHcqLaBZnxJanB7cfLLFSQ2P8DG2G9MTHFVdyGlb4n/vIbg1azz1RTA8THAAhCcj+nPdhkDB
 VCIKec6/xdOxp8+wECemrmKN8w8zTwcshTuOnNTTNSoav2j2QG2F7FvNdcLrhFB/3hJ134yB5cm
 tDjDcoWV2PtTFFR381A==
X-Authority-Analysis: v=2.4 cv=TakDJhQh c=1 sm=1 tr=0 ts=6b20218b cx=c_pps
 a=YnZUcYEGdJaaEDvuzNp12A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=2tJ7P6YyoNs4gMb-ba0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 3vBMXTuB1ffp7HZ8qT0Q5_B2FA7zEw-B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX7kK0tn/0kr+C
 TUgOZB2tVHm9/1XtCvjgM+IiZIlkYf9nusIRGOt9+mzH5djn2u1iyniXRf5FTlTf2tRNfXLfbur
 odsda/4UtmHM8NyK8lGRgXUBDr1c4TM=
X-Proofpoint-ORIG-GUID: 3vBMXTuB1ffp7HZ8qT0Q5_B2FA7zEw-B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 07:25, Cédric Le Goater wrote:

> The function is defined in pci-quirks.c. Rename it to follow the
> vfio_quirk_ naming convention.
> 
> No functional change.
> 
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.h        | 2 +-
>   hw/vfio/pci-quirks.c | 2 +-
>   hw/vfio/pci-rom.c    | 4 ++--
>   3 files changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index cb05fa3cbc7a..17e356aef060 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -252,7 +252,6 @@ void vfio_pci_config_register_vga(VFIOPCIDevice *vdev);
>   
>   /* ROM */
>   void vfio_pci_size_rom(VFIOPCIDevice *vdev);
> -bool vfio_opt_rom_in_denylist(VFIOPCIDevice *vdev);
>   
>   /* VGA */
>   uint64_t vfio_vga_read(void *opaque, hwaddr addr, unsigned size);
> @@ -284,6 +283,7 @@ bool vfio_add_virt_caps(VFIOPCIDevice *vdev, Error **errp);
>   void vfio_rom_quirk_setup(VFIOPCIDevice *vdev);
>   void vfio_quirk_reset(VFIOPCIDevice *vdev);
>   VFIOQuirk *vfio_quirk_alloc(int nr_mem);
> +bool vfio_quirk_rom_in_denylist(VFIOPCIDevice *vdev);
>   
>   /* IGD */
>   void vfio_probe_igd_bar0_quirk(VFIOPCIDevice *vdev, int nr);
> diff --git a/hw/vfio/pci-quirks.c b/hw/vfio/pci-quirks.c
> index a38a0e7a3aca..da5836edeb21 100644
> --- a/hw/vfio/pci-quirks.c
> +++ b/hw/vfio/pci-quirks.c
> @@ -48,7 +48,7 @@ static const struct {
>       { 0x14e4, 0x168e }, /* Broadcom BCM 57810 */
>   };
>   
> -bool vfio_opt_rom_in_denylist(VFIOPCIDevice *vdev)
> +bool vfio_quirk_rom_in_denylist(VFIOPCIDevice *vdev)
>   {
>       int i;
>   
> diff --git a/hw/vfio/pci-rom.c b/hw/vfio/pci-rom.c
> index c8c59727bf7e..89b2b67f8325 100644
> --- a/hw/vfio/pci-rom.c
> +++ b/hw/vfio/pci-rom.c
> @@ -180,7 +180,7 @@ void vfio_pci_size_rom(VFIOPCIDevice *vdev)
>   
>       if (pdev->romfile || !pdev->rom_bar) {
>           /* Since pci handles romfile, just print a message and return */
> -        if (vfio_opt_rom_in_denylist(vdev) && pdev->romfile) {
> +        if (vfio_quirk_rom_in_denylist(vdev) && pdev->romfile) {
>               warn_report("Device at %s is known to cause system instability"
>                           " issues during option rom execution",
>                           vdev->vbasedev.name);
> @@ -208,7 +208,7 @@ void vfio_pci_size_rom(VFIOPCIDevice *vdev)
>           return;
>       }
>   
> -    if (vfio_opt_rom_in_denylist(vdev)) {
> +    if (vfio_quirk_rom_in_denylist(vdev)) {
>           if (pdev->rom_bar > 0) {
>               warn_report("Device at %s is known to cause system instability"
>                           " issues during option rom execution",

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


ATB,

Mark.


