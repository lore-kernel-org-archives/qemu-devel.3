Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618EB606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=lbV9aHfO;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=nBXvHDBh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbmB5-0007y7-5b; Thu, 10 Dec 2026 16:59:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbmB3-0007vO-15
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:59:49 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xbmB0-0001W2-FH
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 16:59:48 -0500
Received: from pps.filterd (m0127840.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAEM2QO1124556; Thu, 10 Dec 2026 13:59:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=Sd5WfMFlG5J9Wc6poCng0C64X4AE1ekfynF7ibUso
 38=; b=lbV9aHfO8fe+gPgBBayEx4i1L9N/wYQ6eCIEsLvgySIOI7Lk+I8RRunW7
 0V1QMOldjEL7NFkonpOxd8sxMXi3AY3bXxSD8hTqF1lC8Gk2Me3qEOBZE5FbW6nn
 qeEluo+YN+d0aVEvvpq55Dql6oY6d4DiElaED7JUzm5d9KDl3w3r6aatPNlg0IsD
 SIw36tmLJt83D5NL9t4AgKtlT/pjMaZgsU6agx/6NZCIeIYtdxF9MpVgQ+dSpb/4
 kW+wqc1Qo1fJ6vrL5p/Ii7r73hxaCeufzl/IpCb66dWu83UNM+laP9DGkvYs7PM+
 tiMc79IxiIGZAJ8Q2EgXuh58sd0Lw==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11022124.outbound.protection.outlook.com
 [40.107.200.124])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jfd08br9e-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 10 Dec 2026 13:59:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UlgUoLJavDIp7reE0sWpjNdn61pTQD7VhNEXZATEwsJ7NvQGL1s46hdTjd2jkSX1At4n1TDOWTVQ59kL0POgNCpIvPjULHtSIfuCjvuqqdl+Oum/swzpt7F5JLhtCIv6zAG75RBsIW7PxUMivueog85+8ntcTX/aBO5VB7NxZAMEcyWIMWEDmIFI/b8JYAS3U52mC7suQggR9tzveDnVzFT1y3A5XCjBcsfQbwFgUUEY2v+KfaHong3t5Y6p6WwnrU41WfbhdnqTjrP+SkcD0WDHjDvhrZEWjKUdgBGLG0GbuO2xQk4YnJy3H2GU5s+YIEdFuKWrba+mrV8ymo4yXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sd5WfMFlG5J9Wc6poCng0C64X4AE1ekfynF7ibUso38=;
 b=QgyKyfOcwqN3PHpF8TT05SWEAftX7wJgsQ/SGr2Ajx6ETnPaw3DdPPRTNWYevmVG9Lj/6cHKzKuNwonq0vFTdwJzqZYsu4XgqMCn1a1jxPdhPe4ToTYhY24/HhpEbv1kb658ZBFANPDSETVYZT+s8ezYmXUYuM32C4Xmgr/tG2cYhktKVZ/oq0Yw9gZXb5z8bb3TOy8fJb2pWEJyldvUTrLI8M8F/WuD0pQcq7cuY7PIOK7W2dBS4TAKwdtth9lo+DsnLCZWqni+dB6IB5RepRflb0Nj/SpLqGVQ2tIYUCNZuMWM3rMF/5TNRxML0lcv0lls4UHb5VoYfaGyebAvMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sd5WfMFlG5J9Wc6poCng0C64X4AE1ekfynF7ibUso38=;
 b=nBXvHDBhPdxcsTlKAXrR7T5KwUjA58acT/3VXYD7/96GJgE/F3s1K42Ysb0e1yQh3CM3+pEi7TzKk5hy5+fjJuyz+T6z5SWCOrAiQC+7DrRlWhoLxC9iJnSZ9QkxEJ+2ljbupn0muy5Kri8sz/LfrwOFnqGiXDYojsP19w9dz+cMB+bgYcwKkRxmVeY0SQHGUbbYe2q5DFLuKzPqR32AJphigXjdeOCZp2szGoviuLNOm89OCgZk3ARXBMLkhFC/IDAQLnsIAV1ovZc14rGnb/480aO65ejfEavK5l4WtIooz2CI6WxxtZrTTytNrhV3naYr/qBHdR2jPDj6P60K3g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BY5PR02MB7091.namprd02.prod.outlook.com (2603:10b6:a03:21c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 21:59:36 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 21:59:36 +0000
Message-ID: <b2b90761-95d2-4336-a46c-a0beee712cc8@nutanix.com>
Date: Thu, 10 Dec 2026 21:59:30 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/15] heterogeneous: remove address_space_memory from
 hw/dma
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <7f076af9-6ec4-4df2-a88d-204a279f77e0@nutanix.com>
 <CAFEAcA-9Gt=a1cas_mi0dbdMDs3Ufis4C1xNWJR7qTVDMo+w9g@mail.gmail.com>
 <a6480ecb-4dc5-4ee3-8a3b-01ec0944cede@nutanix.com>
 <CAFEAcA-RwaL7ZW1GYXFWCobLJjnF_qSAY-icjF0enoXPfqVpwQ@mail.gmail.com>
 <bed08533-0ce8-42dc-a327-f1fd4dab8103@nutanix.com>
 <fa15e985-a858-4aa9-9001-7f121d41f333@oss.qualcomm.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <fa15e985-a858-4aa9-9001-7f121d41f333@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR07CA0096.namprd07.prod.outlook.com
 (2603:10b6:a03:60::31) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BY5PR02MB7091:EE_
X-MS-Office365-Filtering-Correlation-Id: 35a73a82-ccd2-4389-4e4c-08df5708e179
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|4143699003|261009223027099003|6133799003|18002099003|22082099003|261022075727099003|56012099006|261022113327099003|261021130227099003|261022115727099003|261102123227099003|261021135927099003|261021121427099003|261028144727099003|261021123027099003|261026140227099003|10067099003|261026121527099003|261026130827099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: THywy8/Cw8a381zaji7F5N2tQsIC96kY+ztsfYDJJ74FgoAh3YfYwlVJ4hmGoLboKQ2JOK2xCPuoe2bLMQYf9iYmlgQPR/QY8Qb+zCqD0Sf7zF+cjoy+KwuE2tWKXhh1hInpeba5+3lENIg/F8YQJlIEhOsIunBMqUHsg5U+fVoGKA0WJZBWCQ7zFTcqmNKhFGj40WUTLXcpvr74Na5w0t3RIM4rhTGFRckN3+MCJhRKKeFfRM1mY1RiadhOXhaXskV2kJf2AbKbjhVHAbU08FBjnE7Ll8z8UMmaD8NhYOWQ1lalJFXw4+h025bM1+jM4RiIDi4WXdUq72LUHn/iCNIuRRg/Q4OdoMthRZCVZj1j2phR0wkw1Drcb1l/bDlHU8a2A3Pf2kp6n0gCTq6vnGdLOM5kE/pz07O8NR0guEu42oZxewwDP1FeMmgeK3nMa7szSbBPWQBEJnFqP1AGb0HGiklc9Z4dIYr5tnYkKbIJqSJTDX9nasIFKyBorzwb6UQpJVhavuekGFpASCMbuKIbA53L6S6r6TYUCaLTYYbkHF/0brPWzgyG7gVxzHbbetmX6gdtXhu/E77pzSiBqDl6Vxf6tFvUsNlSO3AZaM2A+qKyB4zEV+66+23cmAywPsyu6Cxzhex9+kBtqklo5d/wIbBUD0nB5ho2azr8nUQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022075727099003)(56012099006)(261022113327099003)(261021130227099003)(261022115727099003)(261102123227099003)(261021135927099003)(261021121427099003)(261028144727099003)(261021123027099003)(261026140227099003)(10067099003)(261026121527099003)(261026130827099003)(261022105027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Znh6N0UwNVZCbDBiQ3YwYXRFRTZtamFFdlpqcG03c0pndSt6RWUxS1ZUN0FM?=
 =?utf-8?B?TElQOVFuT3ZPcUZXUmpKQUdON0pGZnluZ1o3YW9URzRQYlRGS0xCYmRtYnl6?=
 =?utf-8?B?a0djUTA0Q1dxTHNwSEJLc2JxRHhVQVlFSE1OSXp4UGp0MFowTkJGazJ0MWVR?=
 =?utf-8?B?NjAvMXBTZ0tvTjBNRjRsbHF6MThML0RVQXp6QjdaYTY1SXNwUjZXMFQ2a2dD?=
 =?utf-8?B?d1RrRHByWTlYcmc1RmZncmQwNlA2Szl0RTFDbUVzMCswa0xuV1BKWk43VHFS?=
 =?utf-8?B?cm1uWEFnbXJSUWJmcmlIaS9KYVdhNkxPSERZaWZZQUtiNFlxRzdYOWw3bm95?=
 =?utf-8?B?cWN4NnBubHJIMWladEpEYk5ZbWJ1NzYyOTFYNVdLTWdtbVpDeUNJNkluZUxR?=
 =?utf-8?B?RURrSXhwcFpESEhPUjVzdGw1VGl5NDNpNnJCVjZGTE9uQU9HK1FtOStaMmxL?=
 =?utf-8?B?RmpRRk05dEhQODNCMFJua1BuREtpVzN3T3hDUDNwMHpndGxYSFNia1JkdUNI?=
 =?utf-8?B?a3JBMTREbStyY1JGRWdVUG5MaEwrRzJ0S3J6emRIczYwd3FJaU1ZUE5iWlBv?=
 =?utf-8?B?TmZGUzdsbVpodHZ0aEtPWFhCZ3cwOHR4ZHRyV216TW1yMzJSWi8ybGhuS3ht?=
 =?utf-8?B?a25nbkZ4RTFuV2I2QkQzanpvbHVNNXJWVFVJU2QvV3VyRGVZTmJaNlBrQjdR?=
 =?utf-8?B?NXd3VHFOWXZDTEl3UWtOd05TQzFFUDJRcE9OU1VuOGJVaUozeEhxek9JdTRH?=
 =?utf-8?B?c0VHNXp4Qm9vQS9jOXcwU0V2K3BoaXJXWklPQTVUdXZySTJaOHdhUnYrUUNE?=
 =?utf-8?B?RERLaFVsM3ZtUk4zSTI0L0VrOFF4Z2ZLRFdIMGo0SHYrUmU3QlRQa2VxL3M4?=
 =?utf-8?B?dmJaYnUrall1bFBOSGVkK1J5cEk5Y2pudUlhbnl4NlR0TGhkN1BWN0l6TGlU?=
 =?utf-8?B?eXJRbkRnbXZrR09pd055RHdYWFlramJLM3I2ZFZYWHFObU1SbGRQb1pzSGd4?=
 =?utf-8?B?RGlCa084NWNxU3NhMW85NFZ4WG9uUjM1T3dkY0txSW1lOC96VkFydXJUTkRD?=
 =?utf-8?B?dWE5Q1FOaWVBOGxNV0pJTnNjb0huV2FQSmV4RTZlNVFUK3BmcmlMZzEvek1v?=
 =?utf-8?B?NDlCUEI0d2xiSEd3TDhLakhFVlNTS1YxSjJrRzJvNUJTTHRmYkdRaU5NSVRX?=
 =?utf-8?B?RGxndlgvdkcxTzNMOU5iUzRKQ24wRW9Sdy9XMGZJSTFKcjBxRncwOG50WXlI?=
 =?utf-8?B?L3dwMVB5NjkyS1BwQW9kTFJRa2N2Z1VVT0IvK1NSemJ2ZnhYM0NxbFM5TVVF?=
 =?utf-8?B?MmF2UndZY3drMkJIL3E2U2V6YUh3dzM5VHkxYk5oZ0xFRmZsOHcybndoek1s?=
 =?utf-8?B?ZXNHNVlmcFlUbHQxL1RTVlNxK3VmandyTWc4bEFxZThLbGxMeWdYR0FlVkhm?=
 =?utf-8?B?emI0ZzJ4ODNXZnZrQ2JKMmdaVStJRWVBcWFBWUh2dnNxdVJjaE8yN0xBU0JZ?=
 =?utf-8?B?YnFzWis1MWtmc2kvTnd6RVF3RHZ6TmFubGJHQk9haXcraWFkeGcvQ1pxcjJu?=
 =?utf-8?B?QU1VRjRZOGs5NG5zYTVoajdkUkI5b2o4NEVuNFhMbEtWam54Vm1mS0tUZmd4?=
 =?utf-8?B?ZmFoRGVrbDJwbm9hRXAranlXb2p5MDZZQklPVmVZUkF1cFpIUTZXU3lmcWdI?=
 =?utf-8?B?VDF5b2xrbU9mZnFFQzZKZ21nU2RxejJTTlNCUTJSZXpWN3FvVE83bGRoSUVw?=
 =?utf-8?B?WFFkQ3BtV2NsVGtBbXhHYzd2N09Mb29tVWJsQzRCeXpCUXF6MERPclQwc2tT?=
 =?utf-8?B?MXZVMWUwblIrdDVCdXdZVzh3VGZ0dDJRK09LdEVrT1ZqeXJLUUN1RjZwTVRD?=
 =?utf-8?B?NVpya2pjdGJoaFVleFE2RmpEM0dCNUZnT2FEOW02U00rSGFlRnV0eEJtZHA1?=
 =?utf-8?B?TTUyQ3Iwc0MzMmZwTVB0RTNMUmpwZ1RZL3RyblM0YUFSUTBKT0tDMGFYUFo3?=
 =?utf-8?B?Z1o0SU5LYTVLWm5ycVpnTnNkanVmN1AxOWpaNkFISXd1cWVEWTVtWGJOQVh5?=
 =?utf-8?B?UFJvMk9QeWdhYStUOW1kOWM4Y2FDZXNtQUdXV0VwNHM4QWw2YlBRWlNaNU9i?=
 =?utf-8?B?NXVLRTdkeUdTNWZnMDdOSThiUnBncmlqb3lOdzZtNGE0S1h4cnBERU1wZ1VO?=
 =?utf-8?B?Wlg5Zm4xaXp6ZXBFaVg0Z2hac0RvRTBxZmM2VEFaOG96bXRBZ0tXL1ZuVEM2?=
 =?utf-8?B?VWpDYVB6ZEprekluY3FaVEt6SSsxaGluVWVXaExQYm00MmpEb2tSNXVIUGYv?=
 =?utf-8?B?UzhhUkFFak03cGpXS25TR0R1RjFyRnVYS0xkQ1lEc1daaFVyOEFIcjRHYkxv?=
 =?utf-8?Q?AX3NZoN0j0qbEA7A=3D?=
X-Exchange-RoutingPolicyChecked: Af07r2J8N0tW1GCksKw03o6VTn4r7sQQ8duq2SMxDs7qu/ph5LIRSxTCYKsEmtF4SxYOr8UH93JOjJALY+dMWcC62svItJRoBNxxqZvFWnnXWVxwOkpbX/BaZnLHTVTGY7On35aR8tzOqn3qP0I2rLYvf55wU3gzMxaL+90mvlObh95/DGpI+Kyd2H10J5EXPIR1owD3DTDJNpNKFcgESSitK1HUx4MTSc036jM1RDF9+WMnrXpynyhT28ZhW7y1R0L7FgWdMgihm1LRkrDCL4Ws06h67i20sTLUNH7G9DKpfJIBF5MppFpQWLAb6u7xXNj87aznmJzS7WFH4rZEXQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35a73a82-ccd2-4389-4e4c-08df5708e179
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 21:59:36.5545 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M/MZmfdHq+UD/hTmetP5eOpfJVzCA1tVOuSN4nxON0CfVXzew+2y4dqT/W7Qf4HKBhXyBc1PnQUO3weQN9K/2P3JlRUlGZhOQPf95O765P0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR02MB7091
X-Proofpoint-ORIG-GUID: vi7dZ27XyyOlklobNDepnyYP1cUDaq64
X-Authority-Analysis: v=2.4 cv=LOvz05W9 c=1 sm=1 tr=0 ts=6b1b20cc cx=c_pps
 a=6kjKZ7CY8GAURWpkwvnN0g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=_-M8LpHI31CeLmyZm6wg:22
 a=64Cc0HZtAAAA:8 a=b2h_BSCmiqINinuOD8AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4NyBTYWx0ZWRfX3vRXo4YQ95Ai
 zFQGlLnZPBinQa8sfn9EProFS7JtAQIHiH4esw1li7aPU8OKwR3ntuZ/KWnVmoyHyPtM67B5Kel
 nSc+POFJSq1Jowuefecct6jDEnc25mkF0JmA52rfWF3iczKKZ0NIV0ROk/8fk9bkCxB+Ko8Drfk
 HRZay18GQJ6URfOZ56+QVHTSQLcstNJz78ZE6BgNM978W4HjuzfUelO75I6zmb4SbiBtYk0TDwl
 tDgXMtZEImiwjd5YjJw33eV8FoUzVZzlR+0F1CPYinYzewTL9hE8IXVSGHM/40qvVwdY4iCSGzP
 +kzeMn+G6DOH0WRaPKkjfF7cUXvUG22U9r8tZTe523OgIVX5uNqycHhwYiW/AulhfYMaOHHjnoU
 mesHyhQDy6Zb7gwmaqnQ96ZzIrks+n0g0+DCcv2g+wsNrdfmL1EGRgRnqxwAS/jLWV3rg51yFce
 +slBgETgbx1NUz8vdrA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4NyBTYWx0ZWRfX9Wo0+Xt1b1N0
 r9Ski9nKIYgT0gwruM2lzzZx/Kz+JKoI/GCMLXE3dujGVQ7JQIvXRGEEv9CbuCef7pblz9XMpki
 vhjmFpFealLod0NyS8i9x2GpFxkt6d8=
X-Proofpoint-GUID: vi7dZ27XyyOlklobNDepnyYP1cUDaq64
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 21:32, Pierrick Bouvier wrote:

Hi Pierrick,

> On 12/10/2026 1:00 PM, Mark Cave-Ayland wrote:
>> On 10/12/2026 18:25, Peter Maydell wrote:
>>
>>> On Thu, 10 Dec 2026 at 17:42, Mark Cave-Ayland
>>> <mark.caveayland@nutanix.com> wrote:
>>>>
>>>> On 10/12/2026 10:26, Peter Maydell wrote:
>>>>> I think that where the bus we're modelling has a concept of "devices
>>>>> on this bus can issue memory transactions", we should typically handle
>>>>> that with bus-specific code. We already do that for PCI (usually device
>>>>> use pci_dma_write() and friends, which work by getting the AddressSpace
>>>>> for the PCI device using pci_get_address_space(); the AS is set up
>>>>> appropriately so the devices (ideally at least) see what they ought
>>>>> to see.)
>>>>
>>>> Yes: this was certainly one of the examples I was thinking of.
>>>>
>>>>> Where the device we're modelling is just something that can issue
>>>>> memory transactions and isn't on a particularly well-defined bus,
>>>>> the best way to model that is for it to have its own AddressSpace
>>>>> (initialized by passing it a MemoryRegion* that defines what it
>>>>> can see). This is likely to be the case for anything that today we
>>>>> model as a SysBus device. I think of this as the outgoing-transaction
>>>>> equivalent to the "expose some MemoryRegions" interface that these
>>>>> devices use for their incoming transactions. (The way an SoC or
>>>>> board model can wire the MRs up is very roughly modelling an
>>>>> "interconnect".)
>>>>
>>>> I'm just about in agreement here, although I'm wondering why does each
>>>> individual device require its own address space? In the PCI example you
>>>> mention above, there is a single AddressSpace which is stored in PCIBus
>>>> which is passed to all the devices.
>>>
>>> If every device on a bus has the same view of the world, sure,
>>> we can do that. But where they don't, we can't. And "sysbus"
>>> isn't a bus, it's just a (rather bad) set of QEMU APIs: not
>>> every sysbus device has the same view of the world, so they
>>> can't share an AddressSpace.
>>>
>>>> Can we not use a similar approach and pass the AddressSpace into the
>>>> device? For a set of SysBus devices they should also effectively share
>>>> the same AddressSpace (note: what happened to Akihiko Odaki's "memory:
>>>> QOM-ify AddressSpace" series?).
>>>
>>> This isn't how the design is intended to work. You pass in
>>> MemoryRegions, not AddressSpaces. This is because you don't
>>> know if the object you're passing the MR to is going to directly
>>> use it as its target for doing DMA, or if it's just using the MR
>>> and assembling more things into it and passing it on (like what an
>>> SoC does). It's only within a device which is an initiator of memory
>>> transactions that you create an AddressSpace. The AS is effectively
>>> the API for "I can do outbound memory transactions".
>>
>> Thanks for explanation. I feel I must be missing something here as to
>> how the SoCs are dispatching DMA memory accesses for MMIO devices, and
>> how this is different to buses such as PCI and ISA. Can you point me
>> towards an example device?
>>
> 
> All the devices that currently use address_space_memory or
> physical_memory_{read,write}.
> 
> For instance, the dma controllers:
> 
> k230_gsdma, pl330, xlnx_dpdma, xlnx-zynq-devcfg, i8257, sifive_pdma,
> rc4030, omap soc_dma, next-cube, ppc440_uc.
> 
> In addition, some other devices do direct access too:
> - network: ftgmac100, npcm7xx_emc, npcm_gmac, imx_fec, ...
> - usb: ehci-sysbus, ohci-sysbus, xhci-sysbus, ...
> - storage;: ahci-sysbus, macio IDE, mac_dbdma/macio, sdhci, ...
> 
> and many others I didn't list here.
> 
> As Peter said, some devices have a direct access without going through a
> bus, and the existing API is basically a mix of:
> - physical_memory_read/write
> - address_space_*
> - dma_memory_*
> 
> The two last are good and can stay as they are, we just need to get rid
> of the global address_space_memory. Also, we need to replace
> physical_memory_read/write, with address_space_*.
>  From what I understand dma_memory_read/write simply add a memory barrier
> over address_space_read/write.

I do understand the aim of this series is to completely remove 
address_space_memory and physical_memory_{read,write}, and I also agree 
this is a good thing. The part I was querying above was this part in 
Peter's reply:

 >>> This is because you don't
 >>> know if the object you're passing the MR to is going to directly
 >>> use it as its target for doing DMA, or if it's just using the MR
 >>> and assembling more things into it and passing it on (like what an
 >>> SoC does).

Specifically the question is what are these SoCs doing which means it 
isn't possible to pass in a (mostly shared) AddressSpace and simply 
dispatch the access via address_space_write() and address_space_read()?

The suggestion above is that each MMIO-mapped device requires a unique 
AddressSpace due to some dynamic memory region mappings that are being 
implemented somewhere in a SoC. A device on a PCI bus can already manage 
this using various QEMU IOMMU APIs on the shared PCI AddressSpace, so 
I'm curious to understand why the SoC world is different here.

>   >> (I vaguely thought we had some provision for "if two ASes are
>>> both working with the same root MemoryRegion then share some
>>> of the internals", but can't find it. Maybe it was just a proposal.)
>>>
>>>> Another approach I've seen in the i8257 ISA DMA controller
>>>> (hw/dma/i8257.c) is to define a QOM interface for managing DMA accesses:
>>>> maybe this would be a better for more dynamic scenarios such as hotplug
>>>> and IOMMU?
>>>
>>> i8257.c seems to do DMA by direct calls to physical_memory_read()
>>> and physical_memory_write(). This is the kind of "assume every
>>> device has the same view of the world" that we want to remove.
>> Oh I definitely wasn't suggesting we want to use this approach
>> everywhere - the question was whether it makes sense to design a more
>> formal QOM DMA interface for this purpose.
>>
> 
> It could maybe help to follow the code, but I don't see how we could
> ensure the right thing is used in the right place. All the API we have
> that are supposed to be "clearer" without cleaning the old ones end up
> being used wrongly.
> 
> I didn't audit all the uses of dma_memory_read/write, but I'm pretty
> sure at least one of them does not really require the barrier it's
> supposed to add.
> 
> Also, the logic that a device owns its personal link to physical memory
> (address space) is a good design IMHO. Moving that out makes things
> harder to follow.

ATB,

Mark.

