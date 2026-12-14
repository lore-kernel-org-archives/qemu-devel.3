Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6A2606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=omJry5s6;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=wuvUu8pb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd9SY-0006vU-0P; Mon, 14 Dec 2026 12:03:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd9SI-0006pL-9O
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:03:19 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd9SE-0007C9-Ie
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:03:18 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBGOP1387587; Mon, 14 Dec 2026 09:03:12 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=vltMo1dN6YjY/QFZqkO+4sKQDa16SOKZKrsY4GMTd
 hg=; b=omJry5s6RrMO/RH/D6p3OCxTXLI4OGfcRCIRHgu2GTWsAFsg4z+sA5EKx
 oOt/r7woFnXPiefzGuk0rFtUoFXlUVB/g0fclgekT2+5UeKnkpbDbxZ45WjafwCz
 EQRyicEf3nFn8rAIoppa/PfghIGJubB4cncRqEoYGg2uq6czUvFRxog79/vJGoLT
 xOuXCOvjYc42DAN/IpgIlJ0AHQRTmtCW8lYvZGfh8N2jjNrtUggney86wTxP/8J7
 8VmiE85hJZGAEk6xbBTaqt4TN9nQFTajrvxN3Ylv1s0ErQMROp/2aHwtBVIM4aNK
 beqOmkNI7u0f4T6QCXwrUJCFu4xVA==
Received: from ph8pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11022089.outbound.protection.outlook.com [40.107.209.89])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jjaqmsfsf-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 09:03:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pLWeGuF8jmGqxg1uYqiYKkkJFv9PaBwLGXbgul2Q6wYmSp+Bm/qTIm6ngWlXxr13saQ7igj9+vXo9Wxu/Dom16iUJs/BRHc8EQTVzZFt3BcS9C9V6xEyviBwTESQBS//zxczGb3BprvBXTCEKl+Sqe36zjdcwWvLIdYeW6LIhbJj6CFf9U0ZETBYlgGlNsYeo1PBOFAP9C3OZRkqyXwcTdJBwp06UYk03qSzDcESDJXnM+EDKSq35n2AOci08fCae9iTFhPfLXHgZ3YHjXQXe7dq1YZMl4INGW9Y3Y7prJ+wl6NDqHw7yNls5yonU81cgK/i58DBTnwDIQiyJ/0ydA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vltMo1dN6YjY/QFZqkO+4sKQDa16SOKZKrsY4GMTdhg=;
 b=bgmMaMuHQYM7siJK8W+zOiv4OylurQpnATHfdRIVCN4lN/5fFLqJGXYvCB7w31j0CTJOqRSe0B31ES+ChraklXwkI8BXE0GwTHf0OdNGbp9Rfn9eO3qgTnwoE2SN3lgRu/zMm1WaPo2o8sSZ68FAcNMhrdTeoG9Bccku/UDiKvbKHIzod+sSEQDmg7u8SWnLV0SERrEVPEieVL+jmK7TVNH7Kz8eJ0FX6MenBZq1y6KDvdYQ+jKDlBOa2HiPAa4eTNwYlRQVNPpRYMFx0zxWZSlTjwUJhYYsLn12qZoeptHSu38dct8s08rBE3Y0aHQeicbHTGm3a8PjNSkQysCRyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vltMo1dN6YjY/QFZqkO+4sKQDa16SOKZKrsY4GMTdhg=;
 b=wuvUu8pboPHUQ/PuUVO+efCTASradDybrZMNLYWwGMGKD4Bkj1SqBHiKIXiHA32bg+ADOFl+7zpW/Tv/jScBuUpdlMQ4ILQyFOUrsZoIPoZyQ3jd0kA8CXLV39uUXs/D1RYwbTLYefJXZAhEuAzU/KN7UGVUYlzKrAYM+4x8w6cd6dRkqjEvOnHhndGE25Xue6JAACjlWNq8aL1GOeYRiwWfwhADA5o6y06JXyVnNYLJ9DXFC5Fm7uiFWnqcG0ZMLArDW/t3rQZ9YSS+pPuDdO7P121EQ+DGx065bg3z35gzERVUvrcWjF+KS3DZXaZJHlDbi72tS7Nc1qqO4s8t9w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by MW4PR02MB262250.namprd02.prod.outlook.com (2603:10b6:303:232::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 17:03:09 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:03:09 +0000
Message-ID: <45aea598-61b7-477d-80de-35aa63161bf1@nutanix.com>
Date: Mon, 14 Dec 2026 17:03:05 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 7/8] vfio/pci: Extract ROM handling into
 pci-rom.c
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214072545.3299178-1-clg@redhat.com>
 <20261214072545.3299178-8-clg@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261214072545.3299178-8-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0235.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:315::12) To MW4PR02MB7153.namprd02.prod.outlook.com
 (2603:10b6:303:65::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|MW4PR02MB262250:EE_
X-MS-Office365-Filtering-Correlation-Id: 486a7c6c-2a88-4e61-0d09-08df5a042154
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261021130227099003|261021133027099003|261026140227099003|261022113327099003|261026121527099003|261026135527099003|261026130827099003|261022115727099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261021135927099003|261102123227099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: ly2FNdyknaCBTp2gHnvWo0AFuAdJl+/4MAx23GIsF9gUaO4QLL+UuMSxpgkyk80qLQM0lLMfRU1lGrFKV0bzaE9py5y2Q79UH9Kf9QaUF2ULSr8dfjWVnXQMuGQIZukbhIqbcPK3uGjjq68czgQGL9XsjwG/2FZ4qwnmPF2qN3raqIpD6D9YbRsa6zfg1C4DQUkZeqs0XpkVz2JJQ41azRp7zlSSs0UOig2TWtyZ1wE8jQtUyxy9nA12wxB9pcMkquRXoOcyFG6DRmHX3rSq0nveWLOY/f1gsN7lFu/HEuc7iT/h5QFMNEGRycn+sCbvnDEwNgpH58a9FEriQ+R4CYbilkEJvR0XgxaijFeX3avPLIZTlX18C9nM0Em52cU18AA6iBwEWZSKgGpya26fXI3rGCHwMsEj9UHLWEK2MMy/cobKiduGc7TgEXo5pgFntx21373aBTWw7z7gqXbayeHgJHOsR3Vi58kGUeRBTkQ8SptbgkZ/06SGsS+KfQD6NagTxCqLa11jqHTIzPVvkrMHpFRQPSb8SmvGlADTBDy60x0/ZQ7Z1qohf3DeGigQyvFk6l9npPVi7e5k8D+1XEE2Rt9w7jJGqEi0t3tMcbssLPtUVf6HgY8RWwtTvt3XCRgG9pAQFsHkoRq9OCuBcAkD78id4JiM76dNmi0ag/E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021133027099003)(261026140227099003)(261022113327099003)(261026121527099003)(261026135527099003)(261026130827099003)(261022115727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021135927099003)(261102123227099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K0FKQ0hSOGcvQTJRMWphV1V4bXB0UzJXVEMzdy95MXpUT2U3SnlWTXI5VUUy?=
 =?utf-8?B?akhzSVpqVDlKQ2VpRnExSWgrdDVWQ2tpNEpUQTMzdGxFdHZuY1IvajR6NVJu?=
 =?utf-8?B?Nk4zU3NGTVpweHhzMTRjRW1CM05RVkFFN0xMNUZUazkvRjExa3diOVhxYVEr?=
 =?utf-8?B?MGYwVTZmcW5NeW9ISFdNMkoramtTUUtaNW9HUmV5TnVZOVBxSnNlN1d3Q2pK?=
 =?utf-8?B?NmhLYXljOFlGUVY1NDdpeWZ2UFJVdG1qSklOeEQ4VVdWRWNZdU5oUmpNeEdr?=
 =?utf-8?B?VlFycXhJYzdVWmxra3N1RmRJeWRKS3o2TnpxWXY3MTJUa2s5ckY5QWRRWTZu?=
 =?utf-8?B?MTNRckxzYmJXMkdlazdvQlY1MmlmbmcxdXpzSmZJYXlTSWVjYVFSL2Q0WW5K?=
 =?utf-8?B?Z3haSzRsTk4zWE0zL3JRQkRUK05YbVpiSDArN29TditHZDYrRXJ3a0F5RWhM?=
 =?utf-8?B?YVVLSjN6bFVDSktiK2psMHovNkVIaXZONWNUY3pwcW5MZ25CTEg1VkpmL2Nr?=
 =?utf-8?B?MXRWNUh5TnpNbTJ6L0hrWnFXZ2tGY2N5U3hoeDh0QmlQbW1telU3V3A0RElz?=
 =?utf-8?B?RUpZTWRDSjhnNEV2T0VEZWdmRElrWHJaR3AwUEc0UVM3NWpJbUFkbng2QVhq?=
 =?utf-8?B?K3IrL1pXZDg2RkpJZW5wMXl5WFQwM0pTb0NoeVl5dWlhVXZ2TEZmMjJEVVBy?=
 =?utf-8?B?T3lJdk9IOURpRkk3S2lOZXRzL21jNGFyUGVrb0I1aEZTUUsrVVVXbFVJbkZS?=
 =?utf-8?B?aUV4aGNwUEgxMVhWKzFIbFpBZW96N1h2OUVtM1NqQlpuRE51WTVoeTZkRFIw?=
 =?utf-8?B?cjQ5ckp4RmdNQlh4bGh3VXBpUFMxNytaM0lwQ001ajlaYkxqM1FSUWZkZHBD?=
 =?utf-8?B?RTNPZktMTVlDSjQ2c1FLQTN6YzR5ZStDeXgra2V3UGJBdE8rNng0ZVpGMmJi?=
 =?utf-8?B?YnBBZlk4TjFZems1VkVzNWtpdTA1TUxYaURKVi8vTGduSGRTejM5VHhyY0JK?=
 =?utf-8?B?UjNtYUhSTUppcEZKbEcyUHZyQVUvcWc0YmtnWU9uTHZJaXVSK3ZUY3ZvZHVR?=
 =?utf-8?B?SXpaWDArZzRTNXp3ZURVZjRBUThJdHBlWDhFUzFGc1V6a2NQMEludXBXUExa?=
 =?utf-8?B?aUNTdG9SelZwaTdqY05LR2lNckt5Z0I3UFVyY3hhakYwYmJUaVRhTE1HRXRy?=
 =?utf-8?B?VHJhTUhoeE9ld1N1Y01oL1I2a2daZXFKWVc1L3EyVFk4dVpFNjRCT05hZHZJ?=
 =?utf-8?B?VERZay81bStKTkx6WnkwdzhhSitKVTk0cE56eHp5dlBzb2d2R2loTFQ2VlJO?=
 =?utf-8?B?c2E1bzNVYXNwbnpXb0t0d2tpV1RrdUxWU1B5QmxweFNZREJMT1p4dERKd3o1?=
 =?utf-8?B?dU5xZlM1bXU4YUdTbkdLQWcxKzlSR0JGUGNUVFppY1BKclZ4UldoNnhJampQ?=
 =?utf-8?B?TEQrNmN6Ly9LdEhuNVMvUVBxR1pUZlUwSGJhTEFHQk85UEhhWVVtaExzcVBG?=
 =?utf-8?B?TzlCNTYwemNDallQTVA1Y0FwcE5IalVHUGtpNmlDdWlLSzVsaFowNWNYbUw0?=
 =?utf-8?B?OXl3eTRlRzEydFJReWduS1BCNU9zVjlhaHAwREd2TVFKMDNIU1RRMEtZYlNK?=
 =?utf-8?B?NjNhSXVaU3V4ZEErU1g5NUl6RHRXWnpXeGw4YXdCNmNMaWpHdmtXclphNGRM?=
 =?utf-8?B?ejk0aGNmOGRqQXFFb2owZVVoTDhrNGQ1Qm1Sbm8rR25yRWhjTk9QR0o3Nk5M?=
 =?utf-8?B?VFpySlg2YjZPWmZVekxyWmRsRmtXaDUwVDdVYlJJZjhZUnVISW42M1E1ZlRU?=
 =?utf-8?B?SXJZMGVrbGswcElFSmFLYmxicWUzMWllTjBNbnppWWNlbHVGcWVpdDNFUG5M?=
 =?utf-8?B?bno2VnBEZGQ4dmNCWUhZaERyVUFUYmJid1FqYkMwWW9VOFpMZHFKWVFJeWM4?=
 =?utf-8?B?TXlkQkZwVHErSEtiTzUyM0xDcUltbllJbDRNOFZ1NFJNTFVkMDlmUUV2MXRl?=
 =?utf-8?B?a3htRk1YUGFleVBIMTQrSzA2K3R4Tlc3K05acnpqdUlrR1oxbnM5VlRzSFRn?=
 =?utf-8?B?aVM3NDhsUmoxY1FJVm5nVStscU5OVlpQc3pvYVVsbkVlVEd1Y285UkRWVVZx?=
 =?utf-8?B?cGRCWGVQTytZOWtRK3B5L1F1MGlsWHJTcFRYUXd1K0hMOW8zQi9VTnE2bnJR?=
 =?utf-8?B?YmRTVkthbDBlTk84eUpnazloS2tTamJPcHpZMTEyTk0wNzRtQWFiaXZuQnI3?=
 =?utf-8?B?Z01qTTRaTHh3THNGRUM3QzEvSS9tZFpTK2lObU8xV1VKUHVIajd0RHJLOGdM?=
 =?utf-8?B?OVpOakpHd3hJNy9qS2VWVUpvWnhRMXpKSldVSVYrQ2x0TXpvTFU1S0tEOExi?=
 =?utf-8?Q?9LOQ8eqOp1VbqxK4=3D?=
X-Exchange-RoutingPolicyChecked: c3SHfGJYZwbGBD0EtumgMUbmFJKHTor/BQ8POsdWJUmsat6N8pJuiHAuyMj6d4+trSvFCpNkYOzZavnLa1lTtXTrVxqJWYPdL5R6zlW3eFXEpZCf25Fdm9SsM/LMGf9obkwL38DHVErH+k3ApWIp1QPsWcc41aK6iwkZQINrWdLUXBddLuUHElRxJmiyrO9z7Rzwnqzf2c0WHaEj2WX5GGTaW1VZWS6lfaLaRM/OadBBCUmvddfmiK7UFkSdRlXXGw4WDjY30XX/ofUN58l6H4bbXOVU0gfgIC2f7gLIBciMcLB7bKm/iD0BUXvd/f3KWYOGRGIGUsz7nrrrxlBrGQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 486a7c6c-2a88-4e61-0d09-08df5a042154
X-MS-Exchange-CrossTenant-AuthSource: MW4PR02MB7153.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:03:09.6894 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rd1V4pRhxLG2Yis504GYYiKJbSzYuHp275/biJdsb9X/EUq1NVkV4DZC/VMBx1wsfQ1b70jsWoO1m7Pb4WmMEKMWUPboVBZ8F7nL1VAD/cY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR02MB262250
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXwcWvNPMqTQgB
 r1+jmTOuiEzR5oZ0AqpafOEugbyUYKJdhvod+pHXoELGdgxFGnJIWt0VMxy17BJ7KUnU/cuBl8V
 cHNgRmv23Zf7+DZx2itxozwaJH+Vb7I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX3qWp/mxZX7AJ
 6T5S4xoZxzNsdNUpY4nStOkFAFPA3NYtkCQ+z4d7V2WwRwcqu06DLMGheTCxX/LN7O9BrFEXNlc
 HYXChXAUBa4FP0aTv2w5iJ0CkzNfDW5Bl36WH2f7Qy7i9V1CuxaSx/d0wylweBggRHj1c1a/KXN
 dBFmuoZ7NB3bVt981F9YBdCsJ/nyX6fziPLfd34mZqwgtvTCtXfc3gWYSADixDxCjZkrpUz5/TP
 YdAr5PDJzbahE/YceE+RgPEfJcXlhtVl9IYkBeBFPm56YdDHTvrqAdWsrQHi5qTjC6v0K788LVG
 OkmbqXmE+N8QZECQrbkb8oTYwldeGHepvVy0sQoGefTsfuDU9y3zJxL6jHw2X1RE/g/w+k9Y1+k
 tEUULvYh+XQTC8zm9O9smCexqCjYH2wroGWwey9yiEv4Hi8FeXtDP1clK6H4O6Nrk3mQO+zqGGP
 Y96lgYKIGGbsOROyfMA==
X-Authority-Analysis: v=2.4 cv=esZKXYpX c=1 sm=1 tr=0 ts=6b202150 cx=c_pps
 a=kIIydkLLkU7OvItTzr+vAw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=hbLzT5G3ttviC11dYi8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: pNe1fpcYrQMakVZLNTVWFe-7cK9SuqbE
X-Proofpoint-GUID: pNe1fpcYrQMakVZLNTVWFe-7cK9SuqbE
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

On 14/12/2026 07:25, Cédric Le Goater wrote:

> Move ROM handling routines into a dedicated pci-rom.c file.
> 
> No functional change. Retain existing license 'GPL-2.0-only'.
> 
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.h       |   1 +
>   hw/vfio/pci-rom.c   | 239 ++++++++++++++++++++++++++++++++++++++++++++
>   hw/vfio/pci.c       | 218 ----------------------------------------
>   hw/vfio/meson.build |   1 +
>   4 files changed, 241 insertions(+), 218 deletions(-)
>   create mode 100644 hw/vfio/pci-rom.c
> 
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index 5231dfee1da7..cb05fa3cbc7a 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -251,6 +251,7 @@ bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp);
>   void vfio_pci_config_register_vga(VFIOPCIDevice *vdev);
>   
>   /* ROM */
> +void vfio_pci_size_rom(VFIOPCIDevice *vdev);
>   bool vfio_opt_rom_in_denylist(VFIOPCIDevice *vdev);
>   
>   /* VGA */
> diff --git a/hw/vfio/pci-rom.c b/hw/vfio/pci-rom.c
> new file mode 100644
> index 000000000000..c8c59727bf7e
> --- /dev/null
> +++ b/hw/vfio/pci-rom.c
> @@ -0,0 +1,239 @@
> +/*
> + * vfio PCI device - ROM support
> + *
> + * Copyright Red Hat, Inc. 2012-2026
> + *
> + * Authors:
> + *  Alex Williamson <alex.williamson@redhat.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-only
> + */
> +
> +#include "qemu/osdep.h"
> +#include <linux/vfio.h>
> +
> +#include "hw/core/hw-error.h"
> +#include "hw/pci/pci_device.h"
> +#include "qemu/error-report.h"
> +#include "pci.h"
> +#include "trace.h"
> +#include "qapi/error.h"
> +#include "vfio-helpers.h"
> +
> +static bool vfio_pci_load_rom(VFIOPCIDevice *vdev, Error **errp)
> +{
> +    VFIODevice *vbasedev = &vdev->vbasedev;
> +    struct vfio_region_info *reg_info = NULL;
> +    uint64_t size;
> +    off_t off = 0;
> +    ssize_t bytes;
> +    int ret;
> +
> +    ret = vfio_device_get_region_info(vbasedev, VFIO_PCI_ROM_REGION_INDEX,
> +                                      &reg_info);
> +
> +    if (ret != 0) {
> +        error_setg_errno(errp, -ret, "vfio: Error getting ROM info");
> +        return false;
> +    }
> +
> +    trace_vfio_pci_load_rom(vbasedev->name, (unsigned long)reg_info->size,
> +                            (unsigned long)reg_info->offset,
> +                            (unsigned long)reg_info->flags);
> +
> +    vdev->rom_size = size = reg_info->size;
> +    vdev->rom_offset = reg_info->offset;
> +
> +    if (!vdev->rom_size) {
> +        vdev->rom_size = 0;
> +        vdev->rom_offset = 0;
> +        error_setg(errp, "vfio-pci: Device ROM size is zero at %s",
> +                   vbasedev->name);
> +        error_append_hint(errp, "Device option ROM contents are probably "
> +                          "invalid (check dmesg).\nSkip option ROM probe "
> +                          "with rombar=0, or load from file with romfile=\n");
> +        return false;
> +    }
> +
> +    vdev->rom = g_malloc(size);
> +    memset(vdev->rom, 0xff, size);
> +
> +    while (size) {
> +        bytes = vbasedev->io_ops->region_read(vbasedev,
> +                                              VFIO_PCI_ROM_REGION_INDEX,
> +                                              off, size, vdev->rom + off);
> +
> +        if (bytes == 0) {
> +            break;
> +        } else if (bytes > 0) {
> +            off += bytes;
> +            size -= bytes;
> +        } else {
> +            if (bytes == -EINTR || bytes == -EAGAIN) {
> +                continue;
> +            }
> +            error_setg_errno(errp, -bytes, "vfio: Error reading device ROM");
> +            g_free(vdev->rom);
> +            vdev->rom = NULL;
> +            vdev->rom_size = 0;
> +            vdev->rom_offset = 0;
> +            return false;
> +        }
> +    }
> +
> +    /*
> +     * Test the ROM signature against our device, if the vendor is correct
> +     * but the device ID doesn't match, store the correct device ID and
> +     * recompute the checksum.  Intel IGD devices need this and are known
> +     * to have bogus checksums so we can't simply adjust the checksum.
> +     */
> +    if (pci_get_word(vdev->rom) == 0xaa55 &&
> +        pci_get_word(vdev->rom + 0x18) + 8 < vdev->rom_size &&
> +        !memcmp(vdev->rom + pci_get_word(vdev->rom + 0x18), "PCIR", 4)) {
> +        uint16_t vid, did;
> +
> +        vid = pci_get_word(vdev->rom + pci_get_word(vdev->rom + 0x18) + 4);
> +        did = pci_get_word(vdev->rom + pci_get_word(vdev->rom + 0x18) + 6);
> +
> +        if (vid == vdev->vendor_id && did != vdev->device_id) {
> +            int i;
> +            uint8_t csum, *data = vdev->rom;
> +
> +            pci_set_word(vdev->rom + pci_get_word(vdev->rom + 0x18) + 6,
> +                         vdev->device_id);
> +            data[6] = 0;
> +
> +            for (csum = 0, i = 0; i < vdev->rom_size; i++) {
> +                csum += data[i];
> +            }
> +
> +            data[6] = -csum;
> +        }
> +    }
> +
> +    vfio_rom_quirk_setup(vdev);
> +
> +    return true;
> +}
> +
> +static uint64_t vfio_rom_read(void *opaque, hwaddr addr, unsigned size)
> +{
> +    VFIOPCIDevice *vdev = opaque;
> +    union {
> +        uint8_t byte;
> +        uint16_t word;
> +        uint32_t dword;
> +        uint64_t qword;
> +    } val = { .qword = ~0ULL };
> +    uint64_t data = 0;
> +
> +    /* Load the ROM lazily when the guest tries to read it */
> +    if (unlikely(!vdev->rom && !vdev->rom_read_failed)) {
> +        Error *local_err = NULL;
> +
> +        vdev->rom_read_failed = !vfio_pci_load_rom(vdev, &local_err);
> +        if (vdev->rom_read_failed) {
> +            error_report_err(local_err);
> +        }
> +    }
> +
> +    memcpy(&val, vdev->rom + addr,
> +           (addr < vdev->rom_size) ? MIN(size, vdev->rom_size - addr) : 0);
> +
> +    switch (size) {
> +    case 1:
> +        data = val.byte;
> +        break;
> +    case 2:
> +        data = le16_to_cpu(val.word);
> +        break;
> +    case 4:
> +        data = le32_to_cpu(val.dword);
> +        break;
> +    default:
> +        hw_error("vfio: unsupported read size, %d bytes\n", size);
> +        break;
> +    }
> +
> +    trace_vfio_rom_read(vdev->vbasedev.name, addr, size, data);
> +
> +    return data;
> +}
> +
> +static void vfio_rom_write(void *opaque, hwaddr addr,
> +                           uint64_t data, unsigned size)
> +{
> +}
> +
> +static const MemoryRegionOps vfio_rom_ops = {
> +    .read = vfio_rom_read,
> +    .write = vfio_rom_write,
> +    .endianness = DEVICE_LITTLE_ENDIAN,
> +};

Very minor nit: possibly you might want to also rename 
vfio_rom_{read,write}() to vfio_pci_rom_{read_write}() in a follow-up patch?

> +void vfio_pci_size_rom(VFIOPCIDevice *vdev)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    VFIODevice *vbasedev = &vdev->vbasedev;
> +    uint32_t orig, size = cpu_to_le32((uint32_t)PCI_ROM_ADDRESS_MASK);
> +    char *name;
> +
> +    if (pdev->romfile || !pdev->rom_bar) {
> +        /* Since pci handles romfile, just print a message and return */
> +        if (vfio_opt_rom_in_denylist(vdev) && pdev->romfile) {
> +            warn_report("Device at %s is known to cause system instability"
> +                        " issues during option rom execution",
> +                        vdev->vbasedev.name);
> +            error_printf("Proceeding anyway since user specified romfile\n");
> +        }
> +        return;
> +    }
> +
> +    /*
> +     * Use the same size ROM BAR as the physical device.  The contents
> +     * will get filled in later when the guest tries to read it.
> +     */
> +    if (vfio_pci_config_space_read(vdev, PCI_ROM_ADDRESS, 4, &orig) != 4 ||
> +        vfio_pci_config_space_write(vdev, PCI_ROM_ADDRESS, 4, &size) != 4 ||
> +        vfio_pci_config_space_read(vdev, PCI_ROM_ADDRESS, 4, &size) != 4 ||
> +        vfio_pci_config_space_write(vdev, PCI_ROM_ADDRESS, 4, &orig) != 4) {
> +
> +        error_report("%s(%s) ROM access failed", __func__, vbasedev->name);
> +        return;
> +    }
> +
> +    size = ~(le32_to_cpu(size) & PCI_ROM_ADDRESS_MASK) + 1;
> +
> +    if (!size) {
> +        return;
> +    }
> +
> +    if (vfio_opt_rom_in_denylist(vdev)) {
> +        if (pdev->rom_bar > 0) {
> +            warn_report("Device at %s is known to cause system instability"
> +                        " issues during option rom execution",
> +                        vdev->vbasedev.name);
> +            error_printf("Proceeding anyway since user specified"
> +                         " positive value for rombar\n");
> +        } else {
> +            warn_report("Rom loading for device at %s has been disabled"
> +                        " due to system instability issues",
> +                        vdev->vbasedev.name);
> +            error_printf("Specify rombar=1 or romfile to force\n");
> +            return;
> +        }
> +    }
> +
> +    trace_vfio_pci_size_rom(vdev->vbasedev.name, size);
> +
> +    name = g_strdup_printf("vfio[%s].rom", vdev->vbasedev.name);
> +
> +    memory_region_init_io(&pdev->rom, OBJECT(vdev),
> +                          &vfio_rom_ops, vdev, name, size);
> +    g_free(name);
> +
> +    pci_register_bar(pdev, PCI_ROM_SLOT,
> +                     PCI_BASE_ADDRESS_SPACE_MEMORY, &pdev->rom);
> +
> +    vdev->rom_read_failed = false;
> +}
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index 00371bdc5680..600d8cf7d762 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -47,102 +47,6 @@
>   #include "vfio-migration-internal.h"
>   #include "vfio-helpers.h"
>   
> -static bool vfio_pci_load_rom(VFIOPCIDevice *vdev, Error **errp)
> -{
> -    VFIODevice *vbasedev = &vdev->vbasedev;
> -    struct vfio_region_info *reg_info = NULL;
> -    uint64_t size;
> -    off_t off = 0;
> -    ssize_t bytes;
> -    int ret;
> -
> -    ret = vfio_device_get_region_info(vbasedev, VFIO_PCI_ROM_REGION_INDEX,
> -                                      &reg_info);
> -
> -    if (ret != 0) {
> -        error_setg_errno(errp, -ret, "vfio: Error getting ROM info");
> -        return false;
> -    }
> -
> -    trace_vfio_pci_load_rom(vbasedev->name, (unsigned long)reg_info->size,
> -                            (unsigned long)reg_info->offset,
> -                            (unsigned long)reg_info->flags);
> -
> -    vdev->rom_size = size = reg_info->size;
> -    vdev->rom_offset = reg_info->offset;
> -
> -    if (!vdev->rom_size) {
> -        vdev->rom_size = 0;
> -        vdev->rom_offset = 0;
> -        error_setg(errp, "vfio-pci: Device ROM size is zero at %s",
> -                   vbasedev->name);
> -        error_append_hint(errp, "Device option ROM contents are probably "
> -                          "invalid (check dmesg).\nSkip option ROM probe "
> -                          "with rombar=0, or load from file with romfile=\n");
> -        return false;
> -    }
> -
> -    vdev->rom = g_malloc(size);
> -    memset(vdev->rom, 0xff, size);
> -
> -    while (size) {
> -        bytes = vbasedev->io_ops->region_read(vbasedev,
> -                                              VFIO_PCI_ROM_REGION_INDEX,
> -                                              off, size, vdev->rom + off);
> -
> -        if (bytes == 0) {
> -            break;
> -        } else if (bytes > 0) {
> -            off += bytes;
> -            size -= bytes;
> -        } else {
> -            if (bytes == -EINTR || bytes == -EAGAIN) {
> -                continue;
> -            }
> -            error_setg_errno(errp, -bytes, "vfio: Error reading device ROM");
> -            g_free(vdev->rom);
> -            vdev->rom = NULL;
> -            vdev->rom_size = 0;
> -            vdev->rom_offset = 0;
> -            return false;
> -        }
> -    }
> -
> -    /*
> -     * Test the ROM signature against our device, if the vendor is correct
> -     * but the device ID doesn't match, store the correct device ID and
> -     * recompute the checksum.  Intel IGD devices need this and are known
> -     * to have bogus checksums so we can't simply adjust the checksum.
> -     */
> -    if (pci_get_word(vdev->rom) == 0xaa55 &&
> -        pci_get_word(vdev->rom + 0x18) + 8 < vdev->rom_size &&
> -        !memcmp(vdev->rom + pci_get_word(vdev->rom + 0x18), "PCIR", 4)) {
> -        uint16_t vid, did;
> -
> -        vid = pci_get_word(vdev->rom + pci_get_word(vdev->rom + 0x18) + 4);
> -        did = pci_get_word(vdev->rom + pci_get_word(vdev->rom + 0x18) + 6);
> -
> -        if (vid == vdev->vendor_id && did != vdev->device_id) {
> -            int i;
> -            uint8_t csum, *data = vdev->rom;
> -
> -            pci_set_word(vdev->rom + pci_get_word(vdev->rom + 0x18) + 6,
> -                         vdev->device_id);
> -            data[6] = 0;
> -
> -            for (csum = 0, i = 0; i < vdev->rom_size; i++) {
> -                csum += data[i];
> -            }
> -
> -            data[6] = -csum;
> -        }
> -    }
> -
> -    vfio_rom_quirk_setup(vdev);
> -
> -    return true;
> -}
> -
>   /* "Raw" read of underlying config space. */
>   int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
>                                  uint32_t size, void *data)
> @@ -161,128 +65,6 @@ int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
>                                                  offset, size, data, false);
>   }
>   
> -static uint64_t vfio_rom_read(void *opaque, hwaddr addr, unsigned size)
> -{
> -    VFIOPCIDevice *vdev = opaque;
> -    union {
> -        uint8_t byte;
> -        uint16_t word;
> -        uint32_t dword;
> -        uint64_t qword;
> -    } val = { .qword = ~0ULL };
> -    uint64_t data = 0;
> -
> -    /* Load the ROM lazily when the guest tries to read it */
> -    if (unlikely(!vdev->rom && !vdev->rom_read_failed)) {
> -        Error *local_err = NULL;
> -
> -        vdev->rom_read_failed = !vfio_pci_load_rom(vdev, &local_err);
> -        if (vdev->rom_read_failed) {
> -            error_report_err(local_err);
> -        }
> -    }
> -
> -    memcpy(&val, vdev->rom + addr,
> -           (addr < vdev->rom_size) ? MIN(size, vdev->rom_size - addr) : 0);
> -
> -    switch (size) {
> -    case 1:
> -        data = val.byte;
> -        break;
> -    case 2:
> -        data = le16_to_cpu(val.word);
> -        break;
> -    case 4:
> -        data = le32_to_cpu(val.dword);
> -        break;
> -    default:
> -        hw_error("vfio: unsupported read size, %d bytes\n", size);
> -        break;
> -    }
> -
> -    trace_vfio_rom_read(vdev->vbasedev.name, addr, size, data);
> -
> -    return data;
> -}
> -
> -static void vfio_rom_write(void *opaque, hwaddr addr,
> -                           uint64_t data, unsigned size)
> -{
> -}
> -
> -static const MemoryRegionOps vfio_rom_ops = {
> -    .read = vfio_rom_read,
> -    .write = vfio_rom_write,
> -    .endianness = DEVICE_LITTLE_ENDIAN,
> -};
> -
> -static void vfio_pci_size_rom(VFIOPCIDevice *vdev)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    VFIODevice *vbasedev = &vdev->vbasedev;
> -    uint32_t orig, size = cpu_to_le32((uint32_t)PCI_ROM_ADDRESS_MASK);
> -    char *name;
> -
> -    if (pdev->romfile || !pdev->rom_bar) {
> -        /* Since pci handles romfile, just print a message and return */
> -        if (vfio_opt_rom_in_denylist(vdev) && pdev->romfile) {
> -            warn_report("Device at %s is known to cause system instability"
> -                        " issues during option rom execution",
> -                        vdev->vbasedev.name);
> -            error_printf("Proceeding anyway since user specified romfile\n");
> -        }
> -        return;
> -    }
> -
> -    /*
> -     * Use the same size ROM BAR as the physical device.  The contents
> -     * will get filled in later when the guest tries to read it.
> -     */
> -    if (vfio_pci_config_space_read(vdev, PCI_ROM_ADDRESS, 4, &orig) != 4 ||
> -        vfio_pci_config_space_write(vdev, PCI_ROM_ADDRESS, 4, &size) != 4 ||
> -        vfio_pci_config_space_read(vdev, PCI_ROM_ADDRESS, 4, &size) != 4 ||
> -        vfio_pci_config_space_write(vdev, PCI_ROM_ADDRESS, 4, &orig) != 4) {
> -
> -        error_report("%s(%s) ROM access failed", __func__, vbasedev->name);
> -        return;
> -    }
> -
> -    size = ~(le32_to_cpu(size) & PCI_ROM_ADDRESS_MASK) + 1;
> -
> -    if (!size) {
> -        return;
> -    }
> -
> -    if (vfio_opt_rom_in_denylist(vdev)) {
> -        if (pdev->rom_bar > 0) {
> -            warn_report("Device at %s is known to cause system instability"
> -                        " issues during option rom execution",
> -                        vdev->vbasedev.name);
> -            error_printf("Proceeding anyway since user specified"
> -                         " positive value for rombar\n");
> -        } else {
> -            warn_report("Rom loading for device at %s has been disabled"
> -                        " due to system instability issues",
> -                        vdev->vbasedev.name);
> -            error_printf("Specify rombar=1 or romfile to force\n");
> -            return;
> -        }
> -    }
> -
> -    trace_vfio_pci_size_rom(vdev->vbasedev.name, size);
> -
> -    name = g_strdup_printf("vfio[%s].rom", vdev->vbasedev.name);
> -
> -    memory_region_init_io(&pdev->rom, OBJECT(vdev),
> -                          &vfio_rom_ops, vdev, name, size);
> -    g_free(name);
> -
> -    pci_register_bar(pdev, PCI_ROM_SLOT,
> -                     PCI_BASE_ADDRESS_SPACE_MEMORY, &pdev->rom);
> -
> -    vdev->rom_read_failed = false;
> -}
> -
>   void vfio_vga_write(void *opaque, hwaddr addr,
>                              uint64_t data, unsigned size)
>   {
> diff --git a/hw/vfio/meson.build b/hw/vfio/meson.build
> index 0ac1a568e58c..84cec8f077ad 100644
> --- a/hw/vfio/meson.build
> +++ b/hw/vfio/meson.build
> @@ -15,6 +15,7 @@ vfio_ss.add(when: 'CONFIG_VFIO_PCI', if_true: files(
>     'pci-caps.c',
>     'pci-irq.c',
>     'pci-quirks.c',
> +  'pci-rom.c',
>     'pci.c',
>   ))
>   vfio_ss.add(when: 'CONFIG_VFIO_CCW', if_true: files('ccw.c'))

Regardless:

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


ATB,

Mark.


