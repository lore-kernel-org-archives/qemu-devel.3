Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95187606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Hkiq9piQ;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=NTV1EWyX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaryX-0004aQ-EA; Tue, 08 Dec 2026 04:59:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaryS-0004a3-HF
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:59:04 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaryO-00026E-Ey
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:59:02 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B85ZAiV3591916; Tue, 8 Dec 2026 01:58:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=S6BOeQg/1jFywuiceMfV2/1kBsOBOpLoQbqFdTyg/
 s4=; b=Hkiq9piQm0RLRu0OcDNv8ISGjLQjfXSCaGZSNNHR3PuuRp/caXNMQM9ds
 8iIMKJVVzSvBmFmkXNO1YTQMzvFBWdm76I3+m9NRKnTKWi/0l9/ShXdz2ZK56c1W
 /XN//vZ58Fdf9R3pAy3s5aS9sgllZKc00JTAB/9F4CXsmY0SurvA4KBSw094auuk
 2tMmu7RgQv/Lm4lxxqS+we4fz9+19uehnZOv5kwbisrQJBNYMO6y6b/cBYQWC+DT
 4/kLu285sRiZMzcyEvN/ECbLmikoZSlPnh0NNiltc3y/+AH7acUB55j6uuD2AqI2
 zXwPJqophKzCUhiE1VAA4kcIUSnGQ==
Received: from sj2pr03cu001.outbound.protection.outlook.com
 (mail-westusazon11022112.outbound.protection.outlook.com [52.101.43.112])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jcjtg666b-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 01:58:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S9bDw9p0l6HGzsJ7dUjZM/oXec2gSg4R9bdZeJ0EMLgIVW9WL6XKwlgza3DviXejkKgTI4/wCBRVHupu/KWMZl9YqMNDXraYltR9AwJwNfXzwG8prJYQl3bC+duoGCZoLLp13u1THQWEQdSSDkbVgUTqfDOGqJk3ZTnmpAtZWP7VBfOGQsMITNERK7ZNwHlBdu7aIaAthwrjpJ19xXo3Dbuvd3ybC8VhrcuPUlA/USmETmFOIZtGu8g7PxgkDo2x1wKaaVJfAhm/Reng3mJpVxs+mTq3438ZQOt3+DEaVE822W0/y0i5kuw4O06KkdRLv145fkyWRWfLCQwrNc0jgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S6BOeQg/1jFywuiceMfV2/1kBsOBOpLoQbqFdTyg/s4=;
 b=fBbgCHoUtYG18UvaGMe6sSjl9KRLfV99L51ESWXvsshp5UFcm7urdI5JrHIu0O5FKLC5e5ESZnk5QpE0YkJQ1z4C90jZxDMzKpq5lRPQ6j40eiESq/mPJ8wOd2NDZoUGef/zByLmgqRR503Kbok5NndcXk0i/G2S6/nqlXeAwqBYITN62pRRMy/In9scES06t9yqmK1UiZH9VNnbHbuXXIEmOfzwzBBXX+jqW1wFA/3uKjT0W6aWgNy3JBRgwnt3zckUdcG2JHgcnQAmoNl8C34o+X2SWm3uw3f0ePLZkGxjfGAJCRwVs0xDzPHlI8W7pJwP4d0UzkPeCvaEksEqTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S6BOeQg/1jFywuiceMfV2/1kBsOBOpLoQbqFdTyg/s4=;
 b=NTV1EWyX+BQ/n1otBLBYaFDeJZ6qckQwDpXIApYrXjMko9mpyHN0FYxr0ymloZQYMvwmTptuHXF+hfqh1Oz2MCoSpUv5+S6UEcFPYwuE+1KfWh0zOX/ouMp9OpzaWq0HOiFIsDU0GpwXwehYJfdFkUP940M3LERF9WMRoGg/l40whc+scdsyW+wjR/Kq9TbBGH7xc+O3hKbXEiFI6xNfoNcmOMRmj50KAEpxpa5WtlJliC66jc4+3iRY4hibRoWXrSQ+o7Nu6gY/WUjo5kjVDH6yeOhDuwwFiK3kZWnSBazvRhQqi8HUrUTFLB4AQ9oSfmcevP8srSM1ftB5i8zJGg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by LV1PR02MB11998.namprd02.prod.outlook.com (2603:10b6:408:3f8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:58:52 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:58:52 +0000
Message-ID: <3fe0ed54-e1b7-4121-ab75-9ff7181851e3@nutanix.com>
Date: Tue, 8 Dec 2026 09:58:47 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] system/memory: Convert MemoryRegion properties to class
 properties
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
References: <20261204-memory-class-props-v1-1-a58840aa9cd6@gmail.com>
 <c23eabfd-6884-4690-90c6-e55357ae8c20@oss.qualcomm.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <c23eabfd-6884-4690-90c6-e55357ae8c20@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZP195CA0027.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::38) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|LV1PR02MB11998:EE_
X-MS-Office365-Filtering-Correlation-Id: 66234c43-d325-438e-495f-08df5511dd04
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021130227099003|261026130827099003|261102123227099003|261021135927099003|261022115727099003|261022113327099003|261022075727099003|261022105027099003|10067099003|261009223027099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: TsU6LTVnmqFhH5rjO6d5MzwGQuSmHdG1OPY3z8i98NJGhHiBx1y/7+phUFsZrqch4so09LOpj50NDYOUPuuz7qMuSaQovs9lrhaROeaoG9EXmFjWlkO6tPVv60A0sPZ/MFCfYIUNu4jOQE2MK/z2NdT2dHThQMBSMvIkUMCthZqC6fn/tcKX2/vNs2ptZsuUr3qkZBPu/oAFAvayR1X1nwNJ9O+brL1iennCbs+mQxFwXv+cUOW3/fF1iiImpFH/pjwoScWMaeYVm0f+BpR+aGLt4uY7S8jpupH0OsQwRapF7qOr4DcAsek8rw3NZW7eroGIwa3F/X6DPGgyyYxPj173Jsu/mqqQ6SlKry/FL0JdW89suCvPNTy3QerlPjMLAqHJtGA5YpDyN/KX+69iGfMAw7svoU6sfpSE+1OxJT7jcThEJFNiFjiDPAJ66Sps+3YM9/+kOCNyN7rPd3ae5r9Z+iA75x5U6IqvMNqX8v2SYziSWawJ5pixwExJ9uztoCZomUpayKZlSu9onQrByAb9kp3efUzRItCPUSe6cffnBMBZfO8HssGZ6ROA/l9WnMBN1ayJkLzkd8lTCfqhDaZqrfxr1vbuJPQbuKHWG9JmlEAJrfFQ1ukmSDGdDYPBOGKCps00pdJlBtaSSK2bx8vWA+RGDEB9AkNNrq0DJNo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021130227099003)(261026130827099003)(261102123227099003)(261021135927099003)(261022115727099003)(261022113327099003)(261022075727099003)(261022105027099003)(10067099003)(261009223027099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Nzd3MkxkRFVPQUtiK0kyek1ISWQ4REVmZUk5NEQ1bWZLVHBtOWxuVUpwNExY?=
 =?utf-8?B?aWVDM3gyS090VHlrekpKWExBRVdvSkVIcTUrWitqeFhBT3lJbmw2NkJqUUJQ?=
 =?utf-8?B?NDRxNnV1UFdqU3MxdGx5b0ZNZFE3YTR2WEhOanJBM0V3RFlaTlZMVStIWEJx?=
 =?utf-8?B?bjhjWGZNdEYvOVZwSlU5TVhPQXJXcElTdkxYYkYzSlQvOUR3UmRSZEcrNFNR?=
 =?utf-8?B?MXJTRnBLTkRQdHRZRzBwM25ETkhwbTZCZ3V1NkVJOS9qRloxblV1R20wNHRz?=
 =?utf-8?B?NkdaalkrS1VORmEwbVBRSDBmQTlTR2JCMlA3dG5RZG4xZTRCRjdNcFVHUkhu?=
 =?utf-8?B?Q3p2aWxOVTJvZUR3Ym0yS09veUsyNUtRSWZ6azZES09CZFZsUWYvUzlXMEpl?=
 =?utf-8?B?RlBLOG1XWEhJVUpGd1BzS2JOdklleWdUV0tDdDFiRHNhNE9pVlZXU05ncGlU?=
 =?utf-8?B?aUMvM1FZb2tpY3VldEovUnBCeEF1ZEJNVENsNHM5RmVreE95TllXa1NKNVlP?=
 =?utf-8?B?cHl2WGo5RnIyNDJoc3E1SlhhaWN6T1dWQjlBaVdLQ0N1ODU3UUJCWm9adUtO?=
 =?utf-8?B?dWl4R2w5ZklPa2RGYks2ODhnNkVxZFVpOWZIQ0hRWTFRVmlGRXFLL0I0SFVQ?=
 =?utf-8?B?dk8rVVpibFdXTEs5Q21qemNRZnp5UDljcXZJZmcxejJvYlcralBRdk1raEVP?=
 =?utf-8?B?ZWNFbWJXWUFRNmd5U3RHOWRsM0orUzhkTWtmbnpSVWhIZERZZk1qU1VUTXZj?=
 =?utf-8?B?UmJOYS9LRUdUUysreTNhcVdTWmVpb1EwMFd5U2FxYlVXODNjM1ZTMmYyVWEv?=
 =?utf-8?B?RVFpTzlrdDNCOXJnd0cvRHI1dmZLOWxUWWZDSU5EcEdMRUhPTUc2cHpjNHQ2?=
 =?utf-8?B?eElXZzVsQlFrNDFDRlViL2ZLUTBGU2hjRVhFRXJCd2V1NmduUXpKNkUwMnFB?=
 =?utf-8?B?ZkZJZ1gvK3Z6Y09SSTB4d2JFdVhibis5OWppNUxnSm1sZ210ZEpCNU13dzdt?=
 =?utf-8?B?NmtBbk00cTA2SUk3UzhQbFpJWllnOVF1QVZxZldialg2aURzWnJjYUYzRzRn?=
 =?utf-8?B?clpvYWV5R0tDd1YxWnZLVHM4bzUyZlBiTWowb0F3YU82M3VNbnQ4Njhwa0Ez?=
 =?utf-8?B?UENhRW16dUlCRnpuT25zRTAxbzFOQnUrS1RZYTFSc2pXWURlQUF2aGJaOFBn?=
 =?utf-8?B?MTFmWFN1VnZhNVZVclRKQW9PQnFYMzZXMGhHTWNScHRJWlVpRkdHbFBOSE5y?=
 =?utf-8?B?VjVHbzhUR21DT1ZiSHVyMXVvckhrbGszWkRFUzNVM2JtTkMxZ0EwTEZrSkZJ?=
 =?utf-8?B?cStVcjdYaWRkc2RsUStReG84TnVnTmxxLzdIMHd5cVFqcHVETDJVYmxxQTU2?=
 =?utf-8?B?S1VGMjJLZlNCb3RWSGljdFpZVXkwUlpFTU1jOXNzTmtGOWVrd1Q5eE4wcnh6?=
 =?utf-8?B?cHZ2ZTJLUHZERVdVM0NTRDZud2pmYnptNXBMQnc1K0RCdWM4cUhvWWdlMUcy?=
 =?utf-8?B?aE9ZVkpBTURLUWl5SzZuZ3gya01MMGdiRlpoMSttcFFXTmV1NThCUEcyUmZl?=
 =?utf-8?B?VkpJanBVVTZQK1U2NTJmMHZ6OElFNVZXd0M4UGdiV2lHNnhFa1JWVjcxODFQ?=
 =?utf-8?B?MVNleGhMMFlCZTNrWDFNREdFVUFsZGdLNHpoSitBcXZySmdEeVlheDJKczNJ?=
 =?utf-8?B?MUN1bUN6QmxOMjhBaXlmcStlU2xoVTB4UUNjTGEyU1BjRmx6YkhaMXFlTmJz?=
 =?utf-8?B?YW56Snd0MUxvaHV4YVFJWE02MXZHSEkzK1ZNV2tQQ21GNDRzamlJQ29HSVdQ?=
 =?utf-8?B?Uis5dGJTTjJTSkdZV1Y5SVVyMjJjZS9CVnc4STNhOTUySENZMFhDenEyVGVN?=
 =?utf-8?B?OXV6Vm5UUG03YXhRNHB1MERUMHpaekZLYllaa1h6aC95MGZjWHFPM3Y4UTJV?=
 =?utf-8?B?Y3BqeDdiKy9HTm0wREt1TmxuSTFpZDZYSEFFU2tTM1REQklCZk9pOFZuTjlk?=
 =?utf-8?B?MEhpaEEvOVpqdEZwMWdCTzU4cVUzekRtTjZiTXlDNGJEa21TLzZlZ1dYWjhH?=
 =?utf-8?B?a0EvM21kbWhHUXp3cCtEcnRSZDhIZmRwVjdzZklOUDBvZDhnMllRb0x1LzQ4?=
 =?utf-8?B?bEN2Nm5NNjQ2YnFPQk5SaGF4YVp0OXM5eTNlbHFkKzVocUpkZGlDMEhXRXBw?=
 =?utf-8?B?R29OekJsenlOZFc1eEVsMnNQR2hJRXJpSlVLbTJFYjArRFE3dmNDNlFxQUZL?=
 =?utf-8?B?d21CcHJiZmJrMGRNVkR4Mjd2MnZVNGFUMm84clZrZzFnbG41dnlaUFdIVXFX?=
 =?utf-8?B?eUVtd2hpWTREaGF4ZHRaZmNGdzVOOUY4NXBpdmFob1lpRjlQVDhiYytkVU5l?=
 =?utf-8?Q?GnKzXsXQwhIS8p9k=3D?=
X-Exchange-RoutingPolicyChecked: aap040W24zxznDRimDaVK9ikf4WbFTpaBEzjPuHKNYptWhgV9Kty1mXMc8xaILv8Gyc8fEXzxGXuAhQFQwonPFSdtLem29eDXqzPSD++SGWSgfO/IZX0JMwxs7gzGnG6WnLZHTHC6jDR1O8ZJdAL7CTjIzqCVL4PvpuUcR375hX1u77e5iB8XKvlnoJMHpU37z4MTqL+k28GV9LDp3JtnDoQMHmhFLtz9vH+W3WGZwA3L98tvBZuGOxWO6VDRDrSXdso31O4+8gTefo8ZtB6E38CXq166ski0+JblQukPEEuOotk4khP0q/51k+Y71i1o+7d3T6uFmRw52d2gGibtw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66234c43-d325-438e-495f-08df5511dd04
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:58:52.1922 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /CehhUVf/jpxaNQm6BLfWKlt+OFxTNQd99dWQrjQx4/A/0A00QpKILQm1q5rmmRa2P6gqkenL3iS3UHEjVMIM+LSsKk6Zbr5RYAiIrguu0o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR02MB11998
X-Proofpoint-ORIG-GUID: JdBODPHzOBoVoRJ_p6ik02tKaTetXXYW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX1S3RJ2OnP8iP
 NzvKsrmOhr9SXMEaA0Jsr3AK2fFwDOS3aJUI8fbH6hFnppujpPvMe7EcxD4zBDnE7qnPI40zFVU
 r8znnHU3D371QbAHj3B4N8z+stKjWvc=
X-Proofpoint-GUID: JdBODPHzOBoVoRJ_p6ik02tKaTetXXYW
X-Authority-Analysis: v=2.4 cv=C/h8WgP+ c=1 sm=1 tr=0 ts=6b17d4de cx=c_pps
 a=p4c3Up3QyKVVMVBhHExQxQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=pGLkceISAAAA:8 a=mu93HNI8l96jvgzR2p4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX5VEy4tq+qFXa
 OyTe0dk2XMG61brGfUFK9otwbNcsW0LE0f2j5dWzhvtsT+f6ZtusYfjYB3LOR7iZcSHk451FFss
 944f2xXqrA4lWnbRWYz0wgj0nj6Tw3D9CWrvMuEygIHy529TQgEwVnuUbqKJHCHlWNyc1xX21cz
 f+HXRH0giY+6gd74CPRBbVWkegOMJDNDUhvOMbc+oGTAy8H+RN3d6QyLMsG/hEW6FAKilutUy/X
 NUiAbmsTMDS+GUeGiySFDD7gzQGYLZXaLsS9B8ywPBQlwbXy3PyD5GjD/FSrAAhJ6ogFP8z0k3m
 sdZtXsFCtzUbhCCAbdDrO4e/FuI9afRMHWSbPWz/9+cT9yYqmBMohzHCwJENUKyfKkFpepGo+cl
 TSR5jpuglg1fdrky5DDRZ4/vPtxc7KWKnmSWkb90areYhQpPhhhtAoTTjkUQmsedH+91/NANDgi
 NviZRyvAypMwP6trBEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04/12/2026 11:44, Philippe Mathieu-Daudé wrote:

> Hi Oscar,
> 
> On 4/12/26 11:47, Oscar Alejandro SÃ¡nchez Lucero wrote:
>> Instance-level property registration via object_property_add*() is
>> deprecated in favor of class-level registration in class_init (see
>> include/qom/object.h).
>>
>> Move the "container", "addr" (guarded with QEMU_BUILD_BUG_ON to
>> ensure hwaddr remains 64-bit), "priority", and "size" properties from
>> memory_region_initfn() to a new memory_region_class_init() callback.
>> Because MemoryRegion objects are instantiated dozens or hundreds of
>> times per machine (for example, 74 instances even on a minimal arm
>> 'virt' board), registering these properties on the class eliminates
>> redundant per-instance heap allocations and hash table insertions while
>> allowing class-level QOM property introspection.
>>
>> Verified with tests/unit/check-qom-proplist, recursive QMP qom-list
>> across all 74 MemoryRegion instances on arm 'virt', and live QMP
>> qom-get queries on both root and mapped MMIO regions.

I'm mildly interested to know if there was any measurable impact on 
memory usage, given that there are generally a lot of MemoryRegions 
around...

> Just curious, is it done with LLM?
> 
>>
>> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
>> ---
>>   system/memory.c | 40 +++++++++++++++++++++++-----------------
>>   1 file changed, 23 insertions(+), 17 deletions(-)
>>
>> diff --git a/system/memory.c b/system/memory.c
>> index 56c5dd6c8a..3880e0ee27 100644
>> --- a/system/memory.c
>> +++ b/system/memory.c
>> @@ -1285,23 +1285,6 @@ static void memory_region_initfn(Object *obj)
>>       mr->destructor = memory_region_destructor_none;
>>       QTAILQ_INIT(&mr->subregions);
>>       QTAILQ_INIT(&mr->coalesced);
>> -
>> -    object_property_add_link(obj, "container",
>> -                             TYPE_MEMORY_REGION,
>> -                             (Object **)&mr->container,
>> -                             NULL, /* read-only: no check means no 
>> setter */
>> -                             0);
>> -
>> -    object_property_add_uint64_ptr(OBJECT(mr), "addr",
>> -                                   &mr->addr, OBJ_PROP_FLAG_READ);
>> -    object_property_add(OBJECT(mr), "priority", "int32", 
>> &int32_type_info,
>> -                        memory_region_get_priority,
>> -                        NULL, /* memory_region_set_priority */
>> -                        NULL, NULL);
>> -    object_property_add(OBJECT(mr), "size", "uint64", &uint64_type_info,
>> -                        memory_region_get_size,
>> -                        NULL, /* memory_region_set_size, */
>> -                        NULL, NULL);
>>   }
>>   static void iommu_memory_region_initfn(Object *obj)
>> @@ -3650,11 +3633,34 @@ void __attribute__((weak)) 
>> fuzz_dma_read_cb(size_t addr,
>>   }
>>   #endif
>> +static void memory_region_class_init(ObjectClass *oc, const void *data)
>> +{
>> +    object_class_property_add_link(oc, "container",
>> +                                   TYPE_MEMORY_REGION,
>> +                                   offsetof(MemoryRegion, container),
>> +                                   NULL, /* read-only: no setter */
>> +                                   0);
>> +
>> +    QEMU_BUILD_BUG_ON(sizeof_field(MemoryRegion, addr) != 
>> sizeof(uint64_t));
> 
> The assert out of nowhere is surprising when reading the code.
> Maybe move the commit comment in the code instead? But I doubt
> we need to check. Cc'ing Mark who did previous conversions of
> this API. LGTM otherwise.

Agreed. I'm not sure why we're adding this assert() here? If hwaddr 
changes from a uint64_t then I suspect we'd have many other issues :) 
The new class property APIs are designed to be as close to a drop in 
replacement of the object property APIs as possible to aid conversion.

>> +    object_class_property_add_uint64_ptr(oc, "addr",
>> +                                         offsetof(MemoryRegion, addr),
>> +                                         OBJ_PROP_FLAG_READ);
>> +    object_class_property_add(oc, "priority", "int32", &int32_type_info,
>> +                              memory_region_get_priority,
>> +                              NULL, /* memory_region_set_priority */
>> +                              NULL, NULL);
>> +    object_class_property_add(oc, "size", "uint64", &uint64_type_info,
>> +                              memory_region_get_size,
>> +                              NULL, /* memory_region_set_size, */
>> +                              NULL, NULL);
>> +}
>> +
>>   static const TypeInfo memory_region_info = {
>>       .parent             = TYPE_OBJECT,
>>       .name               = TYPE_MEMORY_REGION,
>>       .class_size         = sizeof(MemoryRegionClass),
>>       .instance_size      = sizeof(MemoryRegion),
>> +    .class_init         = memory_region_class_init,
>>       .instance_init      = memory_region_initfn,
>>       .instance_finalize  = memory_region_finalize,
>>   };
>>
>> ---
>> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
>> change-id: 20261204-memory-class-props-6469c2a680c1
>>
>> Best regards,
>> -- 
>> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Otherwise LGTM too.


ATB,

Mark.


