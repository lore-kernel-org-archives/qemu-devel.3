Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4AD606A32D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Ii98p9cf;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=HdAisPTC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd9sB-0004yQ-5M; Mon, 14 Dec 2026 12:30:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd9s6-0004xo-Ib
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:29:58 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd9s3-0003Nc-Do
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:29:58 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBGwl1387589; Mon, 14 Dec 2026 09:29:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=qOgsYIwXHMvXxM4wrznc8R3G6l1Vie2h/RYlok9Ti
 qs=; b=Ii98p9cfHqD/rLws3uXeZ8MZ1GBzHbuL81WHJFnikvzgnRat070S5miYV
 1kvJznOK1/ossIvL4PRPE2DfGeq5vTggIDvl9cTwUtqWqN18SVFwesfqcLIVEjiz
 s7bZGwBPMFWFLUGaJ5yGBUgwpuKL6hA/84oNK0lvsYTJolNIpzb2qx6Bbpx11Yg2
 kjKTuvuhRa2COzZ1puYWJNEonIe71W0EK83Vh+ZpxtOmUMb4Li1y5IcIXTbRoWyw
 FI1UDn8+bRJ+QS6a3QqmcvYd1IGX4E8dwOfIP+1fKcEO9Sbl1xa8OoqoYgBhPbso
 l/ZjqqNsWisigKCqYH76jgCrh1ihA==
Received: from ph0pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11021100.outbound.protection.outlook.com [40.107.208.100])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jjaqmshur-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 09:29:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m/GNpIko9aEocxuqPGYpAS+Q0jEVMgVhNwssVLB2/6ekttKnAetjC+GoZhAlmTm/1onKGdocNLNuNmIp8YVEDeTTopTDZ0omyDIrVVLHp22viWZ2dQYVKsOj0H+dmHHcwui7JKRy2BRSntrRt7LlV+mKFgA9F1E5RgChw2Zv9Ircy5k+xpfKC2OKKDsr9KvaQwEt3y+dhHZ9WL7ywEHRpjlWfpU2rj+rfBIfmILDjWAD5RMee4ffgocTH8kENG6rhf7TbwqhUQn1ANnjDNfoBwSEdCFKImChjJOeICfDkGk3zNQN9xq0nu2WDVtUAGfJmhXG2pedrX0q/44OxR6rIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qOgsYIwXHMvXxM4wrznc8R3G6l1Vie2h/RYlok9Tiqs=;
 b=K3sSAM5qn6OAbbkg6IOMc30x5rh7MsVOfBTbcR6rx74CX/9kHwHPe97ojR4SPplU7+Qu5EMCMTV2WoGL4F0rDaFQF063dhARTFVTqJXmZqrVGxXdqcpvZaV/JxAKhY0JzkyA7HqVNesFuqnHu0I+l211VL0Ke6Rvaui4BoGw5dybvrDWwsd6thcuFDj+KX2IL53+8hPoIew3m5eJ0jXeKAgjpsqG5xT+rJGT/SBgY3oI1e13UVlJqfJ0Dwu4AailX7SCQui1JRAa2i6eyN7P75U/tEAyVqVioSU6FZN6xkGS6QzRh3ofhmWLJvPZ9YqxCuFlcUzcTj6C8MnKU2YHvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qOgsYIwXHMvXxM4wrznc8R3G6l1Vie2h/RYlok9Tiqs=;
 b=HdAisPTC1kmRHjXk+nVT/oLoCCl8J6b5WEHxreNtkKZ8fkWjbWq+MaU+Y2RE3jSM6iFAwJCbJUq23GDmIuwyLx1dUv74QwnQiSMKXBGdIHZRfDe0DV+FuMbBPu3UP7oJvMg4Bq6z4+0vKcy9IfeBA8Jz4ovTd6BqJe2DM5JyUlY+TRTHWpkN+hiydLqYa8ThlLlBCAQXMhB8SLR5VK0jWkz+b87SUdwiH/LE6OKaI6A/JnsXYt2chlV8HdT2Ov0lQvpZPEDlqTDF8wpzl07WqpF23vL53F70dP1xR9E0i8IfgRYVTP54dpL6RzhbNkraaLTGyv4CgSIGUOOzP/6aAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by SA0PR02MB069773.namprd02.prod.outlook.com (2603:10b6:806:dd::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 17:29:50 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:29:50 +0000
Message-ID: <a5ed5145-3a62-4766-95a1-065e9e53d26c@nutanix.com>
Date: Mon, 14 Dec 2026 17:29:46 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] vfio/pci: Do cleanup in vfio_pci_put_device()
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214073316.3307800-1-clg@redhat.com>
 <20261214073316.3307800-2-clg@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261214073316.3307800-2-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0227.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::22) To MW4PR02MB7153.namprd02.prod.outlook.com
 (2603:10b6:303:65::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|SA0PR02MB069773:EE_
X-MS-Office365-Filtering-Correlation-Id: a04939ac-44ca-46fd-0a2f-08df5a07db80
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|261009223027099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|4143699003;
X-Microsoft-Antispam-Message-Info: NmInye24/nPFX8wMy/vtCiQoKTAi4riToDpm5JkcKkVTJEwDpD/3dbiST0Jty5bBmxEWacjGSvqR7h13K0ZdLBtJy3Xn2qCkYM1SKkUSY27GLbKbXnSvNUtcmRNJN8KSEyVtpYCukXpYdjnFf7SHl8UsDmubvyi+dflrtVswRemnH0VWdVsARkKMo68gJPjHD+WQbwpnMlbfQjo4p/dDBWOnbsCQPh7NJWTaClY33f25XkgYHdXBcIW3A8lgqM0Ekq1nof1kh2eaaSjNUMbd4hI1hn5ysc3w3nGuqQ5OqUM6KdII9S+xvxmB2VcV4PitnIRq56olyWeo4bnRV5dcB6ClHO6dpmvDy0+UhsJ4BXNbOBvWn4xaAeeKFhe+fp1XwitmiQcAQMvOd9ohom0Hg5BdZtDPh07TUCYVYswEImHy6ZzD1QxZZCHGpKIxKJBW+c0MYOz5SKLRxan5M4Pq0M1zoC+Vry1NlsdLdsaPhK0h56DDpKaJ8XOs49ctM3BTLdgikoZVF4EpD135TjIYoYpPAPQiXnfI6BgETWD1WaH93ZZZUBKtPwfKBe2xHQtBvW11iKHkwF6j08F9Dc7gHFe1aYhOimVUzywMgD1tl4EnQ/W5cRGCP+rbC9dumWgnqsPUDy90Vvn0xjlbHu9hizVvj0M9UEyE+B/s6/0dwzM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(261009223027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?alBMdXhUWWZYbFZwZEQyZXF5VlZyaURMUFVmbEFtRDh3NlVKTkZsK21PQ1M2?=
 =?utf-8?B?a3Mvd2Z0Q2lnZ3N5dHNYWjRqVXFha2syMFl3cXR0d3Y4UFdXcWIzQkxEQ0Rh?=
 =?utf-8?B?bDRNN082SEJuZFhzcWE0TG1YTThIUm5RWGloazJOV1N6ZFhZK0s1VExQcitL?=
 =?utf-8?B?VG1LYzdDbDd3eHZWZXVQN0ltQkZjeFRraElBalpLR01NTUc1aG01UFQ0OFBR?=
 =?utf-8?B?SFhWZ2c0Q1VIZXJPVkZkWnBoT210Y2JQUEI2b3hUK1JOeCtYZ3R6ZG55NndI?=
 =?utf-8?B?a0lsU3UzdWNtdTQvclRHRmlKVFliTytsMFpYZ2VEVkd5VlBsSzBHZHR4Z0Y1?=
 =?utf-8?B?d3F3MDM1dEFNT2RVd3hjQXYydVc2QmNrdSswZXZFenZJNy8xWXozd2s5eko4?=
 =?utf-8?B?Q0VpTVhUZmNLdU1oQWZNYnc3bXlQVndQeEJTSWZKemE3eGxhZ1VNZUF5UkNH?=
 =?utf-8?B?alF5T1BKbEdiREdFMDlLM1BFWHpWR1V6WDllUXRqTmppNXNxdmlhUU04YW9i?=
 =?utf-8?B?M3d0ODJaNkZLZXViY2Q0RXlhWW9PYkNYalBoT0VTSTZ6TWtza2d0bm1yMEVw?=
 =?utf-8?B?NVBZbXlvQ1BJRWpnZEVPRzdzVzhpcEwzamxZRjQ2enBzQm9mMVN3WHFHSVQv?=
 =?utf-8?B?bG4rSnFyelNMb0tTUUp3dzJ0c2o3aWlPeVI3bjFtdnJFL093Zk5hV1FINk53?=
 =?utf-8?B?bFdxR2ZCbTRiU000ck1WbHpqQkI0VmRMMXlrN0F6WWVWRHg5cTVOWFl1bmFj?=
 =?utf-8?B?WnBiL3JhS1hkN1I2azNDYk5ybHFEUmVsYldDS3Z5bWpjRGpsdjlWS2tHSS9E?=
 =?utf-8?B?TFBzZE9kTitvTTdubi94WjRsRjJ2Z1dYZE4xVXlRZjh0bVFSc2tIem9FdU5t?=
 =?utf-8?B?WHZ1MndvYVlHNGpMM1Z1T1JoYUYxWEVMOUtVNVZiVE5kOG92Ylo4OFBsb3ZF?=
 =?utf-8?B?dU5JZU90L0pnMTFIYUJXSjRwYXlzaUNLNEtKajN4aGNJUTQwd3RqeFN1WXQv?=
 =?utf-8?B?SkFweSt3Q2ExVzhZdkNZS2M5V3lOU3ZTYWM5MVNnODdNWUVjQWc2dXRzMjli?=
 =?utf-8?B?djU1Sk02R1lhekE0TUNNODQzOW03QkhNNUhzVnE4SXU2RnJ2d2Y3emd0amQ4?=
 =?utf-8?B?NktqZzAvQ0kyaEtEU2llMzc2SWVqOXVBa05MMFZ4cnlQajRUcnMvczRCVzN1?=
 =?utf-8?B?UU1pdUk3QWN1Z0lRZDRqcWtXTC9ZbXZwRUNWeENZUTYrMkJrZnZkTkFtVnRj?=
 =?utf-8?B?NzQva1JITGtleXZldi9xMEZJUG5KenNhT1RCZ24xenYwUXk3NmpZTGt0QWtB?=
 =?utf-8?B?OU5GSnlGZXVBRTNnRjNHNThTWE54K01BcFNCTTZPZFdqa0QrMjNsL0RrOEVy?=
 =?utf-8?B?YUF5TVh0SXdSMXJOVUtCMXRyV1pGc2txbDlLc081RTJBU2tTNGxad2VDTExw?=
 =?utf-8?B?RWpKSll4NERwQnBLMloyc01xMVZTbDdXQjJOQUZoUTdjZk5sS2JIOWEyaCsy?=
 =?utf-8?B?aUlRYWJzNFdkUm9yQjVsRC9iaUN0S0pFajhzek52WlhYdWlzZTR1Ri9xRDFI?=
 =?utf-8?B?UyswNnJtNXFzS1ZVckI3L3dlb3JtU0tTbXdudWU4dDBoN1lCQnBHUGhSWTBo?=
 =?utf-8?B?VmhNTVpTYUlxcnRCSjZDbFUyYldiU1IvR0s3Zzl1V2lvYXhLK3JISytqYlh6?=
 =?utf-8?B?V2tCZHV0eko2TG9PL1FEMk1tTzNLSk9yRFBvZmFKWFZ1YTZiTDZVemc1SkVD?=
 =?utf-8?B?Ynh2aFhQR0lwaDEzWFBTWGVoQzF6RVFHazhoVmpseHNrZXBuZTZiZnZFMTBW?=
 =?utf-8?B?MmxMTVBIb29zYnVWTlhrQ1BYbm1qTkVORVN6S2Yxa1FLYU5SWUQxaDM0dGVs?=
 =?utf-8?B?eWtXbDZUZ3lTdHdKWU9HRzdsR0hoSTZWU3BGSERVZkdvTy9hZVV5Z29vdkFD?=
 =?utf-8?B?Zm9UU082T3FsVzQvZUxVendKekprTW1obXdxYmYrSytFNHljbEdFSHNvb3la?=
 =?utf-8?B?b0tXb2hGeS9ZdlRIOUkvNnRkOVhGWkxSSUs3MEpyRUtRcS8zVkFKeDVadmcx?=
 =?utf-8?B?N3RUNnhzZUI0ZFJUSTZtTnZWVmlaS3AyMS9YYTJDaEw5dmJOdjFlTVVzam93?=
 =?utf-8?B?cmx4bXRTSXJ3MndySHlwYitabHQvYW9rbWJWUEpWS0YxN3dkamJzZnhZa21o?=
 =?utf-8?B?WXZ6SEd4RlZGY0k5MXAvSXRJbDhKOE9VNlRrZDlKQVBIelQwTWZCVTIwUC9i?=
 =?utf-8?B?U1ovM3B4SEpuTnhYMnl5VEVQblI4NkRvU0pyd2tOdzg5RE02QjFuYklONnhk?=
 =?utf-8?B?aStQZjlnTWtKRFFIUzFvYmgySnJrdy9IMGhMc0luekpwNHBVT3dRQVBtOWpU?=
 =?utf-8?Q?FtEql6BEb96zwKQs=3D?=
X-Exchange-RoutingPolicyChecked: Iub39sKi9tg/rqz8ecHeeHyiYLpRjtYqQIq+a3UDAHx5Wq3qhOCf5qk1q97mBF4NfyOD7CgspeTcr6rV2qv0BfcTKY17QIiNmKACt89BgAQCovL4HBPIbTnKkvX5Fiu8vo1DVhBespeTnWvCbdH+5S8nrVsPdqJPnAFTOWePBLa2mE2/o4JMVtc7BaPlMGzO/lHq3h3v5cDkqI912ZjW1M62w8w4wOk33GPIFIpJbImIoCWaDDykaFKurbvpMWtYB4GdZ+e/47VDBx6qzQUiExsNwnDgLF65dQLgabfaQmVQTRZBMmBwlsHE8gK0LSpnM9lay55VXBjnapBUIrtukA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a04939ac-44ca-46fd-0a2f-08df5a07db80
X-MS-Exchange-CrossTenant-AuthSource: MW4PR02MB7153.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:29:50.5460 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fX6/EE5USgLXGWDhnpUSPUgPg6yhtNB/XRhQrG+KJcZbtoFC4hPn3144L2/JIvuDk4+pZ42xt9CVNV3ofVQJ/tKP6Xb/w0JWWMU2bFduL1M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB069773
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX6guDEqH1MnYv
 KwXgkA/M1EaLWbjn40pI5JJnGkabMa9Rr58tBmrUBQSYvB71rmSg7y4Sun/fKmvguzxMIsVcgYF
 iO31DxkiaKcpXPWmtvHcnuPs+gf7g3Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX87/dllVf6MEv
 hwHeIxlVDVrZ6x5Ykq7TJCnDvctMuA/brcYQ4B1gqKrwX9l1X27kSIJkkFl+56439PQmwhCRi3r
 4yHrmRW6OWGCIouPIEK2Odo6qm0ksgizDG4enHgob0vL3lynn78ZzOMZUK3YQyTImUFuooq1k+9
 XyAx2Msxqbft79YCnEaqC6UQ7imOoZL9clQWpagRZnSLcDNpFI9Ie6ZsCqgjNpamVsEOpvGUOmn
 JhfWVQpv6nqvLXJHOGOUbfCSJXtopY7xZ05yLxTEE0LIrjyVZpqBmTHJXN+wd0lTSVCvuwP7azd
 zQAxkn5gxExzqr6Lld1Cm/czJe/tYIgljRzJGqG3WObWY4uA5m3I+balz93iRqor/4JEt1Ejwgn
 YxbYraXfCpb14lPjfLnT8O2uSQBFZWHhd8T5CAn9W41lw8i39VI36TRXl9BRTzrLkxBi6xfEcf/
 696nKuWnmUVgu4JjhBA==
X-Authority-Analysis: v=2.4 cv=esZKXYpX c=1 sm=1 tr=0 ts=6b202791 cx=c_pps
 a=EgTKCgcPzLllfVGnvYq9fA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=E-6l8TwhPHs6raOR5ckA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: VBVQBmjDOlEhrd7z5GgENIhjLs2goRUs
X-Proofpoint-GUID: VBVQBmjDOlEhrd7z5GgENIhjLs2goRUs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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

On 14/12/2026 07:33, Cédric Le Goater wrote:

> vfio-user calls vfio_pci_put_device() twice. Let's make it safe to
> avoid double frees. Add a trace too.

Thanks for doing this! I'm slowly catching up with my vfio bits and 
pieces...

> Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.c        | 7 +++++++
>   hw/vfio/trace-events | 1 +
>   2 files changed, 8 insertions(+)
> 
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index e23085c09cc9..182d875baa71 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -427,6 +427,7 @@ static void vfio_bars_finalize(VFIOPCIDevice *vdev)
>       if (vdev->vga) {
>           vfio_vga_quirk_finalize(vdev);
>           g_free(vdev->vga);
> +        vdev->vga = NULL;
>       }
>   }
>   
> @@ -876,11 +877,16 @@ bool vfio_pci_populate_device(VFIOPCIDevice *vdev, Error **errp)
>   
>   void vfio_pci_put_device(VFIOPCIDevice *vdev)
>   {
> +    VFIODevice *vbasedev = &vdev->vbasedev;
> +
> +    trace_vfio_pci_put_device(vbasedev->name);
>       vfio_display_finalize(vdev);
>       vfio_bars_finalize(vdev);
>       vfio_cpr_pci_unregister_device(vdev);
>       g_free(vdev->emulated_config_bits);
> +    vdev->emulated_config_bits = NULL;
>       g_free(vdev->rom);
> +    vdev->rom = NULL;
>       /*
>        * XXX Leaking igd_opregion is not an oversight, we can't remove the
>        * fw_cfg entry therefore leaking this allocation seems like the safest
> @@ -893,6 +899,7 @@ void vfio_pci_put_device(VFIOPCIDevice *vdev)
>   
>       vfio_device_free_name(&vdev->vbasedev);
>       g_free(vdev->msix);
> +    vdev->msix = NULL;
>   }

Looking at the code it seems as if setting vdev->vga to NULL and 
vdev->msix to NULL are the main double-free fixes here, and the other 
NULL changes help ensure we don't re-use stale data?

>   void vfio_pci_config_register_vga(VFIOPCIDevice *vdev)
> diff --git a/hw/vfio/trace-events b/hw/vfio/trace-events
> index 7c6437399ba5..e014aa9b253b 100644
> --- a/hw/vfio/trace-events
> +++ b/hw/vfio/trace-events
> @@ -50,6 +50,7 @@ vfio_pci_emulated_device_id(const char *name, uint16_t val) "%s 0x%04x"
>   vfio_pci_emulated_sub_vendor_id(const char *name, uint16_t val) "%s 0x%04x"
>   vfio_pci_emulated_sub_device_id(const char *name, uint16_t val) "%s 0x%04x"
>   vfio_pci_emulated_class_code(const char *name, uint32_t val) "%s 0x%06x"
> +vfio_pci_put_device(const char *name) "(%s)"
>   
>   # pci-quirks.c
>   vfio_quirk_rom_in_denylist(const char *name, uint16_t vid, uint16_t did) "%s %04x:%04x"


ATB,

Mark.


