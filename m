Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A26A606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=Eu79IxDW;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=CelgoyqX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebg9-0001yw-2M; Fri, 18 Dec 2026 12:23:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebfM-0007nH-3K; Fri, 18 Dec 2026 12:22:50 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebfJ-00030R-GD; Fri, 18 Dec 2026 12:22:47 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFu3n81440673; Fri, 18 Dec 2026 09:22:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=rfl38W84Dvik2QvB1JjSki7+QuSLhzy7au0Vif8V4
 XU=; b=Eu79IxDW9WOxiMVSpFFjmezQMGzYWkfJnTDXMWrVfgOQ+tSEYRXMX4sfk
 2DicLyL+twLd8UrRROLlkshL2xmI75GnPvljusw4OgLXMRrVqLqA7Aa4NIXHGEY3
 oyM9qAhe9yG15nmACf/q6m1ibylnE4JBtqHtAwHZyaceQQS4mhB1943cTGmfwqZz
 MEYji6hYmRXb8igyUvDtJZF2rcE75+g/bXbAHyFUBZEhrMmuGGE9VfgotzXuaolG
 GIv96bCJQm2V/OvUw2hxb1PYP8uZUK4pyBYPz++O6HMNY2sDPF8HpUnnpxthcAjl
 eUS2+44B2oNIs/oOjNwyIkJ+aX+4g==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022101.outbound.protection.outlook.com [52.101.53.101])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn1bfrxx5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:22:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KOxin97SJAT+EOZcvC/pAkhyvBt5BcwBusbqovzaoraPzWpbOEJ48Vyx3sEOIcAtRe2PR8HAy7+dP0eecfpvh34mElgll6p+pMhRs0hspZmYtZjnGAmS23oEA8FUE0w6XToZC2X1cSMTqlikerLMlJTasi0F3xsS6btwMbK1j5FbeFC53upDYMFdTzSpRu+XpaZyljhmIIxJTgAwn0NgVn3cT8qOC63HTbXAsSlbvlGlQ4LzTwCW2ss9n78q+1uF3uy2yLTYgeTUMms7EIDf32oz0rg+oHlBuudPKb60bJ0taSMXW1TB2dC+hME6N6i6KeZnRIO04pTt9vqstUO0QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rfl38W84Dvik2QvB1JjSki7+QuSLhzy7au0Vif8V4XU=;
 b=uN2CkeD37fUr7E2nvgu+02d7fZKZaJNcUwdMyt1JEcktXo+jQQ4NgglTDzZRp/OsNAsC6o+4I26Bsxrv2R5bRq8QWB8i3pLtTOA1srSperH6+zjpDrf3A0IYZjXZOj443JMRGoGxTQPtgTKK3bWnSCf+mz2a/x2JErzDz21n2PfSVS2tbLay7z9R2agaTxJq6vqxlVPaPMzGhw9cq76EET0B7Q6EUlhqxZ43nZHjUBOn+vhGX30q6DLxtu+EQChQdjhTXfJX81ByfZGFzLHIr/IhtB4jFp4tDHkyXQBQs2pOaCXP5AWlQZ4NxdgaYdzJV1PlYSbpdHhXiOrcXaN7Sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rfl38W84Dvik2QvB1JjSki7+QuSLhzy7au0Vif8V4XU=;
 b=CelgoyqX1ToNwxtckGSO69NYa9s3+ntHCDm+uq4fVJvgPVNwAd9rCaOm81HD+RxUXv71QcVRndEo2b+69i8VVxUPwvDudGATrhZF38aBVvovS69qBW4v7tHk2iB0jrMpsiOGEbTgUUTsKf3LnNMQ5VTzYydz379HueTCGmt63IlPRH6H1x7rTanU6LeAUZnPanU45xMeVlx1Sg8XyriJEcs8/EVlxJmIaZ9qUUXFl5FffHSECnRzgzmYid30x0i0boqf6qpSS78GMfQES4Ww65MNlCScneVd6NpUVSx5Op8oRmgCNYPoq7jtwP+MP3VjWQEJ+DtFLeMCez+cB7Od6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:22:20 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:22:20 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 29/29] hw/gpio/pca9552.c: rename to pca95xx.c
Date: Fri, 18 Dec 2026 17:18:54 +0000
Message-ID: <20261218172024.793692-30-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0394.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:399::28) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bc34c44-b8c7-4c72-62e0-08df5d2b78cb
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261026121527099003|261009223027099003|261102123227099003|261026140227099003|261022113327099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: lP6xpObFsqyX1G6kJK3Yo3saKxrKgv2SgcBSv+n9CH22J9/ayIOLY7NVbcr0j5DIC2E4ahlbF6QuwRMp1xwNYVj+Y3eUBmidnn6o/gPKor2ehgHeC+2S5cv2EZ2RojusrQulTqCpMoGLBzc9/FqS6I8evhaRUGnjO/FZFZcUHOvsRaoA+uZzUCTH5NRypVN1KMgxD21X9/i9TfcNB85scTa/9XnbSpvBHpuvdHsfL3dj7U9VacqSFVzd6lftM9kXhuOpX0TcH1aEwHqrFT+7nNDgST1TbcS2jzrbUW5TjPIFueXhMpWWvjD7isxWBwuAKspGsTRDeZv5XXgWhCJiRP0ImzRV32u4LjnN/VHq8i5C9GTCIUjZgLNfxJGG9YrPIWWi2k8yyMFtZ+tSrookPno4ubrRrn+Mh7EIvtC7na08i2eIP5Q9l24k6a4/PX2ZJwntJBbEDB+C+LwYuA1y2Umu/KZ2iIpqvMR5n11csY7pwc/+0kO/ENbsvkLSiEP0vuAtg8qnpK74abKgVRxDGfsPk7RWuDe2C8sMutujnu8HgxhqqTaUWfWntXO2KFhrJhayAA9d5AW4So1f90R+6CqtHlCZrVKAzwME0YfgWT9p4G+STHeHKUC8In2Le0F0/ew23i4WT9fskdLgyaVZzZbzyQFNVdfewEgnBdBgwg4bXZVse7UPuEg5g+0MnMAohpWjuIcEwsrr0BrLzKvug9WPTwqMmkJ0OOPOGaNvB8Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261026121527099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022113327099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?t9uzrop+oWxsgsjiWzYIzsLzB1Y9hDQFKtfUDhycUHovrzIb2azIpNhlqeOn?=
 =?us-ascii?Q?3+/mmVUSxGabYZSn/npK88rdK4qWwXpUPy3jhb9DL8f16uJSNvnwk1xvL2K8?=
 =?us-ascii?Q?RaJtUE8yBDNM2ktb8A6LM6PxOp4fujCy1W36sJE1L5Fcj86KHofdB9QoX+wb?=
 =?us-ascii?Q?YbidbVhdWeGxzEJvUpQpEDQn+bt5yzqmd5Cdr5olplyGJDc91ZtunpDKD9bE?=
 =?us-ascii?Q?oaF4Ey+QKapkchsvmCHrxDPhXe44ZNsZQWecuFAEYFzNT7qKKVnzZ4jPZ9DP?=
 =?us-ascii?Q?h9ZurYcd+/KkNHKKmIGnEzLWV7vA9v8shDS/UwMjgjrcowVDtTJrc8FNesuH?=
 =?us-ascii?Q?jayTQHuw6rjrxeKj5OodI9cYR4D/BZifhBugV81kTJ++uc5Q3Sdn+Pu8ywzF?=
 =?us-ascii?Q?PEQNwcLC4HCZYAJErFpwxW75UBZIvxcko5IdModavDHJHfVkvwmAFbHTOrag?=
 =?us-ascii?Q?DQKu8twBpaWSMTmeGQJ7E1t0MJf7nZz8AwvcFTJCPhXSNzs0CMaq5v+BCTxX?=
 =?us-ascii?Q?QK+8UoP3QYYTQGIt6Fzs5BlbcqHdlMtqv7sHYHQMMAgaxMEBB6buVgtsU2Cy?=
 =?us-ascii?Q?4xGfzSa01+b4ug6pTbC2gFMqWG+OfXqW6Vsf3L8IPh741rlSPFaYRL3Kravx?=
 =?us-ascii?Q?VZO7aToXa7XNaThwgh09oV9nlRG2rmnrHDrCWE8ttkqJrtCbJNDWwNOHaIGj?=
 =?us-ascii?Q?sXF/12QNIi8a+kaauffGhpU+9OfFOuE6HcVrLrnJCHFaobOUKiqiF28ZhRWz?=
 =?us-ascii?Q?WsElg68dLK68DVtxU4ABeFgDM9Ia5O3LmBYGzlbu39Tu27yFM9xs5iO6GpN6?=
 =?us-ascii?Q?m164NjAB+l0QYDuEQxMEKMTr6aLSdiEEwIbhYtBRXbJWabVOMgDIN9F1liFS?=
 =?us-ascii?Q?4wH+K63CnwMnKYdSUOu3+gE39qXPhB5Ouwdfqc3HtUJhwX+rMw6mOo24iRNp?=
 =?us-ascii?Q?S65CCE1tKcAgPGW40voayvoYFt5K9bUJYbFWWxRD4jhWvQOVpqOsTZMIJ9hX?=
 =?us-ascii?Q?K+C8bC21iyhzBu/TSJoBJkhO2B70DjsGOdu0lSnA8nsqmZvZ/zYrxuA5hY7N?=
 =?us-ascii?Q?U4xkUEtaJvMwzkpbFKet9ohtCkHoeL3LwjDFjxLoeBqnX0p8l81F4rsFna2b?=
 =?us-ascii?Q?zj0F7bamBOiL98I+uI6Zu8SGpViFRmE/VN/Ujxdzl4VWfT1lAkRDqocndENb?=
 =?us-ascii?Q?Ec74tP/HZAbCu0nOhRqDzDZnB05WwT3l8V8u1J9crVFcwwigTfh31YLEVPu6?=
 =?us-ascii?Q?J/VnwMGn1J/9LJC2gRI0EytfIfyOnjQ791Gf3AFEEjJBJTpBPzDY+jLTrJNL?=
 =?us-ascii?Q?ymaUMZLisbk5ajvsodJXvO5cuJJ4sJ9Puzj62y18SF4BTpofAmg6bII+I/b8?=
 =?us-ascii?Q?mmzmwY268NbZlWfolClf7s4/la01iLuTeUfGKRYiB0y3pV4pPPA8NEVBlhUQ?=
 =?us-ascii?Q?jZMehmra01n05tLITC9e78nv2/m34Gch6pS6xucRN+VHUfbeiKRsBVxFqAfC?=
 =?us-ascii?Q?CMiD91+9sqdYpzWBYwEYk49dmZJD3y+PM9BIGoN9lh2TwunP53dIPom2yY9f?=
 =?us-ascii?Q?1dyXhU86GA28IAyYtgRqZQ3uoZvzABik7dKgiBDxefZtOpIfK0Rr0kqnCv+u?=
 =?us-ascii?Q?Ja7cielOXIPfbNSuYOj03QW8Y99CLbG3tzbfJwDsuFNwEpy71WUNQpXCNii/?=
 =?us-ascii?Q?JaDtKbDafsj1sGb8WmAUb1dUw7Rki1Uzbud/e5sy6JKUBlp4UYmiQuXIRlmI?=
 =?us-ascii?Q?T1yQfVRFhCc+/jjgzE4dYUQUOStKAlQ=3D?=
X-Exchange-RoutingPolicyChecked: nnpgzi86nE7pJbtww7QIm7xhBbdnHXMYONiPCj8FBxSAPiuZwRuCbHvdqinzS6JPMlJjLMsRqiJNtLjeK3zS88wxWwHmDG05a/G4Lv0R/togtp7wCMMdINS84BoQliZH5VXvsq/brMb3ZU3jDVlvsH+84HEiKxLH67MsNck7gx2Mz6SAuP/HGWjwx3dl8Z68zB9h97wtcpUqcVrJleUfcFiyoA8ymmsHOhEDkkktYYi/k5w6vYcDFq0e0IpwnqNRe/UTQIh6qHiHL0HevGir8jk90yUAvIDcUoroKR5qP93bAF5vki6drztvczifkUdXRg7dNhcPc4iTypWAnMV9Qw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bc34c44-b8c7-4c72-62e0-08df5d2b78cb
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:22:20.2307 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4f3mFTRG6Tk6LlJtG2GEveq9l56fknVp5eGOA5KIMdaZwiD1rc5XJgV+HP81EP9J1nJIvWOkKgS1h+Wlnd8kFRyKo2lEe11UM4fkhEcbCik=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX20ISP4YYEd9B
 pakqTfhffN0+VswBxo1smSfrEUY4OEsv8yThyIijLC0sJ6zE5EavodR0jigoRYa26MVaWxBLtqy
 HzTyD8XUPxUDOfyZawv4D7oNvuzSRzISpr/3AeUGTc6YSpqgOLjaI7wDcT0kXLuYWge2fQI694B
 QdLXXJzL4RDplEp4Yc4s1+pPCDoGWVm6gWUqghagUJUhO0P9WvfZzmTIm1pTuy231f707myi4x4
 3w12S7J2OXXIxS+LmedZ/sjcK9h3Qh6UKBbBOaMukOpO1am/TAv/0pjZ/FcLkH924dshn+ILrgK
 pFOb+nA2iAlelJAI7aQcDL8o4+OGXn9JRbwLB1JNRCExLv6o9MS/6N3j+3mYtMWh5XLj9pau/NU
 lK4onHbZ8kDP8T7DPw0HCO7e7WbeoxlS/Zh6nm7W3FY5tMzJGjVedq4lTw1/62rdXRwMEfYbV8N
 RLJyPuWIAI8Qgo28u9A==
X-Proofpoint-GUID: 3JGcXYl6iEGtpksDpEW5Eq3UDsL9SWHX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXwjmOVaH3BzNy
 6dWuJNPhnxfGhYxs87Og+JWpIusklQGkBHmuh10n2e2BKxzuXp5A3+/8/+IJ6CVuowr+q3Jv8fF
 S8R1jN7CxHesGvFhs4Z/OBNgydv7umA=
X-Authority-Analysis: v=2.4 cv=PugG/AM3 c=1 sm=1 tr=0 ts=6b256bcd cx=c_pps
 a=ZOOYKzJuauqLjokEqQd8dQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=69wJf7TsAAAA:8
 a=pGLkceISAAAA:8 a=HHkbf4T1Zs7fu01Syh4A:9 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: 3JGcXYl6iEGtpksDpEW5Eq3UDsL9SWHX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the filename and its associated include files to reflect the updated
nomenclature as well as the entry in MAINTAINERS.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 MAINTAINERS                                        | 6 +++---
 include/hw/gpio/{pca9552.h => pca95xx.h}           | 4 ++--
 include/hw/gpio/{pca9552_regs.h => pca95xx_regs.h} | 6 +++---
 hw/arm/aspeed.c                                    | 3 +--
 hw/arm/aspeed_ast2500_witherspoon.c                | 2 +-
 hw/arm/aspeed_ast2600_anacapa.c                    | 2 +-
 hw/arm/aspeed_ast2600_bletchley.c                  | 2 +-
 hw/arm/aspeed_ast2600_catalina.c                   | 3 +--
 hw/arm/aspeed_ast2600_sanmiguel.c                  | 3 +--
 hw/gpio/{pca9552.c => pca95xx.c}                   | 4 ++--
 tests/qtest/pca9552-test.c                         | 2 +-
 tests/qtest/pca9554-test.c                         | 2 +-
 tests/qtest/pca9555-test.c                         | 2 +-
 tests/qtest/pnv-host-i2c-test.c                    | 3 +--
 hw/gpio/meson.build                                | 2 +-
 hw/gpio/trace-events                               | 2 +-
 16 files changed, 22 insertions(+), 26 deletions(-)
 rename include/hw/gpio/{pca9552.h => pca95xx.h} (89%)
 rename include/hw/gpio/{pca9552_regs.h => pca95xx_regs.h} (95%)
 rename hw/gpio/{pca9552.c => pca95xx.c} (99%)

diff --git a/MAINTAINERS b/MAINTAINERS
index f8db68ff4c..96c25325b8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1727,13 +1727,13 @@ F: pc-bios/pnv-pnor.bin
 F: tests/qtest/pnv*
 F: tests/functional/ppc64/test_powernv.py
 
-pca955x
+pca95xx
 M: Glenn Miles <milesg@linux.ibm.com>
 L: qemu-ppc@nongnu.org
 L: qemu-arm@nongnu.org
 S: Odd Fixes
-F: hw/gpio/pca955*.c
-F: include/hw/gpio/pca955*.h
+F: hw/gpio/pca95xx.c
+F: include/hw/gpio/pca95xx*.h
 
 virtex_ml507
 M: Edgar E. Iglesias <edgar.iglesias@gmail.com>
diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca95xx.h
similarity index 89%
rename from include/hw/gpio/pca9552.h
rename to include/hw/gpio/pca95xx.h
index bf1249dfdb..bd1f024358 100644
--- a/include/hw/gpio/pca9552.h
+++ b/include/hw/gpio/pca95xx.h
@@ -7,8 +7,8 @@
  * later. See the COPYING file in the top-level directory.
  */
 
-#ifndef HW_GPIO_PCA9552_H
-#define HW_GPIO_PCA9552_H
+#ifndef HW_GPIO_PCA95XX_H
+#define HW_GPIO_PCA95XX_H
 
 #define TYPE_PCA95XX "pca95xx"
 #define TYPE_PCA9552 "pca9552"
diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca95xx_regs.h
similarity index 95%
rename from include/hw/gpio/pca9552_regs.h
rename to include/hw/gpio/pca95xx_regs.h
index 5cf3c90d2d..11e2b4d2f8 100644
--- a/include/hw/gpio/pca9552_regs.h
+++ b/include/hw/gpio/pca95xx_regs.h
@@ -1,13 +1,13 @@
 /*
- * PCA9552 I2C LED blinker registers
+ * PCA95XX I2C GPIO/LED registers
  *
  * Copyright (c) 2017-2018, IBM Corporation.
  *
  * This work is licensed under the terms of the GNU GPL, version 2 or
  * later. See the COPYING file in the top-level directory.
  */
-#ifndef PCA9552_REGS_H
-#define PCA9552_REGS_H
+#ifndef HW_GPIO_PCA95XX_REGS_H
+#define HW_GPIO_PCA95XX_REGS_H
 
 typedef enum {
     PCA95XX_INPUT0 = 0,
diff --git a/hw/arm/aspeed.c b/hw/arm/aspeed.c
index a7cfbd6c5e..b033af52b7 100644
--- a/hw/arm/aspeed.c
+++ b/hw/arm/aspeed.c
@@ -15,8 +15,7 @@
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
 #include "hw/block/flash.h"
-#include "hw/gpio/pca9552.h"
-#include "hw/gpio/pca9554.h"
+#include "hw/gpio/pca95xx.h"
 #include "system/block-backend.h"
 #include "qemu/error-report.h"
 #include "qemu/units.h"
diff --git a/hw/arm/aspeed_ast2500_witherspoon.c b/hw/arm/aspeed_ast2500_witherspoon.c
index c69065846c..06ad3c262d 100644
--- a/hw/arm/aspeed_ast2500_witherspoon.c
+++ b/hw/arm/aspeed_ast2500_witherspoon.c
@@ -13,7 +13,7 @@
 #include "hw/misc/led.h"
 #include "hw/sensor/tmp105.h"
 #include "hw/i2c/smbus_eeprom.h"
-#include "hw/gpio/pca9552.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/rtc/ds1338.h"
 
 /* Witherspoon hardware value: 0xF10AD216 */
diff --git a/hw/arm/aspeed_ast2600_anacapa.c b/hw/arm/aspeed_ast2600_anacapa.c
index 25578db589..9fa8944993 100644
--- a/hw/arm/aspeed_ast2600_anacapa.c
+++ b/hw/arm/aspeed_ast2600_anacapa.c
@@ -12,7 +12,7 @@
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
 #include "hw/i2c/i2c_mux_pca954x.h"
-#include "hw/gpio/pca9552.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/nvram/eeprom_at24c.h"
 
 #define ANACAPA_BMC_HW_STRAP1 0x00002002
diff --git a/hw/arm/aspeed_ast2600_bletchley.c b/hw/arm/aspeed_ast2600_bletchley.c
index 0e746055a2..e73e61d1f2 100644
--- a/hw/arm/aspeed_ast2600_bletchley.c
+++ b/hw/arm/aspeed_ast2600_bletchley.c
@@ -10,7 +10,7 @@
 #include "qapi/error.h"
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
-#include "hw/gpio/pca9552.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/nvram/eeprom_at24c.h"
 #include "hw/rtc/ds1338.h"
 
diff --git a/hw/arm/aspeed_ast2600_catalina.c b/hw/arm/aspeed_ast2600_catalina.c
index b15d932086..97c84cb4b6 100644
--- a/hw/arm/aspeed_ast2600_catalina.c
+++ b/hw/arm/aspeed_ast2600_catalina.c
@@ -11,8 +11,7 @@
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
 #include "hw/i2c/i2c_mux_pca954x.h"
-#include "hw/gpio/pca9552.h"
-#include "hw/gpio/pca9554.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/nvram/eeprom_at24c.h"
 #include "hw/rtc/ds1338.h"
 #include "hw/sensor/tmp105.h"
diff --git a/hw/arm/aspeed_ast2600_sanmiguel.c b/hw/arm/aspeed_ast2600_sanmiguel.c
index b0935683e2..5907da8778 100644
--- a/hw/arm/aspeed_ast2600_sanmiguel.c
+++ b/hw/arm/aspeed_ast2600_sanmiguel.c
@@ -10,8 +10,7 @@
 #include "hw/arm/aspeed.h"
 #include "hw/arm/aspeed_soc.h"
 #include "hw/i2c/i2c_mux_pca954x.h"
-#include "hw/gpio/pca9552.h"
-#include "hw/gpio/pca9554.h"
+#include "hw/gpio/pca95xx.h"
 #include "hw/nvram/eeprom_at24c.h"
 #include "hw/rtc/ds1338.h"
 #include "hw/sensor/tmp105.h"
diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca95xx.c
similarity index 99%
rename from hw/gpio/pca9552.c
rename to hw/gpio/pca95xx.c
index ad3608eab4..21430afb02 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca95xx.c
@@ -18,8 +18,8 @@
 #include "qemu/bitops.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/i2c/i2c.h"
-#include "hw/gpio/pca9552.h"
-#include "hw/gpio/pca9552_regs.h"
+#include "hw/gpio/pca95xx.h"
+#include "hw/gpio/pca95xx_regs.h"
 #include "hw/core/irq.h"
 #include "migration/vmstate.h"
 #include "qapi/error.h"
diff --git a/tests/qtest/pca9552-test.c b/tests/qtest/pca9552-test.c
index 3718dfbd22..2071273eef 100644
--- a/tests/qtest/pca9552-test.c
+++ b/tests/qtest/pca9552-test.c
@@ -12,7 +12,7 @@
 #include "libqtest.h"
 #include "libqos/qgraph.h"
 #include "libqos/i2c.h"
-#include "hw/gpio/pca9552_regs.h"
+#include "hw/gpio/pca95xx_regs.h"
 
 #define PCA9552_TEST_ID   "pca9552-test"
 #define PCA9552_TEST_ADDR 0x60
diff --git a/tests/qtest/pca9554-test.c b/tests/qtest/pca9554-test.c
index 5366e71984..7e0d82df85 100644
--- a/tests/qtest/pca9554-test.c
+++ b/tests/qtest/pca9554-test.c
@@ -7,7 +7,7 @@
  */
 
 #include "qemu/osdep.h"
-#include "hw/gpio/pca9554_regs.h"
+#include "hw/gpio/pca95xx_regs.h"
 #include "libqos/i2c.h"
 #include "libqos/qgraph.h"
 
diff --git a/tests/qtest/pca9555-test.c b/tests/qtest/pca9555-test.c
index 84d771bcbb..86991d34ee 100644
--- a/tests/qtest/pca9555-test.c
+++ b/tests/qtest/pca9555-test.c
@@ -7,7 +7,7 @@
  */
 
 #include "qemu/osdep.h"
-#include "hw/gpio/pca9552_regs.h"
+#include "hw/gpio/pca95xx_regs.h"
 #include "libqos/i2c.h"
 #include "libqos/qgraph.h"
 
diff --git a/tests/qtest/pnv-host-i2c-test.c b/tests/qtest/pnv-host-i2c-test.c
index 176e7365da..a3a304b160 100644
--- a/tests/qtest/pnv-host-i2c-test.c
+++ b/tests/qtest/pnv-host-i2c-test.c
@@ -8,8 +8,7 @@
  */
 #include "qemu/osdep.h"
 #include "libqtest.h"
-#include "hw/gpio/pca9554_regs.h"
-#include "hw/gpio/pca9552_regs.h"
+#include "hw/gpio/pca95xx_regs.h"
 #include "pnv-xscom.h"
 #include "pnv-qtest-common.h"
 
diff --git a/hw/gpio/meson.build b/hw/gpio/meson.build
index 8510fb09ad..187a23b67d 100644
--- a/hw/gpio/meson.build
+++ b/hw/gpio/meson.build
@@ -2,7 +2,7 @@ system_ss.add(when: 'CONFIG_GPIO_IMX', if_true: files('imx_gpio.c'))
 system_ss.add(when: 'CONFIG_GPIO_KEY', if_true: files('gpio_key.c'))
 system_ss.add(when: 'CONFIG_GPIO_MPC8XXX', if_true: files('mpc8xxx.c'))
 system_ss.add(when: 'CONFIG_GPIO_PWR', if_true: files('gpio_pwr.c'))
-system_ss.add(when: 'CONFIG_PCA95XX', if_true: files('pca9552.c'))
+system_ss.add(when: 'CONFIG_PCA95XX', if_true: files('pca95xx.c'))
 system_ss.add(when: 'CONFIG_PL061', if_true: files('pl061.c'))
 system_ss.add(when: 'CONFIG_ZAURUS_SCOOP', if_true: files('zaurus.c'))
 
diff --git a/hw/gpio/trace-events b/hw/gpio/trace-events
index 14350c5764..713229d063 100644
--- a/hw/gpio/trace-events
+++ b/hw/gpio/trace-events
@@ -18,7 +18,7 @@ nrf51_gpio_write(uint64_t offset, uint64_t value) "offset 0x%" PRIx64 " value 0x
 nrf51_gpio_set(int64_t line, int64_t value) "line %" PRIi64 " value %" PRIi64
 nrf51_gpio_update_output_irq(int64_t line, int64_t value) "line %" PRIi64 " value %" PRIi64
 
-# pca9552.c
+# pca95xx.c
 pca95xx_gpio_status(const char *description, unsigned pin_count, const char *buf) "%s GPIOs 0-%d [%s]"
 pca95xx_gpio_change(const char *description, unsigned id, unsigned prev_state, unsigned current_state) "%s GPIO id:%u status: %u -> %u"
 
-- 
2.43.0


