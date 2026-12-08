Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D81606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=ACCBlIhr;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=oZ81BNTD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJ9-0002Yx-Im; Tue, 08 Dec 2026 10:40:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIr-0002GQ-Uv; Tue, 08 Dec 2026 10:40:30 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIf-0003aJ-S7; Tue, 08 Dec 2026 10:40:23 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekv7w540495; Tue, 8 Dec 2026 07:40:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=ru/AotaDVovBaIB5Mw8sua1/veol9vW5hjg47qJMa
 Tg=; b=ACCBlIhr0a3ivCFs5JgJqu9Pi4p6GIKdTOLmcDPcvUR5Jn7XN7Nw8Mf5t
 wTcpVQA6PtGER9j1uSi5CaG9VAZK9We07LbcIlgQQU74Ccfl2yf7RGpzj7rBavop
 l2h46NwF0m05Bb88aGnUdcnISlRgmtCr/tGaBNc+1rtIsWlQFKwmdirGEKiB90v4
 Yx3Qt4gAl1WH0URYUwDmqXl0A5TF5Pp9OiBpaWVM+i80T2fiut4DYJNVm2/7PlGB
 8NwFZnKdnZ2FBW1/Ofmr6+WS0M3ACe6/Jku/QfMo++ewBjquVOQ5MBSQ+NFF9sJz
 aNfhaUzr52XDZbfk9Euv2glgCt6Xg==
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11020136.outbound.protection.outlook.com
 [52.101.193.136])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfgm1m-4
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SPinCNOpw90lXtlA/mW1FdQSIo8OYjmyY94q0ZaMlHli6tpOYUQUIQnpoUqzGAK4JGMuiixvRu6hsvBg9pf7fMefoerZ+tX+dRU6YtlSK8YiNSDrrWvim24M3V+aerOadunIh4sXeGeg0pkLeQlPpE4vTN/uCdb3AVOIm/Oj0sEEHtjewQTEuAvGRnlJtazHfPsWX4HPkcV5QkyB1liuulVsPT3dgMGmYBAMQvYtKZddFosu35VE708ipOXEQMO9afrDbR7FSjHj5Fqthtgj/6cVHhCcgN0ERzNxCDMAb+mUzzvSAnYiHLqFn6Ql7yifYCVgbY3lQgohFeUJrfpuXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ru/AotaDVovBaIB5Mw8sua1/veol9vW5hjg47qJMaTg=;
 b=Rt31gg5D2Uw6/1QTM2dQrIlHS2Sa4EMkDielCK5h1v4Y9p0V8pD5Oddb02hU1iiUahD+7cYaGVndL9Gdk88YMt1AIobDAHhA9+RPhZqxd2TBaqCjTTH2/wN/j/Afr8M/2CnIn3/+wSwSaHpQ8ZgKTDaH4PavvSB7Ho32a0XJPo7URTw7+lCxfAAt7YzhJMUTR6CX5JWL71TKBFltHsP9YrPVszfAdi2rBbJDOYEUTx/uZombhPde3PmhQ1Gxi5qdc3zdb4D7HOq9ZHGs2jLdbMvsSK34nFhiM6pymjxYqvQqjm5nckqoub8Tc9PWNCdi/NktryvmUgSUd++OqPPN8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ru/AotaDVovBaIB5Mw8sua1/veol9vW5hjg47qJMaTg=;
 b=oZ81BNTDGAEeu2anRPCkNaWSNilnS1RtE8A4aLGxz2eOOjz5Hgyaf8cS9Rpgw7i8/uaCta+vWfwEDdDc+Zn0LuRWn90ID698LkKvM0snbd2o1NDwLDyIQ2cBLfD9Fl3P8Av6oOvJx/jCl/f0zyPUGW6fK4/OcfyBxSyYbSxl0nBtgEbHeS4vxESLTWTq+/m+SfIMJV7Io4DHmNwDgD+jL2FKgTJ9tnV88dF2mSvsTDvdGG59JZIW+yKjDzqVbposSqugN3nt2U/x3bZjcvvkI/lMvDAhUzNu3n9TAYYRaaBWDtHvoP31CajBfiWWisnKjWVcodiHC59hsDI4TvhgBA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA0PR02MB7337.namprd02.prod.outlook.com (2603:10b6:806:ed::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:07 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:07 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 17/21] target/arm/kvm: compute host-supported values
 for ID register fields
Date: Tue,  8 Dec 2026 15:39:32 +0000
Message-ID: <20261208153936.1773531-18-khushit.shah@nutanix.com>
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
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|SA0PR02MB7337:EE_
X-MS-Office365-Filtering-Correlation-Id: 936c404d-5b45-4bb7-daad-08df5541892b
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|261021135927099003|261021133027099003|261021123027099003|261021130227099003|56012099006|261021121427099003|261028144727099003|261022113327099003|261026130827099003|261026135527099003|261022105027099003|261026140227099003|261009223027099003|261026121527099003|261022115727099003|261022075727099003|3023799007;
X-Microsoft-Antispam-Message-Info: +ge9RSg6QSEMdZTnyGz29C/fA1wd2tOFWiMsVwJC28WWsD2DZ2EGyZYHVw6t/WZ/MchUJ6UbXobN+LlbHsJclVpwsL5QhMMvNlvP75VXtctKnUhGlq4g3uhp7NVCGeSLrz7Y48diA8CwVXKxgvMT7CNUezYoXBIMVn5H2BzKexYiReiy+BzipSxeb3GbI3vAoWF8mzT8ETIPPeuy2MCV87CV8XyJD/sxDZ/zWU06lxePU4tzboXGp6Kqc+US9fNyiKrdlll6monMazBfP6Pi17ByDWVcA7Eqrgcf0RcZD6J5toaExtUnP8tw+du+yUAvNGKloX5RQUX9DARg2ia1tTeW8cc/jioify8H1+1blqIVUye3rxE4aLX3vBgGKF3aB7kai+h9uLYfA9G8FMFhpL6QGbHnRrlK7d9ns17cbGLtRSYmIoNMy9eEnsUXCTbgn1dbmXXPrbUSs5DzYSOxF55rNfzzFP53peIlQFoTRYae2sXkLgRWwxs8yh9haMo/FNcY15EaeWbgLiHVATEKqFXTipRcVOJGWX0V9ZS4mAIfOOJDgI7/rT2/xJEKCLZIdC3l20xrAI8hZCb7n19JItYLj3CDC5pqE4Nzt69UC+AH8cbRF20Gy5VF36lJ3taAcHONbBToEBuooqVrO/ZVH/fOaifhAO+LcS2KR7Zbc7k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021130227099003)(56012099006)(261021121427099003)(261028144727099003)(261022113327099003)(261026130827099003)(261026135527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261026121527099003)(261022115727099003)(261022075727099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MT1HC9EQvzVn/uGuXNhjm7rPoGigJii0IMqZgAv2UI/oSBW1oiGMb+jMmHLo?=
 =?us-ascii?Q?14CzwgM9ntCCfsY7lVRW8vyelcJYbAmBpipRno9bqTpYoC2pUdyK8EhzN6At?=
 =?us-ascii?Q?0ABicud9evdNkKXdknBlqPvAp7NZrAxiM5WCr92q1pF7Os0RYYjzMiNOrcsR?=
 =?us-ascii?Q?tFH+qEDwrdHrorCdc7WmGA/QRJggIH+wxNOtWWF8cWoay1ZBbWZrxY+KEEtX?=
 =?us-ascii?Q?rqyXoZtvSMaHC0vfrxEwb2/iREF5cV0dO+h4NG8L2O8kxhXSWs3XEcYDXYy2?=
 =?us-ascii?Q?07cQ22EfkndyBDdOaC4vVZJ71BcG7BWnpdbMnGO/y7iQjxKsFFtfasMMed51?=
 =?us-ascii?Q?nVwzsa1q7qyU7jT18nFbEeFJGwmRmgs/jUkBAV3lmETKVPbxUJvqRw9UzgoV?=
 =?us-ascii?Q?Y2ZbJCSmj4OoqNrnrpotneJvChaUS4vgixZrEOzv3rqyL8uor6lbGNM18pZc?=
 =?us-ascii?Q?KVLXOf9FeRWmPxqsDqTqQIP+OHz+G90zxGi42s4Ozc7Zvsvmx+LE8NVvCQTn?=
 =?us-ascii?Q?hPWH8DE1/RlnoyRG8IlnH5blijtFJToSbLsJsZ1h0PhbA0nBWSVYlEh73z0E?=
 =?us-ascii?Q?FQoe0NI1lvAPt+yCdSU3WkMkYtL4kh8pRJ+RDqy3T3lAEVvlkIodJxDW1Z82?=
 =?us-ascii?Q?wsYycaRtzdLU1ScyaFKMOjlybyeia7w+SR55CXMVbNqVn8iDYlMmCQ4dTaAT?=
 =?us-ascii?Q?O3y5DfA8lzaaCnTGgM/7zkxqA18zwIvNMQ0XhHvzwNZrR2F9brxDOz4Z4el6?=
 =?us-ascii?Q?f34KOQJCbr79BXhybKLj5FCpf+dYTXScC7kxSJbgJBzggWpm8GSvS0L6hBij?=
 =?us-ascii?Q?ZfI8TSEGVhu0iE6FTu6z0oCpKiz2DnBss6AUqeKi5dX+Ccnqh5S0vbU0OYC0?=
 =?us-ascii?Q?+8t/IhPQAYzBQtBOWJ/5tolJ9py9Paz6jsDFrsYzkIc7d09yXgsn6TFlzUdK?=
 =?us-ascii?Q?JbBGfNvdouCCL0dCpCYzyIpmLh86mIUIf2XKKgbJWc2rMblMD1IZTn8I91XE?=
 =?us-ascii?Q?xCcD5Cuvkfjpo1oIcoqfqEVHJtOWaEXHTPXLY27PppgFuLlq+MlGdMXd0jSz?=
 =?us-ascii?Q?COqJ+sKaDyEBg2hkjucfwLQSa3XxD+8CwvwFJWSW46wGvmfsIhUi8EiZ8l/5?=
 =?us-ascii?Q?qr3eRnbGGQnkI8utwDZVht/52/U8i67dfmcqiC8F95MgnvtAUZz3piFojZuI?=
 =?us-ascii?Q?FFWRZPgqN5ZxUy2ovDYv5QErhvxILySiSd1R+sX4IIThxaWDWJDZ1tUnA70B?=
 =?us-ascii?Q?lp3oAJO8JKmnv0EVz13sAh89Bl2QHHHg7kiPKSgMVUH9BF8txpNV58QV6Aus?=
 =?us-ascii?Q?8vkN56WbNS2hoEz/3JFVT1zJRoWqCG1bfsECtq8/WF0u/bYCbB+/ZjSBlKyz?=
 =?us-ascii?Q?Rpt6EuyPXFPUtA9Rjl5w6NFNlqFi7/g/UfrtZYZ/A6XiLtfIGIum0cpyvcjX?=
 =?us-ascii?Q?uOpHTtAG8b0TVAC5zA67sB/XpOW/ffuWBs/adQmMVg+Ffyon0M2WScb3sjX1?=
 =?us-ascii?Q?jaEtE7ioeGGqAoVYXDgsrChkut2vpjW1ot4sSmgiOyLoySt6IMH3D3rAAIi9?=
 =?us-ascii?Q?F+aWnuX8BQp9i7G48RwRn3UlAi//tRq9P1NqTehpfJyyqBYGcDW/9tUJcJru?=
 =?us-ascii?Q?TOsXxtxUhC6GqodK0epnATj2uA4l+EIJekXJeJA/Y668cPM2i5/EvG5RRkCu?=
 =?us-ascii?Q?qTlbRG7AtqaBEUkXMolLcbn4J5KxSDLdWpTYXS1LxvqlnQkn2FJ2aUO/6rvf?=
 =?us-ascii?Q?q4U37r1MMBo6r9n2jwKE+EJOgdqJy6c=3D?=
X-Exchange-RoutingPolicyChecked: LWTb02Rcv1FQLTynR29orNafuWtUQIc/lxkiegA5YZLFAZab2GF9P0mNoSlW4z1EvAbBXYgT+zWrwhPXil709/wZkh/fNzxTqD2P1yF9/megnJJaxJmD65qLif1fSgCdne+spgqnbMcMUJ6XA0X9Zpo5Ay25k/jAYgmzVefNb1HgIqVh9NeEU6j7DrsojCoBeFIjTYqrSSdVQk2eyeQUK55COioXXJlaGuyVETXLKFpONB66X1TNekYmHK3YdIZLGe/PjhKFO4XpRAtJjm8iTlXUlyXj5shF9AeNRnRRMtL1QMNeB6cE+S6Vnu18zjq/yaEtiC84ly+cWPw5wipmhw==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 936c404d-5b45-4bb7-daad-08df5541892b
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:07.3622 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Up9hCvYu1aha40u4YwQ3jarB5gi8BbCdccS2RubzEWMaycRIJ9vWmvn1Yx8PIX3TCso1i3B2MYFQ7MWmhfcvtb3fR9AdQ7AvWGQdajBBMX0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7337
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXx/vbOcVmncR3
 k7ppI3oYoeKe+oZftpe/YFSXsaEPYaSHaaLYAhyHDUF+LoX7moIdK8zwtVhCEMjGSs7rxBdAF2O
 BCC7SuIWd61cB9l2y++cpeH/jaikROA=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1824dd cx=c_pps
 a=7KKYEoKmDP67vAiH5G4Tpg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=P5os-ZMw9VINzetS9pQA:9
X-Proofpoint-GUID: a8ArwUuZ13LD6qZJAJUmaEclJkLzxAhY
X-Proofpoint-ORIG-GUID: a8ArwUuZ13LD6qZJAJUmaEclJkLzxAhY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX4bUOe5kSjnLx
 T/BJ4hil8TSIZLlicH63nJX7OV6QgfOe6d0zRuG4D1yzuntSvPGJHCd65kffsBI1OLxTn5PCUhP
 RVplpUICUC6ZBEoOhWBPRtSJfSKZf0FS3mAAz9EQqphARxYAFfKx7GGU/GBEAK/S/DzjhV0oHqh
 yy0Jyx2HjN0qNuFiy3txVyCVgFX4+enh10SfxXw3NvCu6OMD4USw0/MNpc1OyEqnVWogNiS3jCE
 dRXI+r7Sc02abwwVgxTG2DOwR/GVLuQRWGEwq1zarnDYJyJ+oLJ9Ig6KSIJsZD5N7xbbH5PuHep
 0AkTy2nTX7VbyR5wN+Onp5A6FTxNCWmJls95IGgH5ux4ZE42gNRHdPcJSAwf0WpGoij9LNpX+fE
 tuVAiHnAnL7k7RLNTahimvuZ4nproGKeEg4oCpvKT+HY8TCbSspf3pPFTxs+fllNp2Fa4LNETv8
 wX+SENqjQIn/rOXSYMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=khushit.shah@nutanix.com; helo=mx0a-002c1b01.pphosted.com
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

Add kvm_arm_field_get_supported_values() which, for a given ID register
field, builds the set of values KVM allows it to take on the given host.

Non-writable fields are pinned to the host value. Writable fields follow
their per-field constraints. This function must be updated when KVM
starts exposing a new writable field that is not lower-safe (which
should be an exception than a norm); hence the special handling of
TGranX_2/SpecSEI/L1Ip/MIDR/REVIDR/AIDR.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
-------------------
Changes from v4 -> v5:
- Directly return GArray from kvm_arm_field_get_supported_values
  and directly take in the host_val.
- Not adding yet another list of QEMU writable register as a case of
  non-lower safe field becoming writable is rare.
---
 target/arm/kvm-stub.c |   6 +++
 target/arm/kvm.c      | 112 ++++++++++++++++++++++++++++++++++++++++++
 target/arm/kvm_arm.h  |  16 ++++++
 3 files changed, 134 insertions(+)

diff --git a/target/arm/kvm-stub.c b/target/arm/kvm-stub.c
index 4c5b68d608..4e2c842585 100644
--- a/target/arm/kvm-stub.c
+++ b/target/arm/kvm-stub.c
@@ -142,3 +142,9 @@ void kvm_arm_destroy_scratch_host_vcpu(int *fdarray)
 {
     g_assert_not_reached();
 }
+
+GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
+                                        uint64_t host_val)
+{
+    g_assert_not_reached();
+}
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index ccf444ffe2..fe7104f295 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1310,6 +1310,118 @@ bool kvm_arm_cpu_post_load(ARMCPU *cpu)
     return true;
 }
 
+static bool field_matches(const ARM64SysRegField *field,
+                          ARMIDRegisterIdx index, const char *name)
+{
+    return field->index == index && g_str_equal(field->name, name);
+}
+
+static bool arm_field_is_signed(const ARM64SysRegField *field)
+{
+    return field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran4")    ||
+           field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran64")   ||
+           field_matches(field, ID_MMFR0_EL1_IDX, "InnerShr")      ||
+           field_matches(field, ID_MMFR0_EL1_IDX, "OuterShr")      ||
+           field_matches(field, ID_AA64DFR0_EL1_IDX, "DoubleLock") ||
+           field_matches(field, ID_AA64DFR0_EL1_IDX, "PMUVer")     ||
+           field_matches(field, ID_DFR0_EL1_IDX, "PerfMon")        ||
+           field_matches(field, ID_AA64PFR1_EL1_IDX, "MTE_frac")   ||
+           field_matches(field, ID_AA64MMFR4_EL1_IDX, "E2H0")      ||
+           field_matches(field, ID_DFR1_EL1_IDX, "MTPMU")          ||
+           field_matches(field, ID_AA64PFR0_EL1_IDX, "FP")         ||
+           field_matches(field, ID_AA64PFR0_EL1_IDX, "AdvSIMD");
+}
+
+static void ranges_add(GArray *ranges, uint64_t min, uint64_t max)
+{
+    ArmFieldRange r = { .min = min, .max = max };
+    g_array_append_val(ranges, r);
+}
+
+GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
+                                           uint64_t host_val)
+{
+    bool is_signed = arm_field_is_signed(field);
+    GArray *ranges = g_array_new(false, false, sizeof(ArmFieldRange));
+    bool writable = extract64(arm64_id_regs[field->index].writable_mask,
+                              field->shift, field->length) != 0;
+
+    /* A non-writable field can only ever hold the host value. */
+    if (!writable) {
+        ranges_add(ranges, host_val, host_val);
+        goto done;
+    }
+
+    if (field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran4_2")  ||
+        field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran16_2") ||
+        field_matches(field, ID_AA64MMFR0_EL1_IDX, "TGran64_2")) {
+        /* Either support the host value or the "off" value */
+        ranges_add(ranges, host_val, host_val);
+        if (host_val != 1) { /* 1 = "off" */
+            ranges_add(ranges, 1, 1);
+        }
+    } else if (field_matches(field, CTR_EL0_IDX, "L1Ip")) {
+        /* Only safe to downgrade to VIPT, other values are reserved. */
+        ranges_add(ranges, host_val, host_val);
+        if (host_val != 2) { /* 2 = "VIPT" */
+            ranges_add(ranges, 2, 2);
+        }
+    } else if (field_matches(field, ID_AA64MMFR1_EL1_IDX, "SpecSEI") ||
+               field_matches(field, ID_MMFR4_EL1_IDX, "SpecSEI")) {
+        /* It is safe to upgrade SpecSEI to 1, other values are reserved. */
+        ranges_add(ranges, host_val, host_val);
+        if (host_val != 1) {
+            ranges_add(ranges, 1, 1);
+        }
+    } else if (field->index == MIDR_EL1_IDX ||
+               field->index == REVIDR_EL1_IDX ||
+               field->index == AIDR_EL1_IDX) {
+        /*
+         * No restriction on value that can be set for implementation ID
+         * registers fields.
+         */
+        uint64_t max = 0;
+        if (field->length == 64) {
+            max = ~0ULL;
+        } else {
+            max = (1ULL << field->length) - 1;
+        }
+        ranges_add(ranges, 0, max);
+    } else {
+        /*
+         * After handling the special cases, other writable fields are
+         * either lower-safe or signed lower-safe.
+         */
+        if (field->arch_value_ranges_count) {
+            for (uint32_t i = 0; i < field->arch_value_ranges_count; i++) {
+                const ARM64SysRegArchValueRange *r =
+                    &field->arch_value_ranges[i];
+
+                if (is_signed) {
+                    for (uint64_t av = r->lo; ; av++) {
+                        int64_t v = sextract64(av, 0, field->length);
+                        int64_t hv = sextract64(host_val, 0, field->length);
+
+                        if (v <= hv) {
+                            ranges_add(ranges, av, av);
+                        }
+                        if (av == r->hi) {
+                            break;
+                        }
+                    }
+                } else if (r->lo <= host_val) {
+                    ranges_add(ranges, r->lo, MIN(r->hi, host_val));
+                }
+            }
+        } else {
+            g_assert(!is_signed); /* No signed field with no arch vals */
+            ranges_add(ranges, 0, host_val);
+        }
+    }
+done:
+    return ranges;
+}
+
 static int
 kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
                         uint64_t newfv, uint64_t *appliedfv, Error **errp)
diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
index 7b9cf8a733..fb750ceaea 100644
--- a/target/arm/kvm_arm.h
+++ b/target/arm/kvm_arm.h
@@ -173,6 +173,22 @@ int kvm_arm_read_sys_reg64(int fd, uint64_t *val,
  */
 void kvm_arm_add_vcpu_properties(ARMCPU *cpu);
 
+typedef struct ArmFieldRange {
+    uint64_t min;
+    uint64_t max;
+} ArmFieldRange;
+
+/**
+ * kvm_arm_field_get_supported_values:
+ * @field: The field to get the supported values for
+ * @host_val: The host value for the field
+ *
+ * Returns a GArray of ArmFieldRange structs representing the supported
+ * values for the @field
+ */
+GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
+                                           uint64_t host_val);
+
 /**
  * kvm_arm_steal_time_finalize:
  * @cpu: ARMCPU for which to finalize kvm-steal-time
-- 
2.50.1 (Apple Git-155)


