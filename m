Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792FE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=arx7BPTQ;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=awGjfled
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayh9-0004Ee-DT; Tue, 08 Dec 2026 12:09:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycY-0006Gt-GC; Tue, 08 Dec 2026 12:04:58 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycH-0000PL-N8; Tue, 08 Dec 2026 12:04:45 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekw6P3649544; Tue, 8 Dec 2026 09:04:16 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=1j/U/mC2C1CuZze+rMQfRuK5ouRGGxVuyZedpAJze
 KI=; b=arx7BPTQkWMRp+jL05ahYDyyK3av+rPpFTLeOxS84iThrpE+49X58D4bM
 I4pc/GotBl/6qk/GhL6vtOpS2a8dAMTJRoYk7LU+dDqJuw9PsPnInwREMUwIAdFH
 s8tWOOpEUJbhiXd66myM2jd4yqQk3/2tZLks8ybtj8hA+8zmg6aHXbPjG83URwV2
 QGjVpLD2UFvwezC0Z3FqgqakOfPAWxC/nG7GHVnOCSt9MrqRcC3xhjyKbjTecHRS
 0GbXX6s1BDpvmprjRicf/EU1bkZ3jL2e6wtXzE43xf8opc28BvMOFZUiY2xICPIx
 wPfaJLCctit+j6Je2vKnpvnCYOvdA==
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11020076.outbound.protection.outlook.com [52.101.85.76])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jednuhat2-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l63pRBXFKXqbSdgwnKRPxQN5aM35BDBEPR6aqLVIwkBhw+sOi1KFZ4uN8altvrug+NrWeL3EnP5mlwFH5bHh7bLlYHczBnzIQWD79BkKiLqRoDjLBvinU49ZZz15vzh+TPOY9KxZONVn0jchKPInU/vcW7V1xG3yUGE3CATDU27/LD1g0Ik+p8XiUIG6rOy2St22Wq/Cvwx7396qha8eAVH5e35Mqx9VMq5ajBBkxjfhYznrGYCCHjhuADxL4xUR50VromYffcrM5Rtw3I83NCWAFL6hb0SMpp7w9cyOCuc0hgQeYAQWLg/gpOi0/ttUo67LcXrRziUC6/bPX1xzWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1j/U/mC2C1CuZze+rMQfRuK5ouRGGxVuyZedpAJzeKI=;
 b=kczz7Dl5he5u1eHVErBLVdPuBzeB8iZSQmWRwPg2yyYIMmx+1XjujUPE8huLjhiuxYAbg7SZyrbtvbL8PFfhMjC5MBMGjXDsKZadr6q/U/n8J5GmPv7kQouezEy4MHbn2gZBglQO+/0wblh5QdTAQ19Nie6D3JjMVu+Zz+zro8FPKhUCxh8W3M1ppoO+U3vHguB/22wv0Lw22D3070xL7GCrg/yDr1sw74xF+VqFNTIYSOv+UytH3//D6UoveXPtUOpo8g/m1fg2r+vNO/zbhpNnP4yWj6yNX3gweuR/1vP9japAZvHZ8dPbfx6XU2nm3yp5JhSvxP3DdeQYdeqCQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1j/U/mC2C1CuZze+rMQfRuK5ouRGGxVuyZedpAJzeKI=;
 b=awGjfledNEjSGuaUGKL7lNdSOX5gz1HwIVlRbu1lPGL0CG4AChoL4500WpSZ+WvNXhawbyywjGv7gIKhy0U9pPXGfzX4E/MnUDOzhbAAC/D70ITMQJwJp0iDRmzLjnwDaYAB30WBaNzxoqXRpdp2He3Yly1mHoLJg9Ao2aB6RGh8URBHCluPYIHAwMsAMkIfrMJDu0m0tLluoVd7Gz57C/gY4FMXyPtGmqMrGE+BQUAb1MLd9iKLsOZ+b/RCPd2miR9UwfCVtCWYp++krW4DJ90ha4z3gTbjUGe8ObTEb1pBNkHM9OHWwJNDsxfo8NBvwKX5hWUT/aNbLSPC5nQInQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:15 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:15 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 13/27] hw/gpio/pca9552.c: rename pca955x_class_init() to
 pca95xx_class_init()
Date: Tue,  8 Dec 2026 17:00:10 +0000
Message-ID: <20261208170322.2021845-14-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0073.namprd03.prod.outlook.com
 (2603:10b6:a03:331::18) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 07818889-b48e-43fc-c882-08df554d49ca
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|6133799003|41080700001;
X-Microsoft-Antispam-Message-Info: /iu+wcsx2WbNwMOOVPLBBTIHCLiEOVCLt43qhYlzB+ubM7HNQbgMMmEffQhtwLadIeUEEeZt0cK9Vhbdyo8jtKbWF2ZWRINUSGESVw5AmifXzNY/Ify91k8HARtlC9/QincBPWeD3w3M+tOXRI4KfmPMDsjv5gBNTHmN8pMImvKQL1x30OKi9rILfm1GmgMZy0Z6wiTJzuqj+ii6pWd0hThHgDYvLZFM1Lx9eNoWK/L/0SzOzvalE+7r8+N6pmq/Pl6dHGZYGGH5Kd/viZYC1UjfxN9FMc+lSH2aSrfcE2Io4c1kOfZhiyTra3gwIPDkQDySAjzfO9qVuos0opQH2AJLdX5S1rY2A6gGSK5fSsnWsdKxCrG2DZEB1Kd+1j7hmGPsipVCil0tw/EUqDHHsCI7bLA/fZ6NWf6U6V2QyTlCCYxQvWCVC6YJvtbe2RUt5BSNI7GwCEO9Wv4RIalLBGB6VgfIPIJgkt6c3UkY7aPRVphDly+SEM3Rpa4D/33xj8vC7B31YJIxABhcR4G/tHKklWiT9HBeqRDDIbUXgeETBbiTYeVVns0IE20IR69AEsG5kChSIO1oBy3AdZIWEijQuDU0Qj8ub1X5ivZ41KGLsitJTggmR1cGS8haqY1lBE1gl/xWPfycKsnWGZr42i4Ff5uFmJzNXFTlfzdknWGwI8DUD/Eyhk1v5m9jlw7r0ZAknhCqBSbxoQzLtlzQj6IEk+4taeiTHsyWt+QwPDehTApcJSmJhw9qsH4A07b5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(6133799003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?29blCJVBf/2io6f6lzTgbPQ/BoXKtMBRBLaJ2Hv7Vazrjz4V8coIz+1q23rl?=
 =?us-ascii?Q?GhkNYegf6cEOnmVBt2dptDVpExx/9VddZbGt/uYCfr2NpNxDn+TjZKcSkyc8?=
 =?us-ascii?Q?3LSKxSrxrscE7ZVURKdbBb+jUFDdseEGyuZD9ZpaUbEmKYfxz0tSiH8fG1ct?=
 =?us-ascii?Q?hgoGhqu22siasb9oRu3H3r5Mxjln4QgvrX51aKBMNF5B3yYrVheHHQJOFQvl?=
 =?us-ascii?Q?1/rb3pm38d/cjETABDgZNS0xryIHhctS7QvITzJWU4lXTmEPrntMPHH7J31W?=
 =?us-ascii?Q?oiy8pIHuGz6hJ+ER9N/tGuw+BOexUaarBYII79duDmpRyrbdjmaPitEvgah7?=
 =?us-ascii?Q?BK01ZzA8HB85dZ5+XHsbq50iA0dVx1inrP5eLOzW4xX9l4pTXUmZ++uwK1E4?=
 =?us-ascii?Q?J547w0h7Y9f1FJbAl4DgHvSurd4JM1YcUtQN1aDiEsb9rOVAmgFBKhltZ2xD?=
 =?us-ascii?Q?qhdP1ncVAZk1djZ6z2N8gPel1OTQVc4eTVKzpB+yQnvCr/pmgL7VKt1apRVi?=
 =?us-ascii?Q?rvpDhDdGGlUzp6ObJpupHSGbG/gzFwN7VNWs1mdVese2nWPXS6B4zKuwmgqY?=
 =?us-ascii?Q?NTQ6lKD4a3nzndzksncdrXIuNX2JY6XVCumyNrbqb9vbu7UIa20jd8T09ysh?=
 =?us-ascii?Q?918ZSFhhxzftjkddca5kKbf7vsdhUZe2O5c7EE3//+jIiGm8TZKRPh6Ggt6O?=
 =?us-ascii?Q?WETFaZ+JvnfQDF7aTdI7riKZQ41grAT18S3BvKc3CkSJCecb/zNpeWxsIWm0?=
 =?us-ascii?Q?KpQw0RTXkhiNcaUAIDMEfctTuVwIp26oZt5yipX6f2EeVoWAcjdHYcF6PBzo?=
 =?us-ascii?Q?mMFCjZGNAagBhRIHKRIf39IgDx3TibvfdQvY5CiehrdfrNvWRZjUV/xLko9t?=
 =?us-ascii?Q?RMudFe3foW8NthIAQSCW51Q7W+s83YZnSHdhF7dupKu7SzAQF5VsrmZ7BniM?=
 =?us-ascii?Q?cTyrIG0Z9GfYUIYNh9XMGtVomi/x1vSPdC3BNdt2xgArygTpu5vkaFEXdmHB?=
 =?us-ascii?Q?Eo3655gsCiQuNx13GllkXhfhh3kEAKVyx2e1k+JT9vImon9uCGGG9B7Bo5/k?=
 =?us-ascii?Q?4+/Fr03fJINxjGnrt57knXjHeQXSLOXapQXBMAxU+CeDPUIeI522qffMPQ22?=
 =?us-ascii?Q?25EEoWYfar3GUGwRIWUFhlaWUtk8uQuhEipCXU3u7Y/HExnNi/cOdoqQX+z8?=
 =?us-ascii?Q?v3j9msQtjKTPZQeA4M01tO3lilXns3spjeqozCxvcqD0mU1UxI9guqIdV4B2?=
 =?us-ascii?Q?SkIzCnhwrAlkyyhhGRg7goSL0zimabvJB3ecoZWtOxm+2CuGigqsCDhCur42?=
 =?us-ascii?Q?9M4TrX06ql6TjQt6jQjkY8Sb8/rgOpqQA7a2IKTfN1vYJHWlNBF2aYprlGO1?=
 =?us-ascii?Q?n5bM+EjvohYADeqI67GFVU6hZu0PUG5tlFTTaacWeIFjF7eoAFXrgEpaToo5?=
 =?us-ascii?Q?UYJO8GuemDqFIqFaTNyf1V6W+wrM6tYCbHBFMNa0iud3QZN12tQgfAYFeIuz?=
 =?us-ascii?Q?lOiz1qDns5hK1GuLNYN8wkrTvqDO6UbNvwyUz2hpNXb1E+uiwo4ptKPvptFL?=
 =?us-ascii?Q?iWhgldREmpkXbJ6qoIneXBG2205URxm/dQzAKLt+5q3iY0zNSG7+XdDS+9cx?=
 =?us-ascii?Q?ea8anvWPYxD2RyytpUQb500w32vYCbGaxyu+nF1udynD7ezcWjuASVP0niG5?=
 =?us-ascii?Q?eFDIW9ZEtCPzY14GcY0N/uBQBGTzPiUJNBgjpm7yPIFLhOPlPZIGfGgkyJSj?=
 =?us-ascii?Q?F8sty647cSJaOb7rUGEr9igzE1yNgws=3D?=
X-Exchange-RoutingPolicyChecked: X6zmSRnR8hQkUixcuYfSFDYaG03e6K5UCcmUh6TX0psM2zyFUU2+Ri9vasjZmad06lBpUeIpFkGfK6aq2KnUz+YoreR6HTZ7QA2voAhMDYbspcd5plZLD2ACbaQ9S7z8WRvrz2wEzk/R/rYD6l0g7pnG7iWuYUBEPHfMIScTkk8BcbM/Can9zRMIr2W+bkkG0RcTshS2BGILR4MxmKLl2p4LmD1mYMJ13wIP+gGAN4QAE/6vnZnbJ5EujIbEZgZdThbVn7lhJD4vm5l432qXI65CpcNhlp5Ed8/tOn3/3auhXuz/alX6QE5ccLT0f4LFZ+p/y/mvJ7uYbs+q9vBqBA==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07818889-b48e-43fc-c882-08df554d49ca
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:15.1185 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dM92GGf9tPOaC+Qf0dd86ySGYHWtuDlJGcJvtqN+uNPGWUHhkIf5JqezlMARjmWFUeW0nUnjULRZ7GB8YoHjRfxKS2o3tk1h/dFq+fraeso=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX4DHDZbZ5CyLj
 XNWDzC8PwTAZxRTPaim+l/kZIJEqb3SvW2Eg4yN8L+qP9vGVBElA0da3N5+QPWKPgYzOzNNTxcb
 bxO/EmxaeIA4EI5pBJIH9yZbsvQiEGE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX+Vrn6pAsMtgh
 D7lglruAF/+yCf72mALIVZs14Nrz1S+ci62W2HUmmvkjsxJVE+UFa+9fNVqlwhjULqq/C+mQIRH
 cIQqGE7XuLOjJZ0/XzNRZCpRwpFP1unCY4ZVs5XzPjUsF4guBloxf4vKhrnSflHN2hs75sKAuan
 H9VjpetAnNijo9STSX7j9fT8uT3a4yQNASJBgALqropEYyexhGL3vcZtLu8cEpD1NxXq44U4yj2
 MTt8yZt/2KS3XsRDC+TlzG0nKEDXa400+5O1am66fUCOMPnvg6afPYo+ItHY5N7HFmx47yt1jeR
 JZuPuEJZpDmh0NGN4Iitvd1jqodx2PbL4P4NfiwK+kqHjrdyZkmHd3GTaXH8oqNKxuBYJJqxqvD
 uxb9KZ/Eqh66Sr+rqLGu298pPCmYj4cVzJGN0kBM97CH1+9OJk3H/bdhK5K9UbrJa2FRDhc2472
 oWP+A9wClSVI1QNJeXA==
X-Proofpoint-GUID: -CHltvjLmEmJChqSaBFvawzclVTLUabm
X-Proofpoint-ORIG-GUID: -CHltvjLmEmJChqSaBFvawzclVTLUabm
X-Authority-Analysis: v=2.4 cv=XbQcX455 c=1 sm=1 tr=0 ts=6b183890 cx=c_pps
 a=PU2v30DqrLDYHXTVxoobRg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=2kaO26S3Sbi3Jovok54A:9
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the same naming change to the functions referenced within
pca955x_class_init() to better match our updated naming convention.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index b492f76059..201f3dedac 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -298,7 +298,7 @@ static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
     return s->pointer & (pow2ceil(k->max_reg) - 1);
 }
 
-static uint8_t pca955x_recv(I2CSlave *i2c)
+static uint8_t pca95xx_recv(I2CSlave *i2c)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(i2c);
     PCA95xxState *s = PCA95XX(i2c);
@@ -312,7 +312,7 @@ static uint8_t pca955x_recv(I2CSlave *i2c)
     return ret;
 }
 
-static int pca955x_send(I2CSlave *i2c, uint8_t data)
+static int pca95xx_send(I2CSlave *i2c, uint8_t data)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(i2c);
     PCA95xxState *s = PCA95XX(i2c);
@@ -331,7 +331,7 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
     return 0;
 }
 
-static int pca955x_event(I2CSlave *i2c, enum i2c_event event)
+static int pca95xx_event(I2CSlave *i2c, enum i2c_event event)
 {
     PCA95xxState *s = PCA95XX(i2c);
 
@@ -661,7 +661,7 @@ static void pca955x_gpio_in_handler(void *opaque, int pin, int level)
     pca955x_set_ext_state(s, pin, level);
 }
 
-static void pca955x_realize(DeviceState *dev, Error **errp)
+static void pca95xx_realize(DeviceState *dev, Error **errp)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(dev);
     PCA95xxState *s = PCA95XX(dev);
@@ -678,15 +678,15 @@ static const Property pca95xx_properties[] = {
     DEFINE_PROP_STRING("description", PCA95xxState, description),
 };
 
-static void pca955x_class_init(ObjectClass *klass, const void *data)
+static void pca95xx_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
 
-    k->event = pca955x_event;
-    k->recv = pca955x_recv;
-    k->send = pca955x_send;
-    dc->realize = pca955x_realize;
+    k->event = pca95xx_event;
+    k->recv = pca95xx_recv;
+    k->send = pca95xx_send;
+    dc->realize = pca95xx_realize;
     device_class_set_props(dc, pca95xx_properties);
 }
 
@@ -727,7 +727,7 @@ static const TypeInfo pca95xx_types[] = {
         .name          = TYPE_PCA95XX,
         .parent        = TYPE_I2C_SLAVE,
         .instance_size = sizeof(PCA95xxState),
-        .class_init    = pca955x_class_init,
+        .class_init    = pca95xx_class_init,
         .class_size    = sizeof(PCA95xxClass),
         .abstract      = true,
     },
-- 
2.43.0


