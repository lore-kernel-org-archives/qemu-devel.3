Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C1A606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=PNMXgZsX;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=uTeRwofx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayfd-0000lY-1l; Tue, 08 Dec 2026 12:08:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycD-0006Dq-OV; Tue, 08 Dec 2026 12:04:52 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayc5-0007VE-T3; Tue, 08 Dec 2026 12:04:30 -0500
Received: from pps.filterd (m0127838.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkvdA3649541; Tue, 8 Dec 2026 09:03:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=9+PsHIC/W4p/f7AsTM4crSmt1xLmO3sqp0vWzP89i
 Dc=; b=PNMXgZsXo2rpHxNxAaLmeUxbvhdvkad31oNupimj5nA/oZFWPTLep6swT
 lDGwb62FiWv8eaVcAspYtZFxYuwSuHp2wBoXz6kGxbHta/xisMsFiv2cN6SCjIBw
 JeinNY5irCcw22QXppD25vGEyVKRqz8gY9Kv1/2Dgu+4b+nthRC7qZc1Lt6J9Gss
 tfVEBI9n6MY9kP2G/qG29HucMQcc6gPDrIF1ZPmeuJZcqc485FnZCveycAu31rIN
 upY8rUYs3mxbBr7WJkaGiDxhBXaBChTlV/rA6duxGKUIs/1fOncBXY/qGelNj949
 Ry5Vv46S3HrVnEAq5pWqVB8BxnKFA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023096.outbound.protection.outlook.com
 [40.107.201.96])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jednuhas5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:03:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P64H9sl0hhrUA3GNCkq5/AfED4QP26iiPpttL5f6klcLRwPt85g2StX3U2aJstTL1ZI3c72I4FIIbTCJYo9wxg8iwvGsphpJybq5GU5IKWPah8ba1g2bUNI9ExPyjS0CV9OHGa65LSMVEaKyEsr0DKwcT3lBMIhs6zRa7q6OU5rnPjn1hYKabhkN3OuOQa9dwea8OPRxB4+iX343ZCN24huH9Dga4fQVKYNQjzBg4/CcvkUfA87VUlIObreyvf4NjTKFi4k5fQczjWvceL4TiRCTr3EIKdBd7BtRFjQVczGOdat1/AKAWV8n57M+f1ZgCWLORpPmFnSwBf1Ugimwcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9+PsHIC/W4p/f7AsTM4crSmt1xLmO3sqp0vWzP89iDc=;
 b=QUf/sr8wENVIBh51FWcmzbwhKwUFo+4qHIp/0GyRU3Y2BBatKUNrk0F1zqIsuSTVG6DSUiEfLbdBlitg54kMhrxBNWIevgbKAOEHqg82O2hvJZGBWTvLakA0GWIPLc1ZxB82WOOCXABSy83imXDY4Nw3v28yW7NbfMvEhHXqO3UgB2X8yglNJyVrofQPIKlKANQCamZ73KkLQpOD3F5tvnUSanDj6L/DbQE9NRi30DQb9xav5pMVfA/IP0A18ZsLVJXPX8WiamvRh5GcfQJZLZyj0VU+bHjzZEzmNOOdmkiqZ8Apqf/TdKyLwqc7iybWX2CFLdOOV6tbScC1X0MCyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9+PsHIC/W4p/f7AsTM4crSmt1xLmO3sqp0vWzP89iDc=;
 b=uTeRwofxd/eFt0BsU/jCdq6FeW0PvaIPX9Ops2p7qQ/FnsTo/MchRmjVlY5dFHSkYEbD4oVpODKQHjW/PrzSHx6tUtmP6reR7iMZY9M2A9KPYxJGDGrM3caWIf/2FGYk68T77u/KYvF/IAIgfToRW5zLhoMzc7qNJqbzkXqQ0MMrPKgOetBFmgkTTZZV5WHByRxw58jcWUOS5AskGaPg+kpfNXKWYC0DsMOMzjoGn8tufrI70KYXogcTpOcSKUw1gAHCKsJhvaJC7ipV3SA5Mpj06JsThYU7ohUy+3BFTUfVrIWfWijblmJ0HMmfVjFogR+3aoDeSHMS0av/kr5h+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by SJ0PR02MB7629.namprd02.prod.outlook.com (2603:10b6:a03:32c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:03:56 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:03:56 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 08/27] hw/gpio/pca9552.c: add write_reg function pointer to
 PCA95xxClass
Date: Tue,  8 Dec 2026 17:00:05 +0000
Message-ID: <20261208170322.2021845-9-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR04CA0002.namprd04.prod.outlook.com
 (2603:10b6:a03:217::7) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|SJ0PR02MB7629:EE_
X-MS-Office365-Filtering-Correlation-Id: 92671cec-c9b8-4984-c96b-08df554d3e7e
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|921020|261102123227099003|10067099003|56012099006|261021123027099003|261009223027099003|261021121427099003|5023799004|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: mM7B/ptEEMid9vhrghML18+GP6X2rXMi/n3FQ47VOnGeboQ4ONTc55mNEY6l6Jfpr33ShStNMBiJ5Kr+e7bUSOXojCzUFpF77+JnEz3wfqa+Zchm+mfyP/Mwu3BfJU79fkSsxyD0+QmqxVvg0CDDFKzS+Y1MPuXgEgSGqWURFI2a9hfpWwut8Y1CcQ/KcDFLdP+k9DzgPHliwAkWX/SDV82S+g9ew60PS+1ntRm3e2LWohR/4Nr0D8wXNEbwWR1iLnKYiuBf32Dk6Ph7jT+4RQyrNmrgf09OYblRe1fjxzkS0t4JYp6x1UHVbD6mK40+HxfRfGziNblPm6t2KSuZqBeSjfKC5MJjMhbs30eFov6XqINQeljL0t1I7ak9bbiBOSzjjC3Es6enr2DT27259v0JO0i6t6jT5m+y/JQsOUFe4JfGxkAH/9fN1eWEP5c2mXkrVPnM5F22IRz0hNbPSgAJycy5MN+gxkIcnku5kVo+kpaT1ON+xkOP/FrKbejH+kkcF4lNKcFQd4u+upUt83eXP9Jonnqd2qDC56J55CdNVOXtALqt3me8U9rjGLiTUuTuE7ulEpr0SfHgrrM72GFzikPPCFCsWaNiGS7zgPShvBbhoMi4juoagikA4F/O/yeaiphzAzsUmcjn+ORr9RYrY4YicZv7F+Nlw9/YaDYG4HVY/qAFaPnvZTqDqh2EY3/l6SGPygZlCSd9gNnDZIIJoykBoxJtu/dicnyhZJC2nbDRoJWkCVirLyUvrdG5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(921020)(261102123227099003)(10067099003)(56012099006)(261021123027099003)(261009223027099003)(261021121427099003)(5023799004)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1Fc9vGMdHHV4uPNpZpZv1HBbj+fjep5XXjpB3DOo7ELRjqKQBzel4+FdBrFG?=
 =?us-ascii?Q?NUR2ck/HY4qtOY31QVPzlHIkx6qVnmTzGlUOAicB+Jo5AhExD0eJvkadfzmA?=
 =?us-ascii?Q?5fEbnW5RnnWlLP+6jKSqKNAObBDjDUfhTMDSpSnFGT2uFA69gm52Vu+MLlhC?=
 =?us-ascii?Q?cHT6Pnz0DTJq0O+Tcb0Vs2Y/sxDaFS/5BEqF4oeTxygxTArYAqaH+xYSjzwe?=
 =?us-ascii?Q?V2tColdnAi6kOTh6NlTkV/3eQfjS3dzVlqr9Cw7JIY8RJVuShDhW+9oWndh5?=
 =?us-ascii?Q?Jjem+9pKhxvfctSOX7EXa/TsGUX+s9AALdAIRfbaTNT4nD7BpndY6FLW5Bwn?=
 =?us-ascii?Q?x7NO4EoJOhdmra7Tkk3rpuN82UHBHhk2QVzRVvc4byncrIoZasch9obMWm3p?=
 =?us-ascii?Q?sGUfLQ/slszc8uuMVUmz+hU32Ww6/08UOUxO0tt2hRQCPBveKLVk/hRlqi1C?=
 =?us-ascii?Q?3J5BNk0QQqKTSZcIOFqx/twQnvvbn+jTTBOxxP5ixRmIlQ3LuyoCiW3+NNJT?=
 =?us-ascii?Q?5NtGOrfa4fxVOfTKSUk0hrkI/h+fEvnBCAm0r/FKl3LVg8GX6/+x4FaAJGSX?=
 =?us-ascii?Q?MeozOjZlSC4vO9hN/JhFgniq5b/dczmEmtEQ6u1sOs/EM46RYl/MzvBjNlJL?=
 =?us-ascii?Q?dBSXn3r3jb/VuU3L7sx4wwkBC+0c/ygWUaCHQx/8GWv6u4eQQrKb1o6vuYgG?=
 =?us-ascii?Q?Bk52wvmxJcaeXJH5rTBofPVnAPNpTV6/6ty2cC1Ialq/IJNITYFeW/yKrn35?=
 =?us-ascii?Q?qnNjbJknAS6OG8aAYupkRYylQj8eT81r4+XOk/TUolfZzjPnyS8RWbGg2Y73?=
 =?us-ascii?Q?DP3tPNSs1hXN5R3XkdxrxAMl/HGkPK0BBp4rxM73bDK1Gh6hUQ+2Dh//bJHp?=
 =?us-ascii?Q?McQh/bAxw0yQ4G9R9G6aJnvRDpzEhHBl0oa4vkudSoopoS2y4Ov9Xpa1vRxc?=
 =?us-ascii?Q?pMGbMAD08f5elWCDGqDjOTKEAA7hsAMjpYapQ90s25U2UWHmluFzDGJUpQJA?=
 =?us-ascii?Q?rjX3WJ48g73SWPJCvxqGJHkxGK3rLvi+iRkPi4f93h7H5nmVIFfYnY/91YXh?=
 =?us-ascii?Q?ET7Q82zZnJk8xN3lKM6ry/oPDeRFyBXkiaVMmSWvr4FoH9sSIIw+njC5e8Cv?=
 =?us-ascii?Q?nbpEiPG74dGbrhIy5bVCC0UU1mur3CFDfU2RF2RTNuBIfoYD6NsP7bF6HH+z?=
 =?us-ascii?Q?7PaXkKnJDOVyfrv/WMbRXhBoG8P++AvCycW0rrNTiTl3m9GwHhu1jBkrnPBb?=
 =?us-ascii?Q?FduDq+9D1OK6wjZuCvGMAFCRGLVFRvTRteOgqMrxIPcR8LDDP+bMqH71W7qH?=
 =?us-ascii?Q?zGtUGlvC55s13el8qzq1yn/W6wIRS1lpEUhD52qmCb9O399FV0rn62hcRcqS?=
 =?us-ascii?Q?FKZUuesNfQW9p/aXtunEgNYrDeZPq2jwR59ZyLIF4PI+tQEd9Xh2ERIpe1tz?=
 =?us-ascii?Q?85GyuBdW3CJKFmW3hrCg2aie1BXsFtUfnI2LWDC+w5IAVLuFJi7OV62M86rN?=
 =?us-ascii?Q?+l7Sql+FAsz29pQEcyVot3CkiwpJhT2Vs5E6ChL7RU/M+xCzDKBj4YLP8DIk?=
 =?us-ascii?Q?9XHdJqJv2owb10u+KLRnz2V/u1hRQNoAjUmeeDdFyVYjY8z5Z48+GCpcPVMb?=
 =?us-ascii?Q?NwWYl/f7XvQ8hSHnct+V/VFUXQxIXoCnBox9xE42/joVg/swV4tFKP8dxfcD?=
 =?us-ascii?Q?NGp/auS1oV+fH0SL0cNufTV8znOn43PD6Hjja7ja0meqk2TbHHmIfD+0dx1z?=
 =?us-ascii?Q?i7diGKzJL2Gcp/FFvsIOl2K61uwbang=3D?=
X-Exchange-RoutingPolicyChecked: clIKWAWuckVHrSJ4f2dBLWF28bB5I4DSTIS0ARHNzEFPNaNqLjXhvNBFBSiwN78kCtrFhd1DUpZf8uACFsHzWLmisFhjQcQwP59rhzJbSzHcIT7a0CjyW3QBRYw72ppvdBauxJQ9aTFs3Q071J1Fm7KJ79RaHllbx/DbeC3kkCnhoGx3EvNfhas3/MGRfC/gQvDinN+vDgzxkJkHDcfZjxBHygaQrOO3rOEiZhF0DX39UUC/HYGjkL0KSAd+XbEWHT7T4L/+uV3E1Yll+jeYQot//Nw+Nm0JO5DKydASjL7jl1ymmxhQce4DOnkenlyDXT4ezpI+jiuLO+bAX6V6yw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92671cec-c9b8-4984-c96b-08df554d3e7e
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:03:56.1736 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: edjGmXVRbQgxplz4+mSqX1oA+bOA9LjWCVa6hz7JvVwtalCr8Z2dSkZZstcd5puCl5dKRj7boc/kuceHCryOqO8aog0UGPGTUIwGYQ0JSVk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR02MB7629
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXxzANnG38W52D
 3Tqp7MeVUk3CJI+rgdsMye1nJhLpp0yiirsT92XEIT5eBZ93PvYnRIfFrd3aQo15z74MQwHSr9w
 7mKQHRiL9wKZU52tMdyZ2GJ2R+H2bIA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfXyacTOdqqq9/W
 mqW3m1IDGwQkkHQGVskVa9Ych8D7T+bspOzI4XT0XJeG9kwfsIq/+KAyBKqiUMT0Z7hx0RvdXAp
 Xhpwl5z2FNMsuTOPnN++Xb7CWw1f2JAwNvv0II7vkSCMKZeOj+f2TO2Lvt70PVpcjwceBI5+rjp
 Rbu3mIOiiipEEuUDQqwZ1OqD05Kn18dDb/r82c9WmagaHtwIYK5aE0FmUpHWat1hewclg7VX7u7
 sB45ageE2SSVHWs5Umzlc/Mz9MdlfqD23VDMoOOrfwnxla/VCEbZv7x+Et+aW7h2KDJlNchkfp7
 yYIOnoWR4q2UdbKPrFeNP8g+/rmC+PzIqUCLhIAFAzIwcq65Q5weXMX606YKj25rVS9YMMPDnms
 srADJNes6Od20366DePhOYZb0JlHXxvhZtNEFXkJlr3lYNPzr1PW/RzOGLRiAkZAMohaFVXpdYa
 D9BppyWfi06L/45bmqQ==
X-Proofpoint-GUID: 35PkbIIw4ZKwiaSfxxIgSpI3YqaJ0HJr
X-Proofpoint-ORIG-GUID: 35PkbIIw4ZKwiaSfxxIgSpI3YqaJ0HJr
X-Authority-Analysis: v=2.4 cv=XbQcX455 c=1 sm=1 tr=0 ts=6b18387f cx=c_pps
 a=sJccSC7dVDMb2XAcf7Pejg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=1L6crL_YRTbalZ11mEUO:22
 a=64Cc0HZtAAAA:8 a=Dtc4TaJRKQYhKTxdSdAA:9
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

Split the existing register write logic into a gpio variant pca95xx_gpio_write_reg()
and a led variant pca95xx_led_write_reg() and use it from pca95xx_write() which
has been renamed from pca955x_write().

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 76 +++++++++++++++++++++++++++++------------------
 1 file changed, 47 insertions(+), 29 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index b138627796..4fa4da2624 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -53,6 +53,7 @@ struct PCA95xxClass {
     /*< public >*/
     void (*autoinc)(PCA95xxState *s);
     uint8_t (*read_reg)(PCA95xxState *s, uint8_t reg);
+    void (*write_reg)(PCA95xxState *s, uint8_t reg, uint8_t data);
 
     uint8_t pin_count;
     uint8_t max_reg;
@@ -212,10 +213,9 @@ static uint8_t pca95xx_read(PCA95xxState *s, uint8_t reg)
     return k->read_reg(s, reg);
 }
 
-static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
+static void pca95xx_write(PCA95xxState *s, uint8_t reg, uint8_t data)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
-    uint16_t pins_status;
 
     if (reg > k->max_reg) {
         qemu_log_mask(LOG_GUEST_ERROR, "%s: unexpected write to register %d\n",
@@ -223,31 +223,7 @@ static void pca955x_write(PCA95xxState *s, uint8_t reg, uint8_t data)
         return;
     }
 
-    /* Handle read-only registers */
-    if (reg == PCA9552_INPUT0 || reg == PCA9552_INPUT1) {
-        qemu_log_mask(LOG_GUEST_ERROR,
-                      "%s: unexpected write to read-only register %d\n",
-                      __func__, reg);
-        return;
-    }
-
-    pins_status = pca955x_pins_get_status(s);
-    s->regs[reg] = data;
-
-    /* Update GPIO state if this register affects outputs */
-    if (k->has_led_support) {
-        /* PCA9552: Update on LED selector register writes */
-        if (reg >= PCA9552_LS0 && reg <= PCA9552_LS3) {
-            pca955x_update_pin_input(s);
-            pca955x_display_pins_status(s, pins_status);
-        }
-    } else {
-        /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
-        if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
-            pca955x_update_pin_input(s);
-            pca955x_display_pins_status(s, pins_status);
-        }
-    }
+    k->write_reg(s, reg, data);
 }
 
 static void pca95xx_led_autoinc(PCA95xxState *s)
@@ -329,7 +305,7 @@ static int pca955x_send(I2CSlave *i2c, uint8_t data)
         s->pointer = data;
         s->len++;
     } else {
-        pca955x_write(s, pca955x_cmd_reg(s), data);
+        pca95xx_write(s, pca955x_cmd_reg(s), data);
         if (k->autoinc) {
             k->autoinc(s);
         }
@@ -351,6 +327,26 @@ static uint8_t pca95xx_led_read_reg(PCA95xxState *s, uint8_t reg)
     return s->regs[reg];
 }
 
+static void pca95xx_led_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
+{
+    /* Handle read-only registers */
+    if (reg == PCA9552_INPUT0 || reg == PCA9552_INPUT1) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: unexpected write to read-only register %d\n",
+                      __func__, reg);
+        return;
+    }
+
+    s->regs[reg] = data;
+
+    /* PCA9552: Update on LED selector register writes */
+    if (reg >= PCA9552_LS0 && reg <= PCA9552_LS3) {
+        uint16_t pins_status = pca955x_pins_get_status(s);
+        pca955x_update_pin_input(s);
+        pca955x_display_pins_status(s, pins_status);
+    }
+}
+
 static void pca955x_get_led(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
@@ -423,7 +419,7 @@ static void pca955x_set_led(Object *obj, Visitor *v, const char *name,
     reg = PCA9552_LS0 + led / 4;
     val = pca95xx_read(s, reg);
     val = pca955x_ledsel(val, led % 4, state);
-    pca955x_write(s, reg, val);
+    pca95xx_write(s, reg, val);
 }
 
 static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level);
@@ -444,6 +440,26 @@ static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
     return s->regs[reg];
 }
 
+static void pca95xx_gpio_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
+{
+    /* Handle read-only registers */
+    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "%s: unexpected write to read-only register %d\n",
+                      __func__, reg);
+        return;
+    }
+
+    s->regs[reg] = data;
+
+    /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
+    if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
+        uint16_t pins_status = pca955x_pins_get_status(s);
+        pca955x_update_pin_input(s);
+        pca955x_display_pins_status(s, pins_status);
+    }
+}
+
 static void pca955x_get_pin(Object *obj, Visitor *v, const char *name,
                             void *opaque, Error **errp)
 {
@@ -651,6 +667,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     pc->autoinc = pca95xx_led_autoinc;
     pc->max_reg = PCA9552_LS3;
     pc->read_reg = pca95xx_led_read_reg;
+    pc->write_reg = pca95xx_led_write_reg;
     pc->pin_count = 16;
     pc->has_led_support = true;
 }
@@ -666,6 +683,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->autoinc = pca95xx_gpio_autoinc;
     pc->max_reg = PCA9535_CONFIG1;
     pc->read_reg = pca95xx_gpio_read_reg;
+    pc->write_reg = pca95xx_gpio_write_reg;
     pc->pin_count = 16;
     pc->has_led_support = false;
 }
-- 
2.43.0


