Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D501606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=nCbQjDOd;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=OgH+DDu/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebfx-0000ZT-Lx; Fri, 18 Dec 2026 12:23:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeb-00076N-OE; Fri, 18 Dec 2026 12:22:05 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebeZ-00023F-9y; Fri, 18 Dec 2026 12:22:01 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFvwW11534964; Fri, 18 Dec 2026 09:21:40 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=WjWrQ4aeiaMZSrCU61jCKpUU7ItPu6VdmfouUIyBY
 U0=; b=nCbQjDOdEidm5DAGbTyx1JFalv/+SWgmxMmpLtiMiAS1m9z2+auHgKmdo
 CUnMAgdlTv45ZHgawelctbaA3MYZATWJii6pYteOe1Qd2EExgRQzMphSSmS277Mo
 5Uu1mTfkkclk2P8IdtlTlvR1lwFdGiE2HQjIMLiMQ0456RV6XEbr42Uh4Ji4qjvw
 xybXzf18wpTVdd31JEF0WPcjB9/bBZOPKJzn9knx9EGjl+Ry6kI7mGPWy9V9jXFt
 EAq2lhnQSOgL20Ny05kniDNTfjw0Rhd/XXOeZHqaz9tSuCLDI1rUq/Q3RN7ebFXy
 VIXEIDMKGnxfoAe6muMmQhkIp3T+w==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11022107.outbound.protection.outlook.com
 [40.107.200.107])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmjatb1rh-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sUcODZssegYBPL12q6NsskXCPjhmOlPZGYrrMgxLDoFcjnmPGplWXWYSrvBwV3dAPAqNc5rpuZHH3Y/xZGRHlbLtEYVbC4mDNQE41euSXaJ2H/6Rn0FZAeo3Ya6CfLsLqr654OGlhgluBS137q1NKV3/JQI1elHM+DCw+v72RJhdehCrqeZ9xNiBhAIF+lLht1ybXgxPB9GqyNiBeRf/HLLVmtBWrYE95VE09eGaYNOvhquTy1bI0PCKre+7UHh0W9UZFNT30UuMR3/KUazwJoQrbq3j1VsRz94OZ9imCZUZwnxgF4neWqgMAGf8tjwW4GgiGK/8XpoVrEt3iZ5J6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WjWrQ4aeiaMZSrCU61jCKpUU7ItPu6VdmfouUIyBYU0=;
 b=MQPCFuHrOs3Dmnc2zFYftdDAyRjwsw73AP+dQ9N3k36t7jG5oL4toQJnk2B/6g4ruwnk1NEGdk2/dYTWdGNU1yRB9KCNDv6ZCHuOkpPu8zc2olCJ8tcIoogHcnVsD0BlMmqVOl9ZVk91D8LmT9scfGemwSFLKHWvzRVeCiJ2ELWheM8MyxdZq5FmzJOVK/kIe7gQgLjZ7JZmR/raUrDuhMNbcVIKfbdFXlVSGzijMlXRi5ZXcDpKPtGTgTJBTCYaTAGE6pttHwa6JPXE7Gmp+4d6RQsqz2s71Tha8x29P22SmoD5ZstigyyUaxXwy21S7N1bohDzRRE8UzZPjXpt/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WjWrQ4aeiaMZSrCU61jCKpUU7ItPu6VdmfouUIyBYU0=;
 b=OgH+DDu/3stCXH6dhCTOJgNqKhNchapGDWZamMrHP/wikuaj3shlvEcjxcAsKgOR3eeJ4mriEwrPvaH/RdPRfGAs/lxGBUz68BrE3foocLMxxJDw8YiVl1mqgU6SauVRl3xXp2BgV6Rmeu4MEEj7thcVy8peD127dZIiL/OmbJSVvW4plWolLHIHwaQToeDhYpdHmLIb8AFymHwZdemJ6i0yzfjX2VQ2G9kJx0ZQVe+Kpx0Egf+aXB/wUlbjkrX7IQ3gc/cN+E3MJTsphOMT2Kxxu01MOmlKpBgNPOyEZ5e5KUDV1gXE4hg8nPyHikgDwntVjo9W8GNZR0UCOGSH5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:21:38 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:38 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 18/29] hw/gpio/pca9552.c: add g_assert() to ensure
 pin_count <= 16
Date: Fri, 18 Dec 2026 17:18:43 +0000
Message-ID: <20261218172024.793692-19-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0067.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2de::12) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: f64413d8-ba25-436a-5b46-08df5d2b5fdb
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|921020|18002099003|22082099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261022075727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: UvAfC8BbhC3IfRbSUPeSCwkdeC4bkEb+0nEySCQ8IQzyUqt7OhibaWqIkvqg2X82ed+QJytjIvkYhlaWgCqr5jnAVDienaKJqc4tpsWOBTGXmeoaiBO165Aik+o1CAoVzUmBV2SsxN9aJ8MPepfXkMLl+Ve5XMemnx6Oh1h18PfhN3gutYW+HeUT3CrBTJXeckm1NCpU/wTGqNM+ZKVnjWD9Swy0jx8uHgDzvYTE8nqDe+Num6JZRSsv56bn4P4BQ04cfvrz+kOKic9xUGjuLFyrzFtGGGRbzextgV+AavWCOZy0fmrxoOERKG2RCJruOJmtIcjwjca7BA3uqDtAkNEqJI5m2rdB//zmNl1aF6Pjy0SA2Af1iGChOr3T5qZvUtJQlg49rzngMLRKgKS1rb27co8xHPxmNSAQdf8hkFZIgKhYmJfqMJ9+AMNhiPOHmWG03ucTATZMdOIJDxYP7PDCKRv04G834QFIPExcmY3Y7qc9nnraypqRBBLRr4u0V4gt4Y2b9U38HLmTsD1fN7WCOHF9qs+ejUGa+x4ARchKrJQoRZ0qiISwlmEsPivlxSRITFMJroWZ0eR+Wh3I+kb4ikD9wkGNmZDA0CnBxSausIVsyZRT2TI7Sv0k0nT0JUY8uP1AqA8Y7C+i+XRxKKUM/woQVlDy4MbGeRN+WijGr/u+1YOKdiC9FXVN6TRilzXFrYNP2IkE1p2k0mCJhIpM6m4pDBVQOIw0stpGge1XIY6oOgZFX0YmleA3scVx
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(921020)(18002099003)(22082099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022075727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ktZoOo8DYemnkmJP6QvlIKMRbBflgCEmWLm3cgP0SuAu/BAnUPTLcLXOnJEI?=
 =?us-ascii?Q?mRiX0ZaqfA/sDEoSpatIHZ9ZGGN3mKMwG43f5d+PcS/GmpiMNioQ4pZhFJW1?=
 =?us-ascii?Q?41X/bgFfBrf1EoSj9tjv2TdXTAs6Im0VHijjjGWeodOdkqGYLpGYxUIywh93?=
 =?us-ascii?Q?n1in0dMsrU+qZE0xBx/tLH5O0VyLslpclxhOPIR5WBVxWERIavloeyx8MjI0?=
 =?us-ascii?Q?cTO3pv4D9KBhQuFr+ByrrPEk/71JmMC1Cj+P18iKzKrcWHgkW5WjRuFaqrnH?=
 =?us-ascii?Q?TZNA+w2bocMX0okJIbLiBip1Q+ONWKJb2DOiAobG4v4DFbGdqZDd8oPtBdsg?=
 =?us-ascii?Q?uR3qlg8Gj5/SnVheCnlOrwkDBEFEotmTShv8vGWEAm4y0XCYLyc4fGVgVNS4?=
 =?us-ascii?Q?vXlejIFJVdiCFAOxlDAcIydIMEQfq9cfVmQZWp6sCHyBxyAByRvMN1tjl9UN?=
 =?us-ascii?Q?Tb2Q7FPjymiCMZoKKud9Gv8q4kvQn8DDk7rke52/8GD+9JL9PwKie9H6rRqM?=
 =?us-ascii?Q?1geejOlHMDaPGytEv+PUEErX7X6qjWWKivNr8VY+pfT0v13tK7JB3wKHgDwr?=
 =?us-ascii?Q?6CSBqatykByUFL5XOX8SFfWUCrdnhlGQh7GzU2195CskP4X+V/BPeOx2MrHQ?=
 =?us-ascii?Q?aW6t+dEDHtYLfoTRM/lbNdxCbjZ0pv1eVS5nfBR+5qpXFQe8d/qfJEOB0D0O?=
 =?us-ascii?Q?Ow04uZkwNhK78GIFGzu4x0o0KrQdlvgVxo1hujmTjA+EdWigLz6QsVhs206g?=
 =?us-ascii?Q?HZ9vA/623F/Q96RLCZr51b7Hxs22u7PeA7eB2ppFR63+n7HUWY6BGJnpDB8u?=
 =?us-ascii?Q?tl7dI925tPhPU/DnHRf+a4lrxmeVtqwq+LX1FokCRZ8rOPrjwuWjKLd1mqOr?=
 =?us-ascii?Q?i3RHvkbVFf9zgkhjXIpDWPxkp5zpI8T58dlDr389RzxmLMP3yzhjmlLbMkoR?=
 =?us-ascii?Q?2ChrtQjtFjwAOl70/4L9ZujlEE+JPQQ6upv6nO4ERPBnc2PJ1VJ+HYS4Pj9u?=
 =?us-ascii?Q?sb9gGOId4c8GCkw9gHcVAO8XRelW7r5Nf9ksFPMyHifR3xeT8qMcg+hNU7K/?=
 =?us-ascii?Q?cYW5qtG9Y2XoC66B4RKcJD7YT0HI5MseTdRWygOEsI1WWoDtXw5HqfHdaUtU?=
 =?us-ascii?Q?IXvHq/xND2zqKtcv8eHN3Nx8hpv1KXood848pbWtz8awkXB9Pw6YZWIkpKrp?=
 =?us-ascii?Q?N/SgsWqqWNUJhCjXbT/aGOLkx7jj6kYfaB8ufcgNYWuWeayHsFCEnv2u5m+V?=
 =?us-ascii?Q?jCu9oBL0NKSRf1+LBKDol3Yf0N4mryIZZv6Pk3S9VKkBRNYbThDSloj9fsDu?=
 =?us-ascii?Q?wLxrA5ZHJkNB7D8VDrsgVQ6jGUojIujzKUu83J2HQQxkqQDz5dNO17IoFXU+?=
 =?us-ascii?Q?pxdHI0UURlepc5DZcU1C+UP0VLJojjyqbLO8rKZXkyO0rH9+5fzX/OrQ9OuZ?=
 =?us-ascii?Q?3YUvRd7qEx7Q53/NLOVJ9at9UmAFxC3KxreXBI3kYb+897M+e9ubsDThE9Ai?=
 =?us-ascii?Q?vPvguRztJjK/iPG/W3d7F/EpjR2uwRN6FwfSySitkc84Zt9HDgmwcaaSH+1n?=
 =?us-ascii?Q?0t3uFn/g5BYrwYqWE4BBqrErQ7cWOLOPinh8h3dsZxut4iy0zG5y5m9q6BSK?=
 =?us-ascii?Q?x7t2gzhbanIQ3LzlxS5cNPwwZU3v2Y6N+ZYK+3C3ghHI/qkGDIe5EyNbGO2L?=
 =?us-ascii?Q?XoyH4kGWztq2NzPD1E0oorJ93QqukSWwDK1LH/KD2Kd0OgpL+S+sEptg7tL9?=
 =?us-ascii?Q?VKp6fB023RkXTRdWAkdfRUDhnEZvHjA=3D?=
X-Exchange-RoutingPolicyChecked: AY7lio9cDNjAmjATjzgLO4ysrlS4yMi7T9MrHgHKswpCD3DEmzvMxYG3eiKu7MUVBfoLF9pIU/B8W9gjZopd4+EMTAMGJ2izJmabs8QDMB03qUOpoObOGJSACj9QzbDZ2H6yL4N9crB01oXDZRsWHxjY4AKCK9l4L+Y2Ba7AEUsv3b9Y0pzTA8S9xPO9Rvh1bBD6FE1Ii1XQmFZI6S6CwjQa2mVO/WpA/+gjSoYArH7hDLEOW0rNXE0kP2KVITmbPRPbm1Oaxxau5Xz2p7mID5iSqqt8RG5IsMUPRSD2xcj10kVM6qwxHtevxfvCA+swucfa29GlmCCKyR7CJltn3g==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f64413d8-ba25-436a-5b46-08df5d2b5fdb
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:38.3837 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TH59/KDx16Lr//nrRiCaYsa6s/7M2hwj3CBoP3bNOXBgUKcxjo7fZmh6nCCxdpQIE/XRIeNMAJaP/aJvxtm5FPwaSKkKbkmsu5mp317Rsp4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX7thsSvQXZ9YV
 GAe5igTwYdut5MqmTuIQaDgOo0QwviiuhCuC1Gj/PEFObCBzE8sdUEyeDCccDpZp+lfxzFhsWWY
 +/rAGIvcdJNaGno7WaU6dhmy249QGmWWviS3GToSFz8Sw90sUIaEhaqSoRRwpc75kGsiPoDajAo
 wJbVGbEBEzU/i5pUWLRFtnhHXCH4eI86TefprMPO5AsoQXi/B8ceGptYjxDJErP1hUIxfrzAU1o
 JGPH9xv3zxwG9GDHrxXQNh2aCOhldkmuLLamYUowkVtl+96w2rF+v8ytpVn7nF8EvOldABuftUr
 Q3OZ/5ukwwqek30+eir3xK+Ub1SLvMty/qauv16BYdkynBul3WvI1TmiixDAeBC4lXbHUC/Ovf3
 ikg1J9kMnsF5slLhqGaI2Pj0UNkadhLToAlHadYKBEmEqkq1vRX1Pqgql6N20i7dMdwPruEVsgP
 nBXi8iTuHa09PwkZzJA==
X-Authority-Analysis: v=2.4 cv=N8q8hG9B c=1 sm=1 tr=0 ts=6b256ba4 cx=c_pps
 a=TrU/2LxE+ZX2LRvKjn0IHQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=DtA6yghsnmh5PWZ5-lIA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXyw7NWLhrdc+N
 PuiCLOdV5k5BKeNywSosqfM24ORMlgriZzsnppo7qBYwr9b6JxDzOe4Z5JYzRSGzAixrcKa8BOZ
 VNayp63niF+0SUO5wHTAc41d/qiPipk=
X-Proofpoint-GUID: NKFSpkiAB65fSneMb8AeDSnsWO68xLKy
X-Proofpoint-ORIG-GUID: NKFSpkiAB65fSneMb8AeDSnsWO68xLKy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Whilst the next few commits will add support for pin counts less than 16, the
long term aim is also to allow future support for higher pin counts for other
devices in the same family.

For now add a g_assert() to ensure that pin_count is <= 16 until such support
is added in future as an indicator that the internal logic will need some
extra changes.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index e680714df3..e60eaa25a1 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -682,6 +682,9 @@ static void pca95xx_realize(DeviceState *dev, Error **errp)
     PCA95xxClass *k = PCA95XX_GET_CLASS(dev);
     PCA95xxState *s = PCA95XX(dev);
 
+    /* For now, but this can be implemented in future */
+    g_assert(k->pin_count <= 16);
+
     if (!s->description) {
         s->description = g_strdup(object_get_typename(OBJECT(dev)));
     }
-- 
2.43.0


