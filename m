Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE898606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=w19cXuXc;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=kFIFnSX2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd98k-0005Cy-1k; Mon, 14 Dec 2026 11:43:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd98h-0005Ca-Vq
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:43:04 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xd98c-0008BP-N6
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:43:02 -0500
Received: from pps.filterd (m0127840.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGDIQT3293002; Mon, 14 Dec 2026 08:42:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=FSz7SuW3EbElBrzj4+wOusZ1tN7tsXQeDglQFnmY6
 X8=; b=w19cXuXcOM1E/sXxxzRW1/Odq+Z2B9t81gIU0n3lpHD0s90fkOjTBfUWX
 m5W79r4jVPIIQC/78EhQzBnNl+bs6OwzgrFEr/lpJckDRLLbJw2fMDgFAEIJmxX3
 rwypIinp5+lgzviSyEBcPSv83UZ9Z799J8O0Lop5iw3rZtMXA4lXu2x4CTppWR69
 tc2ZKKTSIAHkZuFDANQckfCElotuTaLeWvwYWcmSaf/knERZtmNRSRjcSjAKpYJA
 dajxc77O7QCPdilsbBSQO6YDj0vhWtsTkJmpMqjKuoCYZ9U1lCJbClAEjwG/AWju
 /7RYwBfRR3e6kwBoQqmi3TehalrzA==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020097.outbound.protection.outlook.com [52.101.56.97])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jh3fv3yvb-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 14 Dec 2026 08:42:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RyOvNZfqVjrbaY+Ps7eUIDz4moOUgOrulSWg7TO9eEgKDrBZ6Z2pnI1KOLNEuvNOD0pbu7MM5uRFYdz1DgGJGt2cgFU6xKiZHuIP61twE5RVrC4uWsJfivcBWuZsnXIrz2B2fuYhJl5Yp02GMH/26gn7fQcYAixLnsJd+nWDLQKn11au2aOKNccjAhEynkcInQyalc3PDl9OCw2oQymSt2alcGHg5WZYBJWBdht0IoybjETLPHMpvOJ2vy+2qlO4AxgNUPKLTFwL/voMy39mTg59A45/aId2Trqpe+hBxkWhAFkmIjGuswwAOYZY6N+wXku6I61Qrc7d5uya9AwSrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FSz7SuW3EbElBrzj4+wOusZ1tN7tsXQeDglQFnmY6X8=;
 b=hIQN8b+e058qf6kBl958Gw0q6If83t7znb0Gn+gvdNRvMepeKbqhygd4llfZdImZGXkK0/gV/TNlymc7Ed6X09H+f3tH2HXPE7nDOb7J4dv/wC19SbYSNRCsV6Gj7wgRK27A/o4c9bovzWwcn7DWAdKpc5HbbiQHVQLfrPvNiY3xoOO+FQus6Uuxyet3RXwfvaK5Fmch6xBcL/XDS6kPmTqbLv+2pUuRWe346floyL2CtffhvIaOLxKnC9mjWabiSOTD+e92e+V971eUEab2L8rxwmYJZyPoJaHg++N+eExaSXOT9xGO2lVhkTL8VYMgl2nmX2ftiRwzw61y1vK2/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FSz7SuW3EbElBrzj4+wOusZ1tN7tsXQeDglQFnmY6X8=;
 b=kFIFnSX26xE729vpCnwMvjjGEFvd3wo9EACa6V+RZRDSvulVQ5NR/4PcDUfhBREW29JVB0sb63/FPjrVOVKS1fIaAJYU6CrKsdI9UJCzpT8NhBHer+OBCs4DWxhH+l6Jp3tswCniIsgnyR2zukZbADps12I1D2nVBQss8HmlEK72oc2zsAWVWW5J/Vkxf+Xfz/XUsjseBY5STp38/TWvJaHmuBFyp/MteVxxhnNP9ufBW+0hMGj/64bcSvnfL6HrdGKGahFBmZSMoH4DDYmDXtdwNmObNu9frFJwnlJ6ynYPoJz5loMuC0ZA8VTJh/SPApwG3JAviGMOOtW/s9uEGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from MW4PR02MB7153.namprd02.prod.outlook.com (2603:10b6:303:65::11)
 by SA6PR02MB10502.namprd02.prod.outlook.com (2603:10b6:806:406::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 16:42:48 +0000
Received: from MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd]) by MW4PR02MB7153.namprd02.prod.outlook.com
 ([fe80::2d8:c73a:b2f9:f1dd%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:42:48 +0000
Message-ID: <63459e57-e7b9-454c-9a83-74528ba37dd6@nutanix.com>
Date: Mon, 14 Dec 2026 16:42:44 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 5/8] vfio/pci: Rename capability functions
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214072545.3299178-1-clg@redhat.com>
 <20261214072545.3299178-6-clg@redhat.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <20261214072545.3299178-6-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO2P123CA0086.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:138::19) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR02MB7153:EE_|SA6PR02MB10502:EE_
X-MS-Office365-Filtering-Correlation-Id: abb58ed1-0578-44c8-1e7d-08df5a014908
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|56012099006|4143699003|6133799003|22082099003|18002099003|261102123227099003|261026121527099003|261021121427099003|261009223027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: HZ5CjwClLDIh3+JHCssm/2VwVadFpT5/z283XBvclexZjjs1tOslFqhCWeEdZXqrTTPA3BD58X2d6vonv9cJbx4vTO/YycT59acZHIgzvclQ47goZu/0Je6qGZNGEqd2dE/TA+ib9ITFNdMjpbnSFVbqevObpqwPXqI3sQ3fWt+p5YX1DqPNHK4gZ+WS6IwNjZvi6pJ4tQUoQh/6m+Ppy5iTpVk4AzSy4z2ZclQD80+1GuhomQEqoh3c8w9/pJzWo0/NenAMm70XrahK11jZW5u9qy3jidQblcOsaCpjMGQMumRJNY/f5F8pGGNOAAetU44yOK2JAJ8ZyRlZUY+PrVFZnLR59izlwzkRj0YTCJlKFmWjHoVAJwoaRxb0sTNvq/zZRZTPiPTBgRHlKAOSYS+1lkgVlvEyQ21FjyzoekbgTpirSdeJdj1BFR4KiVuow7olbhoOQRaYLUgjZUzjORYG81SO34xWdUtcZcO5R2SUEdFd9RIJXuyg1/Gov00ASRi6AO2o4Utsik/XsSp619AOOXz0hCSod3uEcSwv3IXIQ0Rg5xlDf2CvjqtFej9bNdPU7rwfSnQSWaTLNrl8yiaQzwDHeOfXu2CrLd6tFDZI7quGDqQiTMW1k8NrIFZb7FZhckaJaeC8Koe74+4dCb+iy4T+lYkylIyUv8k6gW8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR02MB7153.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S0ViVk04N0ZvRzhTdGl0WndFZ0E0MDBvYzJPR290aHdSVnJMd09SQyt5MnJ3?=
 =?utf-8?B?SlFEcnplVkE1bWM0RkVuRE4zTGhlc05scTVPbHk4ZmZxVFI3aE02ZkRZU2JU?=
 =?utf-8?B?azRxUkgzM3hNS0hlZmtrdG9tUG16NFRqQ3B2YnhNNUNMNzNubVpURzNrTitV?=
 =?utf-8?B?cDh3UHFUbXlRbmJQQUtpNDNHS3ZHM2N6cTRYYys0ZGRzQXk4ZUJBVyt4cUFT?=
 =?utf-8?B?Z0RONjEwY2kwK2FOZExXbFBhZzhqS1ExeUszZmlxbUFVRnJiQUFDOWN3b2c1?=
 =?utf-8?B?dlFLQzIvbytlWkY0ZkQxL3o1WEdiTUw0RUU4M0p5Q2lkbS91a2N0eTJpUnp6?=
 =?utf-8?B?S29wYXNqaWVXSnEvWExSbFNSYnk0RUdBRVBOL0diMUx5T0pLMEhPRmZCdjZv?=
 =?utf-8?B?Tzh6elExRVNjSjJIUit4R3hHcEx1RlBSMmJEN0w1V0huUE1ESzhhTU1JUEpn?=
 =?utf-8?B?TDN5UlIyejhxR1YwRWRLUzdsMm8rSlFCcDE0dG51aUhZcFRQZVhMdWRGbkRC?=
 =?utf-8?B?YnlncWN6c0tsTFlaclN1eGpiNmQrdWt6Vk9wekw2RFM2YXdRSTc1OFpUSVRi?=
 =?utf-8?B?cGFmMi9lM1h4UlZSSTVldWdDaGtPeDFoVklZaEd5WUEzVC9OdGVpZkl3SHZ4?=
 =?utf-8?B?ZGgvSldhTW1vOXR6YTBMVkpTRDFwbFJvRTNjQklwdnkxc1p0T1FkZWUrUkJh?=
 =?utf-8?B?WllWRUxzNm5wOGtDdmd2b00rcmQreitUVlFFckNOZjFFMW1TdllPWVhlZE9F?=
 =?utf-8?B?dlVicTRhZ3JZVzk1TG0yeDlkRllXZXk0ZCtnZHdkV3Z3Zk0yeDVXczNaamZC?=
 =?utf-8?B?QlR2cWtIWCtlN2JxSFNJeVFmMGhEVlozaXhWcEt6eEYwMWtPdy9ZZ0trSmpW?=
 =?utf-8?B?alZPeGNLWnVQVjhQV3NkWXNMV0RFQWRmaDlhQk5UZlorS1hrMXdoWm1xcUdz?=
 =?utf-8?B?eDRYQUZPaEphQVJJKysycmd2V3pDYUVOalZoQjEwcnhFSm5zQU1KMlFhZzJw?=
 =?utf-8?B?MkM1WnEydC94TUFmVGpiUW1Wc241UzN2SkVqM1phaWpGT0FvWkVZWFFod1RF?=
 =?utf-8?B?NnNkS3hjL1JPVm1RWnZWcStya1lDKzRlVVAzeTkzeUVlSkhNNTZkSGRLT1Bq?=
 =?utf-8?B?M0dhVUN2emg4MFk2VkZnY1pxUGpSVHRxT2FVVlQvZ2dBa3NJcVNBMkhhYXNF?=
 =?utf-8?B?djRpWXJRbFh5Q2duR0trajJQZnh6K0dnVnRZRU1mYUVOeXBsZ1NRbmQwL2I5?=
 =?utf-8?B?ell1dG5ibU5DckcwcGg2b25oSW0yRVdlUkh1ejdsQnhpbkQ1VFRrWm9sOEpL?=
 =?utf-8?B?WTlTL0t2TTNDMW9oK0orZFpVbUJMM2wxNkkwa2t2RlNabnBUMjNDK0dqcG55?=
 =?utf-8?B?d29IeUxXdG5YTzRBYWQ2aW5tMStMT3RxbTNmSUR4UTV4S1g4eXdZYVVyNU5Y?=
 =?utf-8?B?TWxzU0NtVWREV3ZRR2hOcGVHVS9KaDkwUFFVWkt3TWFLRkZYaytoQ0owc1FS?=
 =?utf-8?B?ellNa3R6SU0xL3U0VGM4WWRQdm95ZzFYUE52Z2Z6cGJIdVhxbG0xVUN0L0Mx?=
 =?utf-8?B?V0xuaTg5YW40aEFXR1kxb1VOc3NUaFRSZ0VrV01PVzNNc2lMditZeVRYMVI2?=
 =?utf-8?B?bEMwWkxHMmFWRmovcnpWWjF2MlpDOG55YmMyc0drRVNqb1BtUEZaNklPQWRy?=
 =?utf-8?B?T2JGTDdESllLV0g0QmFjODRKYVBMTEtaK1oybFRLSTBnaDRUckhGMGNpQWQx?=
 =?utf-8?B?ODd6eEZYRDZKeXJ0ZE1JRHRHdTBXV3FGQ2UzWGZ0WURHMHpvYmFtVzdhcXll?=
 =?utf-8?B?U0VhMFdJSVRjZUpVLzlDemlCclZjSEk1YjVSU05RM01pdzViWmduWGFsK1lm?=
 =?utf-8?B?K3IxZ1MxaWFyZWdhMlc1QkJudFlsRmVra2NZQ1dJcUwwOEVmRkRlQThPS0NN?=
 =?utf-8?B?bS9DNzhDM3NKeGhxL0FkMFh5ZklkOFN1Z2lOcG5wbjl2WDA3VzRIczFoR3Fp?=
 =?utf-8?B?Z1JjZC9yd1ZmU0RMV2RMK3FSTW5PTjZobzFpZ2JVcnFPV3BSK1VoMUp5RUxL?=
 =?utf-8?B?Rlc2dDJFZzViTXh1Y3dTL29rRVJFK243WkZYanc5T0xmNElBR3NMNlpiVEhy?=
 =?utf-8?B?K09UY0xxMlhhTjQ2SjZ5dytTWVBEL1pRS1FicUNNZS9mM1VIWngva1ppQ1ZD?=
 =?utf-8?B?bU9pK1UrY2UzYTdsS2tnWWFkZWxaVW9uSldsOWVhc1dWdFMxYlRQY1dDYnhV?=
 =?utf-8?B?QWlhcGdObzR6MUhNcGhidFNlbERlYWx5QkxleVZxMGc5UGdFQ2hua25tNElR?=
 =?utf-8?B?OHNtMUk4Zzlpbm9LTjJzS0RzUFNjQ2VHVzNzRVlCUDZ6S051a0FHd1dOcU9R?=
 =?utf-8?Q?/jDDKBSz0HBKoplE=3D?=
X-Exchange-RoutingPolicyChecked: CdPAaicrhV3Teh9+qLyQPxxdHeEq5E9YTyd4hSHXcUmUERs2fkY1gQwXeopX3FVUv9r49Rj0W+TG4gOjtAuVyhNQ2Yn71BpDavWpR/sP1RfN4QrQd19i21mnF/4PeRkK+ycIFK+mzIgQYpY2z2T852RC7gxo5085ZCXUh6/ULLIqCBICDs8HeNyqiwGQhzfd5zwsmy+NSl5Lu+VszqLasgS1fdHNSDSqWO/3jTzML2fscsdat/zENGgbLFi4bKcjqR4TGHaxaXB3jd29FcSwzg/euSf046H3a2XMqHBq247IHAyyoHSt5TiMsE6oBZNtoNj4cWO7/1ylO2SwhHxCpw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: abb58ed1-0578-44c8-1e7d-08df5a014908
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:42:48.3358 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BC2j/3xdjQZm6he0lu4797UIGV+a8LjQoFim3X2aXaY0Q6ApQw9eIZKBLesGSELAbSDkQtMfCPrbo+DFDxQoVqb+QD8ktVpj9MoEFuMDebw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR02MB10502
X-Proofpoint-ORIG-GUID: FSrevIKfXgzxWCOvTqy38IDKs2mhDkN5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfX+gtE6U1xzvk9
 /XTKDul3fbMd7LQSevxXFjqr0BbCok0mmWcc4raQlGDnDBf2jrrfibekS4VgvcXrpF72d0Acjo7
 iiSOUEpJh/HUFbOm/NJlT6Zb90LJZtvRsKpBgrhXuRg6F7dMmliJepvYvxvxtvZ7rEsRbaFPVCT
 QQkXAwUxsCXw0cN0p39lCSCX/BIST/C3PV/VOPZpt6+YwRB9dmOn6ZQXjkisXJTbAYWyfckuYHb
 sjFWTjKdFB9sdXhjQYVEhIJ0rrIaOu71vZHr6tfJRZ35LBNjwMGF9mEsuKfxqnV51zTW4IbT5bh
 0RQLGf3QMkD1eLhrCuPTK+Zf9SWtKR+Tc+E0E3dEWGJr3wTX2Romw0YTWoooCPDxE6aK2qNKfL5
 UtMKijmhzeMWXoxSw01JawxFDSX/JM0hkeVu6ZDYqjxSWLae1NkjoIoiMerd5o7icfW4Uj+ixV9
 nQqvQgAmBo+WLPMYPRg==
X-Authority-Analysis: v=2.4 cv=IL6XmQvG c=1 sm=1 tr=0 ts=6b201c90 cx=c_pps
 a=ydgU9ZzZ8ygNmgwE1kSFDg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=_-M8LpHI31CeLmyZm6wg:22
 a=20KFwNOVAAAA:8 a=64Cc0HZtAAAA:8 a=IY5FmzcI-oBYMlvvnA4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NiBTYWx0ZWRfXw5pjsxPd5IEL
 cTF/1lqNhAmF7zS6BLn7C+yF5lDrsrALdI7/vEf192fe/+EY1CHw2cxFuLA2Ry54iD5LdXR0pKs
 QqALDADf9udI0sF6POtCRwz+iwT+VrI=
X-Proofpoint-GUID: FSrevIKfXgzxWCOvTqy38IDKs2mhDkN5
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

>    vfio_add_emulated_word      -> vfio_pci_cap_add_emulated_word
>    vfio_add_emulated_long      -> vfio_pci_cap_add_emulated_long
>    vfio_pci_disable_rp_atomics -> vfio_pci_cap_disable_rp_atomics
> 
> No functional change.
> 
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.h      | 10 +++++-----
>   hw/vfio/pci-caps.c | 32 ++++++++++++++++----------------
>   hw/vfio/pci.c      | 12 ++++++------
>   3 files changed, 27 insertions(+), 27 deletions(-)
> 
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index f4ce0e8c3367..774a6fe63453 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -263,11 +263,11 @@ void vfio_pci_bars_exit(VFIOPCIDevice *vdev);
>   void vfio_sub_page_bar_update_mappings(VFIOPCIDevice *vdev);
>   
>   /* Capabilities */
> -void vfio_add_emulated_word(VFIOPCIDevice *vdev, int pos,
> -                            uint16_t val, uint16_t mask);
> -void vfio_add_emulated_long(VFIOPCIDevice *vdev, int pos,
> -                            uint32_t val, uint32_t mask);
> -void vfio_pci_disable_rp_atomics(VFIOPCIDevice *vdev);
> +void vfio_pci_cap_add_emulated_word(VFIOPCIDevice *vdev, int pos,
> +                                    uint16_t val, uint16_t mask);
> +void vfio_pci_cap_add_emulated_long(VFIOPCIDevice *vdev, int pos,
> +                                    uint32_t val, uint32_t mask);
> +void vfio_pci_cap_disable_rp_atomics(VFIOPCIDevice *vdev);
>   bool vfio_pci_add_capabilities(VFIOPCIDevice *vdev, Error **errp);
>   
>   /* Quirks */
> diff --git a/hw/vfio/pci-caps.c b/hw/vfio/pci-caps.c
> index 6c4fb8db4209..df0759d38b22 100644
> --- a/hw/vfio/pci-caps.c
> +++ b/hw/vfio/pci-caps.c
> @@ -59,7 +59,7 @@ static void vfio_set_word_bits(uint8_t *buf, uint16_t val, uint16_t mask)
>       pci_set_word(buf, (pci_get_word(buf) & ~mask) | val);
>   }
>   
> -void vfio_add_emulated_word(VFIOPCIDevice *vdev, int pos,
> +void vfio_pci_cap_add_emulated_word(VFIOPCIDevice *vdev, int pos,
>                               uint16_t val, uint16_t mask)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
> @@ -74,7 +74,7 @@ static void vfio_set_long_bits(uint8_t *buf, uint32_t val, uint32_t mask)
>       pci_set_long(buf, (pci_get_long(buf) & ~mask) | val);
>   }
>   
> -void vfio_add_emulated_long(VFIOPCIDevice *vdev, int pos,
> +void vfio_pci_cap_add_emulated_long(VFIOPCIDevice *vdev, int pos,
>                               uint32_t val, uint32_t mask)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
> @@ -148,7 +148,7 @@ static void vfio_pci_enable_rp_atomics(VFIOPCIDevice *vdev)
>       vdev->clear_parent_atomics_on_exit = true;
>   }
>   
> -void vfio_pci_disable_rp_atomics(VFIOPCIDevice *vdev)
> +void vfio_pci_cap_disable_rp_atomics(VFIOPCIDevice *vdev)
>   {
>       PCIDevice *pdev = PCI_DEVICE(vdev);
>   
> @@ -220,15 +220,15 @@ static bool vfio_setup_pcie_cap(VFIOPCIDevice *vdev, int pos, uint8_t size,
>            * Endpoints, which changes the type and clears the LNK & LNK2 fields.
>            */
>           if (type == PCI_EXP_TYPE_ENDPOINT) {
> -            vfio_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
> +            vfio_pci_cap_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
>                                      PCI_EXP_TYPE_RC_END << 4,
>                                      PCI_EXP_FLAGS_TYPE);
>   
>               /* Link Capabilities, Status, and Control goes away */
>               if (size > PCI_EXP_LNKCTL) {
> -                vfio_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP, 0, ~0);
> -                vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL, 0, ~0);
> -                vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKSTA, 0, ~0);
> +                vfio_pci_cap_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP, 0, ~0);
> +                vfio_pci_cap_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL, 0, ~0);
> +                vfio_pci_cap_add_emulated_word(vdev, pos + PCI_EXP_LNKSTA, 0, ~0);
>   
>   #ifndef PCI_EXP_LNKCAP2
>   #define PCI_EXP_LNKCAP2 44
> @@ -238,9 +238,9 @@ static bool vfio_setup_pcie_cap(VFIOPCIDevice *vdev, int pos, uint8_t size,
>   #endif
>                   /* Link 2 Capabilities, Status, and Control goes away */
>                   if (size > PCI_EXP_LNKCAP2) {
> -                    vfio_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP2, 0, ~0);
> -                    vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL2, 0, ~0);
> -                    vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKSTA2, 0, ~0);
> +                    vfio_pci_cap_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP2, 0, ~0);
> +                    vfio_pci_cap_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL2, 0, ~0);
> +                    vfio_pci_cap_add_emulated_word(vdev, pos + PCI_EXP_LNKSTA2, 0, ~0);
>                   }
>               }
>   
> @@ -258,13 +258,13 @@ static bool vfio_setup_pcie_cap(VFIOPCIDevice *vdev, int pos, uint8_t size,
>            * These devices don't support LNK/LNK2 capabilities, so make them up.
>            */
>           if (type == PCI_EXP_TYPE_RC_END) {
> -            vfio_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
> +            vfio_pci_cap_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
>                                      PCI_EXP_TYPE_ENDPOINT << 4,
>                                      PCI_EXP_FLAGS_TYPE);
> -            vfio_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP,
> +            vfio_pci_cap_add_emulated_long(vdev, pos + PCI_EXP_LNKCAP,
>                              QEMU_PCI_EXP_LNKCAP_MLW(QEMU_PCI_EXP_LNK_X1) |
>                              QEMU_PCI_EXP_LNKCAP_MLS(QEMU_PCI_EXP_LNK_2_5GT), ~0);
> -            vfio_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL, 0, ~0);
> +            vfio_pci_cap_add_emulated_word(vdev, pos + PCI_EXP_LNKCTL, 0, ~0);
>           }
>   
>           vfio_pci_enable_rp_atomics(vdev);
> @@ -278,7 +278,7 @@ static bool vfio_setup_pcie_cap(VFIOPCIDevice *vdev, int pos, uint8_t size,
>        * config space.
>        */
>       if ((flags & PCI_EXP_FLAGS_VERS) == 0) {
> -        vfio_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
> +        vfio_pci_cap_add_emulated_word(vdev, pos + PCI_CAP_FLAGS,
>                                  1, PCI_EXP_FLAGS_VERS);
>       }
>   
> @@ -476,8 +476,8 @@ static int vfio_setup_rebar_ecap(VFIOPCIDevice *vdev, uint16_t pos)
>            * BAR size.  A write of an unsupported value is undefined, therefore
>            * the register field is essentially RO.
>            */
> -        vfio_add_emulated_long(vdev, pos + PCI_REBAR_CAP + (i * 8), cap, ~0);
> -        vfio_add_emulated_long(vdev, pos + PCI_REBAR_CTRL + (i * 8), ctrl, ~0);
> +        vfio_pci_cap_add_emulated_long(vdev, pos + PCI_REBAR_CAP + (i * 8), cap, ~0);
> +        vfio_pci_cap_add_emulated_long(vdev, pos + PCI_REBAR_CTRL + (i * 8), ctrl, ~0);
>       }
>   
>       return 0;
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index bffc93c77a4e..6728b5e017fb 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -1158,7 +1158,7 @@ bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp)
>               error_setg(errp, "invalid PCI vendor ID provided");
>               return false;
>           }
> -        vfio_add_emulated_word(vdev, PCI_VENDOR_ID, vdev->vendor_id, ~0);
> +        vfio_pci_cap_add_emulated_word(vdev, PCI_VENDOR_ID, vdev->vendor_id, ~0);
>           trace_vfio_pci_emulated_vendor_id(vbasedev->name, vdev->vendor_id);
>       } else {
>           vdev->vendor_id = pci_get_word(pdev->config + PCI_VENDOR_ID);
> @@ -1169,7 +1169,7 @@ bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp)
>               error_setg(errp, "invalid PCI device ID provided");
>               return false;
>           }
> -        vfio_add_emulated_word(vdev, PCI_DEVICE_ID, vdev->device_id, ~0);
> +        vfio_pci_cap_add_emulated_word(vdev, PCI_DEVICE_ID, vdev->device_id, ~0);
>           trace_vfio_pci_emulated_device_id(vbasedev->name, vdev->device_id);
>       } else {
>           vdev->device_id = pci_get_word(pdev->config + PCI_DEVICE_ID);
> @@ -1180,7 +1180,7 @@ bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp)
>               error_setg(errp, "invalid PCI subsystem vendor ID provided");
>               return false;
>           }
> -        vfio_add_emulated_word(vdev, PCI_SUBSYSTEM_VENDOR_ID,
> +        vfio_pci_cap_add_emulated_word(vdev, PCI_SUBSYSTEM_VENDOR_ID,
>                                  vdev->sub_vendor_id, ~0);
>           trace_vfio_pci_emulated_sub_vendor_id(vbasedev->name,
>                                                 vdev->sub_vendor_id);
> @@ -1191,7 +1191,7 @@ bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp)
>               error_setg(errp, "invalid PCI subsystem device ID provided");
>               return false;
>           }
> -        vfio_add_emulated_word(vdev, PCI_SUBSYSTEM_ID, vdev->sub_device_id, ~0);
> +        vfio_pci_cap_add_emulated_word(vdev, PCI_SUBSYSTEM_ID, vdev->sub_device_id, ~0);
>           trace_vfio_pci_emulated_sub_device_id(vbasedev->name,
>                                                 vdev->sub_device_id);
>       }
> @@ -1206,7 +1206,7 @@ bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp)
>               return false;
>           }
>           /* Higher 24 bits of PCI_CLASS_REVISION are class code */
> -        vfio_add_emulated_long(vdev, PCI_CLASS_REVISION,
> +        vfio_pci_cap_add_emulated_long(vdev, PCI_CLASS_REVISION,
>                                  vdev->class_code << 8, ~0xff);
>           trace_vfio_pci_emulated_class_code(vbasedev->name, vdev->class_code);
>       } else {
> @@ -1435,7 +1435,7 @@ static void vfio_exitfn(PCIDevice *pdev)
>           timer_free(vdev->intx.mmap_timer);
>       }
>       vfio_pci_teardown_msi(vdev);
> -    vfio_pci_disable_rp_atomics(vdev);
> +    vfio_pci_cap_disable_rp_atomics(vdev);
>       vfio_pci_bars_exit(vdev);
>       vfio_migration_exit(vbasedev);
>       if (!vbasedev->mdev) {

Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>


ATB,

Mark.


