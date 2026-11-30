Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4322260A262C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iPO+jLc8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXy2o-00028Z-Li; Mon, 30 Nov 2026 04:51:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXy2F-00022A-MG
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 04:51:09 -0500
Received: from mail-westus2azlp170120002.outbound.protection.outlook.com
 ([2a01:111:f403:c007::2] helo=MW6PR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xXy2D-0001gO-L9
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 04:50:59 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aXWQN9ksTl5Q2U600NIHTQ1gwc+OBbrjIbK2YOZSI7e1H8+ZJXevrossGNrC8hwzdFFxZc2xTFP5qz5pxynQDwCuSO4NB9xHfmclRkOTfJIsSLiqo8GmkCdjsHkFa4ys+J+8xzMEVOmcOCVbJm6SxjDMtSjrZABRKSfCx+5Gri1kWMy1tWosh9Xhu0uOJZioZ0XZmZed9mc+Fk4M1SOOMh3k6qimDb1+12aaUVUWrqIaQYq9IcqE9cYKMD/K3UJCM6OETZW9DjTbL0GOqTmS/Vgfqaa5tzCcbMnTK6avzLv2dY2Ru2uWkREDvfW1NnuqDs4AHDnSC9/qsY6XWJE0Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zISkJF3PQdVRvTlF0y4OggLRq5mrp7tbT2B8Lj9+ZQU=;
 b=I8hKVRJqLxCn+OTgMFmLqxCtKTxkOGlEaoeI8qbXaAnlJJcQVk9BzPkN83uRH3rgXd4PZdzTc5RQU2X0q9tj/mvK1GyVtpcCBGIik0CSTd3EXAqnOXsELLyuBimWQ1NDFiPYrdG8zcDlO/yrvtZiIS6Pn6isW+lEcdW1Ty98B8IrJ36Iepo+9J35tT3fXTlJR8M4Fe6+uRH1LRONXFQ30gFW2tKTODPV4JZTMZrIscyPXLxfp4w0nECGJ+iCzF8kK/huW4NFl4q3kHatU299Y3q9MCV1kfXzEP6yRzf8svWEiVokN6ckdLKLrwgjvEr4U2BcI7C+h58QLuxA+fMscQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zISkJF3PQdVRvTlF0y4OggLRq5mrp7tbT2B8Lj9+ZQU=;
 b=iPO+jLc8QuP847Nl58SepFwZJL+kqdY4ME9mzdEG8Ir+R6+jN+JOhlaYDig5gZU3Trk1UL59EGjsMhVwoPSCjRsNCkZYFfOfrcuFYBPo+QpqiLj4XjQKTOGi4iBLRI356qK1ymb4s1E4m477YbFkhWRCPGBRGHM3oo8+G66aTPM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY8PR12MB7170.namprd12.prod.outlook.com (2603:10b6:930:5a::18)
 by SN7PR12MB7417.namprd12.prod.outlook.com (2603:10b6:806:2a4::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 09:50:53 +0000
Received: from CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f]) by CY8PR12MB7170.namprd12.prod.outlook.com
 ([fe80::7565:bdd3:383a:de5f%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:50:53 +0000
Message-ID: <72a8ceb1-a70d-4192-9d13-8156be979523@amd.com>
Date: Mon, 30 Nov 2026 17:50:47 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v7 3/5] virtio-gpu: remove the artificial IOV mapping
 limit
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org, alex.bennee@linaro.org, odaki@rsg.ci.i.u-tokyo.ac.jp,
 Ray.Huang@amd.com
References: <20261106082711.813336-1-honghuan@amd.com>
 <20261106082711.813336-4-honghuan@amd.com>
 <a91ca449-9ad0-43fd-a091-71c920c4ecdc@collabora.com>
Content-Language: en-US
From: "Huang, Honglei" <honghuan@amd.com>
In-Reply-To: <a91ca449-9ad0-43fd-a091-71c920c4ecdc@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI1PR02CA0029.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::20) To CY8PR12MB7170.namprd12.prod.outlook.com
 (2603:10b6:930:5a::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR12MB7170:EE_|SN7PR12MB7417:EE_
X-MS-Office365-Filtering-Correlation-Id: e3765e95-48b1-458e-430b-08df4ec76c02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|4143699003|18002099003|22082099003|11063799006|10067099003|56012099006|261026121527099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: j8+CaqgMuCDL+BCyhB+U7kQhUM2NCkW01g7o6iaJo93Sx/b+WYrsJWd6UrXd5XXccR1LJBGk65JgdXTwQeqBn1BUb+GwQYmsEO15xGVPb3OxkWW7lsh1xpEwNej08nysZXrRwqjnGkXMldPRvBlsUNvk97xXDcQVG6r4CTovQhjX3QOQljpLS4cUA7wTNq3E9541cb3Xtvur7h38PYR0jxLU71S0/oGMykZwcvmwmsDI2wBP/nGSaC6zNUQdE7dNWMsn6Ate78eG0gi/jdawQ/XpGokoQ4aVRRjfEYtMbBnmg+UIIJLRJURi/vsI59CV2/q6xnUaKiyjlZ+7SmO+AQasvcrle2rQ9vVygDRU7YanLsX5MxsXqGCou6fMgOR/kgat9LP8q52rDlL0KlRVaVZtkrlpn2npCwZleBZ7j7p0yk5Om0k6pUmPoO/9ocWeKXoMudwsfvHyt0lcq7dFq7XuPOQRGIImaG7sWq+Hfv2HPgANP8lXdprR4CJOqHe2VVGT+aDywVPNdyWPuhvenrSaX/W6nDW/fGD3ssFd2q8jBRtON5IApEXxfUetBRs9PEQ4ABBXkYBmLrpfajtqTapeosdCyoYxIGh0joZeY8TUPDEXVI07ebAioYRUhFm6wjlV/JjIz4jjpqoxppA1tMCU2RIF3gwHhsLUAF1h73A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR12MB7170.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(18002099003)(22082099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2wvTFZweEJrZEpwTVZXUHQybnFNSDZCc3hEcmxHZ3AyYjNQM0Z0WDdFYTZ5?=
 =?utf-8?B?ZTlrRWdiVmlISXZqSFRscS9ZNjRGQ2pVYVVlNlk4aFhneWRaS083N21Va1Iv?=
 =?utf-8?B?YXhKQzd2ZUVXUjJaSUN2cThZMFZQaVdYZ2ZBYnNpdGZFVlRjK2J5cnI3WDdF?=
 =?utf-8?B?MGdEejlOWnRlY3czRTdGQU1JcGlUV0h5WEZnTUNuZU1zcVZzZDJVa3B2TnVo?=
 =?utf-8?B?T25NOEhVSEsrOGVLZVJNd3hMZVdjb0dFMjdCRytEUzVBQmdKWllqQzVxVnlI?=
 =?utf-8?B?R2pIQzBQYWgxQUZPaEZyK1JlSytYcTZUU0lmYm5raEJQdVE2cVlkN0FQWnM5?=
 =?utf-8?B?ZU5yQ2U1MnMxRnFlNFNDeGFBRjNXZXBVamh6MWxtTEViZ2N1alowbUpZWnJy?=
 =?utf-8?B?OTJJYTdiMktJVlNzeXdOalhOdHplQjBTT3ZJMXM1UGtrUnNzSE5DcHhLUGJS?=
 =?utf-8?B?c3BUSmp2aWs4aXliTi9QWWJjVy9hblcvcjVodzFYR3AzSm84OU9RZmVkT0V3?=
 =?utf-8?B?L3J0dDVSclM2SWNLSUV4Vm5pdTFxQlB2ZTIvTThrbGcyKzcyWkVSMGhsYTJo?=
 =?utf-8?B?Tk9RSCttSTVGUjZYTjVUdE5VY0svd3Bqa3FLank1NmFHbHBhRlQ3TkNzU1N4?=
 =?utf-8?B?a0l1cTNaNVJ5dGx6ak91ck9PWlgwVVp1c2JZdDNjd3FJcWNTWHRmS0hOai9q?=
 =?utf-8?B?Qm9ZUzdPSWo1bUJxOVBmK0FKeTF2ZmVKVjVTcFBDUnFha3dJOFZhUzJSUFk5?=
 =?utf-8?B?RHhucDNwU2Vab3Zld0t1OEpiTXpPYmRZakxac1JmdGtJKy96N1gzV1NoWm8x?=
 =?utf-8?B?dHRQcS9MaWMvczR5RFVxZUgrMmNuWElHLys5MGJPcnZ3ak9yNS9jeVpIK0tQ?=
 =?utf-8?B?eFdFQkx0Mmk3dDVWNDhKWDFncE9aUjhmR3BUUk8wZEwwcUtONFl2dGpFVU94?=
 =?utf-8?B?RlphaC9PblhOYmZNUUUzM3BCNEZhcnFibjh6M2FkWlJ1MTkxdXVOTXVDZDNV?=
 =?utf-8?B?KzhIamdpTmpmMFZwMjllOWVQMDY4bzdLMU1KY1NVcy9RNzJpZFRvNUxPeEVX?=
 =?utf-8?B?Smt2ak8xUGxPdDREVHlQTG9wQXI0ZWhTdSs0c0g2bjJXSWdqRzUveDJOR3lF?=
 =?utf-8?B?VTZ0aWFJa3JydUtwekxYaHQwT1prbEx4dkp5cEFib0pld1RxNktrcUdGTnhU?=
 =?utf-8?B?N0pCL0FWMnp3cExjQ3RvNkNZVWJxTDdBRTdrZDVMMjhNL042UGVqNUNuZlNM?=
 =?utf-8?B?WFBVN25hMXM1VVdYLzhyVmJ3Umk0aWhjdGY3WlQ5eG5Hb1ppbHI5SXBlZjh5?=
 =?utf-8?B?QjFOOTVGMTUzY2cwUHlUbmIrTFcxckVZZm43L3FSenBJcmtpUGI0MksvcmZF?=
 =?utf-8?B?d244YVArdEtXZFpiNUdUWjYwRmVWSjFBN2pwK213RzNOcTFlMXJya0hGekwr?=
 =?utf-8?B?cHVvVmNSQWF5QVdZWS9abER4R2pKS2NENDNVblF4ZVlId0pDMlRJLzA4MDZB?=
 =?utf-8?B?clAxa2FwellMb2xXTDluZ012R1duRythK0p6SXU5UlZkUmo3VVBlOVJIblNz?=
 =?utf-8?B?M0RBbGI0M1VLY2lkTytTemxPMGNaWTd6Z0NQNzJYQU9ZNFllNUZTZXZETm5O?=
 =?utf-8?B?d011NnBzVlhkc0laYW9CQ1g4YWt3WEswWjdDU2NMd0ErQTdDL0cvaytBYjUx?=
 =?utf-8?B?UGlTRnV3QnQzRVZuMEoxdTBFNDlTQTAvYnQ1bFBXa3p3SHA2SEZTQnhRbnZ3?=
 =?utf-8?B?TEo0RStaS0NPcE0vSHFTOFRwTEFmRmFmYzM3dFBYVGUvNURhNHd0Z2xmVFly?=
 =?utf-8?B?S0hTK1FKaWxRRFdtb2ttbVVCeHUrQ2NYV04vdXVoUmNUNlB3UUtJdkdhZTUy?=
 =?utf-8?B?dWRRNFp1VTNCMGNDYllQZlFkU2NrZjBDQ1Fvd2NBenN6YUdDQm9CUnZQMkxv?=
 =?utf-8?B?bGwrUWJZOVlzRU5sQmQzQ0c0bDlVOWlnS2JCYXkzb3lZNWhOeG1UNzZYUGFZ?=
 =?utf-8?B?TTdBUlEyN2xtNXZQTloyQnB2emFRalgxNnlXY0pXODYwSEQrR0VpQm9aU08x?=
 =?utf-8?B?aEkxcXh4TXk2dWVMS3ZZNVZnWFF6clV0b3FCU05oNVNVYXRIOWlUTnhTcDRD?=
 =?utf-8?B?OW5sNVY3WjNrcGlxZEhVcWdVRE84emhYU2pSK2laRlh5MW16QzdIRzNNNksx?=
 =?utf-8?B?MS9TQUZjTmxNdUtyTTRVQTMrdDEzYk13NkFsMWRML0J0dVRtSkV3L0JXVWFz?=
 =?utf-8?B?elNrSEVQOGJIMzVXTVc3engxUFJEcmdYaDdtVzVvcU1ORzVoZ0czdDFkRkNt?=
 =?utf-8?Q?rL59L+ZJ5/pGK14Aei?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3765e95-48b1-458e-430b-08df4ec76c02
X-MS-Exchange-CrossTenant-AuthSource: CY8PR12MB7170.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:50:53.0763 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5L4+LUEW/ff2BUcHQgpsKsmx8e3Ce5BO4NtbsCc41nNw5Ewh0QzIgI6J4Mm/TTWUCiSshbqNoYPJVrmxMEfqEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7417
Received-SPF: pass client-ip=2a01:111:f403:c007::2;
 envelope-from=Honglei1.Huang@amd.com;
 helo=MW6PR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 10:15 PM, Dmitry Osipenko wrote:
> On 11/6/26 11:27, Honglei Huang wrote:
>> Userptr-backed blobs can require a very large number of
>> virtio_gpu_mem_entry elements when their pages are not contiguous. The
>> guest virtio-gpu frontend forwards that entry count and does not impose
>> the 16384-entry cap previously enforced by
>> virtio_gpu_create_mapping_iov().
>>
>> Drop that QEMU-only limit so these larger userptr iovecs can be mapped.
>> Keep the existing allocation, copy-size, and DMA mapping checks.
>>
>> Signed-off-by: Honglei Huang <honghuan@amd.com>
>> ---
>>   hw/display/virtio-gpu.c | 7 -------
>>   1 file changed, 7 deletions(-)
>>
>> diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
>> index 5d43ffb9918..3df7e3507f4 100644
>> --- a/hw/display/virtio-gpu.c
>> +++ b/hw/display/virtio-gpu.c
>> @@ -990,13 +990,6 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
>>       size_t esize, s;
>>       int e, v;
>> -    if (nr_entries > 16384) {
>> -        qemu_log_mask(LOG_GUEST_ERROR,
>> -                      "%s: nr_entries is too big (%d > 16384)\n",
>> -                      __func__, nr_entries);
>> -        return -1;
>> -    }
>> -
>>       esize = sizeof(*ents) * nr_entries;
>>       ents = g_try_malloc(esize);
>>       if (!ents && esize) {
> 
> The nr_entries needs to be validates, that it won't result in int 
> overflows on 32bit arches.

Got it will keep the nr_entries check, so this patch will be removed.

Regards,
Honglei

> 


