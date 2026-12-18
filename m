Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2F2606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=ygp8eWaj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=iagDaPVD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebfz-0000om-Pk; Fri, 18 Dec 2026 12:23:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebef-000789-Ge; Fri, 18 Dec 2026 12:22:07 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebed-0002ig-Cg; Fri, 18 Dec 2026 12:22:04 -0500
Received: from pps.filterd (m0127837.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFw1BI1535115; Fri, 18 Dec 2026 09:21:47 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=CuWnQmhN3KS+sAQM6rCZgN/GSKGTPO6/LNekQ1Gdr
 Rs=; b=ygp8eWajvFEPsEkKMcOw+tbWimTDSZdGWGzWbXjVD7RxF+6naul+BmV7j
 MQD8OPzK97L+PePkH72DD6s8e+P/hyzNTwoytgXkUoybykL9QkOEZoy1M9i0pmsV
 v3U9REVd8f410v9HsNLV6FYOr20oHWUgKLjUbHd+sFlN4yixfDG6z2Ha5P18Kdot
 vgw2e52hT1yIuIU5phV8Ij4V3084AKPujwi9QCAd7BGneQwwhN8BViL7WNdu00Qi
 9LsZPu1jDs4rmk+6HtEQ5TbFy7LZjoZzDLJZ2jDdVjEq611oHEi3E4l1oIaj5w51
 I/q4YykQrA0kPylZMG8IsE8Fj5P3A==
Received: from bl0pr03cu003.outbound.protection.outlook.com
 (mail-eastusazon11022132.outbound.protection.outlook.com [52.101.53.132])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jmjatb1rk-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:21:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n7b7DJSfEKhrCOGqZMVOtmY2J3M3uOAtLJDFuWGZh0GaXmLrQL4HhHw9MwiQGZ2K7gn0ANWfL/irTb9i2yZPiBUaPbr43lMP9CTLDxZ5WYnBKFbjp5zVLCJyd58ODdoLtZV4OLVMLoNqbpcGpWn3LYz3J/H3gIec6WfqR8NfhL0+VJXegY+Dy+yhtBH+SrHdBhFKurkG2JrNcKisPBwfQjqPYa+2nKRyy1vZTVRhV4eGVTpL53XRYaqUbyBAjdsWUWbMEmrlxatFXIYEZWHJQ1/V1x/pFpPiDuUTf19WWrRvs5mkZ9bL1RwgExDg/lEiAu+42rX8YXpt3qKoUrCNwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CuWnQmhN3KS+sAQM6rCZgN/GSKGTPO6/LNekQ1GdrRs=;
 b=cgYadmnOlO6ujfiRzaSjqAtQ/+pVMTqCm7mPxPJYkM4tfSX7NgHWrzowUxMycyhooqXPB0j3xy98U7myiQEttiXN4IiOsuO8XUEbcyku5nuQrNizHV7fIWfX6RHY6p4fjF1zhfShlb/E30Gffd/JjZjCxbNviJ1+ByKGO/9wosv+tChrqS6DgbqD8S2qF6E40K3nmdv5vbqEgebT7jCN3Uf2KPVtWlny2tsvoQo55olMvQWHd0kMlgc9vk4ZCdx8J/Yn4K34fH50h3+Mx3hDxz4+WiWPdptNGimyljWYgxWxG/8UBy2OE3i23Tm8ZLXqMQ9S33pcpkw/iAyr92qgRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CuWnQmhN3KS+sAQM6rCZgN/GSKGTPO6/LNekQ1GdrRs=;
 b=iagDaPVDTZTWb8ovXKQ5Zmc0ExnQ+OGCmMq0o8cRRxctjtcoHRn76PBsdO+bkOQf9HndSBJo/77rC+Zs0VRMuKy2b+qvxdAlcF50iBIgSfzjItBB0GSokW2zjK3LJw0aDrr3WmH9d7jS/S8VeqXrPpP9wF41OgUDkOKXuzyDU9Q0ZRbJwPe2EoCuGmh34+tZLi4qt7zTLSbnay6TF3DFgaTida6NwN5hqe1Auk/OYWPRf9rAQPF2l1CBb2I42HqcvxkrdYUGtNXGEk61ZbD7OoVxkTYixX+UeiOX3wPrPmF3lYghDrU1aGzXSjlQcu6HVh9ji9YXHe7BHI4EoD01jQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:21:45 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:21:45 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 20/29] hw/gpio/pca9552.c: prepare pca95xx_{gpio,
 led}_update_pin_input() to accept lower pin counts
Date: Fri, 18 Dec 2026 17:18:45 +0000
Message-ID: <20261218172024.793692-21-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0123.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36e::18) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b35ae93-1eca-49e3-2081-08df5d2b6433
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261009223027099003|261102123227099003|261021121427099003|261021123027099003|6133799003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: VmekLYyLIWeTcT5nRLHQpes93EvbjlUcXcikl+5JTw+A/gulSgIb/zzN+QcXqsJv3MzWwAg11ez21xL7uNtxNu9wD2fda4pGUqiE64bKGFTXORIdd6cKvAaJ2ybRzDWSxC3r5FxWmTc0LV/Yz3T7hrQCc0AeW8Qc5UjSgt9KE/hmMaYfXCwsQxFc7xFlnxVqSloVKtS5tWCKfJoowuklImDvHwJ3XkS7t+iIAA5oQRw0OPGlyvupKnJ6RrPB76XDW9SZmCaDVgYzD8JxIk4Ea+iIunlQVGesXCsdPhLWswg0hj5P32/+ivqLdTVLbcWcLmCCdqAHtB5a/ALE6XCmoHYM1FyvMG7u2fAq5AGqcwAlKeMXstaYU3d9i4z7091s2zFJmOmqwiwrMTLX56Nz1QFnD7T4zj4eft5xtgnc9nPfXAFZMoBes7c+nwi6cReGUrb5kfXmryOTPt9OrBPoKRYW0hXrsNfUMaeogLM/5kJPHO61M0RCchWPkatrTLXcqkDdi3yfBRUc0cH9QD+S9X41/VPXqxZ0viwPnLEIOycVmasB7xSfyQDQsnmytTHerMUS4Pzq0ewV4kf3uv3hA2EN1Z0F6Ohla2xSHPwBl0GyBEe1NiLMhPOiAtWGrBm6qhX1+UBZfHw/UbCsMDo4ON68qe+GR/a5vzfTEI6E3XWmv63Jz9/3kqrxwRyV80hB/JlxBGKjL1ID8TnhPEEhShwStJ+jbSiX3xixUkVeUd4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(6133799003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?f4yQ2lf0ss45wkFjb8rNOyZBsvrrhrn3ewTAC6LC935deaw1h6m8gAof5XGG?=
 =?us-ascii?Q?buyhAYgmzhJ4cJ40fTJtPprKl9ZACaVWFO7TtP4nAF9gGc4YBG1YPSExp1pW?=
 =?us-ascii?Q?uXfjq131TWKX7Y7px6aR6VRJlgEP2qw1FofFYCPfN/74qZoFTragDUeg1XWf?=
 =?us-ascii?Q?GKLMqiJpqaibqWcz4hmB54G+jnHKwx/Jjx9TRGTQCO2WYl6dKvLwRmoVo8af?=
 =?us-ascii?Q?bBxZGlnVDW2Pl4HSR+cpqPduErb9enktwOrQSmKylbX4mzQ08nkIzzcnUMmF?=
 =?us-ascii?Q?EXp6XSJcJyfzYIZD9+DQ2F7u3tDDUgR+Z4EECMM0ozawjbu5qTvLQcAmsZ+R?=
 =?us-ascii?Q?zd4+ouYv5B03LWWhoaALkcwHhaTWAT2RdVWFnhVzPNA9vdZ6LfZ9UxLfWLVd?=
 =?us-ascii?Q?YaGAHuUCnH3akOx0CQm/SOHiZzxnkoYpHKgNzOinNR6v3nr1t8w6Ass1oFgm?=
 =?us-ascii?Q?36FLh/JH9JYX3N7Vx4mohLV+r1L/Xys3rZ0k2xtRMCn/DXrr86cyLHCd3Xqd?=
 =?us-ascii?Q?UH6GrfZl8MWk2yLTKsa2EcxBa4ZMJ3NcPZi+jANSG37Pl9NLkjWx5I8qVdJY?=
 =?us-ascii?Q?77p2EHOqWQ9Z4o6X1lvPQ/eUQGsDxNlUx5W7BunuqmyvPBS3UkWIUnoPU626?=
 =?us-ascii?Q?o63s+xIcaokpbMBC5t00YQ7NYxEpEADkIi+jHF3vprfwmMni/T+rOZBLLZuG?=
 =?us-ascii?Q?ecIzlVSliaeL21pL94XlvBrt7Ea7slkh5x04o370570kvSFMFvRMeJzuvbt/?=
 =?us-ascii?Q?MfQDjkDi3woN1OwSTlMAuS0hGnT801JadbgKJTb5a4xLWRsSL7j4U1TUk4q8?=
 =?us-ascii?Q?1SncNigoLGRXep/wwJs8uFHt3fjneiR/lrsfZbCpuVPoEr+b4yc6VzhaL1F5?=
 =?us-ascii?Q?Ze3nhj+oIUR0eTBQZw4sdd64oL/88kMKYKnTgUMGlE3n/m+UR4a/fE8ju9zP?=
 =?us-ascii?Q?x7XPjkVFMm9w3JnfqMP5dqoV0DyjRvF4VDjpOW1KA9Q4DkWTC9ucM+l4VxcB?=
 =?us-ascii?Q?4c8P/JSNriqMdY/vGjiwTLrQLWedWotpFEZymOB1fKJmJAT1ysM6oAbvbLIa?=
 =?us-ascii?Q?PiUfRV7Q4ijvZ4xn2uKvsdrYsXV7zsoSnsjnv7i2BtBAded488Zf/LeuIhUg?=
 =?us-ascii?Q?0TNTq2T01HYmCwMjCcUlvRHo0AJFQi1QW+xZ0Il+A2SL9s5Hn9pRxklmjamS?=
 =?us-ascii?Q?FjhNqr/eH8L3jHBXoPMhCMuMe+6661ChPvwRlpr4FAUf29ZpXno8rlVKH40y?=
 =?us-ascii?Q?aeyW+fsYEjQGz/5tBZYPVdPecnpJVFgWcjMyT/cTqxPHCTsheGySeKBaUnq0?=
 =?us-ascii?Q?V9TcTPVobUGpGDHLK7yQ5Jhw65uq/1Hipmap2Izn4FF+/r3XVR/7ktbXfJwt?=
 =?us-ascii?Q?VjxwG5yQrT5s6gM5pB5envPojMqTaerUvi3b61nUCEpkVea3rB32jw1wTUhj?=
 =?us-ascii?Q?VLMd63cPcl3ZSxBXcRfJxMKzMs20UFccyAXnmBXrupamLo2596MJP6hVO83Q?=
 =?us-ascii?Q?sSuJXMLWg7gu1aBalV0oxGI+/R/I6P5oKCmwdCRgh2dYseV/U4XmNfVJvFEs?=
 =?us-ascii?Q?VuumlV1h1SnI2w/du+EJAEKeVW3/DcpDF/6ko2Xh81a8d6fzniXXU9V9Z+Lz?=
 =?us-ascii?Q?TQysyUBIXZ5gUMCixUnSQLkb6JXZmy0SeMdC9uB/jfofsvLUeNjs2wT+A1NP?=
 =?us-ascii?Q?nleu9UIzN0cYBrw3sdVyRJRJjKzuQzbnOTORBVdlxs8w1FMPnmEa/9WADPL3?=
 =?us-ascii?Q?48E7JAufEKHVBjR17PQhT63QCP0Cd1U=3D?=
X-Exchange-RoutingPolicyChecked: EuuUUe2z+vNaH42DEtf8xZf0CEa1txKV3rYhcIh1vqr3HQeW+Ys//GQeOGgJX67Ucvk+oVvB4R+/i8i5omjetT7PTHkTT/sT1oPHZohUDOa0tiybvpScHtErr3J1lxYPb/VJ7uFTU+bsLyzBuxSHtLkb/6l1jyv17stFbkay13adZdIMAKcB3HSwfD/Xp8ggrdzjhP8kI9ngvK+VgcaXhVlBtZumLLdlY8mE5MfRNbMXEFHMqZoRUXefLavLjS78P8mF1TqwSqt9BCWczoNeNrVR2xRACMrvviVvQE3h9lOm7kZzPKgYuuHk+ttzVJSFxgNpSwFqI5/5piqj/7Uxaw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b35ae93-1eca-49e3-2081-08df5d2b6433
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:21:45.8140 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oBTG6mj2rpzrfQeYRV3H36XUQ69U0BzN4qVTvPcUz+omQfXjr32TgRIcsMCYJNWo7u1AhQZaWJEtIvmCoZYSG6oRk0qlXvHj8JSmVbiV7t4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX1X/7E8SDDE1g
 wjDfTbVw81H12afTRAuOFlrHZ+bBzud+FFg1wQo11mLk2uyZKZonpIiF+RTXjWBG4VVjF9IHG9n
 rnNPoOfqfv9gyEmOysBNohFhIYq4t2tk9UjnrkR5GstWXO+RftJaVpe9r4+yV7uDvXpPxnawZti
 qJ+Nlg2/Pmb7QSpT7NpB682PYMDd6BnDcpR0oeIq/cvfxyQ7tLRDKAdm6q24qcRpse3DKh2Cgvh
 OFP/rF27nni2N583U2318CiDAPbS8V5uEABQi6eHTzaWikpPDlefp32oqcrsU/LKsMHa4Tk67s6
 JaL0+BIzc2xIIT7LZ7mU5J20OTa8VynhAs6avnjEmM9RH7elfgqznek8Y/pLVGUQh8o07B/thSi
 bd1JGaAVAVw7fcDU4rWNeYn+KrM+l07YGrvKqav8r74/BDHYw0M0xXDJynt837pkO/aJJkRwh8p
 hpC6C4i+tySFDZYKCVQ==
X-Authority-Analysis: v=2.4 cv=N8q8hG9B c=1 sm=1 tr=0 ts=6b256bab cx=c_pps
 a=6PZ0G0LshRjEn6jg1bA0Kg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=Ap8k9tRZuQ82DLYWQqG7:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=JBH2Crg6-DnYeOYrYp4A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX8nl3sbqmkBFu
 tjgy43R1cu9g962VlSr0YHJczu+yFe0EvIy3+6FZE8bYKVdHvr3jPpKWOhtMi0DS5CGgVrGHl3w
 WAbCHmMPy9NxdsnkiCvMgPnn2vaaAUU=
X-Proofpoint-GUID: 9woXyxy_oGC1ohkvMeWjqEcm4I9C_Olp
X-Proofpoint-ORIG-GUID: 9woXyxy_oGC1ohkvMeWjqEcm4I9C_Olp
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
registers, but this will change in future.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 7ff704e925..96f310ec75 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -152,7 +152,8 @@ static void pca95xx_led_update_pin_input(PCA95xxState *s)
     int i;
 
     for (i = 0; i < k->pin_count; i++) {
-        uint8_t input_reg = PCA9552_INPUT0 + (i / 8);
+        uint8_t input_reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +
+                            (i / 8);
         uint8_t bit_mask = 1 << (i % 8);
         uint8_t old_value = s->regs[input_reg] & bit_mask;
         uint8_t new_value;
@@ -198,14 +199,17 @@ static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
     int i;
 
     for (i = 0; i < k->pin_count; i++) {
-        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
+        uint8_t input_reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +
+                            (i / 8);
         uint8_t bit_mask = 1 << (i % 8);
         uint8_t old_value = s->regs[input_reg] & bit_mask;
         uint8_t new_value;
 
         /* PCA9535: Simple GPIO behavior */
-        uint8_t config_reg = PCA9535_CONFIG0 + (i / 8);
-        uint8_t output_reg = PCA9535_OUTPUT0 + (i / 8);
+        uint8_t config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) +
+                             (i / 8);
+        uint8_t output_reg = pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) +
+                             (i / 8);
 
         /*
          * The input register holds the raw pin logic level; the
-- 
2.43.0


