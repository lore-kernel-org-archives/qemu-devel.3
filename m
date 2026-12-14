Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E427F606A691
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=kKDGTydz;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Hj2bpXIN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd97g-0004dH-Mx; Mon, 14 Dec 2026 11:42:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd97e-0004c0-CY
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:41:58 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd97Y-0001hq-TF
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:41:58 -0500
Received: from pps.filterd (m0127842.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGBCh74070175; Mon, 14 Dec 2026 08:41:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=NlIeQrnQstBiz1NXgH8MVdUfM8vuCjcIQJsgs6aXO
 fI=; b=kKDGTydz44RUtHculWVaqOirx3lhjswz1L2XK+k8WRKIVUiVSoaQ74E9l
 ib8INzmMvFdFlipjPt/axpMfiaww8u4/VrEg/Xir15Grl4mAlwZ1p9Eokp70D0r4
 pMJY6uNeeRJiqyqudwG7Dj914Gl4uKiHoRWfhDndJxuqTUX18BWV9xyeQ3Hth+Aw
 CE4ViSoRE1SIJoaTlFpVsW4Hc9jMAB5s4QA9xaA+Yyk66r1Z6eDbsNc2Z5/nH734
 SXrL130Z6Qiv204Rjpe/jGIw9nGzDyo+rhRSJ3hxsTvKO/W7CzxnGWoaqb85FaDN
 BgjtisCqXn6DJRtF4lOFU1bDO/mkg==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023085.outbound.protection.outlook.com
 [40.107.201.85])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh6ffku88-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 08:41:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KXppH7VIpwvDAc+8JoLArNN/AyWyLFPB0INLL20gA/mKk4XYCJ5ndakFmlKvSESRjX1hXqvYzeyQv1c0DgrIx07OLbVu3/rEh0f4xyVwVh5IolCyT21Em+Nsua47mpbpzfkdsOistFq+TVcY6s5pmPejU/qkzVRfRhVriaIyAI9pZthtCsGav11WwA6C4HRs2Jk1h/Xoum4lrnXjBYU7kaRnpXOx8CVq/V+ShF7Xv37aVUfc1+Yp5s338CqyxOGaCiw1W4rbdekIqq0R3Jw9KFRz87jMqBcS9aX4ja3hV7qSwPV/xHecA4nBihiUs7h2DZYFD18vjhL2sTeSz4wIiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NlIeQrnQstBiz1NXgH8MVdUfM8vuCjcIQJsgs6aXOfI=;
 b=JwBRpd8pk51pWbNkYvxxaX3elC6op+C7zMiTokPysnkARleTgro9iVCLsSPSkaOOf1sTkUEJSRtv8Pr5yNUF/Gt+EFlbdYEX119A052N+/CGknumjeiOSjigLyfY4Tf67mbQmB1EMoWboIg03igf1s/2g41Q4OqKTTr511u1lH75JCTO4MF8y1zbVXzMWMu930QaNU5SyRUZ+FUZZY8CFOdCnbkTmKtYeX00HtngMTSCwCg4b0XlQl+CNJIPPTf3lBgExuCyBQM+YerA/AORrxGkT+V8XLmezYTs4JKDk89NrOOf7Adzbpy63dfIury+XqRrGuhH4M16MVznTaXPCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NlIeQrnQstBiz1NXgH8MVdUfM8vuCjcIQJsgs6aXOfI=;
 b=Hj2bpXINRRH8zt/9O6JziMaD+gVCO2PE/mJlLH/Q+oJ4jcnu3yt2C7PimKghaZe117ImFAMTOC/tfkle7D1eXPmjwu+HaKEY/og+22UzX5xKIIEROwxAvJB/ieLfzxBG0aJTUShifD6EvNy3ChHSqVTaC/KvhzWKgtbzJWsKqNIWwIUjz/mhFLibHuH7qSFZ0Fz2CfLmFWdhJ0IftjRw3SCrXC/ubGN84STPiuNWJm0z1hD3oOS1CJQlpTu4obvpUxi48bBU24xuXJ/Z0FN5nb7EQsOxuMVxO0by8u83PkQQGMrvAZBfdDCOsq5daRSMyt4U0bhhLUsFgyQnRrM6TQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by SA6PR02MB10502.namprd02.prod.outlook.com (2603:10b6:806:406::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 16:41:45 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:41:44 +0000
Message-ID: <d14d3da8-95af-4574-8729-a8cc85518b8c@nutanix.com>
Date: Mon, 14 Dec 2026 16:41:38 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 4/8] vfio/pci: Extract PCI capability setup
 into pci-caps.c
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214072545.3299178-1-clg@redhat.com>
 <20261214072545.3299178-5-clg@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261214072545.3299178-5-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0369.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18e::14) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|SA6PR02MB10502:EE_
X-MS-Office365-Filtering-Correlation-Id: bfae25f9-cd67-42c2-dfa0-08df5a012239
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|56012099006|5023799004|4143699003|6133799003|3023799007|22082099003|18002099003|261026130827099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261021135927099003|261022115727099003|261009223027099003|261021130227099003|261022075727099003|261022105027099003|261021123027099003|261022113327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: u+itCXEF1l9AePAojb5qDUVlz9Tvci19Ag6fWTk6aXYoS0MzfuLQ6sEOgtpaTel66WRsLozlTSQCsZrlB1tsEFxvaze65JhsrhhZCMms028ipHvlKBKk9/uF05koDVYIuoO3f+oNNPpwQFNa26CVi0rBGlIp+u2Pst+gbXH4zPkaQMdhP11bqN0tFGgGjWNkWVGx3DKqCxCbnf0y46FuXgsi0by+B+keEK8zKJ85n8o2ylEAJl5fiN1HY3ICBJZJ0ON3lT9Oxe+Ia4oRbFdoPrI/uqHtyne8xvAkABrZCLoGYO3Jce1Lqy5emsC9MTQLKTzEsL3EQnCp6Hq426NBkWuTrws4T7L9WBupyBlpjzJ1zy/+SFUi5GkespACTJRT31hnol2USCAbheBVR2XaXQWnqfxLsrZCLY30VNUznjyMBanZnRR0yAD0IJ8idsLli0ewdNSc9k630Jqes6b/fDH2nHDprTGVnzw72V27K0F/Xu9z4EwfU5MxaNq83fMqt+SNW1STi3bpCrK+6+zJBnSXiU5u2q3TLmPGmfGFrKLXUYfAYcJ00C0/AzJTprEzRPfXHJCeDwMfiHihbqVCgKKXkJZGbYKtmaTvCrZSibpsg5+UwIof4muxnnHIt63I7Qg5szpjh6+fq4h8M1IYPgOsFgOIhjGTvNwzuSyYWSk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(56012099006)(5023799004)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261026130827099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021135927099003)(261022115727099003)(261009223027099003)(261021130227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261022113327099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmx6NUZQb0JLVlIvVXBGMHFRNVBzTlAvUldOdUNOcXVzWEhLU3c0VE1LZWta?=
 =?utf-8?B?NXFRYzV0LzVjOFBCSlpKTytaanJLUDRVenEwYjRyZ1NKOUF2cXFqZ0c5ZzZ5?=
 =?utf-8?B?RTFjZjUrc0NQYUxzLzIxWEJzbis5NDB0NHE5LytlVG5vZVR1OVY0K0dUYTZM?=
 =?utf-8?B?c1p3VjE3WEt3WmNSSW13MWxvME1ObFg1dUlCUjhOZmhGc0NsM0lrcnFzS2J4?=
 =?utf-8?B?QlZUcWNJcXJOK1VhdmRtZ0ttalJ5bXdWSzVjclJ5V0xBb1hFWG5MSTdXdnFl?=
 =?utf-8?B?Y2hqOXp0ZTlLcEp0SU54cUxkbzhyL01hWVcreitXMFFPa3d1WjhxcTQvSHJH?=
 =?utf-8?B?bmVlM0xLZFE2cjVSOU85Mzh1dmc0d3Bqb3l3Q0FMVXRtOUc4NkpUcWY5dGNl?=
 =?utf-8?B?TWpaRTV3bmJJVllSaUtjZXRJUzdYYnlDRXNtdjdCMFFwcnB2WjkwZy9oWXVQ?=
 =?utf-8?B?bDVINmNweE81L05FTWdkR3huTlhJN3MyZnUyS2x3czRJZk5Bb1c5R0k5aWdF?=
 =?utf-8?B?NWZyM05JajZGOVJTNktzbFlpaUdydUtjbGl6QUNLeHRlSUllTUpTKzZOc0h6?=
 =?utf-8?B?U1hBQnJYaC83R0VLZGQ0NEtxb2VuajcvUk8wckZBbG5DTmEwa2JWT0xaZGZt?=
 =?utf-8?B?akRBUWhjR2RpUnRKeGZqOUsvMDBwL3dIRGVHZUVyeUlFMTlSZmx3bitwMFdr?=
 =?utf-8?B?dXgwOGIxcjZGQ2NFdSsvYndRNFhPNktxbkpIK29LVXZlTytJODluVmEvcXVT?=
 =?utf-8?B?V2dvUFNoNDJnMUIwMktBcGdsRjhrdkx3cmdXUEhUVHNtaTN5d2lGWjFMUnl5?=
 =?utf-8?B?YVBDdTF3UFFDUGcrUG5lem05MDNXVnplczNIOURxQTJMeG5mL3dFUE9YV2Vu?=
 =?utf-8?B?WEloOEs3RmNkSStPc2duL09PejJ3Z0tPTDFBZENqdEtCdDc3NHYwdHVRZFJ4?=
 =?utf-8?B?RzQ3bzJWU2UwdG4zVGN4MjhmTkRxNGxTTHYzdWFZNVluVUtvb0NqZHpEcG5X?=
 =?utf-8?B?TGVycHFESzZyM1JTa0laZEdBU1J0RmRaWVBYQ1RVZzNZN09YRWlpQVUvT3dn?=
 =?utf-8?B?VmpycDZmbzRwUFFkdmppR1EyS21rakVtM2MwTFU0eFAyOHM0UkRDWXVJT25B?=
 =?utf-8?B?K2dlYVo2YUlhamhLSVlvZGFUOUpXMlk3MWZUTjVOUGYzWWw2d2tyQ2pBYlJx?=
 =?utf-8?B?c2dDNE0wa0VMVlo3c2NySmU4eldHZEdLdFhnWnB6UE1SM3J4M3BpaWsyRURE?=
 =?utf-8?B?bUdHMnplMStSVEN4WitTQXNYNnJ3YzI1T2dXb0pnRjdXS29NM3AvZk1WWndF?=
 =?utf-8?B?RXluNXFhZmpQSFZqS2hQTXYzTGg1TUdjME1EQ1R0czZvQXJrWWtmU09uSHk4?=
 =?utf-8?B?UDYxVmVwRnZoNzlwUFRnNlYybWxYZm9LdU1yRDVycDI5anl0TWdJRWt2RTlQ?=
 =?utf-8?B?VVRVUzFiRzZmYXd1SzRGaytBL2djeG82N0hPNFpiUUV0SDRyejJEWHg0SlFr?=
 =?utf-8?B?NFB6VlVlSWRta0xxUXJpUE5nbWNZc0lGd3Y1WFI4NVkyQ2pxTU1nMUxxV3Fn?=
 =?utf-8?B?eGwxRkNoZVRTdjlma253S2NIbHJ6K091RDVSMjI4dFRDSzU3UzBGMlV2Um8w?=
 =?utf-8?B?UG5PZDRlbmN5S2p5eTVFTFUzWjF5eXRTb0pMYzFUei9IQlBXMEFXZzVlT0wr?=
 =?utf-8?B?UC9SQ01qQ2tveUo4ZHB4a3dqYUd0MUQzc1Q5VjlZd2tMVXRtWm9sVGtnbjAy?=
 =?utf-8?B?eGNRUGplbi9QK2JzZTd4YWdSM2xOTEY4bTlvWnJiWXRHeHBQeEFXNU0zcEIv?=
 =?utf-8?B?Q0x5MDVJalVFVG9PWUpGQndzTTdSb3FTS1RrUis3ZTlxNzV0SW9GaTQyVi9X?=
 =?utf-8?B?MVJLRFNuemtIVTJmTUxDSnJTalR2S1pJeUFyTk5nY0VjN04zSDJPd1VpcVZT?=
 =?utf-8?B?L1JaZWs0R2FGM2xLbk1ZdFdFV3gzTVNndGFQMlpETVZJbzZBT3h2bFBWcHRz?=
 =?utf-8?B?OUxuaUJqc2lmQzlTNTg3N2dBcmVXalhLeXpzUmtKTnVabmc5RGRydnd5a3c4?=
 =?utf-8?B?MTBzTDBkN3lvcVJ3OWNYT0pidFNhT0doTHMzdVBHNkdIUUc1UUkybk1pTDd2?=
 =?utf-8?B?Q2tXWFlKV3N5YnpnUGxidlNXNGdnRVNqOXF2SVRDTllYQldKMmkrV0RpNkhB?=
 =?utf-8?B?aE4wWUU3UUFoNzM5VWZFSmprRGNCUTV3VlhlU3Q5RnJDQXMxMDg1VzlYYUlW?=
 =?utf-8?B?MVY3dmZVSkY3VHFFK0IvQW1VTU5nZnRNb3FrUG1yN1NWb0N5N25MaXlRNERJ?=
 =?utf-8?B?MktlM3VmdWJKM2ozWlVycFMxRlg5eG10R0ZUZC9xSFhFVGZjZzM1WnJVUFN2?=
 =?utf-8?Q?abguTYhZbd4J5soQ=3D?=
X-Exchange-RoutingPolicyChecked: oIXWz+tuTMzDFix+NXkvfloqkN6IBN/4I524wBSAOPw4IgOs4mOXRgpn3ysSneE4AWwBllccbBFAI+nMGK1Rbr7L/5oGS7ENPyYiEm/RvgftgtavN5agtxux0VH7kTC6ZEG2fg1J0J7J/EM+XI3dt8s0yQA81ZzQLo5p+BYpmxpMaNcUVGJfffs2zDmh1PkWrjrxYzNzBiPN3vcNZQ13mC7gFx0UrirkfuMXAhJz0ljmxg1aSLB/kefk6OmRNJPKjPJ769WUK1NtKHrerVmGismANX9KorHmla9J7NJ26ys4RamgMChrxtjNdbgT/EgWVqikj5SicK/+RAV8CR9rKQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfae25f9-cd67-42c2-dfa0-08df5a012239
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:41:44.0226 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: muXGEdsoRFjaQevXX/Xi1wedkz7sViDjjduSs2MQFC6IwHaL346C/LjFsi0VQfhkgJJd8OqqRadl/JaHxaQxEKP7jeSEhXj+Fh1cO5AkJ9I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR02MB10502
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX8nCnuufJY2EE
 3e3KraOgOXnPlCdXgxHokAqrTczLxQ7MmviYjrazhH5r1ua7n3JVgQA5AHS1mXOp190PEzIDji9
 XfuX29A7QcAtTNvvWWWcKQKLbYEhjP0=
X-Authority-Analysis: v=2.4 cv=eMmGH3p1 c=1 sm=1 tr=0 ts=6b201c4e cx=c_pps
 a=hLZKniPSsdZe/G0VmHakBw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=VUi8bpU7OL1Oj2-RSIOF:22
 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=j8ay76aUKUOEovExfzQA:9
 a=hcGGLZWOpPC827R4:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: BZy2qp11xQFCfPRBT9pIdJZ41U5Gss35
X-Proofpoint-GUID: BZy2qp11xQFCfPRBT9pIdJZ41U5Gss35
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfXzbb1eRBNXiqO
 U4mddLYmKT0FyJH+4MsjbfyrlAJP1V0TA3sNvQspuOuZjgQfB9GiaUwLRc+JkgtStuzBzsGDQLU
 tQP0XZbgfrJEKsWp+7/InpCpxXb940LscTOrKgk485NKEZDy91XJ4mAQc/UA7M7ydHCYqJWdN10
 r7VScDTwzqJ9qdUZaMyJr2fB+3Pa7enOgD2wJ9fJ2MxtJYvyHFFzwkQg+VcDJYHbWTGTH5V4K/C
 6pl9gdJWsxNOMSCaF8npnqa6AiM2ueBlNDffD64VN0uK09QggegeWbpTcgCQige/uxwU8DJaOAJ
 nYXfODDo0fB06tRGg9zIa+a9JZJU9+U6dg7/lqbGh3viU9QNcQVhjrrQ7/x3TyBUi219ekNL0Aj
 L4NUBi3Q0vd4eqv0wMA63vnxDtMR4J8sG3eUAocCyF3fAXVgcUKepJAMzDAiRqWs6a1VjimYD/6
 iIyAm7luCqANbUZ7viQ==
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

> Move PCI capability enumeration and setup into a dedicated pci-caps.c
> file.
> 
> No functional change. Retain existing license 'GPL-2.0-only'.
> 
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.h       |   5 +
>   hw/vfio/pci-caps.c  | 730 ++++++++++++++++++++++++++++++++++++++++++++
>   hw/vfio/pci.c       | 708 ------------------------------------------
>   hw/vfio/meson.build |   1 +
>   4 files changed, 736 insertions(+), 708 deletions(-)
>   create mode 100644 hw/vfio/pci-caps.c
> 
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index 7ff33ca26c03..f4ce0e8c3367 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -263,6 +263,11 @@ void vfio_pci_bars_exit(VFIOPCIDevice *vdev);
>   void vfio_sub_page_bar_update_mappings(VFIOPCIDevice *vdev);
>   
>   /* Capabilities */
> +void vfio_add_emulated_word(VFIOPCIDevice *vdev, int pos,
> +                            uint16_t val, uint16_t mask);
> +void vfio_add_emulated_long(VFIOPCIDevice *vdev, int pos,
> +                            uint32_t val, uint32_t mask);
> +void vfio_pci_disable_rp_atomics(VFIOPCIDevice *vdev);
>   bool vfio_pci_add_capabilities(VFIOPCIDevice *vdev, Error **errp);
>   
>   /* Quirks */
> diff --git a/hw/vfio/pci-caps.c b/hw/vfio/pci-caps.c
> new file mode 100644
> index 000000000000..6c4fb8db4209
> --- /dev/null
> +++ b/hw/vfio/pci-caps.c
> @@ -0,0 +1,730 @@
> +/*
> + * vfio PCI device - PCI capabilities setup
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
> +#include "hw/core/iommu.h"
> +#include "hw/pci/pci_bridge.h"
> +#include "hw/pci/pci_device.h"
> +#include "hw/pci/pcie.h"
> +#include "hw/pci/pcie_regs.h"
> +#include "qemu/error-report.h"
> +#include "qemu/units.h"
> +#include "pci.h"
> +#include "trace.h"
> +#include "qapi/error.h"
> +#include "vfio-helpers.h"
> +
> +static uint8_t vfio_std_cap_max_size(PCIDevice *pdev, uint8_t pos)
> +{
> +    uint8_t tmp;
> +    uint16_t next = PCI_CONFIG_SPACE_SIZE;
> +
> +    for (tmp = pdev->config[PCI_CAPABILITY_LIST]; tmp;
> +         tmp = pdev->config[tmp + PCI_CAP_LIST_NEXT]) {
> +        if (tmp > pos && tmp < next) {
> +            next = tmp;
> +        }
> +    }
> +
> +    return next - pos;
> +}
> +
> +
> +static uint16_t vfio_ext_cap_max_size(const uint8_t *config, uint16_t pos)
> +{
> +    uint16_t tmp, next = PCIE_CONFIG_SPACE_SIZE;
> +
> +    for (tmp = PCI_CONFIG_SPACE_SIZE; tmp;
> +        tmp = PCI_EXT_CAP_NEXT(pci_get_long(config + tmp))) {
> +        if (tmp > pos && tmp < next) {
> +            next = tmp;
> +        }
> +    }
> +
> +    return next - pos;
> +}
> +
> +static void vfio_set_word_bits(uint8_t *buf, uint16_t val, uint16_t mask)
> +{
> +    pci_set_word(buf, (pci_get_word(buf) & ~mask) | val);
> +}
> +
> +void vfio_add_emulated_word(VFIOPCIDevice *vdev, int pos,
> +                            uint16_t val, uint16_t mask)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +
> +    vfio_set_word_bits(pdev->config + pos, val, mask);
> +    vfio_set_word_bits(pdev->wmask + pos, ~mask, mask);
> +    vfio_set_word_bits(vdev->emulated_config_bits + pos, mask, mask);
> +}
> +
> +static void vfio_set_long_bits(uint8_t *buf, uint32_t val, uint32_t mask)
> +{
> +    pci_set_long(buf, (pci_get_long(buf) & ~mask) | val);
> +}
> +
> +void vfio_add_emulated_long(VFIOPCIDevice *vdev, int pos,
> +                            uint32_t val, uint32_t mask)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +
> +    vfio_set_long_bits(pdev->config + pos, val, mask);
> +    vfio_set_long_bits(pdev->wmask + pos, ~mask, mask);
> +    vfio_set_long_bits(vdev->emulated_config_bits + pos, mask, mask);
> +}
> +
> +static void vfio_pci_enable_rp_atomics(VFIOPCIDevice *vdev)
> +{
> +    struct vfio_device_info_cap_pci_atomic_comp *cap;
> +    g_autofree struct vfio_device_info *info = NULL;
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    PCIBus *bus = pci_get_bus(pdev);
> +    PCIDevice *parent = bus->parent_dev;
> +    struct vfio_info_cap_header *hdr;
> +    uint32_t mask = 0;
> +    uint8_t *pos;
> +
> +    /*
> +     * PCIe Atomic Ops completer support is only added automatically for single
> +     * function devices downstream of a root port supporting DEVCAP2.  Support
> +     * is added during realize and, if added, removed during device exit.  The
> +     * single function requirement avoids conflicting requirements should a
> +     * slot be composed of multiple devices with differing capabilities.
> +     */
> +    if (pci_bus_is_root(bus) || !parent || !parent->exp.exp_cap ||
> +        pcie_cap_get_type(parent) != PCI_EXP_TYPE_ROOT_PORT ||
> +        pcie_cap_get_version(parent) != PCI_EXP_FLAGS_VER2 ||
> +        pdev->devfn ||
> +        pdev->cap_present & QEMU_PCI_CAP_MULTIFUNCTION) {
> +        return;
> +    }
> +
> +    pos = parent->config + parent->exp.exp_cap + PCI_EXP_DEVCAP2;
> +
> +    /* Abort if there'a already an Atomic Ops configuration on the root port */
> +    if (pci_get_long(pos) & (PCI_EXP_DEVCAP2_ATOMIC_COMP32 |
> +                             PCI_EXP_DEVCAP2_ATOMIC_COMP64 |
> +                             PCI_EXP_DEVCAP2_ATOMIC_COMP128)) {
> +        return;
> +    }
> +
> +    info = vfio_get_device_info(vdev->vbasedev.fd);
> +    if (!info) {
> +        return;
> +    }
> +
> +    hdr = vfio_get_device_info_cap(info, VFIO_DEVICE_INFO_CAP_PCI_ATOMIC_COMP);
> +    if (!hdr) {
> +        return;
> +    }
> +
> +    cap = (void *)hdr;
> +    if (cap->flags & VFIO_PCI_ATOMIC_COMP32) {
> +        mask |= PCI_EXP_DEVCAP2_ATOMIC_COMP32;
> +    }
> +    if (cap->flags & VFIO_PCI_ATOMIC_COMP64) {
> +        mask |= PCI_EXP_DEVCAP2_ATOMIC_COMP64;
> +    }
> +    if (cap->flags & VFIO_PCI_ATOMIC_COMP128) {
> +        mask |= PCI_EXP_DEVCAP2_ATOMIC_COMP128;
> +    }
> +
> +    if (!mask) {
> +        return;
> +    }
> +
> +    pci_long_test_and_set_mask(pos, mask);
> +    vdev->clear_parent_atomics_on_exit = true;
> +}
> +
> +void vfio_pci_disable_rp_atomics(VFIOPCIDevice *vdev)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +
> +    if (vdev->clear_parent_atomics_on_exit) {
> +        PCIDevice *parent = pci_get_bus(pdev)->parent_dev;
> +        uint8_t *pos = parent->config + parent->exp.exp_cap + PCI_EXP_DEVCAP2;
> +
> +        pci_long_test_and_clear_mask(pos, PCI_EXP_DEVCAP2_ATOMIC_COMP32 |
> +                                          PCI_EXP_DEVCAP2_ATOMIC_COMP64 |
> +                                          PCI_EXP_DEVCAP2_ATOMIC_COMP128);
> +    }
> +}
> +
> +static bool vfio_setup_pcie_cap(VFIOPCIDevice *vdev, int pos, uint8_t size,
> +                                Error **errp)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    uint16_t flags;
> +    uint8_t type;
> +
> +    flags = pci_get_word(pdev->config + pos + PCI_CAP_FLAGS);
> +    type = (flags & PCI_EXP_FLAGS_TYPE) >> 4;
> +
> +    if (type != PCI_EXP_TYPE_ENDPOINT &&
> +        type != PCI_EXP_TYPE_LEG_END &&
> +        type != PCI_EXP_TYPE_RC_END) {
> +
> +        error_setg(errp, "assignment of PCIe type 0x%x "
> +                   "devices is not currently supported", type);
> +        return false;
> +    }
> +
> +    if (!pci_bus_is_express(pci_get_bus(pdev))) {
> +        PCIBus *bus = pci_get_bus(pdev);
> +        PCIDevice *bridge;
> +
> +        /*
> +         * Traditionally PCI device assignment exposes the PCIe capability
> +         * as-is on non-express buses.  The reason being that some drivers
> +         * simply assume that it's there, for example tg3.  However when
> +         * we're running on a native PCIe machine type, like Q35, we need
> +         * to hide the PCIe capability.  The reason for this is twofold;
> +         * first Windows guests get a Code 10 error when the PCIe capability
> +         * is exposed in this configuration.  Therefore express devices won't
> +         * work at all unless they're attached to express buses in the VM.
> +         * Second, a native PCIe machine introduces the possibility of fine
> +         * granularity IOMMUs supporting both translation and isolation.
> +         * Guest code to discover the IOMMU visibility of a device, such as
> +         * IOMMU grouping code on Linux, is very aware of device types and
> +         * valid transitions between bus types.  An express device on a non-
> +         * express bus is not a valid combination on bare metal systems.
> +         *
> +         * Drivers that require a PCIe capability to make the device
> +         * functional are simply going to need to have their devices placed
> +         * on a PCIe bus in the VM.
> +         */
> +        while (!pci_bus_is_root(bus)) {
> +            bridge = pci_bridge_get_device(bus);
> +            bus = pci_get_bus(bridge);
> +        }
> +
> +        if (pci_bus_is_express(bus)) {
> +            return true;
> +        }
> +
> +    } else if (pci_bus_is_root(pci_get_bus(pdev))) {
> +        /*
> +         * On a Root Complex bus Endpoints become Root Complex Integrated
> +         * Endpoints, which changes the type and clears the LNK & LNK2 fields.
> +         */
> +        if (type == PCI_EXP_TYPE_ENDPOINT) {
> +            vfio_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
> +                                   PCI_EXP_TYPE_RC_END << 4,
> +                                   PCI_EXP_FLAGS_TYPE);
> +
> +            /* Link Capabilities, Status, and Control goes away */
> +            if (size > PCI_EXP_LNKCTL) {
> +                vfio_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP, 0, ~0);
> +                vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL, 0, ~0);
> +                vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKSTA, 0, ~0);
> +
> +#ifndef PCI_EXP_LNKCAP2
> +#define PCI_EXP_LNKCAP2 44
> +#endif
> +#ifndef PCI_EXP_LNKSTA2
> +#define PCI_EXP_LNKSTA2 50
> +#endif
> +                /* Link 2 Capabilities, Status, and Control goes away */
> +                if (size > PCI_EXP_LNKCAP2) {
> +                    vfio_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP2, 0, ~0);
> +                    vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL2, 0, ~0);
> +                    vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKSTA2, 0, ~0);
> +                }
> +            }
> +
> +        } else if (type == PCI_EXP_TYPE_LEG_END) {
> +            /*
> +             * Legacy endpoints don't belong on the root complex.  Windows
> +             * seems to be happier with devices if we skip the capability.
> +             */
> +            return true;
> +        }
> +
> +    } else {
> +        /*
> +         * Convert Root Complex Integrated Endpoints to regular endpoints.
> +         * These devices don't support LNK/LNK2 capabilities, so make them up.
> +         */
> +        if (type == PCI_EXP_TYPE_RC_END) {
> +            vfio_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
> +                                   PCI_EXP_TYPE_ENDPOINT << 4,
> +                                   PCI_EXP_FLAGS_TYPE);
> +            vfio_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP,
> +                           QEMU_PCI_EXP_LNKCAP_MLW(QEMU_PCI_EXP_LNK_X1) |
> +                           QEMU_PCI_EXP_LNKCAP_MLS(QEMU_PCI_EXP_LNK_2_5GT), ~0);
> +            vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL, 0, ~0);
> +        }
> +
> +        vfio_pci_enable_rp_atomics(vdev);
> +    }
> +
> +    /*
> +     * Intel 82599 SR-IOV VFs report an invalid PCIe capability version 0
> +     * (Niantic errate #35) causing Windows to error with a Code 10 for the
> +     * device on Q35.  Fixup any such devices to report version 1.  If we
> +     * were to remove the capability entirely the guest would lose extended
> +     * config space.
> +     */
> +    if ((flags & PCI_EXP_FLAGS_VERS) == 0) {
> +        vfio_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
> +                               1, PCI_EXP_FLAGS_VERS);
> +    }
> +
> +    pos = pci_add_capability(pdev, PCI_CAP_ID_EXP, pos, size, errp);
> +    if (pos < 0) {
> +        return false;
> +    }
> +
> +    pdev->exp.exp_cap = pos;
> +
> +    return true;
> +}
> +
> +static void vfio_check_pcie_flr(VFIOPCIDevice *vdev, uint8_t pos)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    uint32_t cap = pci_get_long(pdev->config + pos + PCI_EXP_DEVCAP);
> +
> +    if (cap & PCI_EXP_DEVCAP_FLR) {
> +        trace_vfio_check_pcie_flr(vdev->vbasedev.name);
> +        vdev->has_flr = true;
> +    }
> +}
> +
> +static void vfio_check_pm_reset(VFIOPCIDevice *vdev, uint8_t pos)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    uint16_t csr = pci_get_word(pdev->config + pos + PCI_PM_CTRL);
> +
> +    if (!(csr & PCI_PM_CTRL_NO_SOFT_RESET)) {
> +        trace_vfio_check_pm_reset(vdev->vbasedev.name);
> +        vdev->has_pm_reset = true;
> +    }
> +}
> +
> +static void vfio_check_af_flr(VFIOPCIDevice *vdev, uint8_t pos)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    uint8_t cap = pci_get_byte(pdev->config + pos + PCI_AF_CAP);
> +
> +    if ((cap & PCI_AF_CAP_TP) && (cap & PCI_AF_CAP_FLR)) {
> +        trace_vfio_check_af_flr(vdev->vbasedev.name);
> +        vdev->has_flr = true;
> +    }
> +}
> +
> +static bool vfio_add_vendor_specific_cap(VFIOPCIDevice *vdev, int pos,
> +                                         uint8_t size, Error **errp)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +
> +    pos = pci_add_capability(pdev, PCI_CAP_ID_VNDR, pos, size, errp);
> +    if (pos < 0) {
> +        return false;
> +    }
> +
> +    /*
> +     * Exempt config space check for Vendor Specific Information during
> +     * restore/load.
> +     * Config space check is still enforced for 3 byte VSC header.
> +     */
> +    if (vdev->skip_vsc_check && size > 3) {
> +        memset(pdev->cmask + pos + 3, 0, size - 3);
> +    }
> +
> +    return true;
> +}
> +
> +static bool vfio_add_std_cap(VFIOPCIDevice *vdev, uint8_t pos, Error **errp)
> +{
> +    ERRP_GUARD();
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    uint8_t cap_id, next, size;
> +    bool ret;
> +
> +    cap_id = pdev->config[pos];
> +    next = pdev->config[pos + PCI_CAP_LIST_NEXT];
> +
> +    /*
> +     * If it becomes important to configure capabilities to their actual
> +     * size, use this as the default when it's something we don't recognize.
> +     * Since QEMU doesn't actually handle many of the config accesses,
> +     * exact size doesn't seem worthwhile.
> +     */
> +    size = vfio_std_cap_max_size(pdev, pos);
> +
> +    /*
> +     * pci_add_capability always inserts the new capability at the head
> +     * of the chain.  Therefore to end up with a chain that matches the
> +     * physical device, we insert from the end by making this recursive.
> +     * This is also why we pre-calculate size above as cached config space
> +     * will be changed as we unwind the stack.
> +     */
> +    if (next) {
> +        if (!vfio_add_std_cap(vdev, next, errp)) {
> +            return false;
> +        }
> +    } else {
> +        /* Begin the rebuild, use QEMU emulated list bits */
> +        pdev->config[PCI_CAPABILITY_LIST] = 0;
> +        vdev->emulated_config_bits[PCI_CAPABILITY_LIST] = 0xff;
> +        vdev->emulated_config_bits[PCI_STATUS] |= PCI_STATUS_CAP_LIST;
> +
> +        if (!vfio_add_virt_caps(vdev, errp)) {
> +            return false;
> +        }
> +    }
> +
> +    /* Scale down size, esp in case virt caps were added above */
> +    size = MIN(size, vfio_std_cap_max_size(pdev, pos));
> +
> +    /* Use emulated next pointer to allow dropping caps */
> +    pci_set_byte(vdev->emulated_config_bits + pos + PCI_CAP_LIST_NEXT, 0xff);
> +
> +    switch (cap_id) {
> +    case PCI_CAP_ID_MSI:
> +        ret = vfio_pci_msi_setup(vdev, pos, errp);
> +        break;
> +    case PCI_CAP_ID_EXP:
> +        vfio_check_pcie_flr(vdev, pos);
> +        ret = vfio_setup_pcie_cap(vdev, pos, size, errp);
> +        break;
> +    case PCI_CAP_ID_MSIX:
> +        ret = vfio_pci_msix_setup(vdev, pos, errp);
> +        break;
> +    case PCI_CAP_ID_PM:
> +        vfio_check_pm_reset(vdev, pos);
> +        ret = pci_pm_init(pdev, pos, errp) >= 0;
> +        /*
> +         * PCI-core config space emulation needs write access to the power
> +         * state enabled for tracking BAR mapping relative to PM state.
> +         */
> +        pci_set_word(pdev->wmask + pos + PCI_PM_CTRL, PCI_PM_CTRL_STATE_MASK);
> +        break;
> +    case PCI_CAP_ID_AF:
> +        vfio_check_af_flr(vdev, pos);
> +        ret = pci_add_capability(pdev, cap_id, pos, size, errp) >= 0;
> +        break;
> +    case PCI_CAP_ID_VNDR:
> +        ret = vfio_add_vendor_specific_cap(vdev, pos, size, errp);
> +        break;
> +    default:
> +        ret = pci_add_capability(pdev, cap_id, pos, size, errp) >= 0;
> +        break;
> +    }
> +
> +    if (!ret) {
> +        error_prepend(errp,
> +                      "failed to add PCI capability 0x%x[0x%x]@0x%x: ",
> +                      cap_id, size, pos);
> +    }
> +
> +    return ret;
> +}
> +
> +static int vfio_setup_rebar_ecap(VFIOPCIDevice *vdev, uint16_t pos)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    uint32_t ctrl;
> +    int i, nbar;
> +
> +    ctrl = pci_get_long(pdev->config + pos + PCI_REBAR_CTRL);
> +    nbar = (ctrl & PCI_REBAR_CTRL_NBAR_MASK) >> PCI_REBAR_CTRL_NBAR_SHIFT;
> +
> +    for (i = 0; i < nbar; i++) {
> +        uint32_t cap;
> +        int size;
> +
> +        ctrl = pci_get_long(pdev->config + pos + PCI_REBAR_CTRL + (i * 8));
> +        size = (ctrl & PCI_REBAR_CTRL_BAR_SIZE) >> PCI_REBAR_CTRL_BAR_SHIFT;
> +
> +        /* The cap register reports sizes 1MB to 128TB, with 4 reserved bits */
> +        cap = size <= 27 ? 1U << (size + 4) : 0;
> +
> +        /*
> +         * The PCIe spec (v6.0.1, 7.8.6) requires HW to support at least one
> +         * size in the range 1MB to 512GB.  We intend to mask all sizes except
> +         * the one currently enabled in the size field, therefore if it's
> +         * outside the range, hide the whole capability as this virtualization
> +         * trick won't work.  If >512GB resizable BARs start to appear, we
> +         * might need an opt-in or reservation scheme in the kernel.
> +         */
> +        if (!(cap & PCI_REBAR_CAP_SIZES)) {
> +            return -EINVAL;
> +        }
> +
> +        /* Hide all sizes reported in the ctrl reg per above requirement. */
> +        ctrl &= (PCI_REBAR_CTRL_BAR_SIZE |
> +                 PCI_REBAR_CTRL_NBAR_MASK |
> +                 PCI_REBAR_CTRL_BAR_IDX);
> +
> +        /*
> +         * The BAR size field is RW, however we've mangled the capability
> +         * register such that we only report a single size, ie. the current
> +         * BAR size.  A write of an unsupported value is undefined, therefore
> +         * the register field is essentially RO.
> +         */
> +        vfio_add_emulated_long(vdev, pos + PCI_REBAR_CAP + (i * 8), cap, ~0);
> +        vfio_add_emulated_long(vdev, pos + PCI_REBAR_CTRL + (i * 8), ctrl, ~0);
> +    }
> +
> +    return 0;
> +}
> +
> +/*
> + * Try to retrieve PASID capability information via IOMMUFD APIs and,
> + * if supported, synthesize a PASID PCIe extended capability for the
> + * VFIO device.
> + *
> + * Use user-specified PASID capability offset if provided, otherwise
> + * place it at the end of the PCIe extended configuration space.
> + */
> +static bool vfio_pci_synthesize_pasid_cap(VFIOPCIDevice *vdev, Error **errp)
> +{
> +    HostIOMMUDevice *hiod = vdev->vbasedev.hiod;
> +    HostIOMMUDeviceClass *hiodc;
> +    PasidInfo pasid_info;
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    uint16_t pasid_offset;
> +
> +    if (!hiod) {
> +        return true;
> +    }
> +
> +    hiodc = HOST_IOMMU_DEVICE_GET_CLASS(hiod);
> +    if (!hiodc || !hiodc->get_pasid_info ||
> +        !hiodc->get_pasid_info(hiod, &pasid_info) ||
> +        !(pci_device_get_viommu_flags(pdev) & VIOMMU_FLAG_PASID_SUPPORTED)) {
> +        return true;
> +    }
> +
> +    /* Use user-specified offset if set, otherwise place PASID at the end. */
> +    if (vdev->vpasid_cap_offset) {
> +        pasid_offset = vdev->vpasid_cap_offset;
> +    } else {
> +        pasid_offset = PCIE_CONFIG_SPACE_SIZE - PCI_EXT_CAP_PASID_SIZEOF;
> +    }
> +
> +    if (!pcie_insert_capability(pdev, PCI_EXT_CAP_ID_PASID, PCI_PASID_VER,
> +                                pasid_offset, PCI_EXT_CAP_PASID_SIZEOF)) {
> +        error_setg(errp, "vfio: Placing PASID capability at offset 0x%x failed",
> +                   pasid_offset);
> +        return false;
> +    }
> +    trace_vfio_pci_synthesize_pasid_cap(vdev->vbasedev.name, pasid_offset);
> +
> +    pcie_pasid_common_init(pdev, pasid_offset, pasid_info.max_pasid_log2,
> +                           pasid_info.exec_perm, pasid_info.priv_mod);
> +
> +    /* PASID capability is fully emulated by QEMU */
> +    memset(vdev->emulated_config_bits + pdev->exp.pasid_cap, 0xff,
> +           PCI_EXT_CAP_PASID_SIZEOF);
> +    return true;
> +}
> +
> +/*
> + * Determine whether ATS capability should be advertised for @vdev, based on
> + * whether it was enabled on the command line and whether it is supported
> + * according to the kernel.
> + *
> + * Store whether ATS capability should be advertised in @ats_needed.
> + *
> + * Returns false only when ats=on is explicitly requested but the kernel
> + * reports it is not supported. Returns true in all other cases.
> + */
> +static bool vfio_pci_ats_requested_and_supported(VFIOPCIDevice *vdev,
> +                                                 bool *ats_needed, Error **errp)
> +{
> +    HostIOMMUDevice *hiod = vdev->vbasedev.hiod;
> +    HostIOMMUDeviceClass *hiodc;
> +    bool ats_supported;
> +    *ats_needed = false;
> +
> +    if (vdev->ats == ON_OFF_AUTO_OFF) {
> +        return true;
> +    }
> +
> +    *ats_needed = true;
> +    if (!hiod) {
> +        return true;
> +    }
> +    hiodc = HOST_IOMMU_DEVICE_GET_CLASS(hiod);
> +    if (!hiodc || !hiodc->support_ats) {
> +        return true;
> +    }
> +
> +    ats_supported = hiodc->support_ats(hiod);
> +    if (vdev->ats == ON_OFF_AUTO_ON && !ats_supported) {
> +        error_setg(errp, "vfio-pci: ATS requested but not supported by kernel");
> +        *ats_needed = false;
> +        return false;
> +    }
> +
> +    *ats_needed = ats_supported;
> +    return true;
> +}
> +
> +static void vfio_add_ext_cap(VFIOPCIDevice *vdev, bool ats_needed)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    bool pasid_cap_added = false;
> +    bool ats_cap_present = false;
> +    Error *err = NULL;
> +    uint32_t header;
> +    uint16_t cap_id, next, size;
> +    uint8_t cap_ver;
> +    uint8_t *config;
> +
> +    /* Only add extended caps if we have them and the guest can see them */
> +    if (!pci_is_express(pdev) || !pci_bus_is_express(pci_get_bus(pdev)) ||
> +        !pci_get_long(pdev->config + PCI_CONFIG_SPACE_SIZE)) {
> +        return;
> +    }
> +
> +    /*
> +     * pcie_add_capability always inserts the new capability at the tail
> +     * of the chain.  Therefore to end up with a chain that matches the
> +     * physical device, we cache the config space to avoid overwriting
> +     * the original config space when we parse the extended capabilities.
> +     */
> +    config = g_memdup2(pdev->config, vdev->config_size);
> +
> +    /*
> +     * Extended capabilities are chained with each pointing to the next, so we
> +     * can drop anything other than the head of the chain simply by modifying
> +     * the previous next pointer.  Seed the head of the chain here such that
> +     * we can simply skip any capabilities we want to drop below, regardless
> +     * of their position in the chain.  If this stub capability still exists
> +     * after we add the capabilities we want to expose, update the capability
> +     * ID to zero.  Note that we cannot seed with the capability header being
> +     * zero as this conflicts with definition of an absent capability chain
> +     * and prevents capabilities beyond the head of the list from being added.
> +     * By replacing the dummy capability ID with zero after walking the device
> +     * chain, we also transparently mark extended capabilities as absent if
> +     * no capabilities were added.  Note that the PCIe spec defines an absence
> +     * of extended capabilities to be determined by a value of zero for the
> +     * capability ID, version, AND next pointer.  A non-zero next pointer
> +     * should be sufficient to indicate additional capabilities are present,
> +     * which will occur if we call pcie_add_capability() below.  The entire
> +     * first dword is emulated to support this.
> +     *
> +     * NB. The kernel side does similar masking, so be prepared that our
> +     * view of the device may also contain a capability ID zero in the head
> +     * of the chain.  Skip it for the same reason that we cannot seed the
> +     * chain with a zero capability.
> +     */
> +    pci_set_long(pdev->config + PCI_CONFIG_SPACE_SIZE,
> +                 PCI_EXT_CAP(0xFFFF, 0, 0));
> +    pci_set_long(pdev->wmask + PCI_CONFIG_SPACE_SIZE, 0);
> +    pci_set_long(vdev->emulated_config_bits + PCI_CONFIG_SPACE_SIZE, ~0);
> +
> +    for (next = PCI_CONFIG_SPACE_SIZE; next;
> +         next = PCI_EXT_CAP_NEXT(pci_get_long(config + next))) {
> +        header = pci_get_long(config + next);
> +        cap_id = PCI_EXT_CAP_ID(header);
> +        cap_ver = PCI_EXT_CAP_VER(header);
> +
> +        /*
> +         * If it becomes important to configure extended capabilities to their
> +         * actual size, use this as the default when it's something we don't
> +         * recognize. Since QEMU doesn't actually handle many of the config
> +         * accesses, exact size doesn't seem worthwhile.
> +         */
> +        size = vfio_ext_cap_max_size(config, next);
> +
> +        /* Use emulated next pointer to allow dropping extended caps */
> +        pci_long_test_and_set_mask(vdev->emulated_config_bits + next,
> +                                   PCI_EXT_CAP_NEXT_MASK);
> +
> +        switch (cap_id) {
> +        case 0: /* kernel masked capability */
> +        case PCI_EXT_CAP_ID_SRIOV: /* Read-only VF BARs confuse OVMF */
> +        case PCI_EXT_CAP_ID_ARI: /* XXX Needs next function virtualization */
> +            trace_vfio_add_ext_cap_dropped(vdev->vbasedev.name, cap_id, next);
> +            break;
> +        case PCI_EXT_CAP_ID_REBAR:
> +            if (!vfio_setup_rebar_ecap(vdev, next)) {
> +                pcie_add_capability(pdev, cap_id, cap_ver, next, size);
> +            }
> +            break;
> +        /*
> +         * VFIO kernel does not expose the PASID CAP today. We may synthesize
> +         * one later through IOMMUFD APIs. If VFIO ever starts exposing it,
> +         * record its presence here so we do not create a duplicate CAP.
> +         */
> +        case PCI_EXT_CAP_ID_PASID:
> +            pasid_cap_added = true;
> +            pcie_add_capability(pdev, cap_id, cap_ver, next, size);
> +            break;
> +        case PCI_EXT_CAP_ID_ATS:
> +            ats_cap_present = true;
> +            /*
> +             * If ATS is requested and supported according to the kernel, add
> +             * the ATS capability. If not supported according to the kernel or
> +             * disabled on the qemu command line, omit the ATS cap.
> +             */
> +            if (ats_needed) {
> +                pcie_add_capability(pdev, cap_id, cap_ver, next, size);
> +            }
> +            break;
> +        default:
> +            pcie_add_capability(pdev, cap_id, cap_ver, next, size);
> +        }
> +
> +    }
> +
> +    if (!pasid_cap_added && !vfio_pci_synthesize_pasid_cap(vdev, &err)) {
> +        error_report_err(err);
> +    }
> +
> +    if (vdev->ats == ON_OFF_AUTO_ON && !ats_cap_present) {
> +        warn_report("vfio-pci: ats=on requested, but host device has no "
> +                    "ATS extended capability");
> +    }
> +
> +    if (vdev->ats == ON_OFF_AUTO_AUTO && ats_cap_present && !ats_needed) {
> +        warn_report("vfio-pci: host kernel reports ATS unsupported; "
> +                    "ATS capability will be masked");
> +    }
> +
> +    /* Cleanup chain head ID if necessary */
> +    if (pci_get_word(pdev->config + PCI_CONFIG_SPACE_SIZE) == 0xFFFF) {
> +        pci_set_word(pdev->config + PCI_CONFIG_SPACE_SIZE, 0);
> +    }
> +
> +    g_free(config);
> +}
> +
> +bool vfio_pci_add_capabilities(VFIOPCIDevice *vdev, Error **errp)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(vdev);
> +    bool ats_needed = false;
> +
> +    if (!(pdev->config[PCI_STATUS] & PCI_STATUS_CAP_LIST) ||
> +        !pdev->config[PCI_CAPABILITY_LIST]) {
> +        return true; /* Nothing to add */
> +    }
> +
> +    if (!vfio_add_std_cap(vdev, pdev->config[PCI_CAPABILITY_LIST], errp)) {
> +        return false;
> +    }
> +
> +    if (!vfio_pci_ats_requested_and_supported(vdev, &ats_needed, errp)) {
> +        return false;
> +    }
> +
> +    vfio_add_ext_cap(vdev, ats_needed);
> +    return true;
> +}
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index 113072c3cb60..bffc93c77a4e 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -647,714 +647,6 @@ static void vfio_bars_finalize(VFIOPCIDevice *vdev)
>       }
>   }
>   
> -/*
> - * General setup
> - */
> -static uint8_t vfio_std_cap_max_size(PCIDevice *pdev, uint8_t pos)
> -{
> -    uint8_t tmp;
> -    uint16_t next = PCI_CONFIG_SPACE_SIZE;
> -
> -    for (tmp = pdev->config[PCI_CAPABILITY_LIST]; tmp;
> -         tmp = pdev->config[tmp + PCI_CAP_LIST_NEXT]) {
> -        if (tmp > pos && tmp < next) {
> -            next = tmp;
> -        }
> -    }
> -
> -    return next - pos;
> -}
> -
> -
> -static uint16_t vfio_ext_cap_max_size(const uint8_t *config, uint16_t pos)
> -{
> -    uint16_t tmp, next = PCIE_CONFIG_SPACE_SIZE;
> -
> -    for (tmp = PCI_CONFIG_SPACE_SIZE; tmp;
> -        tmp = PCI_EXT_CAP_NEXT(pci_get_long(config + tmp))) {
> -        if (tmp > pos && tmp < next) {
> -            next = tmp;
> -        }
> -    }
> -
> -    return next - pos;
> -}
> -
> -static void vfio_set_word_bits(uint8_t *buf, uint16_t val, uint16_t mask)
> -{
> -    pci_set_word(buf, (pci_get_word(buf) & ~mask) | val);
> -}
> -
> -static void vfio_add_emulated_word(VFIOPCIDevice *vdev, int pos,
> -                                   uint16_t val, uint16_t mask)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -
> -    vfio_set_word_bits(pdev->config + pos, val, mask);
> -    vfio_set_word_bits(pdev->wmask + pos, ~mask, mask);
> -    vfio_set_word_bits(vdev->emulated_config_bits + pos, mask, mask);
> -}
> -
> -static void vfio_set_long_bits(uint8_t *buf, uint32_t val, uint32_t mask)
> -{
> -    pci_set_long(buf, (pci_get_long(buf) & ~mask) | val);
> -}
> -
> -static void vfio_add_emulated_long(VFIOPCIDevice *vdev, int pos,
> -                                   uint32_t val, uint32_t mask)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -
> -    vfio_set_long_bits(pdev->config + pos, val, mask);
> -    vfio_set_long_bits(pdev->wmask + pos, ~mask, mask);
> -    vfio_set_long_bits(vdev->emulated_config_bits + pos, mask, mask);
> -}
> -
> -static void vfio_pci_enable_rp_atomics(VFIOPCIDevice *vdev)
> -{
> -    struct vfio_device_info_cap_pci_atomic_comp *cap;
> -    g_autofree struct vfio_device_info *info = NULL;
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    PCIBus *bus = pci_get_bus(pdev);
> -    PCIDevice *parent = bus->parent_dev;
> -    struct vfio_info_cap_header *hdr;
> -    uint32_t mask = 0;
> -    uint8_t *pos;
> -
> -    /*
> -     * PCIe Atomic Ops completer support is only added automatically for single
> -     * function devices downstream of a root port supporting DEVCAP2.  Support
> -     * is added during realize and, if added, removed during device exit.  The
> -     * single function requirement avoids conflicting requirements should a
> -     * slot be composed of multiple devices with differing capabilities.
> -     */
> -    if (pci_bus_is_root(bus) || !parent || !parent->exp.exp_cap ||
> -        pcie_cap_get_type(parent) != PCI_EXP_TYPE_ROOT_PORT ||
> -        pcie_cap_get_version(parent) != PCI_EXP_FLAGS_VER2 ||
> -        pdev->devfn ||
> -        pdev->cap_present & QEMU_PCI_CAP_MULTIFUNCTION) {
> -        return;
> -    }
> -
> -    pos = parent->config + parent->exp.exp_cap + PCI_EXP_DEVCAP2;
> -
> -    /* Abort if there'a already an Atomic Ops configuration on the root port */
> -    if (pci_get_long(pos) & (PCI_EXP_DEVCAP2_ATOMIC_COMP32 |
> -                             PCI_EXP_DEVCAP2_ATOMIC_COMP64 |
> -                             PCI_EXP_DEVCAP2_ATOMIC_COMP128)) {
> -        return;
> -    }
> -
> -    info = vfio_get_device_info(vdev->vbasedev.fd);
> -    if (!info) {
> -        return;
> -    }
> -
> -    hdr = vfio_get_device_info_cap(info, VFIO_DEVICE_INFO_CAP_PCI_ATOMIC_COMP);
> -    if (!hdr) {
> -        return;
> -    }
> -
> -    cap = (void *)hdr;
> -    if (cap->flags & VFIO_PCI_ATOMIC_COMP32) {
> -        mask |= PCI_EXP_DEVCAP2_ATOMIC_COMP32;
> -    }
> -    if (cap->flags & VFIO_PCI_ATOMIC_COMP64) {
> -        mask |= PCI_EXP_DEVCAP2_ATOMIC_COMP64;
> -    }
> -    if (cap->flags & VFIO_PCI_ATOMIC_COMP128) {
> -        mask |= PCI_EXP_DEVCAP2_ATOMIC_COMP128;
> -    }
> -
> -    if (!mask) {
> -        return;
> -    }
> -
> -    pci_long_test_and_set_mask(pos, mask);
> -    vdev->clear_parent_atomics_on_exit = true;
> -}
> -
> -static void vfio_pci_disable_rp_atomics(VFIOPCIDevice *vdev)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -
> -    if (vdev->clear_parent_atomics_on_exit) {
> -        PCIDevice *parent = pci_get_bus(pdev)->parent_dev;
> -        uint8_t *pos = parent->config + parent->exp.exp_cap + PCI_EXP_DEVCAP2;
> -
> -        pci_long_test_and_clear_mask(pos, PCI_EXP_DEVCAP2_ATOMIC_COMP32 |
> -                                          PCI_EXP_DEVCAP2_ATOMIC_COMP64 |
> -                                          PCI_EXP_DEVCAP2_ATOMIC_COMP128);
> -    }
> -}
> -
> -static bool vfio_setup_pcie_cap(VFIOPCIDevice *vdev, int pos, uint8_t size,
> -                                Error **errp)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    uint16_t flags;
> -    uint8_t type;
> -
> -    flags = pci_get_word(pdev->config + pos + PCI_CAP_FLAGS);
> -    type = (flags & PCI_EXP_FLAGS_TYPE) >> 4;
> -
> -    if (type != PCI_EXP_TYPE_ENDPOINT &&
> -        type != PCI_EXP_TYPE_LEG_END &&
> -        type != PCI_EXP_TYPE_RC_END) {
> -
> -        error_setg(errp, "assignment of PCIe type 0x%x "
> -                   "devices is not currently supported", type);
> -        return false;
> -    }
> -
> -    if (!pci_bus_is_express(pci_get_bus(pdev))) {
> -        PCIBus *bus = pci_get_bus(pdev);
> -        PCIDevice *bridge;
> -
> -        /*
> -         * Traditionally PCI device assignment exposes the PCIe capability
> -         * as-is on non-express buses.  The reason being that some drivers
> -         * simply assume that it's there, for example tg3.  However when
> -         * we're running on a native PCIe machine type, like Q35, we need
> -         * to hide the PCIe capability.  The reason for this is twofold;
> -         * first Windows guests get a Code 10 error when the PCIe capability
> -         * is exposed in this configuration.  Therefore express devices won't
> -         * work at all unless they're attached to express buses in the VM.
> -         * Second, a native PCIe machine introduces the possibility of fine
> -         * granularity IOMMUs supporting both translation and isolation.
> -         * Guest code to discover the IOMMU visibility of a device, such as
> -         * IOMMU grouping code on Linux, is very aware of device types and
> -         * valid transitions between bus types.  An express device on a non-
> -         * express bus is not a valid combination on bare metal systems.
> -         *
> -         * Drivers that require a PCIe capability to make the device
> -         * functional are simply going to need to have their devices placed
> -         * on a PCIe bus in the VM.
> -         */
> -        while (!pci_bus_is_root(bus)) {
> -            bridge = pci_bridge_get_device(bus);
> -            bus = pci_get_bus(bridge);
> -        }
> -
> -        if (pci_bus_is_express(bus)) {
> -            return true;
> -        }
> -
> -    } else if (pci_bus_is_root(pci_get_bus(pdev))) {
> -        /*
> -         * On a Root Complex bus Endpoints become Root Complex Integrated
> -         * Endpoints, which changes the type and clears the LNK & LNK2 fields.
> -         */
> -        if (type == PCI_EXP_TYPE_ENDPOINT) {
> -            vfio_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
> -                                   PCI_EXP_TYPE_RC_END << 4,
> -                                   PCI_EXP_FLAGS_TYPE);
> -
> -            /* Link Capabilities, Status, and Control goes away */
> -            if (size > PCI_EXP_LNKCTL) {
> -                vfio_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP, 0, ~0);
> -                vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL, 0, ~0);
> -                vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKSTA, 0, ~0);
> -
> -#ifndef PCI_EXP_LNKCAP2
> -#define PCI_EXP_LNKCAP2 44
> -#endif
> -#ifndef PCI_EXP_LNKSTA2
> -#define PCI_EXP_LNKSTA2 50
> -#endif
> -                /* Link 2 Capabilities, Status, and Control goes away */
> -                if (size > PCI_EXP_LNKCAP2) {
> -                    vfio_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP2, 0, ~0);
> -                    vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL2, 0, ~0);
> -                    vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKSTA2, 0, ~0);
> -                }
> -            }
> -
> -        } else if (type == PCI_EXP_TYPE_LEG_END) {
> -            /*
> -             * Legacy endpoints don't belong on the root complex.  Windows
> -             * seems to be happier with devices if we skip the capability.
> -             */
> -            return true;
> -        }
> -
> -    } else {
> -        /*
> -         * Convert Root Complex Integrated Endpoints to regular endpoints.
> -         * These devices don't support LNK/LNK2 capabilities, so make them up.
> -         */
> -        if (type == PCI_EXP_TYPE_RC_END) {
> -            vfio_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
> -                                   PCI_EXP_TYPE_ENDPOINT << 4,
> -                                   PCI_EXP_FLAGS_TYPE);
> -            vfio_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP,
> -                           QEMU_PCI_EXP_LNKCAP_MLW(QEMU_PCI_EXP_LNK_X1) |
> -                           QEMU_PCI_EXP_LNKCAP_MLS(QEMU_PCI_EXP_LNK_2_5GT), ~0);
> -            vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL, 0, ~0);
> -        }
> -
> -        vfio_pci_enable_rp_atomics(vdev);
> -    }
> -
> -    /*
> -     * Intel 82599 SR-IOV VFs report an invalid PCIe capability version 0
> -     * (Niantic errate #35) causing Windows to error with a Code 10 for the
> -     * device on Q35.  Fixup any such devices to report version 1.  If we
> -     * were to remove the capability entirely the guest would lose extended
> -     * config space.
> -     */
> -    if ((flags & PCI_EXP_FLAGS_VERS) == 0) {
> -        vfio_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
> -                               1, PCI_EXP_FLAGS_VERS);
> -    }
> -
> -    pos = pci_add_capability(pdev, PCI_CAP_ID_EXP, pos, size, errp);
> -    if (pos < 0) {
> -        return false;
> -    }
> -
> -    pdev->exp.exp_cap = pos;
> -
> -    return true;
> -}
> -
> -static void vfio_check_pcie_flr(VFIOPCIDevice *vdev, uint8_t pos)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    uint32_t cap = pci_get_long(pdev->config + pos + PCI_EXP_DEVCAP);
> -
> -    if (cap & PCI_EXP_DEVCAP_FLR) {
> -        trace_vfio_check_pcie_flr(vdev->vbasedev.name);
> -        vdev->has_flr = true;
> -    }
> -}
> -
> -static void vfio_check_pm_reset(VFIOPCIDevice *vdev, uint8_t pos)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    uint16_t csr = pci_get_word(pdev->config + pos + PCI_PM_CTRL);
> -
> -    if (!(csr & PCI_PM_CTRL_NO_SOFT_RESET)) {
> -        trace_vfio_check_pm_reset(vdev->vbasedev.name);
> -        vdev->has_pm_reset = true;
> -    }
> -}
> -
> -static void vfio_check_af_flr(VFIOPCIDevice *vdev, uint8_t pos)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    uint8_t cap = pci_get_byte(pdev->config + pos + PCI_AF_CAP);
> -
> -    if ((cap & PCI_AF_CAP_TP) && (cap & PCI_AF_CAP_FLR)) {
> -        trace_vfio_check_af_flr(vdev->vbasedev.name);
> -        vdev->has_flr = true;
> -    }
> -}
> -
> -static bool vfio_add_vendor_specific_cap(VFIOPCIDevice *vdev, int pos,
> -                                         uint8_t size, Error **errp)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -
> -    pos = pci_add_capability(pdev, PCI_CAP_ID_VNDR, pos, size, errp);
> -    if (pos < 0) {
> -        return false;
> -    }
> -
> -    /*
> -     * Exempt config space check for Vendor Specific Information during
> -     * restore/load.
> -     * Config space check is still enforced for 3 byte VSC header.
> -     */
> -    if (vdev->skip_vsc_check && size > 3) {
> -        memset(pdev->cmask + pos + 3, 0, size - 3);
> -    }
> -
> -    return true;
> -}
> -
> -static bool vfio_add_std_cap(VFIOPCIDevice *vdev, uint8_t pos, Error **errp)
> -{
> -    ERRP_GUARD();
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    uint8_t cap_id, next, size;
> -    bool ret;
> -
> -    cap_id = pdev->config[pos];
> -    next = pdev->config[pos + PCI_CAP_LIST_NEXT];
> -
> -    /*
> -     * If it becomes important to configure capabilities to their actual
> -     * size, use this as the default when it's something we don't recognize.
> -     * Since QEMU doesn't actually handle many of the config accesses,
> -     * exact size doesn't seem worthwhile.
> -     */
> -    size = vfio_std_cap_max_size(pdev, pos);
> -
> -    /*
> -     * pci_add_capability always inserts the new capability at the head
> -     * of the chain.  Therefore to end up with a chain that matches the
> -     * physical device, we insert from the end by making this recursive.
> -     * This is also why we pre-calculate size above as cached config space
> -     * will be changed as we unwind the stack.
> -     */
> -    if (next) {
> -        if (!vfio_add_std_cap(vdev, next, errp)) {
> -            return false;
> -        }
> -    } else {
> -        /* Begin the rebuild, use QEMU emulated list bits */
> -        pdev->config[PCI_CAPABILITY_LIST] = 0;
> -        vdev->emulated_config_bits[PCI_CAPABILITY_LIST] = 0xff;
> -        vdev->emulated_config_bits[PCI_STATUS] |= PCI_STATUS_CAP_LIST;
> -
> -        if (!vfio_add_virt_caps(vdev, errp)) {
> -            return false;
> -        }
> -    }
> -
> -    /* Scale down size, esp in case virt caps were added above */
> -    size = MIN(size, vfio_std_cap_max_size(pdev, pos));
> -
> -    /* Use emulated next pointer to allow dropping caps */
> -    pci_set_byte(vdev->emulated_config_bits + pos + PCI_CAP_LIST_NEXT, 0xff);
> -
> -    switch (cap_id) {
> -    case PCI_CAP_ID_MSI:
> -        ret = vfio_pci_msi_setup(vdev, pos, errp);
> -        break;
> -    case PCI_CAP_ID_EXP:
> -        vfio_check_pcie_flr(vdev, pos);
> -        ret = vfio_setup_pcie_cap(vdev, pos, size, errp);
> -        break;
> -    case PCI_CAP_ID_MSIX:
> -        ret = vfio_pci_msix_setup(vdev, pos, errp);
> -        break;
> -    case PCI_CAP_ID_PM:
> -        vfio_check_pm_reset(vdev, pos);
> -        ret = pci_pm_init(pdev, pos, errp) >= 0;
> -        /*
> -         * PCI-core config space emulation needs write access to the power
> -         * state enabled for tracking BAR mapping relative to PM state.
> -         */
> -        pci_set_word(pdev->wmask + pos + PCI_PM_CTRL, PCI_PM_CTRL_STATE_MASK);
> -        break;
> -    case PCI_CAP_ID_AF:
> -        vfio_check_af_flr(vdev, pos);
> -        ret = pci_add_capability(pdev, cap_id, pos, size, errp) >= 0;
> -        break;
> -    case PCI_CAP_ID_VNDR:
> -        ret = vfio_add_vendor_specific_cap(vdev, pos, size, errp);
> -        break;
> -    default:
> -        ret = pci_add_capability(pdev, cap_id, pos, size, errp) >= 0;
> -        break;
> -    }
> -
> -    if (!ret) {
> -        error_prepend(errp,
> -                      "failed to add PCI capability 0x%x[0x%x]@0x%x: ",
> -                      cap_id, size, pos);
> -    }
> -
> -    return ret;
> -}
> -
> -static int vfio_setup_rebar_ecap(VFIOPCIDevice *vdev, uint16_t pos)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    uint32_t ctrl;
> -    int i, nbar;
> -
> -    ctrl = pci_get_long(pdev->config + pos + PCI_REBAR_CTRL);
> -    nbar = (ctrl & PCI_REBAR_CTRL_NBAR_MASK) >> PCI_REBAR_CTRL_NBAR_SHIFT;
> -
> -    for (i = 0; i < nbar; i++) {
> -        uint32_t cap;
> -        int size;
> -
> -        ctrl = pci_get_long(pdev->config + pos + PCI_REBAR_CTRL + (i * 8));
> -        size = (ctrl & PCI_REBAR_CTRL_BAR_SIZE) >> PCI_REBAR_CTRL_BAR_SHIFT;
> -
> -        /* The cap register reports sizes 1MB to 128TB, with 4 reserved bits */
> -        cap = size <= 27 ? 1U << (size + 4) : 0;
> -
> -        /*
> -         * The PCIe spec (v6.0.1, 7.8.6) requires HW to support at least one
> -         * size in the range 1MB to 512GB.  We intend to mask all sizes except
> -         * the one currently enabled in the size field, therefore if it's
> -         * outside the range, hide the whole capability as this virtualization
> -         * trick won't work.  If >512GB resizable BARs start to appear, we
> -         * might need an opt-in or reservation scheme in the kernel.
> -         */
> -        if (!(cap & PCI_REBAR_CAP_SIZES)) {
> -            return -EINVAL;
> -        }
> -
> -        /* Hide all sizes reported in the ctrl reg per above requirement. */
> -        ctrl &= (PCI_REBAR_CTRL_BAR_SIZE |
> -                 PCI_REBAR_CTRL_NBAR_MASK |
> -                 PCI_REBAR_CTRL_BAR_IDX);
> -
> -        /*
> -         * The BAR size field is RW, however we've mangled the capability
> -         * register such that we only report a single size, ie. the current
> -         * BAR size.  A write of an unsupported value is undefined, therefore
> -         * the register field is essentially RO.
> -         */
> -        vfio_add_emulated_long(vdev, pos + PCI_REBAR_CAP + (i * 8), cap, ~0);
> -        vfio_add_emulated_long(vdev, pos + PCI_REBAR_CTRL + (i * 8), ctrl, ~0);
> -    }
> -
> -    return 0;
> -}
> -
> -/*
> - * Try to retrieve PASID capability information via IOMMUFD APIs and,
> - * if supported, synthesize a PASID PCIe extended capability for the
> - * VFIO device.
> - *
> - * Use user-specified PASID capability offset if provided, otherwise
> - * place it at the end of the PCIe extended configuration space.
> - */
> -static bool vfio_pci_synthesize_pasid_cap(VFIOPCIDevice *vdev, Error **errp)
> -{
> -    HostIOMMUDevice *hiod = vdev->vbasedev.hiod;
> -    HostIOMMUDeviceClass *hiodc;
> -    PasidInfo pasid_info;
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    uint16_t pasid_offset;
> -
> -    if (!hiod) {
> -        return true;
> -    }
> -
> -    hiodc = HOST_IOMMU_DEVICE_GET_CLASS(hiod);
> -    if (!hiodc || !hiodc->get_pasid_info ||
> -        !hiodc->get_pasid_info(hiod, &pasid_info) ||
> -        !(pci_device_get_viommu_flags(pdev) & VIOMMU_FLAG_PASID_SUPPORTED)) {
> -        return true;
> -    }
> -
> -    /* Use user-specified offset if set, otherwise place PASID at the end. */
> -    if (vdev->vpasid_cap_offset) {
> -        pasid_offset = vdev->vpasid_cap_offset;
> -    } else {
> -        pasid_offset = PCIE_CONFIG_SPACE_SIZE - PCI_EXT_CAP_PASID_SIZEOF;
> -    }
> -
> -    if (!pcie_insert_capability(pdev, PCI_EXT_CAP_ID_PASID, PCI_PASID_VER,
> -                                pasid_offset, PCI_EXT_CAP_PASID_SIZEOF)) {
> -        error_setg(errp, "vfio: Placing PASID capability at offset 0x%x failed",
> -                   pasid_offset);
> -        return false;
> -    }
> -    trace_vfio_pci_synthesize_pasid_cap(vdev->vbasedev.name, pasid_offset);
> -
> -    pcie_pasid_common_init(pdev, pasid_offset, pasid_info.max_pasid_log2,
> -                           pasid_info.exec_perm, pasid_info.priv_mod);
> -
> -    /* PASID capability is fully emulated by QEMU */
> -    memset(vdev->emulated_config_bits + pdev->exp.pasid_cap, 0xff,
> -           PCI_EXT_CAP_PASID_SIZEOF);
> -    return true;
> -}
> -
> -/*
> - * Determine whether ATS capability should be advertised for @vdev, based on
> - * whether it was enabled on the command line and whether it is supported
> - * according to the kernel.
> - *
> - * Store whether ATS capability should be advertised in @ats_needed.
> - *
> - * Returns false only when ats=on is explicitly requested but the kernel
> - * reports it is not supported. Returns true in all other cases.
> - */
> -static bool vfio_pci_ats_requested_and_supported(VFIOPCIDevice *vdev,
> -                                                 bool *ats_needed, Error **errp)
> -{
> -    HostIOMMUDevice *hiod = vdev->vbasedev.hiod;
> -    HostIOMMUDeviceClass *hiodc;
> -    bool ats_supported;
> -    *ats_needed = false;
> -
> -    if (vdev->ats == ON_OFF_AUTO_OFF) {
> -        return true;
> -    }
> -
> -    *ats_needed = true;
> -    if (!hiod) {
> -        return true;
> -    }
> -    hiodc = HOST_IOMMU_DEVICE_GET_CLASS(hiod);
> -    if (!hiodc || !hiodc->support_ats) {
> -        return true;
> -    }
> -
> -    ats_supported = hiodc->support_ats(hiod);
> -    if (vdev->ats == ON_OFF_AUTO_ON && !ats_supported) {
> -        error_setg(errp, "vfio-pci: ATS requested but not supported by kernel");
> -        *ats_needed = false;
> -        return false;
> -    }
> -
> -    *ats_needed = ats_supported;
> -    return true;
> -}
> -
> -static void vfio_add_ext_cap(VFIOPCIDevice *vdev, bool ats_needed)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    bool pasid_cap_added = false;
> -    bool ats_cap_present = false;
> -    Error *err = NULL;
> -    uint32_t header;
> -    uint16_t cap_id, next, size;
> -    uint8_t cap_ver;
> -    uint8_t *config;
> -
> -    /* Only add extended caps if we have them and the guest can see them */
> -    if (!pci_is_express(pdev) || !pci_bus_is_express(pci_get_bus(pdev)) ||
> -        !pci_get_long(pdev->config + PCI_CONFIG_SPACE_SIZE)) {
> -        return;
> -    }
> -
> -    /*
> -     * pcie_add_capability always inserts the new capability at the tail
> -     * of the chain.  Therefore to end up with a chain that matches the
> -     * physical device, we cache the config space to avoid overwriting
> -     * the original config space when we parse the extended capabilities.
> -     */
> -    config = g_memdup2(pdev->config, vdev->config_size);
> -
> -    /*
> -     * Extended capabilities are chained with each pointing to the next, so we
> -     * can drop anything other than the head of the chain simply by modifying
> -     * the previous next pointer.  Seed the head of the chain here such that
> -     * we can simply skip any capabilities we want to drop below, regardless
> -     * of their position in the chain.  If this stub capability still exists
> -     * after we add the capabilities we want to expose, update the capability
> -     * ID to zero.  Note that we cannot seed with the capability header being
> -     * zero as this conflicts with definition of an absent capability chain
> -     * and prevents capabilities beyond the head of the list from being added.
> -     * By replacing the dummy capability ID with zero after walking the device
> -     * chain, we also transparently mark extended capabilities as absent if
> -     * no capabilities were added.  Note that the PCIe spec defines an absence
> -     * of extended capabilities to be determined by a value of zero for the
> -     * capability ID, version, AND next pointer.  A non-zero next pointer
> -     * should be sufficient to indicate additional capabilities are present,
> -     * which will occur if we call pcie_add_capability() below.  The entire
> -     * first dword is emulated to support this.
> -     *
> -     * NB. The kernel side does similar masking, so be prepared that our
> -     * view of the device may also contain a capability ID zero in the head
> -     * of the chain.  Skip it for the same reason that we cannot seed the
> -     * chain with a zero capability.
> -     */
> -    pci_set_long(pdev->config + PCI_CONFIG_SPACE_SIZE,
> -                 PCI_EXT_CAP(0xFFFF, 0, 0));
> -    pci_set_long(pdev->wmask + PCI_CONFIG_SPACE_SIZE, 0);
> -    pci_set_long(vdev->emulated_config_bits + PCI_CONFIG_SPACE_SIZE, ~0);
> -
> -    for (next = PCI_CONFIG_SPACE_SIZE; next;
> -         next = PCI_EXT_CAP_NEXT(pci_get_long(config + next))) {
> -        header = pci_get_long(config + next);
> -        cap_id = PCI_EXT_CAP_ID(header);
> -        cap_ver = PCI_EXT_CAP_VER(header);
> -
> -        /*
> -         * If it becomes important to configure extended capabilities to their
> -         * actual size, use this as the default when it's something we don't
> -         * recognize. Since QEMU doesn't actually handle many of the config
> -         * accesses, exact size doesn't seem worthwhile.
> -         */
> -        size = vfio_ext_cap_max_size(config, next);
> -
> -        /* Use emulated next pointer to allow dropping extended caps */
> -        pci_long_test_and_set_mask(vdev->emulated_config_bits + next,
> -                                   PCI_EXT_CAP_NEXT_MASK);
> -
> -        switch (cap_id) {
> -        case 0: /* kernel masked capability */
> -        case PCI_EXT_CAP_ID_SRIOV: /* Read-only VF BARs confuse OVMF */
> -        case PCI_EXT_CAP_ID_ARI: /* XXX Needs next function virtualization */
> -            trace_vfio_add_ext_cap_dropped(vdev->vbasedev.name, cap_id, next);
> -            break;
> -        case PCI_EXT_CAP_ID_REBAR:
> -            if (!vfio_setup_rebar_ecap(vdev, next)) {
> -                pcie_add_capability(pdev, cap_id, cap_ver, next, size);
> -            }
> -            break;
> -        /*
> -         * VFIO kernel does not expose the PASID CAP today. We may synthesize
> -         * one later through IOMMUFD APIs. If VFIO ever starts exposing it,
> -         * record its presence here so we do not create a duplicate CAP.
> -         */
> -        case PCI_EXT_CAP_ID_PASID:
> -            pasid_cap_added = true;
> -            pcie_add_capability(pdev, cap_id, cap_ver, next, size);
> -            break;
> -        case PCI_EXT_CAP_ID_ATS:
> -            ats_cap_present = true;
> -            /*
> -             * If ATS is requested and supported according to the kernel, add
> -             * the ATS capability. If not supported according to the kernel or
> -             * disabled on the qemu command line, omit the ATS cap.
> -             */
> -            if (ats_needed) {
> -                pcie_add_capability(pdev, cap_id, cap_ver, next, size);
> -            }
> -            break;
> -        default:
> -            pcie_add_capability(pdev, cap_id, cap_ver, next, size);
> -        }
> -
> -    }
> -
> -    if (!pasid_cap_added && !vfio_pci_synthesize_pasid_cap(vdev, &err)) {
> -        error_report_err(err);
> -    }
> -
> -    if (vdev->ats == ON_OFF_AUTO_ON && !ats_cap_present) {
> -        warn_report("vfio-pci: ats=on requested, but host device has no "
> -                    "ATS extended capability");
> -    }
> -
> -    if (vdev->ats == ON_OFF_AUTO_AUTO && ats_cap_present && !ats_needed) {
> -        warn_report("vfio-pci: host kernel reports ATS unsupported; "
> -                    "ATS capability will be masked");
> -    }
> -
> -    /* Cleanup chain head ID if necessary */
> -    if (pci_get_word(pdev->config + PCI_CONFIG_SPACE_SIZE) == 0xFFFF) {
> -        pci_set_word(pdev->config + PCI_CONFIG_SPACE_SIZE, 0);
> -    }
> -
> -    g_free(config);
> -}
> -
> -bool vfio_pci_add_capabilities(VFIOPCIDevice *vdev, Error **errp)
> -{
> -    PCIDevice *pdev = PCI_DEVICE(vdev);
> -    bool ats_needed = false;
> -
> -    if (!(pdev->config[PCI_STATUS] & PCI_STATUS_CAP_LIST) ||
> -        !pdev->config[PCI_CAPABILITY_LIST]) {
> -        return true; /* Nothing to add */
> -    }
> -
> -    if (!vfio_add_std_cap(vdev, pdev->config[PCI_CAPABILITY_LIST], errp)) {
> -        return false;
> -    }
> -
> -    if (!vfio_pci_ats_requested_and_supported(vdev, &ats_needed, errp)) {
> -        return false;
> -    }
> -
> -    vfio_add_ext_cap(vdev, ats_needed);
> -    return true;
> -}
> -
>   void vfio_pci_pre_reset(VFIOPCIDevice *vdev)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
> diff --git a/hw/vfio/meson.build b/hw/vfio/meson.build
> index 35e569d0cf0e..0ac1a568e58c 100644
> --- a/hw/vfio/meson.build
> +++ b/hw/vfio/meson.build
> @@ -12,6 +12,7 @@ stub_ss.add(files('kvm-stubs.c'))
>   vfio_ss.add(when: 'CONFIG_PSERIES', if_true: files('spapr.c'))
>   vfio_ss.add(when: ['CONFIG_KVM', 'CONFIG_PSERIES'], if_true: files('kvm-spapr.c'))
>   vfio_ss.add(when: 'CONFIG_VFIO_PCI', if_true: files(
> +  'pci-caps.c',
>     'pci-irq.c',
>     'pci-quirks.c',
>     'pci.c',

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


ATB,

Mark.


