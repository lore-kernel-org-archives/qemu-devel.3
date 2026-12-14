Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E521606A32D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=ifNw7Ctq;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=X4d9J+r3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd92R-0002ec-1C; Mon, 14 Dec 2026 11:36:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd92F-0002cE-5m
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:36:24 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd929-00085F-S7
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:36:21 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGDakH1534635; Mon, 14 Dec 2026 08:36:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=zATViVNqH2nlo2Oel/SQfseI00jzInIbSeTvKZ3Lh
 9o=; b=ifNw7CtqsHgWiC2yZfkjKMM5VpHUPptcf+Myynyj9C4QFp9Un0fsTTz/4
 s1R8faybt+FQjYaJsPPK7+dfK89Mn+S9lXMRlKpcejt9VcGMcuVU8mzWPavEA7uw
 3KFcbBdldyYy7rLqx19B94NHXqMYXbTHVcL20LrRnXXprdOVPl/ER8Q3QEZWjGum
 fSN6MGm0HZhaFFci5phOi+6y2zAUPRi7eUtgolabO4/KKNPda7Bpfm6woNkg1WHj
 WK1hiwnotKQCuuATTLTrzj+tSZVmNzo5pFD4lSqgrR45ApJqPeEOxZ7Xp2HfUexm
 3lMV8uwwgSz9H96nPzarbTJL8WnLw==
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11020083.outbound.protection.outlook.com [52.101.61.83])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jjceb16h8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 08:36:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QCxDOAiLylelXDpG+x6ovgl5vqHXC0Bn27/jhUI3bEpErojCaLGDsw3cQ+0mBZ51l47mfqGrEclj6LBeFx9nyJP4jmVzZj5JX0XeFMPSXM2W3oSfWkojCkveVQabr/nU4eT+vigDr44BpLgCMunoNzm19vSHAvPK4zQVZi40oY52SrZqPmOyXb64iMDLD6/XDHPLFiOdSyAWFzBmk+KvSP4LuB8Fbt3PpxqzfkmiNxh+Ca8Ir3O/mrTJA1ZEJ/B086plQdzt6OdtDTFhBhz4Pu4myhciCwDyp6AouUAaeY10XAtKoY5iTLzP70lnxDIRZgCHCw+7Zraa14kmqCIeYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zATViVNqH2nlo2Oel/SQfseI00jzInIbSeTvKZ3Lh9o=;
 b=DAWaNxi+lMr3wazdd7ws8SX32HLto0HUVuwT9hHT/Cbi960TAnfHBnmT1VeQ5QNsEB50MHYpbEKoVTd6YFosD3n+cyungu+1VIjnq17jDh64IfZzmmaSSLLwWXUAsDfj/7FX1tlCg3jYg7Lze+GUkGyiAFPUUeOf0Fe11spvj8QDlWYIuiQ9+eMZcrauVJzW7HjAHS1dgqQIPEWVKskGMR9J5D3w80bWZ3vFieo2CVcsyuusCdrvXw7i413/91+zijv2SNzmv/mDTR6MR7DEY4HR+QBrXOW7Xkbg/fKYMZhbA5y+tKjOLf4dK107UcT8O5fpRL3ZH0wXS6En/07loQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zATViVNqH2nlo2Oel/SQfseI00jzInIbSeTvKZ3Lh9o=;
 b=X4d9J+r3KD4mWwuKlqP1gVJYv7JKQHD+NUfHkI+5PUyI/vbQcliAEq+lI3TyMEQeg6Pci1RXERF5XfgtMMhGsdvJOxweL2MXl2JmlnGaEae7tmJBLiLtiF+whg+GthFRuYoHOUGGBr8DKtmBZYyAp2uLRlCZmCmyQn2aNLjd8ABb752eZ0Jxp2UmWbQItO2mv27YKz9e2BfeNLLHUtnPa6eMD3KZ+ET0xVZBbNgIP7YbL+fNZc0yg8FJ+Vq8X8wi+dLQChxDl8IOmDXIC59C9ag/n/EOpaevBgNBROweLboK+VFzo7KujNqGNAA4+dayntNymBRcoghyp+reNGKyDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by IA4PR02MB745280.namprd02.prod.outlook.com (2603:10b6:207:103::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 16:36:11 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:36:11 +0000
Message-ID: <6abf55cf-dafe-4d3f-bc3e-92de946b5da5@nutanix.com>
Date: Mon, 14 Dec 2026 16:36:07 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 2/8] vfio/pci: Rename IRQ functions
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214072545.3299178-1-clg@redhat.com>
 <20261214072545.3299178-3-clg@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261214072545.3299178-3-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0319.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:197::18) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|IA4PR02MB745280:EE_
X-MS-Office365-Filtering-Correlation-Id: a855bcd4-135e-49bf-3e6e-08df5a005c3a
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261021135927099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: 1/7eize2GKN1yjGUSUp8L3Lq9mDFv+gSHQV3SBrOQqNMjRnQz1U1PQj9E24NJGTS+tpGR1bRcFmh9GwhWwWCtwGRrTBkVUBl87g2qB1hiA48K67mKJlI+DMujc+hU6Zz1trEeabu+GKPIfYYz1Nl/PHbXrDngBg9JBsEffLzaSylzUT+7u158Te/dRzz6DUEOzOTX/ao8cKS2TVGFi9LY9wg0DNZeNjvGAEKBkHHoLc3BcbAAzqdnrCCPNTO2Nw0PgtROsjoWy8BDN2oiM68Ax4Irv9DnQS2IJoV41D8qk50snBzmuaQY+XSpAmPkQU/+vZUyW40Ic5MEJkVUPJVhWIaWViG7JQxLyPXCAZJycOnQgqTfb2b4m5ruGN/JTPK9MyDj+IihtDaBuJzz3j7Wct6XpHTfFd+dZZxg6K+7uaKGkoAEMijNDFOFJXgGtiVow8wbZxu/4rVPjmpewJOh6v5bl8zRzQHNpYL45vBgVlgwy7vdYIhCej6MNsoUZwjZeu5e5dOCtRQ7PM/Y53DOJW115hw6eyZ+sZwAEKUlImN0EGspf7eBtsVXCLuPxk2w+7oJnbSzqUdPW2089wqXk1QsokPp3OE/K20uXqHYeCrzcUf7EPqF6bjs6uz5e8wbT1XmIbmkPmokXL2a5YpAaKZx75zLILdTlQKxkS7hlY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021135927099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V1NqcWp5dzZqQ216cTlrUkFVR1dUZFo1N2VhNzdSc2ZzK1JWaW15SEZNc3NK?=
 =?utf-8?B?R3IvRm5vbFNVSy81RFF2U3dhM20rYzI3Q3BtNWY2RXhaRHVOdW9qaDRkeEc2?=
 =?utf-8?B?K3ArTUYwQlFBWDBXamtYeDJ3QytZMFhucmt0UytpbEE2Q01BY0trZE5YdEFI?=
 =?utf-8?B?Rk4vcTBwSFlEanhWSGhzNS9jWmpiRGJFcGxIZEd2dmRKNUhoUlMzajJaak9z?=
 =?utf-8?B?WmZ0bDVVWTAvckFLQWhGeE9RdVEvWXNQckMzRUQvTVVyK01NREYwR2Y2Y3oy?=
 =?utf-8?B?QTlMdEJFMDljczE4d2E1anY5Rmp2SUt0bFZVYlY2V0VWR2pEbWpSb1hteEor?=
 =?utf-8?B?Y0VmdFRBeW8vajhPTGxwZEhSYzdubC9GTVlnRHNUWXU5emp4U3VYSTFGM1Bp?=
 =?utf-8?B?V2ZEcGhPMHpSUTBxTHZKYzY1NEFodzY1WmF2NEtaRFhvcGhmTXZCRFdBWllS?=
 =?utf-8?B?SHl2bTdHY05tRkdOVmQzZnZmcUNGM3pXdUFsUE1MUUZsUmVOZXQ1K2Q2dmdz?=
 =?utf-8?B?WFU3dUZYVmNxaXF2Ni9VbDhJenVjTTFBUXpPelhWOUFBYWF1TTN3ZU4rc1c3?=
 =?utf-8?B?aStsRWU5NFBYYjFMRTc1WnZFS2Nsd3g1MFQ4UkZabG5jYzlCQnVlb0tsY1Vn?=
 =?utf-8?B?aTFiQkRyeHgrRGdzTjNsN2RQRXlPWEhiaG9iYjRCMVdxUzNteHg3TkVCSnFN?=
 =?utf-8?B?MjFOc2VvcHdOSk1yekZBWUhmNHRLWFZid2VwMndRTWxmZzZENmwzUFFST1dI?=
 =?utf-8?B?K1ZZSHdHcnB3S0llVitXejU3SXVEL3JoNmpJN2tLS3oxY3JhNWN1TkVJTnJ2?=
 =?utf-8?B?N1BDTmRJWEVVd1RjOHVZYnlKaHNqU1NnS28vK3ZnSXdHckhQVHZOWEhnSERq?=
 =?utf-8?B?SXd2L0JzVjdPZUVSR3lDUHZscWI5STdCc1F3MC9YYUsvWkg5UkRHUmFXSk90?=
 =?utf-8?B?SDVFYU83OURDbXVyN3ZXQVFwV3VPTElUZWU5VWZ6dnR0c2RqKzZpa09mUE1j?=
 =?utf-8?B?eU5UMWZqWWlxVTYzY2lXK09tOHlIYlNOV05QbjJKMk1lb0wyU2lQclE1TWNJ?=
 =?utf-8?B?MjY2bnZ6TVUyZ09NakRJcEFsV0lxbUViWmd4T3R6b3l1UnpSWXk0VUhHaVJw?=
 =?utf-8?B?SEhUOXRuWThLQU84NTdaNGd0aXJqQU5BT0VKY2N6MVpTUVVnV1VYWm5PWnUw?=
 =?utf-8?B?cU5ORXEybFQ0QXFDbmhaQXlUTzhQeHFlWFlJOWppWHkyMk9rekhpTm5XSXZK?=
 =?utf-8?B?VnB4QWxBQ1I1RFE4bnVsL0o3eEFOWFdNZFhDVmR1VnprR2c4K1MyWTRFNnZG?=
 =?utf-8?B?ZmRBRllybG9xbGhqeFA2a1hCK0JGRHVjTDFLUlZpQTU0UnJQZGtWc2VHSVA1?=
 =?utf-8?B?ekNUTG5XY3dhWHd2R1EzTjNYY2YrTDhhbjJMQzhSdVZ6eG1KKzBVR2N1cnB3?=
 =?utf-8?B?RDZxNlZmbWltbkNaQXlEWlM3Rzhza3lOOFhHZ0pNUjNhQTg1S3daSm9KbWIy?=
 =?utf-8?B?WUdXMkxZZ213TG5IME8wNTZJWVUyblBxNjRrNlcyRTd6RXNHVWtrSWxQUnBB?=
 =?utf-8?B?bHJocWplcDF6eHNUK05RL0lZWk1aKytuNFd1Z3dZRVROM1h1WjZuREVJSHcr?=
 =?utf-8?B?aEVhdTJTU29vbzhIM2ZkNERxMjZBQ2haY1podGVFMEt5UnU0WjhsUzZvRUpu?=
 =?utf-8?B?TGUwS2hoTzRZT3Y1QmpsZ3pGdFk3MmNLd0oxUXd5NVFPQVNhUFVNRG9uYm4r?=
 =?utf-8?B?cTJzMlp1SUhFRXl0aGNnR1NRdWZqQzJCUW5iRy95Qmk5M09KQ0w3bkhvdHor?=
 =?utf-8?B?UXRBdFAwQ2lheUJQTHpMaGNISi9zR25XYWR3TFg4RG95VUhqc1R0SCtja25V?=
 =?utf-8?B?Uml6Ny8zalJCZ2FTYm85MnBpOXQvY05NRjBUbEdCQ2JUZjExc09TS1hoSE5w?=
 =?utf-8?B?VytUUFBxTmRFNEppRGkrcGVCTGQ0QVhLQnlVNHJ5NG9XbGNPMG4wRnBnd2Jh?=
 =?utf-8?B?bHZLR2xxOWJGWk5TWWFRbWpSVE9pRlI2azQyeEN4WlpMcHoyeDU3ZkpMQzNr?=
 =?utf-8?B?U0lPRXBoYkV6dUI5N294VTlIOEVlUE9aTXhnb3FHL3EyYWZRaEFkbFRZanF6?=
 =?utf-8?B?MUk1a3cyK2xxbVB2MURYUElidXRaVDRrS3cycFZveTRtNWdLUUdxMEFaZml2?=
 =?utf-8?B?U29zMStTZ29vV2dQWTdIci80bnJsWTFLNVljTmRjYlNHclcrMXhmQ0puOEd6?=
 =?utf-8?B?V3hnOEJ5c3hERm9ORTNCWjdiaGRjQS90cUo3b09uU1ZuM29GaC9VZEY5Yldk?=
 =?utf-8?B?b3JhRzlxaGhldGdJYXl2Qzg4RzQxQXl2U2pyNmVvaDFudFd3MmJ3a0ZlbUxC?=
 =?utf-8?Q?IfIXZqbY0QaCOVZ0=3D?=
X-Exchange-RoutingPolicyChecked: pLcZWvVz2a72nxKsOQ3GMcVTO2TrleexU1dM1E9+XY2rrIUFi8/y9+Ij6fFn5gMtjZ3UqSgMC0zKEEYJNVobX82jmI08ece1aV03Gb0EfiNFHoa1a9BUXcqgrNT1PepEqdlcnv92V7L6oXvzRSKtaAk8zk1tB+stjOTR9AFmUCRu48UeI6gt6dxvBBeBzLeOTKLYHS5RuuP3e9veETNOo9TU2qrNKJQiN0yfG4lhY8PUwR0xNZCBZXfYslhQf91RXkfGip6p2yZ42kxuzuleVn/1Nukufb9a4Rc3n/xAqDKKWAwq8hQIpW7BoMLHMC/6Gv4lybHvPQRn0KSWSmJzRg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a855bcd4-135e-49bf-3e6e-08df5a005c3a
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:36:11.5459 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2bEsb71ESiWNQp7aX4iADOSbeX/srboqQmyWemFSYgWVNzLTlQqueumqz9e+wv5F+VgSMkyG5sHX8PNahnOhHlkN+sW6E25v1uF54Kk1+LI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR02MB745280
X-Authority-Analysis: v=2.4 cv=Mbz5KJ/f c=1 sm=1 tr=0 ts=6b201afe cx=c_pps
 a=2MR8MeovB3HU/Khs2orgEw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=3TncYjr8YRc0A2cgFcMA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfXyJ0X5X5XneWA
 UzOGJJP2ByQecEUgnPdg35uOKhtvP+rSqw3yCBwjNfbc7SIM2rFIhlSlxvSwqwFRsQiBi3ab8ya
 gOVj2z37s3wc7tw3EeCugGYUqdqbj8Y=
X-Proofpoint-ORIG-GUID: yX4Rgbfv_VvMpviEQpRtmZYtARNtNTvw
X-Proofpoint-GUID: yX4Rgbfv_VvMpviEQpRtmZYtARNtNTvw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX35uAmXThuLdN
 KQ+pj7pyw0maFH2mjoVBJPU5OViIeoAt0tL8o/771kR0Z3sP9ci7FJQy8qRA9BWM6Mkl7kOb9Df
 niU0KKsH3yGWsYpBXdaTVwuZUFmtEm48lF8oRv7xd/7Y+lxCWV0QPFxyz2Lh/d7UDoK25nWaXvi
 zug3K9w8GznCYEZcKQFKNessQrX384YOgAZIQsLauJ3R+fSOYSbge1+LhzcndekdCmeCLnS4uqr
 0qv0tO7Rd6S4HBeP9JXUkT48BlQ8Rx7uGj4UsNNHrCQ9HyvlUaIPSTV8zZAe1pTcxzPeozjuVxk
 BbYAlsrvZ3/sJku2CgisII/vBW9QWy3DKuds2TTiHVoaYXff/us35Y64qtyrNgoriNBIlJu7BE+
 SGKbOZ5IHdZXkt0FcnPoHaesC18TgCkw4xjRn8OTVLDYvFpDHy6XkqfjuLFayyh32puc+bjiB6y
 1/L4dBX5vXvP7+9963A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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

> Normalize IRQ function names to a consistent vfio_pci_*_verb pattern:
> 
>    vfio_pci_interrupt_setup     -> vfio_pci_irq_setup
>    vfio_disable_interrupts      -> vfio_pci_irq_disable
>    vfio_intx_enable             -> vfio_pci_intx_enable
>    vfio_intx_disable            -> vfio_pci_intx_disable
>    vfio_pci_vector_init         -> vfio_pci_msi_vector_use
>    vfio_msi_setup               -> vfio_pci_msi_setup
>    vfio_msi_enable              -> vfio_pci_msi_enable
>    vfio_msi_disable             -> vfio_pci_msi_disable
>    vfio_update_msi              -> vfio_pci_msi_update
>    vfio_msix_early_setup        -> vfio_pci_msix_early_setup
>    vfio_msix_setup              -> vfio_pci_msix_setup
>    vfio_msix_enable             -> vfio_pci_msix_enable
>    vfio_msix_disable            -> vfio_pci_msix_disable
>    vfio_unregister_err_notifier -> vfio_pci_unregister_err_notifier
>    vfio_unregister_req_notifier -> vfio_pci_unregister_req_notifier
> 
> Drop the vfio_pci_intx_enable() wrapper that called vfio_intx_enable()
> and reorder the declarations in pci.h.
> 
> vfio_pci_teardown_msi() is left unchanged as it also tears down MSI-X
> state and is not the opposite of vfio_pci_msi_setup().
> 
> Make vfio_mmap_set_enabled() static now that all its callers are in
> pci-irq.c.
> 
> No functional change.
> 
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.h      | 46 ++++++++++++++++++----------------
>   hw/vfio-user/pci.c |  2 +-
>   hw/vfio/cpr.c      |  2 +-
>   hw/vfio/pci-irq.c  | 62 ++++++++++++++++++++++------------------------
>   hw/vfio/pci.c      | 34 ++++++++++++-------------
>   5 files changed, 72 insertions(+), 74 deletions(-)
> 
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index 2e6c90cbf8ff..7ff33ca26c03 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -212,31 +212,33 @@ static inline bool vfio_is_base_display(VFIOPCIDevice *vdev)
>   }
>   
>   /* MSI/MSI-X/INTx */
> -void vfio_pci_vector_init(VFIOPCIDevice *vdev, int nr);
> -void vfio_pci_add_kvm_msi_virq(VFIOPCIDevice *vdev, VFIOMSIVector *vector,
> -                               int vector_n, bool msix);
> -void vfio_pci_prepare_kvm_msi_virq_batch(VFIOPCIDevice *vdev);
> -void vfio_pci_commit_kvm_msi_virq_batch(VFIOPCIDevice *vdev);
> +bool vfio_pci_irq_setup(VFIOPCIDevice *vdev, Error **errp);
> +void vfio_pci_irq_disable(VFIOPCIDevice *vdev);
> +
>   bool vfio_pci_intx_enable(VFIOPCIDevice *vdev, Error **errp);
> +void vfio_pci_intx_disable(VFIOPCIDevice *vdev);
> +void vfio_pci_intx_eoi(VFIODevice *vbasedev);
>   void vfio_pci_intx_set_handler(VFIOPCIDevice *vdev, bool enable);
> -void vfio_pci_msix_set_notifiers(VFIOPCIDevice *vdev);
> +
> +bool vfio_pci_msi_setup(VFIOPCIDevice *vdev, int pos, Error **errp);
> +void vfio_pci_msi_vector_use(VFIOPCIDevice *vdev, int nr);
> +void vfio_pci_msi_enable(VFIOPCIDevice *vdev);
> +void vfio_pci_msi_disable(VFIOPCIDevice *vdev);
> +void vfio_pci_msi_update(VFIOPCIDevice *vdev);
>   void vfio_pci_msi_set_handler(VFIOPCIDevice *vdev, int nr, bool enable);
> -void vfio_disable_interrupts(VFIOPCIDevice *vdev);
> -bool vfio_intx_enable(VFIOPCIDevice *vdev, Error **errp);
> -void vfio_intx_disable(VFIOPCIDevice *vdev);
> -void vfio_msi_enable(VFIOPCIDevice *vdev);
> -void vfio_msi_disable(VFIOPCIDevice *vdev);
> -void vfio_msix_enable(VFIOPCIDevice *vdev);
> -void vfio_msix_disable(VFIOPCIDevice *vdev);
> -void vfio_update_msi(VFIOPCIDevice *vdev);
> -bool vfio_msix_early_setup(VFIOPCIDevice *vdev, Error **errp);
> -bool vfio_msi_setup(VFIOPCIDevice *vdev, int pos, Error **errp);
> -bool vfio_msix_setup(VFIOPCIDevice *vdev, int pos, Error **errp);
> -void vfio_mmap_set_enabled(VFIOPCIDevice *vdev, bool enabled);
> -bool vfio_pci_interrupt_setup(VFIOPCIDevice *vdev, Error **errp);
> -void vfio_pci_intx_eoi(VFIODevice *vbasedev);
>   void vfio_pci_teardown_msi(VFIOPCIDevice *vdev);
>   
> +bool vfio_pci_msix_early_setup(VFIOPCIDevice *vdev, Error **errp);
> +bool vfio_pci_msix_setup(VFIOPCIDevice *vdev, int pos, Error **errp);
> +void vfio_pci_msix_enable(VFIOPCIDevice *vdev);
> +void vfio_pci_msix_disable(VFIOPCIDevice *vdev);
> +void vfio_pci_msix_set_notifiers(VFIOPCIDevice *vdev);
> +
> +void vfio_pci_add_kvm_msi_virq(VFIOPCIDevice *vdev, VFIOMSIVector *vector,
> +                               int vector_n, bool msix);
> +void vfio_pci_prepare_kvm_msi_virq_batch(VFIOPCIDevice *vdev);
> +void vfio_pci_commit_kvm_msi_virq_batch(VFIOPCIDevice *vdev);
> +
>   /* Config space */
>   int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
>                                  uint32_t size, void *data);
> @@ -302,9 +304,9 @@ extern const VMStateDescription vfio_display_vmstate;
>   
>   /* Notifiers */
>   void vfio_pci_register_err_notifier(VFIOPCIDevice *vdev);
> -void vfio_unregister_err_notifier(VFIOPCIDevice *vdev);
> +void vfio_pci_unregister_err_notifier(VFIOPCIDevice *vdev);
>   void vfio_pci_register_req_notifier(VFIOPCIDevice *vdev);
> -void vfio_unregister_req_notifier(VFIOPCIDevice *vdev);
> +void vfio_pci_unregister_req_notifier(VFIOPCIDevice *vdev);
>   
>   /**
>    * vfio_pci_from_vfio_device: Transform from VFIODevice to
> diff --git a/hw/vfio-user/pci.c b/hw/vfio-user/pci.c
> index d3ae2c150a1d..209a02ed46bb 100644
> --- a/hw/vfio-user/pci.c
> +++ b/hw/vfio-user/pci.c
> @@ -353,7 +353,7 @@ static void vfio_user_pci_realize(PCIDevice *pdev, Error **errp)
>           vfio_user_msix_setup(vdev);
>       }
>   
> -    if (!vfio_pci_interrupt_setup(vdev, errp)) {
> +    if (!vfio_pci_irq_setup(vdev, errp)) {
>           goto out_teardown;
>       }
>   
> diff --git a/hw/vfio/cpr.c b/hw/vfio/cpr.c
> index 6e1659dcddc1..3c1304781d76 100644
> --- a/hw/vfio/cpr.c
> +++ b/hw/vfio/cpr.c
> @@ -69,7 +69,7 @@ static void vfio_cpr_claim_vectors(VFIOPCIDevice *vdev, int nr_vectors,
>   
>           fd = vfio_cpr_load_vector_fd(vdev, "interrupt", i);
>           if (fd >= 0) {
> -            vfio_pci_vector_init(vdev, i);
> +            vfio_pci_msi_vector_use(vdev, i);
>               vfio_pci_msi_set_handler(vdev, i, true);
>           }
>   
> diff --git a/hw/vfio/pci-irq.c b/hw/vfio/pci-irq.c
> index c68be22f8723..87f52eba73c4 100644
> --- a/hw/vfio/pci-irq.c
> +++ b/hw/vfio/pci-irq.c
> @@ -34,6 +34,7 @@
>   static AccelRouteChange vfio_route_change;
>   
>   static void vfio_msi_disable_common(VFIOPCIDevice *vdev);
> +static void vfio_mmap_set_enabled(VFIOPCIDevice *vdev, bool enabled);
>   
>   /* Create new or reuse existing eventfd */
>   static bool vfio_notifier_init(VFIOPCIDevice *vdev, EventNotifier *e,
> @@ -301,7 +302,7 @@ static void vfio_irqchip_change(Notifier *notify, void *data)
>       vfio_intx_update(vdev, &vdev->intx.route);
>   }
>   
> -bool vfio_intx_enable(VFIOPCIDevice *vdev, Error **errp)
> +bool vfio_pci_intx_enable(VFIOPCIDevice *vdev, Error **errp)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       uint32_t val = vfio_pci_read_config(pdev, PCI_INTERRUPT_PIN, 1);
> @@ -329,7 +330,7 @@ bool vfio_intx_enable(VFIOPCIDevice *vdev, Error **errp)
>        * The incoming state is cleared thereafter.
>        */
>       if (!cpr_is_incoming()) {
> -        vfio_disable_interrupts(vdev);
> +        vfio_pci_irq_disable(vdev);
>       }
>   
>       vdev->intx.pin = pin - 1; /* Pin A (1) -> irq[0] */
> @@ -377,7 +378,7 @@ skip_signaling:
>       return true;
>   }
>   
> -void vfio_intx_disable(VFIOPCIDevice *vdev)
> +void vfio_pci_intx_disable(VFIOPCIDevice *vdev)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       int fd;
> @@ -400,11 +401,6 @@ void vfio_intx_disable(VFIOPCIDevice *vdev)
>       trace_vfio_intx_disable(vdev->vbasedev.name);
>   }
>   
> -bool vfio_pci_intx_enable(VFIOPCIDevice *vdev, Error **errp)
> -{
> -    return vfio_intx_enable(vdev, errp);
> -}
> -
>   void vfio_pci_intx_set_handler(VFIOPCIDevice *vdev, bool enable)
>   {
>       int fd = event_notifier_get_fd(&vdev->intx.interrupt);
> @@ -629,7 +625,7 @@ static void set_irq_signalling(VFIODevice *vbasedev, VFIOMSIVector *vector,
>       }
>   }
>   
> -void vfio_pci_vector_init(VFIOPCIDevice *vdev, int nr)
> +void vfio_pci_msi_vector_use(VFIOPCIDevice *vdev, int nr)
>   {
>       VFIOMSIVector *vector = &vdev->msi_vectors[nr];
>       PCIDevice *pdev = PCI_DEVICE(vdev);
> @@ -660,7 +656,7 @@ static int vfio_msix_vector_do_use(PCIDevice *pdev, unsigned int nr,
>       vector = &vdev->msi_vectors[nr];
>   
>       if (!vector->use) {
> -        vfio_pci_vector_init(vdev, nr);
> +        vfio_pci_msi_vector_use(vdev, nr);
>       }
>   
>       qemu_set_fd_handler(event_notifier_get_fd(&vector->interrupt),
> @@ -801,12 +797,12 @@ void vfio_pci_commit_kvm_msi_virq_batch(VFIOPCIDevice *vdev)
>       }
>   }
>   
> -void vfio_msix_enable(VFIOPCIDevice *vdev)
> +void vfio_pci_msix_enable(VFIOPCIDevice *vdev)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       int ret;
>   
> -    vfio_disable_interrupts(vdev);
> +    vfio_pci_irq_disable(vdev);
>   
>       vdev->msi_vectors = g_new0(VFIOMSIVector, vdev->msix->entries);
>   
> @@ -856,12 +852,12 @@ void vfio_msix_enable(VFIOPCIDevice *vdev)
>       trace_vfio_msix_enable(vdev->vbasedev.name);
>   }
>   
> -void vfio_msi_enable(VFIOPCIDevice *vdev)
> +void vfio_pci_msi_enable(VFIOPCIDevice *vdev)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       int ret, i;
>   
> -    vfio_disable_interrupts(vdev);
> +    vfio_pci_irq_disable(vdev);
>   
>       vdev->nr_vectors = msi_nr_vectors_allocated(pdev);
>   retry:
> @@ -954,7 +950,7 @@ static void vfio_msi_disable_common(VFIOPCIDevice *vdev)
>       vdev->interrupt = VFIO_INT_NONE;
>   }
>   
> -void vfio_msix_disable(VFIOPCIDevice *vdev)
> +void vfio_pci_msix_disable(VFIOPCIDevice *vdev)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       Error *err = NULL;
> @@ -975,12 +971,12 @@ void vfio_msix_disable(VFIOPCIDevice *vdev)
>   
>       /*
>        * Always clear MSI-X IRQ index. A PF device could have enabled
> -     * MSI-X with no vectors. See vfio_msix_enable().
> +     * MSI-X with no vectors. See vfio_pci_msix_enable().
>        */
>       vfio_device_irq_disable(&vdev->vbasedev, VFIO_PCI_MSIX_IRQ_INDEX);
>   
>       vfio_msi_disable_common(vdev);
> -    if (!vfio_intx_enable(vdev, &err)) {
> +    if (!vfio_pci_intx_enable(vdev, &err)) {
>           error_reportf_err(err, VFIO_MSG_PREFIX, vdev->vbasedev.name);
>       }
>   
> @@ -990,13 +986,13 @@ void vfio_msix_disable(VFIOPCIDevice *vdev)
>       trace_vfio_msix_disable(vdev->vbasedev.name);
>   }
>   
> -void vfio_msi_disable(VFIOPCIDevice *vdev)
> +void vfio_pci_msi_disable(VFIOPCIDevice *vdev)
>   {
>       Error *err = NULL;
>   
>       vfio_device_irq_disable(&vdev->vbasedev, VFIO_PCI_MSI_IRQ_INDEX);
>       vfio_msi_disable_common(vdev);
> -    vfio_intx_enable(vdev, &err);
> +    vfio_pci_intx_enable(vdev, &err);
>       if (err) {
>           error_reportf_err(err, VFIO_MSG_PREFIX, vdev->vbasedev.name);
>       }
> @@ -1004,7 +1000,7 @@ void vfio_msi_disable(VFIOPCIDevice *vdev)
>       trace_vfio_msi_disable(vdev->vbasedev.name);
>   }
>   
> -void vfio_update_msi(VFIOPCIDevice *vdev)
> +void vfio_pci_msi_update(VFIOPCIDevice *vdev)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       int i;
> @@ -1025,7 +1021,7 @@ void vfio_update_msi(VFIOPCIDevice *vdev)
>   /*
>    * Interrupt setup
>    */
> -void vfio_disable_interrupts(VFIOPCIDevice *vdev)
> +void vfio_pci_irq_disable(VFIOPCIDevice *vdev)
>   {
>       /*
>        * More complicated than it looks.  Disabling MSI/X transitions the
> @@ -1033,17 +1029,17 @@ void vfio_disable_interrupts(VFIOPCIDevice *vdev)
>        * disable MSI/X and then cleanup by disabling INTx.
>        */
>       if (vdev->interrupt == VFIO_INT_MSIX) {
> -        vfio_msix_disable(vdev);
> +        vfio_pci_msix_disable(vdev);
>       } else if (vdev->interrupt == VFIO_INT_MSI) {
> -        vfio_msi_disable(vdev);
> +        vfio_pci_msi_disable(vdev);
>       }
>   
>       if (vdev->interrupt == VFIO_INT_INTx) {
> -        vfio_intx_disable(vdev);
> +        vfio_pci_intx_disable(vdev);
>       }
>   }
>   
> -bool vfio_msi_setup(VFIOPCIDevice *vdev, int pos, Error **errp)
> +bool vfio_pci_msi_setup(VFIOPCIDevice *vdev, int pos, Error **errp)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       uint16_t ctrl;
> @@ -1259,7 +1255,7 @@ static bool vfio_pci_relocate_msix(VFIOPCIDevice *vdev, Error **errp)
>    * need to first look for where the MSI-X table lives.  So we
>    * unfortunately split MSI-X setup across two functions.
>    */
> -bool vfio_msix_early_setup(VFIOPCIDevice *vdev, Error **errp)
> +bool vfio_pci_msix_early_setup(VFIOPCIDevice *vdev, Error **errp)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       uint8_t pos;
> @@ -1367,7 +1363,7 @@ bool vfio_msix_early_setup(VFIOPCIDevice *vdev, Error **errp)
>       return vfio_pci_relocate_msix(vdev, errp);
>   }
>   
> -bool vfio_msix_setup(VFIOPCIDevice *vdev, int pos, Error **errp)
> +bool vfio_pci_msix_setup(VFIOPCIDevice *vdev, int pos, Error **errp)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>       int ret;
> @@ -1439,7 +1435,7 @@ void vfio_pci_teardown_msi(VFIOPCIDevice *vdev)
>       }
>   }
>   
> -void vfio_mmap_set_enabled(VFIOPCIDevice *vdev, bool enabled)
> +static void vfio_mmap_set_enabled(VFIOPCIDevice *vdev, bool enabled)
>   {
>       int i;
>   
> @@ -1512,7 +1508,7 @@ void vfio_pci_register_err_notifier(VFIOPCIDevice *vdev)
>       }
>   }
>   
> -void vfio_unregister_err_notifier(VFIOPCIDevice *vdev)
> +void vfio_pci_unregister_err_notifier(VFIOPCIDevice *vdev)
>   {
>       Error *err = NULL;
>   
> @@ -1586,7 +1582,7 @@ void vfio_pci_register_req_notifier(VFIOPCIDevice *vdev)
>       }
>   }
>   
> -void vfio_unregister_req_notifier(VFIOPCIDevice *vdev)
> +void vfio_pci_unregister_req_notifier(VFIOPCIDevice *vdev)
>   {
>       Error *err = NULL;
>   
> @@ -1605,7 +1601,7 @@ void vfio_unregister_req_notifier(VFIOPCIDevice *vdev)
>       vdev->req_enabled = false;
>   }
>   
> -bool vfio_pci_interrupt_setup(VFIOPCIDevice *vdev, Error **errp)
> +bool vfio_pci_irq_setup(VFIOPCIDevice *vdev, Error **errp)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>   
> @@ -1629,11 +1625,11 @@ bool vfio_pci_interrupt_setup(VFIOPCIDevice *vdev, Error **errp)
>           kvm_irqchip_add_change_notifier(&vdev->irqchip_change_notifier);
>   
>           /*
> -         * During CPR, do not call vfio_intx_enable at this time.  Instead,
> +         * During CPR, do not call vfio_pci_intx_enable at this time.  Instead,
>            * call it from vfio_pci_post_load after the intx routing data has
>            * been loaded from vmstate.
>            */
> -        if (!cpr_is_incoming() && !vfio_intx_enable(vdev, errp)) {
> +        if (!cpr_is_incoming() && !vfio_pci_intx_enable(vdev, errp)) {
>               timer_free(vdev->intx.mmap_timer);
>               pci_device_set_intx_routing_notifier(pdev, NULL);
>               kvm_irqchip_remove_change_notifier(&vdev->irqchip_change_notifier);
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index 28441ed79109..e13ea6d62efd 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -482,13 +482,13 @@ void vfio_pci_write_config(PCIDevice *pdev,
>   
>           if (!was_enabled) {
>               if (is_enabled) {
> -                vfio_msi_enable(vdev);
> +                vfio_pci_msi_enable(vdev);
>               }
>           } else {
>               if (!is_enabled) {
> -                vfio_msi_disable(vdev);
> +                vfio_pci_msi_disable(vdev);
>               } else {
> -                vfio_update_msi(vdev);
> +                vfio_pci_msi_update(vdev);
>               }
>           }
>       } else if (pdev->cap_present & QEMU_PCI_CAP_MSIX &&
> @@ -500,9 +500,9 @@ void vfio_pci_write_config(PCIDevice *pdev,
>           is_enabled = msix_enabled(pdev);
>   
>           if (!was_enabled && is_enabled) {
> -            vfio_msix_enable(vdev);
> +            vfio_pci_msix_enable(vdev);
>           } else if (was_enabled && !is_enabled) {
> -            vfio_msix_disable(vdev);
> +            vfio_pci_msix_disable(vdev);
>           }
>       } else if (ranges_overlap(addr, len, PCI_BASE_ADDRESS_0, 24) ||
>           range_covers_byte(addr, len, PCI_COMMAND)) {
> @@ -1021,14 +1021,14 @@ static bool vfio_add_std_cap(VFIOPCIDevice *vdev, uint8_t pos, Error **errp)
>   
>       switch (cap_id) {
>       case PCI_CAP_ID_MSI:
> -        ret = vfio_msi_setup(vdev, pos, errp);
> +        ret = vfio_pci_msi_setup(vdev, pos, errp);
>           break;
>       case PCI_CAP_ID_EXP:
>           vfio_check_pcie_flr(vdev, pos);
>           ret = vfio_setup_pcie_cap(vdev, pos, size, errp);
>           break;
>       case PCI_CAP_ID_MSIX:
> -        ret = vfio_msix_setup(vdev, pos, errp);
> +        ret = vfio_pci_msix_setup(vdev, pos, errp);
>           break;
>       case PCI_CAP_ID_PM:
>           vfio_check_pm_reset(vdev, pos);
> @@ -1361,7 +1361,7 @@ void vfio_pci_pre_reset(VFIOPCIDevice *vdev)
>       uint32_t val;
>       uint16_t cmd;
>   
> -    vfio_disable_interrupts(vdev);
> +    vfio_pci_irq_disable(vdev);
>   
>       /*
>        * Stop any ongoing DMA by disconnecting I/O, MMIO, and bus master.
> @@ -1410,7 +1410,7 @@ void vfio_pci_post_reset(VFIOPCIDevice *vdev)
>       Error *err = NULL;
>       int ret, nr;
>   
> -    if (!vfio_intx_enable(vdev, &err)) {
> +    if (!vfio_pci_intx_enable(vdev, &err)) {
>           error_reportf_err(err, VFIO_MSG_PREFIX, vdev->vbasedev.name);
>       }
>   
> @@ -1618,9 +1618,9 @@ static int vfio_pci_load_config(VFIODevice *vbasedev, QEMUFile *f)
>       }
>   
>       if (msi_enabled(pdev)) {
> -        vfio_msi_enable(vdev);
> +        vfio_pci_msi_enable(vdev);
>       } else if (msix_enabled(pdev)) {
> -        vfio_msix_enable(vdev);
> +        vfio_pci_msix_enable(vdev);
>       }
>   
>       return ret;
> @@ -1944,7 +1944,7 @@ bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp)
>   
>       vfio_bars_prepare(vdev);
>   
> -    if (!vfio_msix_early_setup(vdev, errp)) {
> +    if (!vfio_pci_msix_early_setup(vdev, errp)) {
>           return false;
>       }
>   
> @@ -2045,7 +2045,7 @@ static void vfio_pci_realize(PCIDevice *pdev, Error **errp)
>           }
>       }
>   
> -    if (!vfio_pci_interrupt_setup(vdev, errp)) {
> +    if (!vfio_pci_irq_setup(vdev, errp)) {
>           goto out_unset_idev;
>       }
>   
> @@ -2099,7 +2099,7 @@ static void vfio_pci_realize(PCIDevice *pdev, Error **errp)
>   out_deregister:
>       vfio_display_exit(vdev);
>       if (vdev->interrupt == VFIO_INT_INTx) {
> -        vfio_intx_disable(vdev);
> +        vfio_pci_intx_disable(vdev);
>       }
>       pci_device_set_intx_routing_notifier(pdev, NULL);
>       if (vdev->irqchip_change_notifier.notify) {
> @@ -2132,13 +2132,13 @@ static void vfio_exitfn(PCIDevice *pdev)
>       VFIODevice *vbasedev = &vdev->vbasedev;
>   
>       vfio_display_exit(vdev);
> -    vfio_unregister_req_notifier(vdev);
> -    vfio_unregister_err_notifier(vdev);
> +    vfio_pci_unregister_req_notifier(vdev);
> +    vfio_pci_unregister_err_notifier(vdev);
>       pci_device_set_intx_routing_notifier(pdev, NULL);
>       if (vdev->irqchip_change_notifier.notify) {
>           kvm_irqchip_remove_change_notifier(&vdev->irqchip_change_notifier);
>       }
> -    vfio_disable_interrupts(vdev);
> +    vfio_pci_irq_disable(vdev);
>       if (vdev->intx.mmap_timer) {
>           timer_free(vdev->intx.mmap_timer);
>       }

Nice! This looks like a good tidy-up :)

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


ATB,

Mark.


