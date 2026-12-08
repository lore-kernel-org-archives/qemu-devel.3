Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE195606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=snxeaC2t;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=MkbkrX73
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayhD-0004Rw-VF; Tue, 08 Dec 2026 12:09:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycu-0006ZY-JL; Tue, 08 Dec 2026 12:05:23 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycs-0001Qo-0z; Tue, 08 Dec 2026 12:05:16 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8El5jG3650365; Tue, 8 Dec 2026 09:04:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=uiUE8Ktput2IdXIihghqB68VpBMSmhAy3GoeRRcWr
 uo=; b=snxeaC2tyoFdbKJO1Vni8MTSMbDeTVaru1fm24Y4l5YQQt67X28t2VVnB
 oe27GU0gHsN7L68Q/HDwH/UvvfSLobyoMI3DMKRmKWodWudrsINX+CB3+G9CyOuu
 a3biAsz3KmgR4n34eSn7fRbP1wyy9adLCd9EcLCPc82q6Q2hNKRVVC8wvshHzbVx
 2RhSW1E4v3UnRHqi9twHKe9RQLWMFk7pIelds/jQQgpsiDxkKebqUapf5HWPTMHx
 vRL2wjukKTH5UC4M2BkYY+5ckUWIsW7/bNWrU5PYSKfIofO3iozI9Na6pA5xhbjz
 RDwG3IfVG3lX4/kUfItG+Hwo2mFeg==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11021133.outbound.protection.outlook.com [52.101.57.133])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jednuhav9-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OfRhHKXJALStcCEr5k0zgUT8OC1CTjE3oeYcJq5yJ7j5xXlBMDxm1rYPSaBmB8OlPK32L3X3OwW1zGL4utUf0HDWRGxUxR59ryX4upEDyY+KbwvFICmnZTP2PirEza00BgHyJ5wDuzkZWzv/zuLkOvVHSAvT3KROXGdVzz3I4DAI5UksHwGJjVb9/lKFewOKFi8cwakp53WM7xNG5E1oJiAoL4tusmeNPU0BCm4GaHuNhOw8Z617QOwkQ9Fx8ELaY0UDYD0XXtXWmacWe/KjgDt5m/OdDPOfduNJWchXGeR7qQL9vrM4b6EXY/MQbaBCGfxvNYT/7ox86F62dQpOjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uiUE8Ktput2IdXIihghqB68VpBMSmhAy3GoeRRcWruo=;
 b=Kk6sO45NXyVTBxHitdlzRNsitI0lBksxFNmgCxcMalOuXLniSWhiuEsOxKbvXYmrztFQ1sBR/H1JSTo6TNqztipknv+VDAnkVVnIil78xQzDLFOIlOsiphzMRri0LOTZx011Vt2NbX1kFjtTXhg2WcUfxyrbeGs19dA1fEP5mm0HF8iBzhWj5CUahwLf6GkSnzaR3RqCtpp/T4NjQQaqoHpURaGMvhLQEsRB4OvhQvd3CZ57aKF4JYfnjrpi0J6yyl4sNE1Z9kG6eInhQmkfMmaATEWNESfjShLuoyCGsymsESc5vjFlWFfT5Ube2hbfSokuE22m0YAYPSHaIUNC5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uiUE8Ktput2IdXIihghqB68VpBMSmhAy3GoeRRcWruo=;
 b=MkbkrX73QSh4/vD4t0B7dAJ0nnOBn6EHwFVaztUveOtV1mbSXKTs/DCZhpudrbvA1FkouzwN7q7SdDaDWOHgtshjirvj5TzG10kMlE2ZWKWPFRT7q13LCsPdyTjoK6UB7XT9dwfbhzFK0YKcRgS3jahLXFaTFn/jgxzQDWeS7xHzGiwIYiG1tdpXkv4FTIbSJzRoQ7iJenGbqPgIP4x2o67gUilV+VJBEn44WlWoAWuDUIFVlUxAsv9xiF8evJ/Uilv8CDTZeQ7vujTpgMsK8tLvCBpLF1nFVmVhavU24QMc860+x7V6R6XTuHNLMgFpbyRMRqlNOTWWYohQNMKO9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:44 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:43 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 21/27] hw/gpio/pca9552.c: prepare pca95xx_{get,
 set}_pin() to accept lower pin counts
Date: Tue,  8 Dec 2026 17:00:18 +0000
Message-ID: <20261208170322.2021845-22-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR20CA0009.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::19) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b0bf921-433a-420f-0c70-08df554d5ab4
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|6133799003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: gsckZ/G6hUu9+yoPy7g/fX4hksf588lytsTTBpU+ySewdMHUgOgJhgg4D5u/Klxe9ciDa5B6sBJAUNkbtKU/SNOAH8susfMpJ/cEjD856mt/bkD3xzzeQDkLrNeb4wjJOF30GxFppvv0L0MynGScZ+zmPdmG2Fi/YhC+wHth7tiao8xIdEnHEDM5eDFsdsOpWxQQhLkLuJPNxM/qDfRZvdtUSCIt/A/JlUQOnd51QLc1KgcVfkobFUW8wcCd8A7ZgROfVuABZ0eudocCMpdpDnS7SqsMpldUUDxJ1ZPQDkXAvFAI8+uq+wYqtEna0hOgrg1xRMknSHAUcSEwbkOofiSw5FBFipN/wLWEZ35i4Pql3rwvmcHltyWbx31pXfVs5mDNU+2sCskfVPPKWVDi3rY+9oi6XWVqwbUct/D7I6F/zcz49sMO7vrd3EmbX7dVhmp7EBKGGt4vi6RR+ZIOoZxHh+Z6zA/4eN3an/jT3XPv2ZGlqd3Qzy/ViuBICJOO668Y4HDBctHg0rMs720ZnJQ1E7fKkGVrCeZgpZULovwxfizX2/1QzK4uFOl4N2gwu/JgYfe5cWiMgIGgR2AR1QxDU2aJfYbsyZON9CCj+iQjmPvHNtK6S0dfWCdLGQOSuj1DvH0upgyMe7Hqv8nXgBPbsVb+6CGBl1UJuyLJy502aqKNMPgEF3wiStJ6LAmMbAtFxVMy0+XPAy60KaSPf9tAmyuuVQigPxMmIneIOyE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(6133799003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oe+L2cJHTrVTTMMYQSVYXJumT+IH1A3Pp3hwttPH4Ftc5fE+TKVdDFJspuwq?=
 =?us-ascii?Q?0XmkWx/YFdDxUiB/zUVRSYJWaoxTTUxyIPah/j08/bgPkWA0jGIPe4JctTv5?=
 =?us-ascii?Q?OZB2PxxKsBABInhwbcqvODc+ZXiMgqisrVk9grT+T9Ms3vWt8PAIewiSGvfy?=
 =?us-ascii?Q?G2FpkGdXeAxqnEw4zDsm4nBnQ3ujc6He/OcvAmprHYCdoQx++Gj3DcELXZSq?=
 =?us-ascii?Q?sJUkkOiIcYPvagF0f6Ngc3CG/57tOzVXmLkTn48ee0N8n70n0sC33oJXqjJL?=
 =?us-ascii?Q?FHuMWY+PXkGfIUjqkzmVURgavF7jN9Pa5uOClA7t4tEBgQ6WaOfcQDiKSLj8?=
 =?us-ascii?Q?6VlEoVu7YrGRY+wrgFb68ojjkCv7cgxf0ZvjWVw2engdm6JwzEtGqDRG1r/V?=
 =?us-ascii?Q?CLmFYiHfq8pR/FkEKWvJBJtFci+Wy7B0CxQJjSxypQkl6Y7Fka1ntWBdB7e/?=
 =?us-ascii?Q?9BtMFDHFoWqB67XrNFJn2qyYjpjRMNIu+w2zxb8IbefrfrNzIdWAr0scsJtl?=
 =?us-ascii?Q?mjgKoY7OXxhcqm9E/P2c9ALA9lEMqcxyd3lzvEnuBZhph8g/ZjAKlc2UeuLW?=
 =?us-ascii?Q?olywJ9H54oZMPSSDcEzbBQds5jlqrAOs2Mw9IVOmlT/6yEYpJGCXjdNAvBz+?=
 =?us-ascii?Q?NjNBUxolQ2FaQno5WU3uquCy5P8Jt78SaxeqdYNCkhv57+DNSdDvZ53v13q8?=
 =?us-ascii?Q?Ys/3aOSVgUOEgr7le6gssgnAmLxOTMrHZSqYa/UMR6JGWICBrWE/pUPtEIWu?=
 =?us-ascii?Q?FHitK0jPYYnOJFzIyU5uUV8cS4zsZZtwxp8rkLsIJFR6zos4FlpVeaJqaRol?=
 =?us-ascii?Q?MLXAYNDkgc8plEACpTVNP0FiSH6U41F7Zw8z4hjskI3Wl3QqMCkMCyNMOcQn?=
 =?us-ascii?Q?J8szVope+IDXuxgl+ojHQeMRswgwUFujE/EU+EexWNId2U3f0bT7TjZ+pE1Y?=
 =?us-ascii?Q?cjdnZyN93/3u0AcfBC+VF8cZ+FMTVpmZ182eqG25EGyKf3aZETxUQiyTGieM?=
 =?us-ascii?Q?qJPqVf33uQAR1GC9YYhOpzbnLc1vZ/6EZ/KFiLB5q2w8TlEAkvGjDdEBEtvN?=
 =?us-ascii?Q?Am6TJjhmCcAcWxWlyJ1zagu6ePNITRtydDUwSEjF/1U2Z2KCkZ16ToMBhTkq?=
 =?us-ascii?Q?o7wFnSf27QZPpzryik52utOOvKQefEEVD6+1qEy+5ECd4qd+dxeiPPRLwZPI?=
 =?us-ascii?Q?qaylK1DBTO5/crcmPh2HQPDq+w2FRq+meBxRB906ehLQuxooPwlQhVWVdo3B?=
 =?us-ascii?Q?Ti8zQUqbgdHX1QTxDoCOQM2zZufHGdkTRnC7c5YVLHqD35kXEbbvtAl3+lwZ?=
 =?us-ascii?Q?SNn+c2Sakhjffq3Xw+tfDkB71jlpblJbAsUdjOHSwR4E18vSAKKwD9YmZZfx?=
 =?us-ascii?Q?0n5fQaS3Btho0UO/bzdwB1wf+Rz866Bkgo57aj7tiVg7r+nbtjs2aH90kBfP?=
 =?us-ascii?Q?r3lvFg6G982M/TgMgIj0E/OLkEZK3jSXzfh3FtKHBnjvfx+bnFZoIrKBAsou?=
 =?us-ascii?Q?NOXIxVAjMBEDz3e0+nQgb9RI6SReZH/wSH2RqFUMFizfwrVrDkj9Y19gDs3V?=
 =?us-ascii?Q?Zbd3LSGbWiPixOqTiod+A3wsdynpgQPMYyp6drxJMQ4VJCcOtFND3exE0k2f?=
 =?us-ascii?Q?Xl0ppN2T9NFchDBT30LMzBHwNC9+eNBRql4UhjUJSikIEzlqJdZ+D097dCz1?=
 =?us-ascii?Q?Hxd//luT4u/3ynUAguy5XHkYClwZebH+HL6p935MO6fKdQGxxY6BNN7uQLhy?=
 =?us-ascii?Q?UXQ/hjzXB9xSe5MkFBZEHtbxvVSmK2w=3D?=
X-Exchange-RoutingPolicyChecked: TdXqEv2beLTgjaqE/OSbKVT4l1lzO0psQBthrsQLhP/bomYnYXUoTGZHfYItzo4BmueLiytA+78oVZZr0fjOvOW+ldvCIGBl1Riq5JC+M4fycgTpGZX4g3HY+0WapuGIYb8hUAxvjgo8WX3Ys7g/hSmiue22Bcozct9gbMAHJa7XFy/dG+eWO8mwphwje+VL3M91mBzz/ZDAh22E3CLw7EIpwKEfDCrx3ih8PZ025GF/Gv5mOS26+xBrB383sjQh6yFOnQO/RuNFLEEUvtr7eII3KvCy5/3dftUj7TH2NdGsAdOEfsuYA+hkASZBOwMS0Je+ilWBnQ0xZWf5K+/2NA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b0bf921-433a-420f-0c70-08df554d5ab4
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:43.3440 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y6Bl69fSUaIzNy1p3s72cSwvug8mrUlLHYAGcxTMddPd+/a529Re4OHF+OgaULdBo9urEIgJ0afx/e+++S3ooLpkEuwg3iPizQjw7CKN/jg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX9eMQJan4dibH
 zQ6A84fGkuaI4+PIn0Iu08C8wqYdd8f7grovymcUVkXwmncx3vTZdmc+dSBTyDJdB3iugTI/S+3
 PWZtz0RRBCMcQAiIXu9qBvmxpf1rs1I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXxh0IreuqeeRy
 fTChi2bMvlmA5YJah9gKeMZqtNEPEbuq+su5K9rM9mBJuvNH9t/oyuYyiQZcjYbWZzFK2OefGi6
 E3aOwh4zjZ+Yh1Lisygo3Hn9vLHSw9xh/IilbzRgfJ2V3/xgHiwSxX0A98CpOTw49k5MxSpMc9B
 QDzWIEZKVCXoOw/8kJL/Tjgn/tkotQs6GHDgt7b5qeQr7vDj+rzuzgNWF1MY5vTdOSxaV2PKTFK
 iCdrGkirShMeAfoVa2XfWQEbtBNlafGbGfnoSOzspcrV0KCQxh0xlDiP7RMufwg9Ohi2ZnSq2WT
 gQKzqswgwjA1X9VAOJ5BVtsonOHpKzh4B7KpO+fAR1SYVR3Jg9KsKV0JHPA45ksbNDFEIJ0rpTJ
 6Gl83axowYF8hgHCxDFrCjFVWkSnqSIm8m1QfN7PYMEfErB4WyOgxtmHQ3IrCVTXsqNvc+tSp7P
 G0Z/tbmDK7teke3uTNw==
X-Proofpoint-GUID: VZOKu3305mae5ziIXPf4pFv18EfrOqM8
X-Proofpoint-ORIG-GUID: VZOKu3305mae5ziIXPf4pFv18EfrOqM8
X-Authority-Analysis: v=2.4 cv=XbQcX455 c=1 sm=1 tr=0 ts=6b1838af cx=c_pps
 a=EJv/EIs7sVlNY2qgxPh4EQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=JeyfVy3tctrFR3ga8E4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
registers, but this will change in future.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index c40cc1502b..378eff1a72 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -545,7 +545,7 @@ static void pca95xx_get_pin(Object *obj, Visitor *v, const char *name,
      * Report the raw pin logic level; polarity inversion is a read-time
      * transform applied to the INPUT register, not to the pin state itself.
      */
-    input_reg = PCA9535_INPUT0 + (pin / 8);
+    input_reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) + (pin / 8);
     state = (s->regs[input_reg] >> (pin % 8)) & 0x1;
     visit_type_str(v, name, (char **)&pin_state[state], errp);
 }
@@ -583,7 +583,7 @@ static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
     }
 
     /* Only input-configured pins can be driven by an external device. */
-    config_reg = PCA9535_CONFIG0 + (pin / 8);
+    config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
     if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
         qemu_log_mask(LOG_UNIMP,
                       "%s: pin %d is configured as output, ignoring set\n",
-- 
2.43.0


