Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14034606A338
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=nXwv2e2w;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=svVZPcRw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJJ-0002q2-VM; Tue, 08 Dec 2026 10:40:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxJ0-0002N3-5S; Tue, 08 Dec 2026 10:40:40 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIq-0003Yc-O5; Tue, 08 Dec 2026 10:40:34 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjmGo1834815; Tue, 8 Dec 2026 07:40:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=KdMsGMORxLwbPQD8tbmVXwURns3Bj/LbNjbfnPHSD
 RE=; b=nXwv2e2wHElDVltdp+sAQgGJ3hlB/H8Lp3FhgJsbegHWgkEknX/TtOQEX
 jcgkMeii7eyjjhAuyY9KQ93bLGzIYPyEf3bvwFFkECSxqlOKssnOwAxJJHYusNOH
 rx/33fUDQga2OuuR8evZO9WL6REM2hqQ9ZhZrNw3qjvF/BNWPJa52FBW9cxQFjWJ
 3Cv0IVhc+rq+L3isZ/W8Bavx0wiQtV0ZnvXTb9VWwbJx5c9/oXAvgJkhdMvyppw0
 BmKysAcVGdIkZpZ6Bofjc2S9Qb1P1uCShWSQMH/ax+PwHWOcc1eENXzJPSsHPbUD
 so05+7OvpNGTsu9ZFqqLKtU9E0Zqg==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020138.outbound.protection.outlook.com [52.101.56.138])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jefnk0q4x-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jCh0baEEovuoOutfN4XkdHXZQ0hmbFJikKqPD0YGxfz0sqRdD+656ce7rvZRM34iE7ImWjqRLvDrPynsXPQSe931kvA+7AbHhZqjHBm0tijx9AQgRwMekF4bpiYFNpXUg17+8U8ftOafU1cEq+ulEkZ/NctlvnGmgy/l1yhizoYDMU2rtOp9ofP3D9xxA66/wo8hRfhzLFChTwnO7WSKtdyyakY30tqZpuOJLDtDww8rEdd5vroo+mlAQ9K9jQaF/6zk3BTGiRTHsQrBluLOSIJoarm+u4JepLhiqA45d7MOSbsYoPnOpRq8B8bWuV6iGiqniSzBEmYUxe1RWZmEfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KdMsGMORxLwbPQD8tbmVXwURns3Bj/LbNjbfnPHSDRE=;
 b=O2SCkW1xw9gfWljZ+GW0g5BUAIA9siD1V33X50c0fFfb08xMrVEVhv2UOl2wNzLAv1Mk+yezpjjeD8+TNIxT0pVfjeBQuWaYp38CFjRr8kcBX7AB/lA6trMeJVNeXSxYAknYNCIar35s8nf4os6nmamtL60P8pQudeAoSAmIGOve77QFQv3EXua6oVV2Pl8abZq0TjGm5/PVkSPl9SsMh0Th1ugv/99YtUUPQM3ztNETEMBR5eGwkSnLgD/KiqYWuKpMtHHqn7EzDmDlRq9WQMmbA3z5a0VbIZst/4VfShAUe2Cl9X3jzskH9Z2kBR0nFhhGe1VbmoR8yvMMlkPevg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KdMsGMORxLwbPQD8tbmVXwURns3Bj/LbNjbfnPHSDRE=;
 b=svVZPcRwOP+ZELi13jaR+buW+IGCtC3J28+ClnM4/SM8Btefs0M4jrQ9RVN+LHdAaGjjtdd6+pJmkKQgezBu5qwnXjQkoe06IM7ALxiah5/Wh82royONxd5Us3EbbYyIQbJ2/IczIO0k6gKr62ZvpGnAhDnc+uC2kvmGZRLwmZeCNmf2IreR63OCaxkOFH7kW2xvOZn/0Nwh2vJa58RQww0zXNwKg2yJHGcitvn7RJzM0d1a35DIxdXDLBlJgRF0VMm8ogGmptHjXpI0aypjgsMVH90fELK9NnTVix/Q+JGT1esmbqwJULUmTyfSblId0YphyAaTH+SQ03Y7j3IfHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:01 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:01 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 12/21] target/arm: add neoverse-v2-v1 named CPU model
Date: Tue,  8 Dec 2026 15:39:27 +0000
Message-ID: <20261208153936.1773531-13-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208153936.1773531-1-khushit.shah@nutanix.com>
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8PR02CA0040.namprd02.prod.outlook.com
 (2603:10b6:510:2da::17) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|DM6PR02MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: 51e4ca84-3303-4630-8034-08df5541859b
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: DoMbh1yWWhY6V+HkxBh9F7RpaqUYBLwy2R2YbB4DHANIFCAVQSElnleSQwlxwaBgTer7ujVQo/6zE5qUXnrBXPqZcE379HvVZRHAOV83iaEGnII1HQyWVi+S1u9b7rK53QnWkE5A6GxqYUP9/dRMkFHr2Ht9Fibq9AG24WVbcaOBXQ99BnhudEvor0UZD9qAc/mzKRNcbn6kzyVys11+RtiyzsvBLd/CI+JPI7RCZGVfbwYG7eI7OnGPK4JSkEo17v8fGotCAft3WoDwqZ+GBk6ieyjXUDVUQkt0G9x15qt/bVsU8MQmYnGZKWJqO6QShqXQHlDFZjDomVMoOG1FaSda78vPTarFlsgEKNVXX7ybAR6MQ9BBT70G6bCSd/auNRBHp4UfFJiDutLwJ1ilpd3Svkvm6YpaP0qfxYUG2QVucw4ej2CG2/lwTdZOf5MuxYkeVNY4btokfiEQY4U/UDvHbc1yysaSHXuVIG25nYPZUPlYCJ2F5Sj9ikgtZ+wGe3o75P4q4V064CT4JnSfEarh1nzFMqE3CLqNjy5vWNxMgd7XCYyyfGI8jqNEpEmd/H+jxtRHl1jOk/rgkX7Z82Hpfa1kr01Y7zpiw+LFYhgSqNQ4cSn9HnAO2zXVTdKmOj5e/Yo/OWgqwe+0UMt4kWgb/83Qjaav2CmqkstMlyw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?USJMReFw1qnl/HIPJJfU6jGMsZw9601XpO+WL/3W1m0e95g/puXpIoG2dMxu?=
 =?us-ascii?Q?XN8tpog/mgsrCXHvX++c771cf594gJJPhCKfxW1YDe/xpjmdIMQ0ztyRif9D?=
 =?us-ascii?Q?/Cb/CwDn3aGz1V9b2xMxuq+9EnPwSm1BsNE2tN/NkY8jIcYKZmj7qJsglG7d?=
 =?us-ascii?Q?tiNGpCBa+pwvDRNUguxdFUatgc+eNFYevGuCYkc+oVyP01DdZ8R36CZhFJlj?=
 =?us-ascii?Q?thxe/ZwlQYmsTwEmnnk0Na0YsX0L/cJ/iPPwDiIxtD3unIQTjxXOaissIgmw?=
 =?us-ascii?Q?AfrVOOZbyKTdtGJIzoK0nQTr+N4nHlnYFNwHkCggK2I2xHF18lYUhKjcB4b5?=
 =?us-ascii?Q?G9yESsdfcW+nq+7Lu/g6lUUoamNVqb8wNJeX9nF2i2oQg29COv2jdc5F3Rka?=
 =?us-ascii?Q?GwhjBFWVoGb9Wf+83KzqDo13T9Gv5uWzpZ9kO9oltfyv3or7pwK4JBbU7FAx?=
 =?us-ascii?Q?jHVtJe+8wURQPCwrmKE2G/qhZBRdVDOpxH9YhpuQz6a/DmnOJaDaRoXLo00E?=
 =?us-ascii?Q?AwvxCZ7hV6ZPB0QXHu4d0Bah31BQQ6nsxenJLiTJ0cNzAIgjhFwxIa97K2cg?=
 =?us-ascii?Q?yR0bzvgmFiCmxdeq5s/eEmMv0abvpRToY1+uK0Z/gcnRrlYVH9RHy2BHCCvx?=
 =?us-ascii?Q?Sjxn0drVGBFhjWwCHCgjrqOCtJy0H+4RPTCQ27SL7NsepUYlomhoW+IOLYwJ?=
 =?us-ascii?Q?PQSa4CdE4pnf1m00SQZqCNk9qseuzAC0/hpuxM2VZF8biljgR2mxoaeH1rK2?=
 =?us-ascii?Q?GuZObV3o6JtyVzbNbK0Hfzc+SxAaGK4besjU9BqMTh2uWxs7wxB1SM+JT9g4?=
 =?us-ascii?Q?SsyZZyIFe1AEgCgpHPrt5Fw/KhVuQa0ayS3Ai4B3ihudkaNHbe+X1/VZyk0Q?=
 =?us-ascii?Q?Rq5lhqnMuGgncYR1whY9Ryrp7Gb99fNDFlyleeaUd7/gZNKvbYpkJwACnqpy?=
 =?us-ascii?Q?dx6zw0XKAc4dcE/GOPqNmy/OG/CF/8HM9lk20b/pMrX73R2i5YzdT26DZsvi?=
 =?us-ascii?Q?YKBhAr9bvU8+ZyPXJiP9VYfO2y7FGGh4qm8evD5OzF2cwAzkcTjMu/sniGlt?=
 =?us-ascii?Q?sQzFls/8LrOd9s6CdhIJE91wx4gikX59/cHtGNL1A0mLkjrfQ5nImWhEkUjU?=
 =?us-ascii?Q?Ej1XDFY4GybHQFl4ehlBoDu0nNHEYomRN4YAXwwRuNPcgKPXe3SQNgXJmnHd?=
 =?us-ascii?Q?EMo9vCDWR1RYFTtHX2MrfMiyBcWAlfmiYBIZAsN1MWhArt5eNdqg+hbIAuT5?=
 =?us-ascii?Q?1rmKpG7qKmJApCuo6fY6LErzP3t1J+LhKuBuphcHTEzKm76eli9OwW4LLHF9?=
 =?us-ascii?Q?Ia4GDjSHZENSrrnqO0Us3B1UEdqUJDroA1oHgEZsaHg7Dn5hcQdMRcnwqEoU?=
 =?us-ascii?Q?Ryh+A04zmo4g0JsUBCaDHsUYtjNRSWu4WqawzfrS2kTOZAWHE3v4FofcXReS?=
 =?us-ascii?Q?OPCzcO1wfhehSfZU7Ot5/MxtRxM4bN0hZR4t0H+qfSpwUg6aYnj/AAulMr2a?=
 =?us-ascii?Q?5Z1GStWEekePMG051QVt5MpSd37tzb+B0sl3lB0CQmWDZG6UaYT5iq5kEZ07?=
 =?us-ascii?Q?hTRGE82y90Z9tOKJ+tdoKmWA0hJQuBNcs6HYsNBj5Ytf3L3Y2OqhwjsFX5eu?=
 =?us-ascii?Q?bXG+qmimpEiV3SiSnrl5dHwZ6QK6siamOVqMDKjRJsXk7wkXGIyY/2XaUVUP?=
 =?us-ascii?Q?QCpv382i8AGIa22SkI+ozgG4BUFa+bcfr6sjV49bdQ5prkUdui8WRA3dePem?=
 =?us-ascii?Q?lCBauwu7m8tPyPOw1jtF+8BPZ/TyCLE=3D?=
X-Exchange-RoutingPolicyChecked: jZ6FYBDbUZYP8awgijgFEh5HfGX2wEeoIihx5A9Z6yqtnprHpUxE6GMpKeD59a5CXMOaUhvfVU+GfNRF6BzckpMSHLEfseDV9DrAr/OnPFGi28SBEXaZQX1Q37+RDRX/UmtE3LLr0SqZ2C0xRiAKQxR1PbUNoTHlc/CSp1xbGIHTFVrwFAD0gHlOEI810+FM7uanLxOXEYjE6iVXL/nu1u+DPFSItn2O/dOU+BWCd6CsvsuUxbXXZjNPGV1UGTIz6vCxHWJpxX62nB0hnn6K9xvT8KaY43X+q8wZ83TyJf/QugtyHJ4TjdY/Amx9s9C/qTJ5FnmzlGJwlrSuXAabVQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51e4ca84-3303-4630-8034-08df5541859b
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:01.4767 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jqONJ4ExydsINfqQUqIysLC1Jv9dckKAE5Pg2JoEo7238vTleWWjpqW/4AJNxg7vIh/Yu6QA9CJWwg77lkgdjPdqu/0DbOkor1HipEt2DOA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Authority-Analysis: v=2.4 cv=YbkodARf c=1 sm=1 tr=0 ts=6b1824d5 cx=c_pps
 a=DeTAa6nyoFilAy9LoZdG1w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=J0XQvltQuIOgBxa1nzEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX/2CBpGNR7VlW
 Wik3C8V8eDkoxF2QCd0SIwS9pFhp3Dop4OUWAJdLSJXwKjaF7hZrjNhz4HF99LVa1k0wEHNDliQ
 f+bdFr39LIqbLqcxlHkDBXAJs+XEuatHD280WJNxCnFhGFklmnKJVEzBAPNYAiZiCJEJn1j7Him
 19uK5MejD0eZ3Wk1RtPCflFQxo+E4dMwid8m61EQc2+OEmfUaw6xAuWN0aikUb5W6JAFz4z8VPf
 EPVlnlg7IJ9AUZ7PRVAlUxVtu7nI9oiyzDspXHWTayDOdXsB2VVTa+lRofDLqjJYQ+XuV+oA1VV
 evYSotvh5sDoM6fYPh1BVNHakx5UKH4+JSNwpQnAEQpKgy5c0+uVcOAILoEUHy098SfpRKNMz7A
 JKTsm9If9QPUM5eSUCJ+r7IhcmAIcT3u6qQULGOfjf1JNCqYB85G+M7pOz1/QiwE+MY3pcI/o7x
 sC+tnEdH+Aa1QAkpNCw==
X-Proofpoint-GUID: eSr5LJBGToRajXgGltEAnm_0rprPGPhM
X-Proofpoint-ORIG-GUID: eSr5LJBGToRajXgGltEAnm_0rprPGPhM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX77kEdlr12CSe
 ijUcVAkU7OUDS0ZQsCL49VYjn8POxLiyezb3s+NEsaHxizvuMVwvBybqOxY13eYOHXHkuAQagfN
 ao4fmqRMBZ5dCLeSz2neVWbzN4QwzDs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a KVM-only named CPU model for Neoverse V2 (TRM 102375, r0p0),
inheriting from arm-v9.0-a-v1. The property list is the subset of the
TRM that KVM can virtualize for a non-nested guest.

EL2, EL3, and SEL2 are left unimplemented. AMU, MPAM, SPE, TRF, and
similar features are omitted because KVM does not virtualize them. SoC
crypto opt-ins
are left unimplemented. PMU stays disabled for named models.

Some fields that a non-EL2 guest does not use (VH, EVT, S2FWB, E2H0) are
still pinned to the TRM value because KVM does not allow userspace to
lower them.

Final ID register state requested from KVM for "neoverse-v2-v1":
[  0] AIDR_EL1                 = 0x0000000000000000
[  1] CLIDR_EL1                = 0x0000000000000000
[  2] CTR_EL0                  = 0x000000009444c004
[  3] DCZID_EL0                = 0x0000000000000004
[  4] GMID_EL1                 = 0x0000000000000000
[  5] ID_AA64AFR0_EL1          = 0x0000000000000000
[  6] ID_AA64AFR1_EL1          = 0x0000000000000000
[  7] ID_AA64DFR0_EL1          = 0x000000f010305009
[  8] ID_AA64DFR1_EL1          = 0x0000000000000000
[  9] ID_AA64DFR2_EL1          = 0x0000000000000000
[ 10] ID_AA64FPFR0_EL1         = 0x0000000000000000
[ 11] ID_AA64ISAR0_EL1         = 0x0221100010210000
[ 12] ID_AA64ISAR1_EL1         = 0x0011111101211052
[ 13] ID_AA64ISAR2_EL1         = 0x0000000000000000
[ 14] ID_AA64ISAR3_EL1         = 0x0000000000000000
[ 15] ID_AA64MMFR0_EL1         = 0x0000011100101125
[ 16] ID_AA64MMFR1_EL1         = 0x0000000010312122
[ 17] ID_AA64MMFR2_EL1         = 0x1221011110001011
[ 18] ID_AA64MMFR3_EL1         = 0x0000000000000000
[ 19] ID_AA64MMFR4_EL1         = 0x0000000000000000
[ 20] ID_AA64PFR0_EL1          = 0x1101000120110011
[ 21] ID_AA64PFR1_EL1          = 0x0000000000000021
[ 22] ID_AA64PFR2_EL1          = 0x0000000000000000
[ 23] ID_AA64SMFR0_EL1         = 0x0000000000000000
[ 24] ID_AA64ZFR0_EL1          = 0x0000100000110001
[ 25] ID_AFR0_EL1              = 0x0000000000000000
[ 26] ID_DFR0_EL1              = 0x0000000000000000
[ 27] ID_DFR1_EL1              = 0x0000000000000000
[ 28] ID_ISAR0_EL1             = 0x0000000000000000
[ 29] ID_ISAR1_EL1             = 0x0000000000000000
[ 30] ID_ISAR2_EL1             = 0x0000000000000000
[ 31] ID_ISAR3_EL1             = 0x0000000000000000
[ 32] ID_ISAR4_EL1             = 0x0000000000000000
[ 33] ID_ISAR5_EL1             = 0x0000000000000000
[ 34] ID_ISAR6_EL1             = 0x0000000000000000
[ 35] ID_MMFR0_EL1             = 0x0000000000000000
[ 36] ID_MMFR1_EL1             = 0x0000000000000000
[ 37] ID_MMFR2_EL1             = 0x0000000000000000
[ 38] ID_MMFR3_EL1             = 0x0000000000000000
[ 39] ID_MMFR4_EL1             = 0x0000000000000000
[ 40] ID_MMFR5_EL1             = 0x0000000000000000
[ 41] ID_PFR0_EL1              = 0x0000000000000000
[ 42] ID_PFR1_EL1              = 0x0000000000000000
[ 43] ID_PFR2_EL1              = 0x0000000000000000
[ 44] MIDR_EL1                 = 0x00000000410fd4f0
[ 45] MPIDR_EL1                = 0x0000000080000000
[ 46] MVFR0_EL1                = 0x0000000000000000
[ 47] MVFR1_EL1                = 0x0000000000000000
[ 48] MVFR2_EL1                = 0x0000000000000000
[ 49] REVIDR_EL1               = 0x0000000000000000
[ 50] SMIDR_EL1                = 0x0000000000000000

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
------------
Changes from v4 -> v5:
- Moved MIDR_EL1.Architecture to arm-v9.0-a-v1
- add SYSREG_ID_AA64MMFR0_EL1_TGran4 to neoverse-v2-v1
---
 hw/arm/virt.c           |  1 +
 target/arm/cpu-models.c | 97 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 98 insertions(+)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index a36c1561c9..05b6d49543 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4155,6 +4155,7 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
     }
     if (kvm_enabled() && target_aarch64()) {
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1")));
+        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-v2-v1")));
     }
     if (target_aarch64()) {
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
index 7095913534..13c973eef3 100644
--- a/target/arm/cpu-models.c
+++ b/target/arm/cpu-models.c
@@ -13,6 +13,9 @@
  * Assumptions:
  *     - All named CPU model properties are idempotent.
  *
+ * Current Hierarchy:
+ * arm-v9.0-a-v1
+ *   neoverse-v2-v1 (r0p0)
  * SPDX-License-Identifier: GPL-2.0-or-later
  */
 
@@ -129,8 +132,102 @@ static const ArmModelPropValue arm_v9_0_a_v1_props[] = {
     MODEL_PROP_END,
 };
 
+/* Neoverse V2 CPU model (TRM 102375, r0p0), inherits from arm-v9.0-a-v1. */
+static const ArmModelPropValue neoverse_v2_v1_props[] = {
+    /* MIDR_EL1 */
+    MODEL_PROP("SYSREG_MIDR_EL1_Implementer", NUM, 0x41), /* ARM */
+    MODEL_PROP("SYSREG_MIDR_EL1_Variant", NUM, 0x0), /* r0p0*/
+    MODEL_PROP("SYSREG_MIDR_EL1_Revision", NUM, 0x0), /* r0p0 */
+    MODEL_PROP("SYSREG_MIDR_EL1_PartNum", NUM, 0xD4F), /* Neoverse V2 */
+
+    /* ID_AA64PFR0_EL1 */
+    /* Neoverse V2 implements CSV2.2 but CSV2 is capped to 1.0 by KVM */
+    /* AMU and MPAM are not supported by KVM */
+    /* SEL2 is left not implemented for non-virtualized VM */
+    /* EL2 and EL3 are not implemented for non-virtualized VM */
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_SVE", NUM, 1), /* FEAT_SVE */
+    MODEL_PROP("sve128", BOOL, true),
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_RAS", NUM, 2), /* override; FEAT_RASv1p1 */
+
+    /* ID_AA64PFR1_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64PFR1_EL1_SSBS", NUM, 2), /* FEAT_SSBS2 */
+
+    /* ID_AA64ZFR0_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_I8MM", NUM, 1), /* FEAT_I8MM */
+    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_BF16", NUM, 1), /* FEAT_BF16 */
+    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_BitPerm", NUM, 1), /* FEAT_SVE_BitPerm */
+    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SVEver", NUM, 1), /* FEAT_SVE2 */
+    /* Other ID_AA64ZFR0_EL1 fields are SoC opt-ins */
+
+    /* ID_AA64DFR0_EL1 */
+    /* KVM does not virtualize FEAT_TRBE, FEAT_TRF, or FEAT_SPE. */
+    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_CTX_CMPs", NUM, 1), /* 2 context-aware BPs */
+    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_WRPs", NUM, 3), /* 4 watchpoints */
+    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_BRPs", NUM, 5), /* 6 breakpoints */
+
+    /* ID_AA64ISAR0_EL1 */
+    /* Many fields are SoC opt-ins; no mandatory overrides from Armv9.0-a-v1 */
+
+    /* ID_AA64ISAR1_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_I8MM", NUM, 1), /* FEAT_I8MM */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_DGH", NUM, 1), /* FEAT_DGH */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_BF16", NUM, 1), /* FEAT_BF16 */
+    /* FEAT_PAuth2, QARMA5 is implemented */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_GPA", NUM, 1),
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_APA", NUM, 5),
+
+    /* ID_AA64MMFR0_EL1 */
+    /* Keep stage-2 translations unimplemented for non-virtualized guests */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran4", NUM, 0), /* supported */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran64", NUM, 0), /* supported */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran16", NUM, 1), /* supported */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_SNSMem", NUM, 1), /* supported */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_BigEnd", NUM, 1), /* supported */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_ASIDBits", NUM, 2), /* 16 bits ASID */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_PARange", NUM, 5), /* 48 bits PA Range */
+
+    /* ID_AA64MMFR1_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_XNX", NUM, 1), /* FEAT_XNX */
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_PAN", NUM, 3), /* override; FEAT_PAN3 */
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_VMIDBits", NUM, 2), /* 16 bits */
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_HAFDBS", NUM, 2), /* FEAT_HAFDBS */
+    /*
+     * VHE is not needed for non-virtualized guests, but KVM does not
+     * support writing to it.
+     */
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_VH", NUM, 1),
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_HPDS", NUM, 2), /* override; FEAT_HPDS */
+
+    /* ID_AA64MMFR2_EL1 */
+    /*
+     * FEAT_EVT, FEAT_S2FWB not needed for non-virtualized guests, but KVM
+     * does not support writing to them.
+     */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_EVT", NUM, 2),
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_BBM", NUM, 2), /* FEAT_BBM2 */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_FWB", NUM, 1), /* FEAT_S2FWB */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_ST", NUM, 1), /* FEAT_TTST */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_IESB", NUM, 1), /* FEAT_IESB */
+    /* FEAT_CCIDX not virtualized by KVM */
+    /* FEAT_NV not presented for non-virtualized guests */
+
+    /* CTR_EL0 */
+    MODEL_PROP("SYSREG_CTR_EL0_IDC", NUM, 1),
+    MODEL_PROP("SYSREG_CTR_EL0_CWG", NUM, 4), /* Cache-writeback granule */
+    MODEL_PROP("SYSREG_CTR_EL0_ERG", NUM, 4),
+    MODEL_PROP("SYSREG_CTR_EL0_DminLine", NUM, 4), /* 64 bytes */
+    MODEL_PROP("SYSREG_CTR_EL0_IminLine", NUM, 4), /* 64 bytes */
+    MODEL_PROP("SYSREG_CTR_EL0_L1Ip", NUM, 3), /* PIPT */
+
+    /* DCZID_EL0 */
+    MODEL_PROP("SYSREG_DCZID_EL0_BS", NUM, 4), /* 64 bytes */
+
+    MODEL_PROP_END
+};
+
 static const ArmNamedCpuModel arm_cpu_models[] = {
     {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
+    {"neoverse-v2-v1", "arm-v9.0-a-v1", neoverse_v2_v1_props},
     {NULL, NULL, NULL}
 };
 
-- 
2.50.1 (Apple Git-155)


