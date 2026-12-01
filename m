Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22FA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=N18gKO3a;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=FmC6t/yp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYRkS-0005GE-MX; Tue, 01 Dec 2026 12:34:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alejandro.j.jimenez@oracle.com>)
 id 1xYRkQ-0005B7-C5
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:34:34 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alejandro.j.jimenez@oracle.com>)
 id 1xYRkM-00054g-NX
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:34:33 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1BKW6c640272; Tue, 1 Dec 2026 17:34:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2026-11-19; bh=6wfuWgZEw/yHb3af4vCuwaReL/+gJGNZ6QK2YC0HfHg=; b=
 N18gKO3ap794yzYtgXOJXMkVh/jQvFo30/7wRQX9Rba2DyokxsK88WfjGwQNrRGl
 skviLELdUmscBmOIB3Hxec9qRLrHyrK6LVcpqVms2HV5Axz2akb1ZBWHTXr8BHjv
 O/wynNnpqV3YC85e/SX9C4kVLhT0Vyc5zkDig2Y3jXnrnMM+eZfFA9K0s1RYMTHf
 nOFRnE7bNc5+ZUW32zMPA2shCVicBteE6xVqFp0wV4hNMJ0Mb/USXsvs8xQosiM6
 H6021IpVHy5iA1W6kAc99o5dIr8YRd7tWD9tmqa9TLi9L8IZ+5csRn5rBcPns4Hi
 HuPLc2SETTDHYxa1ofoyIA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4j7pjrm2db-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
 Tue, 01 Dec 2026 17:34:25 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11)
 with ESMTP id 6B1FxJGr2011014; Tue, 1 Dec 2026 17:34:24 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11012016.outbound.protection.outlook.com
 [40.93.195.16])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4ja1c2c9gb-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
 Tue, 01 Dec 2026 17:34:24 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qMKBnWXNHb9pfbE2Wnh2uDhf16G+XayVoSUFsImIpjI8GOcPNPrlWZK+uafTyjRNYt5YQOqk+HQ2IW79agi7Cy/WnCR4Wkymkdu6uqn9mvl8H9QMEP3sxoYy+Iczhrdl60LZH7ck4B4GObF9PQdZ2O0dkBulwafp2qwMcMfSVeosHGrpai8N58uKiSbmQmus+ToKMRtX5DnZS23IhH5aAHnFvSU8I127N37vMPUjK2FTXiJrXBnIiFxHS4jE3XysT0pZBTkhqqeYLZIlec6UcEij/csZFNAAn5KAiU8KtAiekNO1LQSC1cbFiG+bDwPmJb/mDr8vjsVgMnmxnOgQlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6wfuWgZEw/yHb3af4vCuwaReL/+gJGNZ6QK2YC0HfHg=;
 b=RwjHmzvfUyPDRcj3igng8ORwn6kfr+wPjuCvLTEigobJiqAN4wnt+1KxMb81KtEylhX9M+ia4fNCJqVzB0VsmsjUQ8jle5plPRB8X/fzp0ayeS/w2a5hXSKDYw2BfOxEwtFS6ns4Ksv7d+LLoM3IwC8Q2QHUJc55fsqmocXXUGWMrahxG17kuDxe87bsxHi7sMgp95ylRmHMIYrsDEzsH4oXeBTEpbkAu0+C0MHplgLBp3e7uBQ2Sumg3wWOJWmdPTTtFIAyhrjsCT5CQ2ZYD8Xa6olwK+JVMY40jUKFySLSFqnppkN1WWUP1M3HOKY4I4b4r7z6D1kbYp6WdiM4jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6wfuWgZEw/yHb3af4vCuwaReL/+gJGNZ6QK2YC0HfHg=;
 b=FmC6t/ypuTflh3h7Anv3j3NSfCguKbnATk6QJ3XgCC2PW34FlWnEyB+2KcbfLgRHQdXVPt+ijO2xhAI3LpzkgfNvYbkQjjuHLVvSjycF/AZOF6bBnS2YCpNK5ei3/6meHM5EG1/+eUms0KKiPGYwy3ZgHY36Iuhhs7LeJd84KZ8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from BLAPR10MB5041.namprd10.prod.outlook.com (2603:10b6:208:30e::6)
 by BLAPR10MB5170.namprd10.prod.outlook.com (2603:10b6:208:321::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:34:22 +0000
Received: from BLAPR10MB5041.namprd10.prod.outlook.com
 ([fe80::2c19:641c:14b9:b1b4]) by BLAPR10MB5041.namprd10.prod.outlook.com
 ([fe80::2c19:641c:14b9:b1b4%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:34:22 +0000
Message-ID: <d7248db7-09aa-4c82-b5f4-2e374241559d@oracle.com>
Date: Tue, 1 Dec 2026 12:34:17 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] hw/i386: amd-iommu: add FCH stub at 00:14.0
To: Ankit Soni <Ankit.Soni@amd.com>, pbonzini@redhat.com, sarunkod@amd.com
Cc: richard.henderson@linaro.org, mst@redhat.com, farosas@suse.de,
 lvivier@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 vasant.hegde@amd.com, qemu-devel@nongnu.org
References: <cover.1794484966.git.Ankit.Soni@amd.com>
 <e016b5eb6e1de48746fbd34efdbbfcf871517a39.1794484966.git.Ankit.Soni@amd.com>
Content-Language: en-US
From: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>
In-Reply-To: <e016b5eb6e1de48746fbd34efdbbfcf871517a39.1794484966.git.Ankit.Soni@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH3PEPF000040A3.namprd05.prod.outlook.com
 (2603:10b6:518:1::57) To BLAPR10MB5041.namprd10.prod.outlook.com
 (2603:10b6:208:30e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BLAPR10MB5041:EE_|BLAPR10MB5170:EE_
X-MS-Office365-Filtering-Correlation-Id: db62ea02-d836-4150-312a-08df4fd155ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|18002099003|6133799003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021135927099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: KI3j2p03f7PX0zQq6Ymu6BfvNDw8cnZj3e7m0ACE/UKdMnoDpJKbS4sTGXsry8fbXU2FXwLdDT+fo3Sg+q/F878zFpsjq5eis93uwtHzQu/I/wxETbEMtx+TBw3zxOGvRNQSpJFGeyalXXxFioa5wcp6uEaJOipRf6rCpAxttFfN+hfjNySLA42VoMPnonUefqDlsyK5GvVzwc9Q4T+9ftH5hPrFFkNI83rDsFQdnl66/hmSSOj4hRFR7n4AQhKQVEso3j882lvzFNsoPt74C+hdS0CBHjeG5GZ4UGqfsL0BW0bliWDUn8r8yo8Y8wGGp52OeIIe46OpNSSRm8x0KgnIegmUoyMNUlBINyqWG1YMy6J2lYVFQROoj1amW11yKT5SGqsHRqr49eZmq/TqwzxOfgXYwcoI0MBzKwea3xaOTNmh5p4LRZRq2sjAS1UIzm4ZnxKDF7gsop/cCyGpfnj2olho2gTe/yctoX2gAqi+Fc1PuXq4vsWb6jGKRGoGKlHof/Wc45VQ1IdDq1y8Goh2K/MCRRQxIRGd9iRlDblXK19oC3uJj2zWjlNieeOM2PrtThQlnuHEzWPRsF9IM/buajAg/kk+unRu8mM67yU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5041.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(18002099003)(6133799003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021135927099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RzVmdzMzNUdkUGh4c1E1ZUtGeVRpMVhGK3V3bEVxSEpFT2NHWEtoaTE3NjNB?=
 =?utf-8?B?djQydFpLUksxMWNyQUpaOHBXakVQRkdxYytPZmVuM0dEaWw2Y1Y1K0N6dFpJ?=
 =?utf-8?B?Y1hQaStHcFpoUnpzVzk1K3RLL1ZMK2xFbE5BRmppMXlCMUhjQ0VycUxYU0V3?=
 =?utf-8?B?bThVT1pkRm1tYWVFekJPbWdvanpIQWZGWWxCL1dkV3BLV1FkZEJiNDRRbHdu?=
 =?utf-8?B?YVV4Qm50dDdZejZ0am4wemJmYXEzTzdnR256a3plN3BQVkdMNjhrV1JnT2xR?=
 =?utf-8?B?dkltTjZyd2JPeEtrNzJ3WU85TjlRR2R3dm9WZ0tncHo5a2JyZWxoOThzdmU2?=
 =?utf-8?B?VjdNcWs4NUlvMWVWTldxVktMSm8wMk1JSHNCN1BoM1g0VjVPbTRuUkdDZlYy?=
 =?utf-8?B?eFJNaFl0SWFtTTRVa1NGQ3Q3NnhRYzloWlVDUXc1OEIyemRZQmp5OUhYdm0v?=
 =?utf-8?B?RkxvVDVHQWdDUHd0a01EaTZtbmlYV25aVGUrVjVyM1RaMjhJQXN3Q2JRVlF6?=
 =?utf-8?B?NHN0VlR0d1N2ellxa1BqNVpKVGVDTmtKSHpJS0VYbE45cCszbmdVam5Gd2h5?=
 =?utf-8?B?Y0V3bjBGczN3dXVBOGpYeWUvMTFuRzBZbDVCdFp3Mmk1djhWc3d4V2k0ZnBn?=
 =?utf-8?B?Q3FwcVdyL2xaaGtHTXZEYjFXanRBVlF3aVZ4b1FYa3B3bnpKV1BrREF2UjJC?=
 =?utf-8?B?SFpFOGlqMWZiQTRPaElIV1ROSDUrcmRKVTR0VHVXWksvZVNDRk8yMGh4YjQx?=
 =?utf-8?B?RlJ6bVQ3V1d3WjVNcWJpNnppMXJjTVBKWTFmeVJCS2ljNmUxUHAyOS9iSXpx?=
 =?utf-8?B?V0VScFNjRGFmM0UzZ1FiSWNwMTB1ZGJmdUxSeFlMa2F1bG1UV0VsUi8xb0Q5?=
 =?utf-8?B?OVJsRExhbmxiNHdpZ0NjR1FDTDVkZmRSWmVPeXI0aFU1UXd2WG9HZHV3b3Ex?=
 =?utf-8?B?WW04YVVVZnN4OFNUNzBqZFBZSld6UkplMC9zV3JMSFk4VmJkang0WWJkbVhl?=
 =?utf-8?B?OTBuYkR4YVJrYTFmYWF5K21sdEp0dTMyWEtqRk5saEpvWmxJTWIrRGJDd1Z2?=
 =?utf-8?B?b2gxMkdqMWgxWlZ0Q2NkZndlSTBiOXFqWUJId0FONkdDdjBvOUo4ZnR1Q1Z5?=
 =?utf-8?B?RDlsMVp0NlFKUEt6dzBXTllwTUxuZlJRU3ZOa1hFZWp4SGR1QWpCbkdCVjhB?=
 =?utf-8?B?MjJyQXdJcUQyRk51bElHU0xwclAyTU1HOExWTmdQU1RLcDRDZFJhR1A5RWtJ?=
 =?utf-8?B?c2ZPL3dXbkQyeE9YcFBQWXN0ejJNWGhHbVlCaXdVQTJJZ2ZoaHVrNUcwczZL?=
 =?utf-8?B?bEsyenBZcGtQb1lFMHpDbyttdWFTQTRTeDVmRXdLZGxmM2FjTC9nb2RaU1kr?=
 =?utf-8?B?Q080cWYxOXdFL1JFNmtxbkRaR3d2RHNWb084d3hTTGdwVy8ybkJDK1AxTm1D?=
 =?utf-8?B?Q3F4UE11VVBXM0lNYWJMUWI3SWVRSEgzV3lObXNPV2tvajhPRzF5cEVsOVVp?=
 =?utf-8?B?NEY5eUUwMWUvVTA4elJwRlJkVG5PTVJRbW5CcDZVam5EenRZeHVtTkVPL0M4?=
 =?utf-8?B?eURROEZvamNsUkk2NlN6K042d0EzYnJ1L3lSUmo4Zm8wK3lnOTlQNkQvUzMz?=
 =?utf-8?B?K0U5bldIcllpWVB3ZEV5SDlidXVHZ3d5bGw2RCt6SEdhUjY0YlVxdjYxWitM?=
 =?utf-8?B?dHMvb3pGekNsbEFQT3FlY3ArenZRVjBlT2dzYnlqMkJaU2xqRzFTNU5YeTBp?=
 =?utf-8?B?aHkrRkRSZjVsTnEvaHBxVDk1UEgxdW9DekxzYklBUC9nN1VoWS9xQW51dnky?=
 =?utf-8?B?alVnRC85dCszajhvNVVhSlR5OXE0TDUrSGhKWExxdXcvWE4zb3o5VTZFQTly?=
 =?utf-8?B?RWswb2RhVmg2V0pnTzdKYU16WXFnRXIxKy9LZlF2UDZpKzdET2psVGJzdHpE?=
 =?utf-8?B?bFhzZ09BNldHdjZnZzFZOFJuOUw4TXdTUmNXeGVrSTVLaGFDVW1ScW8xR1Vh?=
 =?utf-8?B?cGFNYjcrMzdpZ2xhdkREeStUYlU3RWxJNFB3RW9KaUNBSEpwaWpXVFNycW85?=
 =?utf-8?B?dndrbzhOcFFnbGhRMjFvVjFIdnRJdTNBMGxxa2daRDFpQWkvT3QzNkdWcnk2?=
 =?utf-8?B?ZWFtbmxYRDVrd2FmbGxFbXdEN2NwUkRaenBYZzZZQThxSzYyNXYycjQ3eE90?=
 =?utf-8?B?bXB0aGFWeFI1UkhIN1kzVjY0ZHFEVXlEZmdITmcwVWVlY0hwamNvQUNFWElC?=
 =?utf-8?B?ajBNMEFUb2cvbExNWk1tZ0U0eVA2OERPc2NTdXU0d2R4WUNnS3VpeWpDbjV4?=
 =?utf-8?B?c0ZweXA1TTRnMXFTUm9XbDd5eTdYRm1udk1vWEs2dFJLaThxZGY2SmRsUHk0?=
 =?utf-8?Q?i7K+W21+bX6X4l+E=3D?=
X-Exchange-RoutingPolicyChecked: FPkrgnzrcFd69NIclMKkPrQ+CmAj8qtcySfo5afpFnxj2OmZ8ZEDj2PLS6wMRJr03c6vmZespO/HuNW8XjW6ukBUTbHeQfXBM0nDszstEMD2fahtVvOaP/p85U5QNTvn/1R+5coSdmMClHbAPeKiVILdTiBBhP6voCDqKfLf+8xDRscWLFGVmcZMmGiqvoFAYRTLLTp45J830OGE6uhbZInEWpvRHBRM1MPbS+vrUdwkwYOWfvfD5fEzoZzFAYnthkhmZJ2hRTuxLrZGRJA453WYn4ykntRgMWDwXCLcYQoetzzUs8ran/ALZh6gPJi0vJbEdHnToM02aZVgXYaMfQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: cJLqMJQjuotVAr76XdBIdtBWzW3LkFnVhhHag5u4uOGgstFRMfjSq16wie981tyc2IFQ2tBMEzZB67Fcv+ZF7tElZYGqHmQnDEx8a4//kvC5DATRRjXEXxjh7xrQezZFqRBEeG+rMfQ9ZF/mtZLhB9y+mLUvS703yiLohNQMamC9fHgI0OIupyKuj9oIQ0K63HyrTkEpww+ZxSbDAlOV5Vs+bliJK55d8GP8p3/nOr4DpHvzI+Fl+lYS4C0zC6XTUO+fHK5n4wpQLJPJK1cLzxf1k1FgfpWqttVdP3tsFlcZ2Cod8DDWHmIG5icm93DQtS0owltfbX1QTlu5av3DkcqSOncm6RlfuLKtv/4WVYz3ABi5GrFvEYdu5tYn2pxELaNScpyMhanjxc1nNzQQIOsHdLBdZLSwkdaRVHSYbijc9uXbaBCNp56J0+mIaa3KiSTtY+zyltCjPJXtZDHtllsjOHBNhsGkbR4VRietSv4CT8r6MCUS13tfZ3RubOgZmppE4gFIP8//x49yl9D1G8iMBEWjtWd9ATwL/4i2U2ElSQMMU7e2rxGa/Qo1DofBst+5mrP0Wq0/UNozVWQpHU8Z20dlloayUJ87GPbv1TA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db62ea02-d836-4150-312a-08df4fd155ae
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5041.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:34:21.6899 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TxCSZivvp6KcBJteBFFDtWtfm3LaCGViJWozMZQhbAq9Maq4vXBzpF+jEe2oRPRe67RTPPpnyHBI6s4aFfhGEP4G4dQzPlcy7EW+hwJs5pU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5170
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 lowpriorityscore=0 mlxlogscore=999 mlxscore=0 spamscore=0 suspectscore=0
 bulkscore=0 adultscore=0 malwarescore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXy3rmE1onWsVu
 CLjr866HcUcc4Udo7BqmNIHarUbsQqKVXDBs+ZvmJtvAL+4ecC1n0fG1/vFzrRU8Ln8De+m9/fQ
 NYdustfdKF7NQdBdvtRlvkezReFVNqaamN95ORkUBac6Og+hIE9OTAM8FRR3le955hdK9pHILFS
 4x0uhjHdFsvkhnPs7yRlaCXeun81zBSfJhJFy3CSUb/cy7orYbYsIRz4bNo1OwnbYYyvZZZk1lI
 cDK1nQDM1FzKTmcpoXhjL1/xHNZU8lYopKq692GUpv5GmbvlFmWEPjNPWaPc3w+e5tXatxYy+3I
 nITFwT8KEDDqjFF0WvwzRjxm7+RLKUr6ljo3FDBqjicYm6K5BUyq7lVnkz4msJGQgvizIxCP3AR
 gifanKgYZirRNVWMzl0vFTMIXVQ3dE4naXgdyhShSIM9nprSvYqC7cZggBS+K+H6fwmS7wFpMw4
 /lwtSpq7Dyfz8ArmhBCcCltQHuwqfXmBxziDPKyY=
X-Authority-Analysis: v=2.4 cv=F8/C5ahN c=1 sm=1 tr=0 ts=6b0f0521 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=3I1J8UUJPc9JN9BFgKH3:22 a=VwQbUJbxAAAA:8
 a=zd2uoN0lAAAA:8 a=8YQQ5IvjzOiN6fyhhkkA:9 a=QEXdDO2ut3YA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:13532
X-Proofpoint-ORIG-GUID: 9izYx8EgKqA4cZ3C7Rtt6dzRDWVC_rb-
X-Proofpoint-GUID: 9izYx8EgKqA4cZ3C7Rtt6dzRDWVC_rb-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX8sV0TuVvUHmg
 XEhBIaDFjkYHqtt9UQzAgzM5ZXoBX2R9Pi0pd/xEf0DXCYeo6R0GqU6yH0dCDlyD0GFu4DlM82g
 UDfI1Cg0JT/jRzyJbp8MS5bjcnDvo5vRYeOlG+/q3HZ1LzAeetZ4
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alejandro.j.jimenez@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ankit,

On 11/18/26 12:08 AM, Ankit Soni wrote:
> QEMU IVRS type 0x48 names 00:14.0 as the southbridge IOAPIC SID.
> q35 puts the ICH9 southbridge at 00:1f.x, and the PCI class at
> 00:14.0 is empty.
> 
> The Linux driver takes the SID from IVRS and reads PCI class at
> that address [1]. SMBus or ISA bridge there means a valid FCH.
> Any other class, including an empty slot (0xffff), fails.
> QEMU leaves that SID empty, so the guest fails the check and
> interrupt remapping stays off. Linux does that because a wrong
> SID with remapping left on panics the timer at boot [2].
> 
> When amd-iommu is realized, create an SMBus-class PCI stub at
> 00:14.0 with no BARs. Use vendor/device 1022:790b, the FCH SMBus
> at 00:14.0 on AMD hardware. Do that before AMDVI-PCI auto-assign.
> If 00:14.0 is already occupied, realize fails.
> 

I think this will conflict with Sairaj's new series implementing multiple
vIOMMUs:
https://lore.kernel.org/qemu-devel/20261130101237.1416-1-sarunkod@amd.com/

since with both series applied, it would attempt to create a new stub on
every call to amdvi_sysbus_realize() and fail after the initial one.

While the multiple vIOMMU support will need to deal with creating the FCH
stub on the specific vIOMMU instance that carries the IOAPIC in its IVHD, I
think in this patch we should enforce that only one stub will be created in
amdvi_realize_fch_stub() below...

> Leave ICH9 at 00:1f.x. q35 still needs it for ISA, ACPI, and
> GSI. Replacing it with an FCH would be a new machine type.
> 
> [1] https://git.kernel.org/linus/16f52863b2ec
>     ("iommu/amd: Dynamically verify Southbridge IOAPIC via PCI
>     config space")
> [2] https://git.kernel.org/linus/c2ff5cf5294b
>     ("iommu/amd: Work around wrong IOAPIC device-id in IVRS
>     table")
> 
> Signed-off-by: Ankit Soni <Ankit.Soni@amd.com>
> Reviewed-by: Sairaj Kodilkar <sarunkod@amd.com>
> ---
>  hw/i386/amd_iommu.c | 52 +++++++++++++++++++++++++++++++++++++++++++++
>  hw/i386/amd_iommu.h |  2 ++
>  2 files changed, 54 insertions(+)
> 
> diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
> index 2d5c7b5cdf6b..d0787a13d335 100644
> --- a/hw/i386/amd_iommu.c
> +++ b/hw/i386/amd_iommu.c
> @@ -2725,6 +2725,22 @@ out:
>      return bus;
>  }
>  
> +/*
> + * IVRS names 00:14.0 as the southbridge IOAPIC SID. That is an FCH
> + * function on AMD. q35 still has ICH9 LPC/SMBus at 00:1f.x for ISA
> + * and ACPI.
> + *
> + * Guest software treats this SID as the southbridge IOAPIC only when
> + * PCI class is SMBus or ISA bridge. Put an SMBus-class stub here with
> + * AMD FCH SMBus ids and no BARs.
> + */
> +static bool amdvi_realize_fch_stub(PCIBus *bus, Error **errp)
> +{

Before unconditionally creating the stub, we check if a device of type
TYPE_AMDVI_FCH_STUB already exists (with pci_find_device()?), and only go
on to call pci_new() if there is not one created already.

Once the multiple vIOMMU support patches are in place, the
amdvi_sysbus_realize() code should be able to only call this function when
needed (i.e. for the iommu instance with the IOAPIC), but the above check
is still good to have for general safety.

Let me know what you think.

Alejandro

> +    PCIDevice *stub = pci_new(PCI_DEVFN(0x14, 0), TYPE_AMDVI_FCH_STUB);
> +
> +    return pci_realize_and_unref(stub, bus, errp);
> +}
> +
>  static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
>  {
>      DeviceClass *dc = (DeviceClass *) object_get_class(OBJECT(dev));
> @@ -2734,6 +2750,14 @@ static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
>      X86MachineState *x86ms = X86_MACHINE(ms);
>      PCIBus *iommu_bus;
>  
> +    /*
> +     * Claim 00:14.0 before AMDVI-PCI is realized. That PCI function
> +     * is auto-assigned; fixed DEVFN devices, then auto-assign.
> +     */
> +    if (!amdvi_realize_fch_stub(pcms->pcibus, errp)) {
> +        return;
> +    }
> +
>      if (s->pci_id) {
>          PCIDevice *pdev = NULL;
>          int ret = pci_qdev_find_device(s->pci_id, &pdev);
> @@ -2876,6 +2900,33 @@ static const TypeInfo amdvi_pci = {
>      },
>  };
>  
> +static void amdvi_fch_stub_class_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc = DEVICE_CLASS(klass);
> +    PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
> +
> +    k->vendor_id = PCI_VENDOR_ID_AMD;
> +    k->device_id = 0x790b; /* FCH SMBus at 00:14.0 */
> +    k->class_id = PCI_CLASS_SERIAL_SMBUS;
> +    k->revision = 0;
> +
> +    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> +    dc->desc = "AMD FCH identity stub at 00:14.0";
> +    dc->user_creatable = false;
> +    dc->vmsd = &vmstate_pci_device;
> +}
> +
> +static const TypeInfo amdvi_fch_stub = {
> +    .name = TYPE_AMDVI_FCH_STUB,
> +    .parent = TYPE_PCI_DEVICE,
> +    .instance_size = sizeof(PCIDevice),
> +    .class_init = amdvi_fch_stub_class_init,
> +    .interfaces = (const InterfaceInfo[]) {
> +        { INTERFACE_CONVENTIONAL_PCI_DEVICE },
> +        { },
> +    },
> +};
> +
>  static void amdvi_iommu_memory_region_class_init(ObjectClass *klass,
>                                                   const void *data)
>  {
> @@ -2895,6 +2946,7 @@ static const TypeInfo amdvi_iommu_memory_region_info = {
>  static void amdvi_register_types(void)
>  {
>      type_register_static(&amdvi_pci);
> +    type_register_static(&amdvi_fch_stub);
>      type_register_static(&amdvi_sysbus);
>      type_register_static(&amdvi_iommu_memory_region_info);
>  }
> diff --git a/hw/i386/amd_iommu.h b/hw/i386/amd_iommu.h
> index 948d8611b154..871a4c4aca6d 100644
> --- a/hw/i386/amd_iommu.h
> +++ b/hw/i386/amd_iommu.h
> @@ -312,6 +312,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(AMDVIState, AMD_IOMMU_DEVICE)
>  #define TYPE_AMD_IOMMU_PCI "AMDVI-PCI"
>  OBJECT_DECLARE_SIMPLE_TYPE(AMDVIPCIState, AMD_IOMMU_PCI)
>  
> +#define TYPE_AMDVI_FCH_STUB "amdvi-fch-stub"
> +
>  #define TYPE_AMD_IOMMU_MEMORY_REGION "amd-iommu-iommu-memory-region"
>  
>  typedef struct AMDVIAddressSpace AMDVIAddressSpace;
> -- 
> 2.43.0
> 

