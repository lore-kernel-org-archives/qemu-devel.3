Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44225606A6BA
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=12o8/bwQ;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=P3YmP9kq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxIs-0002E0-E9; Tue, 08 Dec 2026 10:40:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIU-000227-HF; Tue, 08 Dec 2026 10:40:06 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIQ-0003KL-0m; Tue, 08 Dec 2026 10:40:06 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjogB168056; Tue, 8 Dec 2026 07:39:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=apg41aeE1UbLQH6FK+MJxwz5aeaOJJpS+jNRvbIQL
 bk=; b=12o8/bwQjq6laVBaR2ajp51z0nr4tDa04oMew+Ml2z/jzGgi7UqiVW+il
 Iapur6OvC77obvCSc0N3q2uSrHk2FVlpXGZu7M+p5tcMWNxH/hFZP+1e7BFXvvus
 5HdepZOVO3/f+wD6WUTE3wmp+8z/0v10NTmMML8QRWxq2gk4EfR2DKyxMedBsC3Z
 E9KX31/J8kk4PT6/V4Xp8jWRzr/E9ct+ALaGBJo2CM2LAkDzkUVcljmLwecC6hFq
 UB6NsPLXDVOBjHNj4VivdevdsNWY+g7ITZWPh1vfj8HX+JjWHaTMYu/AWogWMuJE
 KhjUzLqAuUd9VwMnsUhVoNSM4jAnA==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-5
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:39:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uhaOC/XLF+G0mP8Vi8XJn+pMguVHdYMihuCUUY+vp93l7AaAQF4jOmVz4+T4V2SxnjYNrizl0GwBz8l6sZCTW7N3ACwZ0qiR1E7ZqHBCQ/Cwr5sYpaheo7jnudIexle+H+djXT/aR6Y2hzpupRk+aE4BIpZFLIrBSOFaD0QcVS5n2TKrHeFzpJ9lidnFGv20fjl8cAQTXuABE4OAvJae9q04tFKuIMT/Y3gXCSNrGuaVGM3EAlPXFvR3XxihTwdbI3wMVwFGIX1mO7MzJhRVF8Y5CwfhZUWCra0SuzgwPfr9gGWr7DVKlHaqJb74NE5f1JTp8vrjehFzKcC1NbwOyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=apg41aeE1UbLQH6FK+MJxwz5aeaOJJpS+jNRvbIQLbk=;
 b=VDVWBcPEBo4uc0e4faj4kVegNs6W4xdOH9XD3LTh0XvxAGWsQdfpi4SHz9WVDeVNM2BxhbJiT/rE1B9UYLGY2dEeI58RlKIMREQ5O8W97VWvK54c9tWuFNo9p+2G77MTTbLhLGf6TAtXrEaJBJEFHnhHsn1BJXCX+ZW81orEFoxm4Oj8RfKJn+vujybUDah5nt0LyIV/5KWZgWEtgOyohgLY2fVTdSP6WwPKd2m7nnRgOr1TAHDJdi0luujCieamsOE5w63dCdZpmrVpQl1h/Kfqno0o8Ovs+irv+ZemE8ezawpKLuTnhW+JlXyU5vXk72pPsWb13yoCtBNFf1B2yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=apg41aeE1UbLQH6FK+MJxwz5aeaOJJpS+jNRvbIQLbk=;
 b=P3YmP9kq0j7+oUpgTobkSoRXMMs4ggknO2H3BVF0Bx6txICIOuRgv9LsOWobH2q8yka7iDypzhbDq9j0z+DUlI0EB3h5sjZX3+4HhHccvUV9NqjqMwOOtIsjIIYanFZH1jdV7O1evFlj2/M9lhSCFN312JtBZ+xLUy/0s/OblPf3uJOLne4xmfWf134xK2QkbZFU+WZnfgHy7tpaIfAfQoTTZ/YQlC4w2N1G0rRZYnnypK8/TpuroWhzePl0aBrroAG1CILXmiPQ+M92EZHi9wYv11JbdxSYIwMSy44Sb9n+tElwFL/dVAU96P4pyyO36GxW6yym6g1FzqdDePpmkw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:56 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:55 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 04/21] target/arm: expose all ID register fields as
 properties
Date: Tue,  8 Dec 2026 15:39:19 +0000
Message-ID: <20261208153936.1773531-5-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|DM6PR02MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: dd5bd7e2-1526-49a6-30c3-08df554181e8
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: yvqAyOAuSmSuJ2ln17OpVSsxzQ0HMqQrod33CLbvz5ozfkGB1wnrktFmi0p+vZ/Mn67HZ0Q4mD8DaVO3altRlEdeMVc9K4mzTwihc2ePE2d0uX+VRwODNJYN9RMezLaur69C1ypKkJ50aU/v85RA9Onung62UPGEofokaXKjwc5mr6JIsvT+d+pG1IfGJ2X28dZqRVXaEGHsgeLFIMXzHA+Tjma21ocMlY9caPBLum66LfFxXpdej6P3fAyYsmsJWsbtnIJKIvtIyedYD65nubjDCWzdXzH75oQx5uWl45O7FpRn0CITzu7gdxLR4JGCraiXZj0McOGZEqzr18HGs0006C9LzGCAZRRSRXcbewVloL+E1ufzu6EeDI6rVZ+55/MxsMyReyaolXZw4tke3uvQcnN9j+uY6FQuFlbE9L2DeTiUd+NKtciJk/tEWmEc3yIdGa18cogQZqZyEaBdwDA9ONUtVL5ashFxTfiZXv/lPEFaMsvHYD6HsFIBjhXVisR7QF3aBpxQTuumocll7rb9CKd5kbgrA4JhTZo35eEnfQ1drv8ZIKPKXYiN2d5RHb6fOWQgtzoNuRR3FsR+Z3scIM4gEp7cTWHJ9KSW4dmLs9Ei1FhAFwfFwOcRj68z9crobEpjJgPHrKwiKQnv7fQv2tpFfnerhYXY+/LKf+4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KJkAYO00a2Li0P3uDBZgfDynsYRVudqvy71rttfgJEaFflWem6OpRNxK9rOJ?=
 =?us-ascii?Q?paC14OSPi7fhqAGNR41pzyyOSt4G6SE9TAs94nDlhCdHak5ZE19dFs5+ErKW?=
 =?us-ascii?Q?AJmODZO4sJxqnaRFDgPmRg0ht/XeuOMkD9srkZc1GRExSgLlSHEBxzoxQBVw?=
 =?us-ascii?Q?VhqVWaioO1YEHGVV1xxiXnbdtKWW2gkCo93iOhCnMh5N/dbsObsPGCog00wx?=
 =?us-ascii?Q?mZ/K8gOcmWgB5iboKNj9rXDS6NDPHhfv3YxgnAtFsoDx9Y4HM+SYui31SgH+?=
 =?us-ascii?Q?HFneqpXgYsNpi/21L9poDHM84hIpjzLnlFdX6S2m0XRuui4QQJrk9ETatXLr?=
 =?us-ascii?Q?xA5d+BoP6RlUeW+qrrNYvDe7QBAx/RHE1Y68SFI0kpVL9LM8pXiyLwylm8to?=
 =?us-ascii?Q?6ixVLcEMrXySqKZgHEL/aYSyVwT594YOgLUiJtEwKSAE7PbYYi5wz+8bCdHD?=
 =?us-ascii?Q?Kzv9L0xM1KZ79FX955A08N2sD+OOShoLM8nXbymGsY/gkRvqAohz4R740Kko?=
 =?us-ascii?Q?QrTIwj1b3zwaLYY/oZMbl3uBnc70we/O3iFH/9IRTLGGIQmVkDGaZBKXbwKI?=
 =?us-ascii?Q?5SU/UFUSfQ6IXtzapSlIM3ufKdK7xN0SL6+tZMHK47K5wqL7gWyC5GpZCpqq?=
 =?us-ascii?Q?vUMAQ7n2TBFQAbY9rD3cnB5ITxn7s2GzUqMWiUZwpwNnS/d/OAyBnpRii0+K?=
 =?us-ascii?Q?Ia96z/Jz+CKOxTtp3pFtowInN95FnkAQrWvOydLufUTYxhun9zOa0+6smC5w?=
 =?us-ascii?Q?bcsW5+OhGUSkeDJYCokmIqegHwtzFDnRlQJ33AmPUW4AtT3lGI7Qa2NtkgRN?=
 =?us-ascii?Q?bx4yTVxItWuIij/z2VfrOWDvRpTE1wrSlJDzD75cXFquH1FzYD4RPDo0I5bY?=
 =?us-ascii?Q?RwbirullbisGzL+P+SCau6EvBJQoxTHKRgiUTL+/jlptVORTHW9XXq3p/rwx?=
 =?us-ascii?Q?m7pDq1Bv9QW84UCcf9SMGlO+/rxrQFf8e/HJJlGhg1QUxzDkPBPIAwutujmc?=
 =?us-ascii?Q?DSpugN2djblTEnCStoCEnvghZC+BaDxd3UGKeKXcAxQvXegD4ewJk97Q9hRs?=
 =?us-ascii?Q?h4YZ6gU2PwjTvTakOPRu4gK4ihfTbj9Fee29fhERdGB8LuRYJCehRey450OU?=
 =?us-ascii?Q?GCFRZ4jil7p8ofSyb4VuedKbJ/N1WczscRkZ0P+eRBje7oitwwqlX+7hzxcO?=
 =?us-ascii?Q?ZVjFphGYpFX++Ifh6FFLAI6tXWZkw5RkIy7Qlnc6/kg65LH8zXpoQ2hkjkhW?=
 =?us-ascii?Q?RQoQyNCqhEWnBTtpdRoWO0E92B8Yuc1misu0s/EUJM+VeiCYbdtuo4YPnjkp?=
 =?us-ascii?Q?Id8pLWpgCNG1e+ZIMqiJZlPYsk5mvbpKb62uTawUKAwM9ZLCpVP4WrVGxoN7?=
 =?us-ascii?Q?KIeMWf/mJY7DMURNGAOOJL3xBexaRU429V6baHT3gaiQzAxmuIYmI7fF6/ie?=
 =?us-ascii?Q?c+JgJVOSQqtLIgKBkkMlKk4DqfM8a1d0KKbcLounVOHWZ7iJqB3ZO7JwdKUk?=
 =?us-ascii?Q?RL2ThslepGBIlgtutMxX0ka+01ABdAUWcppJbNAhDsp1I4gqEXY8ZofJmVju?=
 =?us-ascii?Q?6dSib/Tr0cUxYxkSd8Czt4afe+6b+BBuQfJuZPC4YdFjAZBuukJWcuGFAs0Z?=
 =?us-ascii?Q?k4wWs9t3rMD7Na8clTFfN+aoiobB3f3cfvI5p2dinUtXBARYnjWPAmJlRzqs?=
 =?us-ascii?Q?i6npRMHspG5t5kL2V2PC5DE3dVNdAilOVLjx7znpWFvd5SJ+Hzwt+i0i+nnp?=
 =?us-ascii?Q?cMoJ1DBjJNlJQ68W5MKZdMOnREc8Y5Y=3D?=
X-Exchange-RoutingPolicyChecked: Xpo6C88mRY1OVXsqbkwUwIoNmDrGCi5w0XpFe/GXEvN4qrd/GvLTL0HbMRjXty5zs/C0ZRKPOvhysOFB4WIU363pR4t18pUpo0K4LiiOVhki060DrSHNLVtC20CgMkVQxwFHBFk9zmeDiWiuNxosELpPL44PZ4DemVFuS3ciz/4ov/LZoPddBI0uM2Lft0MSre2CwOr2z3InZ/VGz8i/VaEBYXexwRmYq0suVnas/ZV3Mef41fltnTQY/cOcdfjZOFIkdePeb92y1wghtDmKPklSJMQufNy6DCBBpZ7ZIjwytCfdVOfMrmAopiiWHtwvohM9as9rdi559mSZT2iEFA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd5bd7e2-1526-49a6-30c3-08df554181e8
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:55.1862 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C6bLD8WhfkhHc85Ch7fl/2MfLToTM409SrYUwKAG31C1ogw2K7UOhMwdjzs9YC5mD1w9Hi1ngEGc31R+58de5d2WWms3iV+37pHx1Et/B+s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX3brZTBh3SRfj
 GMwu6CapgSPnQoteI5Dx8HxO4R9B+2jYw0Gl7GXVTwvxUZFUQzkYqJtNF8oOg3M+pFzhwSRDJfN
 dYNA6U6HGSzioo5xs+I7EzGa5sPkztc=
X-Proofpoint-ORIG-GUID: r3dCyUAhulyIU94DRAtzvIwYPWKDNqwk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXxm7Si+QI6XBK
 JbFv4GjrXBpmws+rWDbjTmek6Aa3xArpfOLdAXlRJU7JueZGDbIClrBL7J9UqnOMTe1abK2ZK9X
 YBy5/ymP2n775aD2j34XExmayb8g/WjVEPryl9HydB8grxbctsb6Vjn1AXn/QJMmM0WWF7lV1xH
 L1wG8x5kXsp2nQyfR+XIdvRjZK+k8BFjAfFP0NARi04yIk6F5tNfbYrutsnu4XP9EglWME96iXZ
 +CX5w33/LCcB/tw4T305SBY019/r6R+B69X/N9dyAhLcbqdR6XLHUkAhn/CEjXekhW8Uqa3H2TE
 Xe/qIqaDXJYwvUkmAunwg6QPUO7SpaeCvsqVQFlRSvpjKdLLyiDKdbxWJIMQS8TihansgOwwj2i
 40HJGZ3dxbo3Myjblp42BAN1Uobq069S97Hbnq+7x8GY+JBZ0F1/ED68EnX52hVBWbk7wshswQM
 xh6LAJbUcVyAKJmnpLw==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824ce cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=lhhhVUawiSkmtW9kS1QA:9
X-Proofpoint-GUID: r3dCyUAhulyIU94DRAtzvIwYPWKDNqwk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upcoming named CPU model infra will require exposing all the field
properties.

Furthermore, this exposes the host values of all the ID register fields
to the management stack, which can use them to infer migration
compatibility constraints between different hosts.

All non-writable fields properties values cannot currently change from
the host values as otherwise the KVM writeback will fail.

Handling of fields which help in constructing vCPU init flags follows
this commit.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
---
 target/arm/cpu64.c | 25 ++-----------------------
 1 file changed, 2 insertions(+), 23 deletions(-)

diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index ba616fe654..245a313e18 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -1052,10 +1052,6 @@ static void get_sysreg_prop(Object *obj, Visitor *v,
  *
  * @obj: CPU object
  * @reg: Description of the sysreg
- *
- * Always check the consistency between writable_mask and register
- * fields description: if a field is writable make sure all its bits
- * are writable. Also make sure only named fields are writable.
  */
 static int
 aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
@@ -1080,18 +1076,6 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
             continue;
         }
 
-        if (field_writable_mask &&
-            field_writable_mask != MAKE_64BIT_MASK(0, length)) {
-            /* only a part of the field is writable, this should never happen */
-            error_report("field %s is not fully writable! (0x%"PRIx64")",
-                         field->name, field_writable_mask);
-        }
-        map = map & ~field_mask;
-
-        if (!field_writable_mask) {
-            continue;
-        }
-
         if (field->index == REVIDR_EL1_IDX || field->index == AIDR_EL1_IDX) {
             g_assert(field->length == 64);
             prop_name = g_strdup_printf("SYSREG_%s", reg->name);
@@ -1105,10 +1089,7 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
         g_free(prop_name);
         nb_sysreg_props++;
     }
-    if (map) {
-        error_report("%s has writable bits which do not match "
-                     "any named field! (0x%" PRIx64")", reg->name, map);
-    }
+
     trace_nb_sysreg_props(reg->name, nb_sysreg_props);
     return 0;
 }
@@ -1126,9 +1107,7 @@ static void aarch64_add_idreg_properties(Object *obj)
     for (int i = 0; i < NUM_ID_IDX; i++) {
         ARM64SysReg *sysregdesc = &arm64_id_regs[i];
 
-        if (sysregdesc->writable_mask) {
-            aarch64_add_one_idreg_properties(obj, sysregdesc);
-        }
+        aarch64_add_one_idreg_properties(obj, sysregdesc);
     }
 }
 #endif
-- 
2.50.1 (Apple Git-155)


