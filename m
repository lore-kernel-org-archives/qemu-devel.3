Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E29606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=A8DJZw2y;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=QTvsAnIX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYiO-0000de-Px; Fri, 18 Dec 2026 09:13:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYiM-0000cX-6E; Fri, 18 Dec 2026 09:13:42 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xeYiK-0002Wh-H7; Fri, 18 Dec 2026 09:13:41 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfZ1i884020; Fri, 18 Dec 2026 06:13:24 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=BATIzOjtDF33nTyZCOnmWKUNBtCOWMKbxYiEaMznc
 eU=; b=A8DJZw2ylrnSyS83g6VhFxRz/r6NfZ0QfUkAC4uIwrNkR626FN33cBkBS
 f4/G/5HnSm0zggEhgYgmVWGWQI54rUiiMRPzIDWpZHdp8chBTMt6Ehe33Q24TR0H
 QLF6J67nPnYgD3Wdr6ljKrW8BoPw8HkEo2KTzTldGdGZoREXgErkcqIRBZOOBpX3
 058Zy2B+8iIES+qSYY7fW/L6VqJzcCC7UmvplavvUhqaTuq4BC0RpkipBdxzExjS
 TCYolai/YLZ6gBmL+lRyUf2cJoQo22QLkGCC1euUwEyfzETLXsYKD5VA04jwyxUK
 n8I3m6Qidp0547guRf6vMEYUnDzrA==
Received: from co1pr03cu002.outbound.protection.outlook.com
 (mail-westus2azon11020077.outbound.protection.outlook.com [52.101.46.77])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jn1bfrk7v-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 06:13:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tpS4k4de7Eub7D/kMRqqWBLOXteCSpsJPoxTiRQHLQe7yfVAx/5YQHN5LMSMtA4zOEgCnbgDvuzDYJHTMvqgE+ugQWhTQof52ztXDWBB+umb3k+pZMJfa6Hcxrn06QuCS9HX8LKlf75EPlaHwMfaoLttcxHFPgKJYZPwloy93i4FUe+3el9TS2PQrYsI6foEPQMb7KaJDOIiIPOPTJrRmy1tIorfocEz90LfWJtLBKJxLfLIL/ODeuA17qIZP9bpI319NbswDue9hKQDLLNxKBacHqXfF/rd8l2ppIIxsxmkrpLzYffXA/U7+QagzM6MiG0Dj7jVBqJln4eTmwFupg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BATIzOjtDF33nTyZCOnmWKUNBtCOWMKbxYiEaMznceU=;
 b=jDpG8zkldjoQuZ4di/AkI7Q0EgxLK4SKxhhBMWzT0sFlY5D3wjGQEjHj6amU0stX8pyXe9ILnXW8Z7PwjYh3xLiEDvjOTmi+PvhTPbC1jb/ilVEs5HBWAA7SfQVWlO7T1528u0F9p1sZFyOY4RnZFeuFQn9mAGeI1AptXrrEyHsQXIF7Z4+96/ZrSSFIPlWLfc6bXbeEIstvy7kWLm091wCXVSYKuvgMPtuRrE9uDpYEgntQYql8FAnOEinHfiznUsr5MNLtNsejKbu0u+ZGisiEebLYPemmTndotwGdgsU820vvqDSfzMqZgGTXrACHbmKIivK9G6CEySsVGwu+lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BATIzOjtDF33nTyZCOnmWKUNBtCOWMKbxYiEaMznceU=;
 b=QTvsAnIX/UVPxXSOc4dTGRVvJL6512NZ90cA694KBDsDiv2ZL2ozYwlVizaHKKc+K/ia6uDHAKS9wrrDfqrQxr+ecNmLtBj3NYvzOwDRIl6FBWSQeRwM8K0xwwskcvOb10KPi4PfI1DlClD/D2vaYDijn298ZhXiDpNiMtn73SiVktSYWpE9YUxKfGC+4sqc05sRI/8y6UPmdDPHrEQQGhY+vFDt8Z/nnyfiE7fsFP5S60R9qg0INqLQHvYiTmlq49QWhKtrpoI+sPeOlbHmuw3hG9mE9/J5Pq9qCkVbL1K+wj5kCOczQU0eN/v+eGtzQfIgoahiJ39G32tYykKoXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PH0PR02MB7415.namprd02.prod.outlook.com (2603:10b6:510:a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:13:22 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 14:13:22 +0000
Message-ID: <ea1b9ce5-2e47-4458-aafb-b82a2355571d@nutanix.com>
Date: Fri, 18 Dec 2026 14:13:16 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/27] hw/gpio/pca9552.c: remove has_led_support from
 PCA95xxClass
To: Emmanuel Blot <emmanuel.blot@free.fr>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-13-mark.caveayland@nutanix.com>
 <reevu.1796840255.534846000.40792.22@free.fr>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <reevu.1796840255.534846000.40792.22@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0037.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:34b::12) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PH0PR02MB7415:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b5cab95-4ad1-4fbd-0d8b-08df5d1112df
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|56012099006|18002099003|22082099003|261021121427099003|261102123227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: KsxZc4TKDMFcgKeRMBrBwi9m6bec0CCM983+StAfHVWpK8BqAvkgWlUzGYVfUjbfoNOdhHmYle1uk+E5DKDvyQYCrevTfAw3RiQD/0N+/mUgPNmUmGrAJhuAIahtklKNbFQYox4CT6Xu90xa1iEueijhMrA+mXmIx6HLz7CbSVgwH5YVrKFj0oSKMG2iYU6MVqtJQAI+QjrZWuIyHCD9G/qCZFiNnIn4k3PBxflD+nZSZGrf4mRQPwSNxVXTgEVCMd5CAE67Juzq3aFb8wfK9bk8PCk8SXx04A2sFTrxMC/WTloGMNFlUlY5B8YOnUbedPp77IVfwmZgLKJfu6TYOPbkAq0W+gVV38JlltYN8sE9ga8Z38pzg2/z0jTvjbijTNECH07vw3HHwwkZAMZ5JBLP9ANx7qhl9Xx5c/e62ed4Q7Hjs8gSN2GCNQI/Q+NqY5guFxnJOMKhnnvd5nArAIHC0NCfpqpqqema44RbSXx6datB/4strqAXg+auUGoBid+YCs27yFdThoI4aUQp8jRThfeLDwS4M6ckOTd8i/KeXC44IhbNz6l902zGGweK56nxSLD38K5QLriBAnIrRsGc5S3iJu47vhhbTGCc9fSyqKJo8zf4SOliQrS9Vu6ZMcqe1WvIWPUuWanvrxCYShgKPxsUbPKXmC/CEFxvLOB/z6nS0HvZXaFHDJ21AENShwfnRy0FWrXbIO6A9peOq40L+wV46FWd21BR10gZWFQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(56012099006)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ujlod1dxSkdITEhrYVNFK3ZxS1ZISzM5SElkK0hOaDZvOW82ckxBTG9zaXdT?=
 =?utf-8?B?NXRkRlh4amVBS0I2RzI5bnRTL291QXBZS3VyUDhlNzdFU2lQbTdUUld4OHoz?=
 =?utf-8?B?ZnZyemkyaTlRckdDanU3QXBsZXQ3TDVySERZOE83MGhmTUdUQTZibVpLVWJl?=
 =?utf-8?B?TlUvY3luK1hLbExEKzNEbUxKZXR5ZndRMXprbEVPdEtMMU0xZG0vdndRbEhi?=
 =?utf-8?B?VlNjcndCT3RMZDRITUF0RDB2aXE4SFRwb1pHMEprSDk2UVdIS0EzOGNrQW9x?=
 =?utf-8?B?OE1xUGNtc1doYkdMLy9PRTBxdHNrR0FGenFVSU1pb3NnU2ZYbSt4cVJTZVE2?=
 =?utf-8?B?dWxkMWowNC9sNCs2MWdYM2cwcVZSa3dVeWhCSkFVTzFCUmtHdXdsRWFqYk5X?=
 =?utf-8?B?L09qWWZwMUhzVklHQ1BpcHd6aDgrdEpGNUUzNm5wd2p6S0VySlNvT1duY2dE?=
 =?utf-8?B?eEluc29waklDODdLNHZXank4cEtCSndKWjJEM2VZdVJ1cXFjeDdqNHU2eE8v?=
 =?utf-8?B?czlCR3Jqc2NxTnFsUVArSkFDNXdpYmwrNEtiUzlscHk2c3R4VWZqOFBEL3ph?=
 =?utf-8?B?WEsyZ3VXRHkwbmd6OWpqM0tEMkhsRVBzREY3KzZaa2h2WTdUYWpHOEJxZnJz?=
 =?utf-8?B?VWZENWQyQk1sSXZUVEJBT3d3OFIzNWI1Rkt4WUIwV1FJc05XS2RiU2krQS9k?=
 =?utf-8?B?eGcxVXVZVzdFYm9XdjlJamVMb2pSbjVtejJQOW03U1pjN1JGNzhvMHRoc0hn?=
 =?utf-8?B?ampNVzkrWStieG13bC80Rjh2UEFqZzBxRFlVVGpUNjFlUmdrYTVSVFU3M2gv?=
 =?utf-8?B?MExkQVBCa1laMmUyejRNMW54dHVpeW9xYTlQZUtTSlY0UzFDYUZjMGJHdkVY?=
 =?utf-8?B?bjIreFEwbzUwSUx1UXgyY2ZGOEJMNkdoYkNaaURadWNTYlVuNkxkMlhXWmI2?=
 =?utf-8?B?Rm1jZGZrbnc3RVFVOUVsKzFLSCtJbi90ajlPSUNUcnpJcWd5L0M1N01uRXRI?=
 =?utf-8?B?VW1ZQVMwcDlJYUFtZVYyWDJGc1lLU0RDTFFUYi9md25PL0Q0RnB5VmVXV0lq?=
 =?utf-8?B?aVZ3S1NkRlU5L1hHNVB2ckJmWkhyQ2p4R3lWZEdCUldrRnpNRWFCVk5nVzRD?=
 =?utf-8?B?bGk2UGVhYnVyK0JVaHovRktZdmExTkVXTkNrYjM0ZmJEaFJHbHAyMFpPb1Q4?=
 =?utf-8?B?RFd0Ky9ENkU3YTYweWNoTVN1eDI2dy8xRkkzQk1WZlV6VUJTVjdCcWs0Undv?=
 =?utf-8?B?S2VHbzJRM21VYllCL0hibk91TWRXaVJvTmZPWXZKUXVrNmlYUzY3SGF5YUYy?=
 =?utf-8?B?c2VSUGpYejJYQUIrenRIVmNoR3BURnlyeHF5SkRtTVFKdUF5enVPRURURlZQ?=
 =?utf-8?B?dFkyQ005eTVpYktNRjFtb2c0UEZOM0Y1T1E2SUl5cXcwdUd0eVpaOHpXZE9q?=
 =?utf-8?B?S1ZBYWlaQTdTOFZHY2ZBZjFCdTNENjJvZDlWbFBmSzF5YVV0RlFTYW1RbWZI?=
 =?utf-8?B?TWlqSHZSUWhPRWVaTmpGVVVUTGswR2hlejY5NlN1TEVDRStvYnBlb0E5SEVm?=
 =?utf-8?B?K0pxcjNibGdqQngxTmpBMm5DN2ZzN3lZR2RRK3V1UXExVWFKbGluR0FrWHlG?=
 =?utf-8?B?YlQ3c3RHN1BNbGJXTFY2aG9PbGx3M3prL1ZsaWxkamRPM3JqZ1c1SFMrdG1O?=
 =?utf-8?B?bFNGdEZnd1BYRDYxUTJpVFgydVlWdklJTE5kWlBUWVM5QjFURzhDMDA4Qmd1?=
 =?utf-8?B?ZEZNMlBDaHVFZmp5ejdvQ3B6NE1TN0ZJN0tLMU9KaVlaWmgvRnVQZWFTVVZR?=
 =?utf-8?B?ZEFVWHB1TWtWbm4zR1BMMmtOUUhZclB2WWhqZ2ZyNzRLUjBNZWxBaWhNWVBD?=
 =?utf-8?B?aS94QTJMNVRTM0R3bVVLbjIyTk1lSnJFdUJRWXp6LzU2ekhjeDRyM1NQbVB3?=
 =?utf-8?B?QmFua1pDdENzYWUxVTVhSytGd3lWRE8wYldLYTE4NERqSUpIa2VDa1RPL285?=
 =?utf-8?B?L2Z2UW1yUXg1dDZyQUlHQVBrdjJaWVVqNi91Q05HVnVpU1d0V2JHdHVqU3BZ?=
 =?utf-8?B?T01ZcjhxbEVNZjZiOU5VdzZ6TC9xcnNMeWVDM1h4Nk1oSitPMHFmY01YY1c3?=
 =?utf-8?B?WU9oakMyMTAvZG1aVzYvRXE3dVJ1Mk4wNEwzY29DQVFvUUFSNVdNU0V0dm5y?=
 =?utf-8?B?Z0ExTGF4UWZoRkJTMDYwcEJLTllBN09va3hqSWRxTkUyRzJSdmJNc00vT012?=
 =?utf-8?B?eDlKUmd6Y01laDFTelNrU3BvN3hzRGIzR2FoWDB4ZzVTTXd0QS9ENmJ0anVB?=
 =?utf-8?B?OVRLMTVWaW4wcEpDQUpZcVNLRUJWRWpUWkNXMDZmd3MxTnUrQlJ6OXBBTUtY?=
 =?utf-8?Q?3M/ldRjC9L4WyLc4=3D?=
X-Exchange-RoutingPolicyChecked: Pd7g5v1gvBAOepFcO3N6ZiiP4Esbs0yE+VKmfpaLfxAaIjyLXiJEM0pgYpOy0krOd45Dvm+EMiywwbZOK6mE76dDhLWp7tEI6E1fKO1fjDf5odkh2N8b5y4AaiOQHJrqCWhfX+AX7EszyAXf2OEP+4gF+x92VhbUkzpXFRXFLL2laQEpiMUckMMDBids8xAlLRKI/YK3h/NLw05yXMSkxlAVQI9I6BS3ZoT4+TvU6znPK+4YZG3f8WWo/W9G7FqL6Nzaej7BB5tzadowzQ827mkUoL0dSwZFyEqeByDuETgfUChiSDfGnjxUenj4zlfUKYDISZfu6VqGKxODAE7eDw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b5cab95-4ad1-4fbd-0d8b-08df5d1112df
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:13:22.4236 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2GPLR+Yj5nqoTHtFpTplZf1TDF8FUPUP7oMANA+XkjHtSk+UvyZQn93n5QL5AS/wMnZez98isd98Ms4LRp/HW4r5QV68/c3ocAGr597oLCg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR02MB7415
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX0D6iPQ962AVh
 mEzwQZK1SGhmG31qH22J4VqrU/pZbriKfrF6z5nlbAAwyiXX6PtuRQThVeFQ1Lf3EmLKi0oTwIh
 P3CL5Cg/eSR6zgVgRnwWuisBEkM0wsG/BTF5THRmt70gv7NInwpLOxX2HRM8FZT0HQuo+EE8X8v
 b5gjCIwM2RLXIu9ZApwoKs0yiBOUTBjgS8U/abEYIvs3rKx1Q2hWzOygYcny/+BKzBpDFceiysl
 4mxhqkOA5v2juFjWnXeRQZ9t2LpsUgvCc7ma6gwwbPTZhfCqd7cGADCA90dtCZqivRSD12E2kYW
 lC4YsVJOlqu8qQwEE697GO2jDFEThzUVdSXkeaorY0v53xO9A1nQaZiY22qolMbUYzQBtVg2HOw
 DiNzj5krKR16/RAZy5YQ+CXZ5s49E8KkFoFR8632Apu2kN9KtJZfMKcS1/jcZx7COb51ccWnNeC
 LtQIxSwGQQxXrE2X20w==
X-Proofpoint-GUID: MzZBevhllxdwiqurkMBvPrJNVshPKeT2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX5BrRYAhuo6Ki
 vNdFl9fKLk8GkYeVYir/Cm4MJj7DFE21p1P6xIwgA/w4yrU/vXW95JagLqjGNBfiVnkHlAO2q8M
 21TMNADKGlaP8IYED3/jIOa8tgTX0s8=
X-Authority-Analysis: v=2.4 cv=PugG/AM3 c=1 sm=1 tr=0 ts=6b253f84 cx=c_pps
 a=DYlabceQTmKUulxxkwl8KA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=7m4TfivcrBxVka7FZ7EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: MzZBevhllxdwiqurkMBvPrJNVshPKeT2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 18:17, Emmanuel Blot wrote:

> On Tue, 8 Dec 2026 17:00:09 +0000, Mark Cave-Ayland wrote:
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> 
> nit: maybe add to the commit message body that has_led_support has been
> replaced and is no longer used?
I've updated this for v2.


ATB,

Mark.


