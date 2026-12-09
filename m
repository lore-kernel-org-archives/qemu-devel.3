Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968D5606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Jyz4kuc4;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=fBvy3xT9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGL7-0000wj-Vm; Wed, 09 Dec 2026 07:00:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbGKw-0000uX-DQ; Wed, 09 Dec 2026 06:59:54 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbGKt-0005BM-Ht; Wed, 09 Dec 2026 06:59:53 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ASIOZ284658; Wed, 9 Dec 2026 03:59:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=4RutFcOzuCMtBeawUR0uOMUEisE8Jm7+gUZa9m+8h
 FQ=; b=Jyz4kuc4LJzuv9JXX1jYX6CJqxYQa35owi4QkR3vNGZWsZUBo/AuXa2aF
 XfSUncEeXrrmliOhkqD2jIlHtkzIIe4yKcxtzUTy91Y77uNOwuT2Socmp7z1GFS3
 3MN/qOa2DiWYCyshKoIxkmzMwuyt0iLfw7IZ20HDOMaf22eDirCxAEvUkUSzRW5V
 KrS2JF6WkyULiQyIM8df7Xjl4PT+4htVKKlMKmPE8nGdY4h6yp0/pr43oDMVylnG
 z03wRS1mdjlwp090F+Abz+lG8Pg/vOaJfT2LmowK3saB91GibWgwkiWEkbX1Sotj
 nVMXaZz06Vb3k5Suxy6Ap31Gk6n7w==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11022141.outbound.protection.outlook.com
 [40.107.200.141])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4je3s3cydj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 03:59:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aX49IzT4lsL6j3IKoGZdIIRejkR2Ot6k8Z/8QmWEjsqatNUmb3wTxGDjiAkDoNvx3Ogf1jdmsN8wN+9a16Wx4MCal0NzYNr2QRWTHHLSgsgUbkDFWSxRMa39GzXYkUaBYgQxDr1sBNKkDnNdl2CrghcSn5s17/67Fwoi77LG2EFILQfmZ6zQU6G7Zrq3a5KXiFZqq1kPZb01GYb4FDpBYRLLK6dyrrrNrFlFaUmeJbqu1GqamYDRhBnG1QFVBc/9AWDuzmcvtj7jSAY7z71raUWbNqXoEbpjT37RT17zOj5avLn1HeaBnjk78LB4Z9wzwur7wtIg/eDnHjRjQbxP/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4RutFcOzuCMtBeawUR0uOMUEisE8Jm7+gUZa9m+8hFQ=;
 b=oUiARtmxUB8RsFeZ9MvUes8YmFr/9YkSHepKt0t9U4Omcj9xDKj0JDzE5GACVPU5h7+Ua7dAWXlpKSKkVgk8lLEXqqcbR16mWtv6C5Spn53lD4SL1InYxAt53lgmWwgqjOc6XuiXS4g1RcpiZllzEhQQ7c1EJqBG//Xgfq0PDRrKdCSPa1yoWZnqCKOceUEH7xGzs2eiI/iN3RUoYWAKcr/+g5yVmBBdLXvkyMxM2FWCyl8a0J4/8syM8hvf+AcDdauqMvoOgk7mCfEosUKTjj74DhOac90BvcXUAic5LZhr/gL6LZolwYuNAAt+ouDB/wLpszcGtcRosSyyBu+DhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4RutFcOzuCMtBeawUR0uOMUEisE8Jm7+gUZa9m+8hFQ=;
 b=fBvy3xT9D0gYi1LEGEKT+71DfyXJCJDEVrxhXDzQnJms6hyEXsxYC9lrkOYdfNr+FlHp/tlR6QHA8Qo8DuETBk/J1+SSS3FLk7TaAZMQFyORSm6FglNgNCXHPAVFYXxjQf7dc6PEyb4BK6N5dKKWU9cXGKHrU0SW8YAmrvm0s4nPuACa6rcmvxZ8LLt+JFh7KPlpQrH2MmkOYSWhk4Y6+Rlz/fOjGy2VMVCO53o3sUbx0SftbPsVvDo8U6exw+PRWUU+02vfxlgUHBQviQosJMvg8p1INCLKkDpebuGmxPPQ9coPzHGLmyby5WluBggW8iwXNVyrv0nFmt/Gk2M0SA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SAEPR02MB434908.namprd02.prod.outlook.com (2603:10b6:802:202::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:59:27 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:59:27 +0000
Message-ID: <7ae93f1c-3232-4ca3-9cba-637753c09f08@nutanix.com>
Date: Wed, 9 Dec 2026 11:59:21 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/27] pca95xx: merge PCA9554/PCA9536 devices
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <E9EC9F38-3D74-455B-8B1F-91707AB2D2F4@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <E9EC9F38-3D74-455B-8B1F-91707AB2D2F4@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR1P264CA0190.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:34d::19) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SAEPR02MB434908:EE_
X-MS-Office365-Filtering-Correlation-Id: 20e32e87-4e69-4ff5-425e-08df55ebdfa4
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|7416014|4143699003|22082099003|18002099003|261026140227099003|56012099006|10067099003|261026121527099003|261022105027099003|261028144727099003|41080700001;
X-Microsoft-Antispam-Message-Info: JWmK/96odanRbmoyfW4L0s+UDQ8zwetvhe0ALjGj3qZbfjWN5CpCOk+fc5OvwIk8ge+7tXGz6rJb8Fm0b+g8bG47XtYATcDGfw1/33PUm+/qo1vWP+mit77NZiOLeRqGjpl7obhIAqu0DraIiAMn4+X/9eYWLfqnMFk/BKzYY0pxKovYTQNuaq2TKFJJ9H1G4Zd4HyBSVaGkMgOo4fy8OoLtuTF/Lb5QW+AJhVEW5yiTOVjPPZla1xvnj6qItlJF813eLa8VUVMHyz9pxNqFXGWI8zN103VG3y/421qu8UwyHy+UM0sk6nRPimcROGVq85Mx8tDKqoD/pqwtJZ1FrADF1LRaHjUf+/vVrQId6l8k1HD+H8ax25ZAT3dNu9f6YlF/e3WHNbasov8ISGTj+dDyjJG58rMuM5rEJAjpGjxvlxqhIVNtWZsbCDSY/Ls+hm2xvHnM+NHpY9nfeHck0o2jQUnopHQ8K6sUmeEMm7iKYzuOXxOLKgEq5vAkfiskcCIPu1WlYImNygom7WyslTRpWqeFF2y08XxKTncE3oHSVh+vjgUG6KB2EmBfudsHTo+Pf19VnPORTNAWlnoRtboUx8vu0pxX479keepK0GEofJOUv8Ir5vtek6QpURXH0P1PmcR/X1maLV2pXEhqNP10/zl4D8wsfY7IHM3UvvvShlgQCtyYKToKZX6OBukut9xjw63F7MImvMXcln5bCPwVRZfU79wiW/OK4St4/m0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(4143699003)(22082099003)(18002099003)(261026140227099003)(56012099006)(10067099003)(261026121527099003)(261022105027099003)(261028144727099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bk9KQnlNUGVxTjhZckVYT3A0cXFiUTRlOXNUanZjbDNQZGh1blNMRENoSUlL?=
 =?utf-8?B?OVVMaG1XMWNSZTQrZis4RDdnZE5HaHVsWXRkbFVxY09DRnF6Rkh1dzVHYUtQ?=
 =?utf-8?B?enJzMThrZWhzRlVTRmRiN25SK2lIV21jZWUrSWN3R3dLem5vc3FhL2VySEpC?=
 =?utf-8?B?b0tWKzRkQTNXaVNHM0YyR0ptVWxxQnh3SzdmbHphZ0k4Yk16UkQweTNqRlY0?=
 =?utf-8?B?MVZGYUt5MmVtQ1M3Q2wxTHBQbkV4NlhOcmtRRG1zdmgraDNOZWMwYXVPdEdO?=
 =?utf-8?B?NmhxQ3VJNXN0MHNscDRoVGlHL2JYTmpVUjR2NEhFa3Y0V2hkRklJcjRXaVc2?=
 =?utf-8?B?cFhnMkhPeWkyejBVYXlWNld0enRISEZSNU90OS81YmFvUVRqRHA4aTZVeUF1?=
 =?utf-8?B?dFpFMjh1Qjd0bFZsS1dHY2RRZ3JjdWxtS2tHZHZYL2s0b0drQTlVTllaM2Vt?=
 =?utf-8?B?MnB0NFU5Q0NCYXlHVW5JUjBxbXZVdmxBSm9DcG9UMXpwUlJyQ1JObWVLaWhh?=
 =?utf-8?B?UHAxejhWakJzbVczaUYwV1RxaWRLQlU1NnNnNlZnc0UwWSt3VE1odGRuMkRI?=
 =?utf-8?B?Sk90RUx0QjlvZERWcFc2N2YzcDZPTzk2TkZ4YW5QTmpORWhWS0c5TVVnUERk?=
 =?utf-8?B?aW5aSHBYY2c0aHRXUktQbmQ1VmhPMXZHQ1FzcFRKVU1xM2NJVDlJTTFySHlX?=
 =?utf-8?B?dThKb29Id00xalNXYW1WT1JUeS9BSnlBL29sTytSZ2pQVU43M0g3M2V6VDVo?=
 =?utf-8?B?Z0JWY1VOZVMyTFVPSE4xQ2RQMnU0V2hVcjlsdTZHTzNhY3Z5YkVnMFBDTzcw?=
 =?utf-8?B?d1ZQejlrajVvNTdMaFhoV054QjY3dEQ0YURBclp3NWFRWnlCQ01pdzVnWnpV?=
 =?utf-8?B?RGtzWW5zKzB6S0JTVHJMNEMrR2Z5TlNCWmZQNXREZjdUOE1UWG10b2dFQTNV?=
 =?utf-8?B?alBDU2p6a2dzODVqVys4WGZnVFhNdjNHWXdyNEhZZmxoWDFZUERXUlhWbFZO?=
 =?utf-8?B?UWNhSHpPb0Z3SExpWWVlU0psUGlidkpwOXhTdC9hQzRLODVCYytuakx6SjR1?=
 =?utf-8?B?dzhXWURjc1VOUEZkZFh3YXdsaXZrLzMvSzUxZW82aS8xbnpmU0dUTnBQQ2JZ?=
 =?utf-8?B?RVVsMVNDd0FUWUlUcVJ5RHhWdGRrV2kzV2k5WW1ybGxEQVR4Q2pCM1FwWWdS?=
 =?utf-8?B?MlZPR1FteDk2T2t1Q3ZkMmYvemJIMHl5NCtlck1wMGpVcUhvUGZFR2hmRUtQ?=
 =?utf-8?B?RWhKbXFQemhmeWdWdDdNaFpvSnhHVEhIK09FUEN2aHlvZExRLzR2UFdCNlM0?=
 =?utf-8?B?MVhVenJ2ZzJJck5NbzFwMmtkem0xZGR5MExNbzVUdENWU3V1N0pIZllTOG9I?=
 =?utf-8?B?Q1NnMjF5SlZqRHdXU3Z4R2VXWlJrcm05eWN2VzZOMG42N2dKYWNNY1FTTStq?=
 =?utf-8?B?end0NXZLZVRPUng2bjNPNmJwc1NoZGsxWk4xdkJtUnRHb2NxSnZvd29hU2J2?=
 =?utf-8?B?N3R1UVpWcHFnbk1PQk1mWjZHeXgwS0VmR2FVSE1lVHRFZExPSjV2Smx6SHhX?=
 =?utf-8?B?VDdYT2hYd0gwOG81N3oxUVQzcUlpM0JGUVRyd04yM1UvQytZTTNmWFJMdk5G?=
 =?utf-8?B?eWpHaWNiNlhYaXRscjdRdFJidnUwSmUzVzl2MzlEU3pIS2VjMFkyZERROTQ3?=
 =?utf-8?B?YldTV1BCUE95T2d0cXhST3VxTklGNGNlMWZ4RU1MdWd1WU5rd09seVZ5Z2d3?=
 =?utf-8?B?Um5NSVFVUElkU05LWDJWYjA5VG9EeFFyL2JUREE2R1ovdGgrLzJ3bFZkYTVW?=
 =?utf-8?B?MjlHVlNrOEkyK0w2bGpBWUprZlVWdXF4S1NoK2V6WE9mWHhTcnp6OElZODE1?=
 =?utf-8?B?VjRMZURtSTNQei9YKzdmWEk4Y1FRdGx1QzRmRWtYaGhFRmwxTzVnZlJWeU5q?=
 =?utf-8?B?cndZZVVHQVBVT0FlVVNKN3pBdllsVlozTVlwOXhiWUJtdGU2RHRRSjNqKy8y?=
 =?utf-8?B?NEdyVXVFQ2MyYnVPRHZlVkptOGQxVkQ0ZXdUL0JnYjNqMDdmZ2Znd1hrdGxE?=
 =?utf-8?B?YUkzY0hTcmpBL2R2THUwcU9RMzBTMGJJNnBuMzgwY05IUzliNmVOU2RPUVpx?=
 =?utf-8?B?Y1NqWTIyQ0RYZ25vSWQ2Z0VQN0ViRGNkQ3Nyb2JJNlE4U0hwLzVhWDkrVEtR?=
 =?utf-8?B?b216ZmFpaUZpZ1M5OHZzU05Kb3lOOWFpb2lvdTR4eGVFSmp6QkpjVSttRFdw?=
 =?utf-8?B?OGNqYUhZcEpKMTMyTmtVMlBkcWRmY1M4QURqMmJKdHRnanh4aVZSSExZc05M?=
 =?utf-8?B?ZUV0SFIzYW1CUEtyRmc1VTlzTFduYzBuaEtyQXVpT1NzRXN1dlNhaFRrN2E4?=
 =?utf-8?Q?bRuHAMVbBnJP1LaE=3D?=
X-Exchange-RoutingPolicyChecked: iLtpLfIqFNVOZrwec2WR2NcT8RS6LKUm0tb/vRGTZfvtXoJ4GqxI6esrZzV9tJJieIlMlAhpgbt9g/noLf07bAqQJuY6QxvarM2FdED3vTJR8bo9EtDfZJvStJ8UdY4XuxSOOfIM5FrjgBZRzyx/LllYogP3USyDAZ88jcKLi1+FREMZZUt6CguFoBq1XTJn/YWqMf845j23s2VIatfiqhzTHlOlc5UzrmDKjTq+sdNyyF4Do0BsqZeXxQJI6CgQjYcJVkcNXMJ19cMGJjhzoR4+K3T4Py/AIGhr/Vta5jmRI+ePF5rW9bNUTiDsvnP/pr8aCRxzUBPOVUXhYsyjbg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20e32e87-4e69-4ff5-425e-08df55ebdfa4
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:59:26.9141 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JmLXdZpCN2+f33qlO5Z41pSaej/bWJtH/y/vdnIMMna0H0cSeI+dzwPoSY12V2UDDA8m1pfuhxnO60RDDVXAx0V8N07mV4fPzcgewUeJfE0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR02MB434908
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NCBTYWx0ZWRfXwrECvRwH3KSj
 tJiURx/6wxIXiEuaJWXZGtT6KrFAOUJ9IpYAtwaDh0wXnurwiGNuvybjoBQY0gPpcVmpJcnOJuY
 8QNvQwy7U95+ST+8gO/RHOfJuLm2X5C7GRIUuwyt7LdVj6KnkMmHdlblIcGqaflfpHT7e/sftDI
 sTG0gJU9yBe6EreKG/N91l3JWMoQgav7YIJZ84jckgThccXN/iVnvmCrgp+IXnQo1fb6xmRpPRt
 VVc5WUxFO6gYR5uybaG2r3CWRKlGohYnAtaVVBKGt6FYmMOohnQTkrKo0i5iYydsuf2cIlGuSOU
 q0AD9m7uy2v/XyaI44kxaPzy8u1h7BnLbXLJdZRajI+j0wH4518Hc2XDMbdXgnNzFtDL8VeQTpC
 Uy3mDcS7fRZaZ6iIVdZuCj2mmDP/z+rXM1XVGczaXWh0Qd4Hd1eIUtz1FrduAI+BXQ6vtrxDjqh
 DkVLF1gKn2HP7Lx9oqA==
X-Proofpoint-ORIG-GUID: PSH9ywiJQfWKoUfxcRrO6HwCfKEpuyIv
X-Proofpoint-GUID: PSH9ywiJQfWKoUfxcRrO6HwCfKEpuyIv
X-Authority-Analysis: v=2.4 cv=N5W8hG9B c=1 sm=1 tr=0 ts=6b1942a1 cx=c_pps
 a=vBdzEPurzP6004a/ctmFDg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=OyJEXCwnzGUupi74v6QA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NCBTYWx0ZWRfX5kUezVDDA3Y2
 QRAU+T+KFoHFbieLPmouEdnpmTQ6A9ZmBZHwptTMd6hfuBipSPKQTcxwJEWpKUO5If0mhflqgqU
 Jq87D11KYvYyBLSRueLeezE0C5rK4Lg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 09:47, Emmanuel Blot wrote:

> On 8 Dec 2026, at 17:59, Mark Cave-Ayland wrote:
> 
>> This series updates the implementation in hw/gpio/pca9552.c to allow support
>> for PCA9554/PCA9536 devices with lower pin counts, and then trivially merges
>> these devices into hw/gpio/pca95xx.c. Finally the state, class and filenames
>> are updated to use a pca95xx prefix indicating wider device support within
>> the file.
> 
> I think there is an issue to rename as pca95xx as it is stepping on pca954x devices which are I2C bus muxes, not GPIO extenders of any sort.

I didn't worry about this too much, since the existing naming convention 
is already wrong in that we already have PCA953x devices in pca9552.c 
and pca9554.c. From what I can see the majority of the PCA95xx devices 
are GPIO/LED drivers so I went with that.

It was fairly clear to me that the i2c bus muxes were separate and it 
was easy to grep separately for them, so I didn't really see that as an 
issue.

> I’m not sure what could be the alternate naming though. The pca954x emulation uses a special i2c_mux_ prefix that the other I2C devices do not have, which is a bit weird (historical?).
> 
> pca95xx_gpio.c / pca954x_mux.c ?

This naming still doesn't distinguish between PCA95XX GPIO and LED parts 
which should probably be in the same file. I think we just have to 
accept that no naming scheme is going to capture everything correctly.


ATB,

Mark.

