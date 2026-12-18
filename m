Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F9B606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=YBRf3t4Y;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=tBAp+zOc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebg8-0001s3-0f; Fri, 18 Dec 2026 12:23:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebfH-0007dN-G1; Fri, 18 Dec 2026 12:22:44 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebfE-0001ds-67; Fri, 18 Dec 2026 12:22:43 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFvT6h2693848; Fri, 18 Dec 2026 09:22:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=b4EVfYqMoiTfbUlPxbkS30hy0WcROP+cRR2BWOOkT
 wo=; b=YBRf3t4YhXRCorik8lYDIlFmSBLmcV0/XFIfz/ZJ5lUTRqaxns3nB7G1E
 YUeGQNd1JHuZoSiks7usw949e9DILRBTVhCVPcElmqo3jTCwHi6AM/EuDjnAWdLJ
 KxoEkGOk7hP5r2sqRBm8INJYK/bU2b98PrDkC7bQpDJYoUWZfxN7JTWEL6HFvvlq
 NK5lZjbSCpKd4Tg1g4H5+KIu1K8yJEV233dInnIkc7R3teIYwmlUDHTJf+ZrZHj4
 wmhXD5NS7FVsb8wSIIUTKGEaNwR61gRVolTPMjIrxoRBtN/ZnRC+EbR4Dd7BmHYE
 xGRwrbd2dzYz4zLYNvyyEVFd5o3TA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023098.outbound.protection.outlook.com
 [40.107.201.98])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm9bcvbqw-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:22:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SQhadRkUawCJeLWBbbLx5mpZcHzkUJH+D/AUFs+e7rkhai8JrvbcGVVC7UDzyHVmrTgwUR+y4iCk5kUPkNVz90OYmhUkiJTaMpaZEueUAJtJbGwGEGBC1qGMXBECcpWhdIAdozBLtTRU55SDuYG/Gxb2lkQVOrIpfTGYd24zhk6sgjrnam60LxNgG65Mygeg8TFoYXJAdqsLMQHKHRN1+0fvDUC8mepIdGaR2GIVTDZJGhOOmgxqNISM/SL6dC0llbC8u3+NZi6ueQiJdnHA57Z91nf5QCYNbOWFt7/kcCOIhGGN36qSWcKzUpADPYKrpBB6hVxtqvd/suC94CuQ2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b4EVfYqMoiTfbUlPxbkS30hy0WcROP+cRR2BWOOkTwo=;
 b=p71eWyizCpaQoXw8mgWkpdeexr7RP44oDpr3IG3/QmR0BxNAQDBsfsbBN/fq9Lwu7SqjOIW8wDvFHtZ72upDvWXxIpYI2avguz9huwhz6CUJqSeyk4m9AuN4YBvb3JsluuCYiplBhFYtHEH7lEcEgVW77+buNfDOGdP+l62/Dg8mbXlDrQLmHNfyFwEeZayztfJQWovG32LdI5cgEOxpzDVNwnJJqPIzil5IGd/2gfB68zIHa0BeyKE1iuH+Ch+oV5FUuVO9lsTsk5UlV7Ou+nTzA1AcARChRa9RStsv27gt7bgbofpRzq23SLEKArl6AMzmaH1qDLGOwEvjYs8KiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b4EVfYqMoiTfbUlPxbkS30hy0WcROP+cRR2BWOOkTwo=;
 b=tBAp+zOcoFnEU51yCzSzooyDyXGC2AKBBfX39Xk2wYEo3MpVrjF9gVBW6lRf8qia7SCgqeeSVfAYMN1fILRtFp4O2CxminLZouZWg0huciHGWQNHfBvUMMB2yIWBM6CYass4Pg9nXkRNH1iqeKbm1X5bTJx/U5k10X4K2YibitKzQa3PMMk54CNpP7p7u7uWhhstI81nXLgys2MdfdbuQczMTxWnmpYn0zoR4pe8WWpL+xioNJ1HKnspnJeUGtm7aIuOfgkkyWAe8RDjXKo6zonYoAvUvhB1ocXtNE2xCSQvlA+tENC0HjFfv76qhnjUzDwIc8DXybr3LX6e2pva6Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by IA1PR02MB11056.namprd02.prod.outlook.com (2603:10b6:208:5ae::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:22:12 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:22:12 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 27/29] hw/gpio/pca9552.c: merge PCA9554 and PCA9536 GPIO
 devices
Date: Fri, 18 Dec 2026 17:18:52 +0000
Message-ID: <20261218172024.793692-28-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0102.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2cf::14) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|IA1PR02MB11056:EE_
X-MS-Office365-Filtering-Correlation-Id: dcf78115-da9f-4790-dfa2-08df5d2b73b4
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|7416014|18002099003|22082099003|10067099003|921020|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|6133799003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: y/50acmd1gTgjmLs204tH7odLj7jqQ7lFg3lP1nJQMiik2AH3cAqCEbyGMqn1L5IEJnCFaMex1gfY7jW2wXt6rzYsSt+GtIVX7oyIbts2CllIPuUoGmyecClfh0slwhkonkMDKhG8Ch3qo8URL8DFRKBbbwAVW07Y9+oHbMJkbdSeyRHuUF270Tr15zzVPFl3e3MFyIOWgbF6Zr4I4roEjNicS6xfAPmD00Xikxje7SFxeZs43OttmR15BXOMlJ8xHDvzx7F61vr0itqLxaIXk+l0GyOYKMfnVhL3y+P1WuWefM2kDaW3sUqIKAMm6VhwR+WzamYy8ImR545gFxg7mJLUojuk1OobolX+OuM7OUET16WL9R8bNV9o5QtuzdIF94AsZm/4tWIYh5dANsinX77541d4ySybijSF72H+gZCONpNWnec9o6gvENARR+omx19Uz0NxRtpSUC1bcWRCPNxFswln/+ZC/lCsHYZipH6yD9aTAYcHt/PCEr39IWe5pgsip4P+wkt9tcWqsKv6/Z1Qqy+qA5atg0CoRlNWOped/tm6AzEhehBq6OhSpWr/sd152IMLUe/CbZx1FlDm6LuRbtMO8BYN5xAwZUuJ7y9VlaS1xihiwh8j6qIgxQovq24+41ij4rr9bLy3TulgmQd5UGEKylOWoVrK3hbqezLYljMtr5ERNf/Q96rhMFUGgGvbwSp360SIS8r5HzG0YPICdijil2fEV6KFqng4bU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(7416014)(18002099003)(22082099003)(10067099003)(921020)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(6133799003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tQ0lnxdnqatFbpYB3hsW67+RQe3p5tvXkLCiWSdQDCN/+XJdj7I7e+sTcqTL?=
 =?us-ascii?Q?Z1GS4BRpaMfvdKEwpGG6fDBT1vPxX3VzWkw8eLsHyil4vCHxf6keAQ5kKXVx?=
 =?us-ascii?Q?sK6yeoyeEfO+iHQspnSljZu89Yp4FfRMtmQwSnDryTwW9tkB79zp1Cy2A+B8?=
 =?us-ascii?Q?m5XtmvF+Nm/6V8mj1+IoA0Ck+tt6UzzOZKW/K60Xy19xv/CCQeCFursKwr6g?=
 =?us-ascii?Q?zZuZdkhIpjlFhoj5m3BgghrApVILI5uUj3bI09214iRSShDoyTiWhGmiYGlF?=
 =?us-ascii?Q?vRs8D/wRhaZs4k0Nhn1BgtVeI0ADAvXrz9f5KsntUZc1+5ojOIhjw7B7i7jg?=
 =?us-ascii?Q?KJoghg33AODxioIOKGxuhsm/y+DuH5RJod5DAPx4pIJZQNJ6uyt3KvuYvipl?=
 =?us-ascii?Q?Tvy8SkFiDJgHLygOXytJOh/aVG8BbAlsuvVgatV147nPz2wslR7rBfGSwgm/?=
 =?us-ascii?Q?P2UyJLEDt9F9zZbFmgiixaSooZXRQu7OcY1J36BTpUec7IaxFNnofdvR+zvP?=
 =?us-ascii?Q?FY3CBSSFZ3JKzR4jkQKhOz9dKHctUOy347BXHpGrw2IIzA5Zfz0HI+ySXjLG?=
 =?us-ascii?Q?LSO4eBepQ2S3g4YXMJZWe+Hh4mx7R0U6KPLrrhsPyuqGGJdZf183gsVD2lC6?=
 =?us-ascii?Q?qoiXpG/LaQWbBrxlxChU85ZEeGfka2hXShTUzgOpoZl2wG40+O6IHGJD80tL?=
 =?us-ascii?Q?iz5cgE4/8p094q7wSNG5MSr9j2BuyErHlo+JMdSmhUHZ2HcwYI5MFgbBYy/B?=
 =?us-ascii?Q?k75thzGu8NbuQaEJgG/rirnCrvX3/DPBlOLC6ksVN44NRVEAM1ReVQOrvZOD?=
 =?us-ascii?Q?oNyrHBRTSl3RUYhQZJsab3TsvK3u3nORO1SIsPs5qlzGblEn2z+/xYdAz7H8?=
 =?us-ascii?Q?OmG+yGnP3d7ItPDA3CMQ3ZHx1SUEIyV9R9NyeaiFrAu9iqkW9zp+k5Ipddqr?=
 =?us-ascii?Q?KjmPAGP1QbtL4BHUW4+tsZ/EvHnpSVIneKC8YVh+z+lhLZDFAUZW8t9WQk0q?=
 =?us-ascii?Q?jsUvE+Ph3s3dGQqLi7dpzIw88QMf7ZlE/dA6E6Qpm4KTQghuHY0UPr2U6NNp?=
 =?us-ascii?Q?+0b9c+XZbJoprgSK09VSoWJ6rxRgx3IWiAKlC27vB3kxxUjiBQnfBGpMi6/W?=
 =?us-ascii?Q?c5UzOrPIE5UpFInk0ONVO+D0Z18lcz8MyO7e0dBv2KR3/jJfjmLLugVXwWrW?=
 =?us-ascii?Q?3ZuzBy/z1QARkxXCgtnV4ifT7ExhlrOsK0chOhi2lWicxFkDEhI8pFcpdUfo?=
 =?us-ascii?Q?K6Sm34aJMKJgiD9rWfOOGZVloHQPtAUoaMeBWbRYt0OjODr6f3RAbxi8lFW/?=
 =?us-ascii?Q?D7mXYN7QQYlQ2psVRGgSRZwxEe/09BaM31Wfaox0LkAsKVDwbdzPpSy/FPSv?=
 =?us-ascii?Q?aPPNe/zvNE309mR8x+0AB3iAmPpPjvAPOdBh9Ow8T5Q/byPB0INczZk5p9Am?=
 =?us-ascii?Q?jCZARO24Ozhnw0MOzq+8fa+z1XZyOBL85XqDMlvLQhQVpzgS40AGdYAJpc/y?=
 =?us-ascii?Q?PT464dkwno3snj1X8u+zkUSfBc/g42xVlf+OECzK1E2X6g0Ba0ZgTZzWvsMs?=
 =?us-ascii?Q?O3lY34fSMon3JvSQkANy9B+/cn/5vvSXdQYRlz+R7mtnbLBOJT7JUKMmg5iQ?=
 =?us-ascii?Q?ppJnymLECPn3UvA2oNXyiyCi8dHqH9wlBJnXqrhOTntwtdAMZ6NN2zRSRtrz?=
 =?us-ascii?Q?1edMaMdBhf7UNYIu9sObjIHIaGWv4+eSmbIbXCQhnAxwSm7Ns1C5TUf13yi6?=
 =?us-ascii?Q?Pt8P8Z29fGrPovw304cIGTlDkD2JsxY=3D?=
X-Exchange-RoutingPolicyChecked: UV1d0ZFe7Gjb39atI+04HprLgTjLnEN1mEEi54/DCe79NwatW0yvW7aySqfdWLpStByBI7rB5uTHMgx02dA8Ixr8ytxnsE77biGaiaC70eHLQ2i5GuHa3jltOVktiert7MweG6+3zFcWgDZ/w6mdmFcRdJBMGl0Qfl8lCy7npaFxqmYsmqqlEjaVKkKj5iySm+mu38gyvZOFNqX7ih/M6ennll203QV7JTRH7w9hFq6EU5isSNpA/FIBOOGBY5Unn2iFTW6nIr1+TEpnLmByDKeUVMY6Tva4O8ADIjb2qf0nPlUl1zxkupG2u36TEt1nhlQO/B+gtbDr97sEIBNX0g==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcf78115-da9f-4790-dfa2-08df5d2b73b4
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:22:12.4942 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: koV41xMr+U+Ar48gJGJqkh+UQtw3QlzepWXewEbHhHDDBT/xizyoWyOOK3j1Je273mUKY6QMuWmP2hSZQZQLsf6hCQw22L75PmxMbLHXLRc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR02MB11056
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX0mRYJzFUe6hl
 kwLITn1kfzU+TUrjIulRhmk9vWoWuZPGLh1QJeUoEHTCgZeOSxQDH4tpL7CmE9JQ3fZyy9xQkjB
 qBQHjwnSO8hW/y/zBqw4PDhUqzVG9PzRQ09H6ui5/pTXuInp8ybqNnKQaBTEV61AoluzOeLJlV9
 Vk1GIDDQiOaD47BZQYUCxmF+5bw8llosvohYQQrf6gCMRaeP1DjrbI0qQewf1Bf6PgsjGe/UpmB
 za2by82emmcPfriym42M1aVshhOcW7iKFVI4+Qe6cAuiQUYYa3NAUGKE27zMdoZqI+hifffnT+Q
 2PqL8Ojo74Tjjb6A1BhfSCk1W9qBJ7ctejlkHzY7JeSE3cXcTQEIeACVGt3Iz8cEBTgwM5jp9Gi
 zdYVx0zODSjmzht7pSkutRETy4mdH9pPrRrIXED2uRT3KGf/QiS0AG8CmQJo9rUnaYZf+k64l4x
 5JcnZ3OHIwe7jZchPAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX2dBLrxKnJFhG
 5GtjVAN/st1zYsERrt6eTwMr80IktLwyBSKtlXuS2lrNSKNQWYObMSzXpBbX5GkEjGQtne02c4t
 KBE2C/M3Hi4QP997d5Ol15LRSJMixMg=
X-Authority-Analysis: v=2.4 cv=Zsd4uN7G c=1 sm=1 tr=0 ts=6b256bc5 cx=c_pps
 a=V8sk9zoYrmkDfwrbWP/JzA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=sJWAqm1WkClM1s9AsbEA:9
X-Proofpoint-GUID: LiYlcGsBI3_0dVLXp9Y0RgYgTGnE8WrC
X-Proofpoint-ORIG-GUID: LiYlcGsBI3_0dVLXp9Y0RgYgTGnE8WrC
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Merge the PCA9554 and PCA9536 devices from pca9554.c into pca9552.c so that
there is a single implementation for all of the gpio/led devices. Combine the
separate Kconfig PCA9552 and PCA9554 definitions into a single PCA955X
definition to reflect the updated nomenclature.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 include/hw/gpio/pca9552.h      |  2 +
 include/hw/gpio/pca9552_regs.h |  8 ++++
 hw/gpio/pca9552.c              | 82 ++++++++++++++++++++++++++++++++++
 hw/arm/Kconfig                 |  3 +-
 hw/gpio/Kconfig                |  6 +--
 hw/gpio/meson.build            |  3 +-
 hw/ppc/Kconfig                 |  3 +-
 7 files changed, 96 insertions(+), 11 deletions(-)

diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca9552.h
index c2aecc7f10..bf1249dfdb 100644
--- a/include/hw/gpio/pca9552.h
+++ b/include/hw/gpio/pca9552.h
@@ -13,6 +13,8 @@
 #define TYPE_PCA95XX "pca95xx"
 #define TYPE_PCA9552 "pca9552"
 #define TYPE_PCA9535 "pca9535"
+#define TYPE_PCA9536 "pca9536"
+#define TYPE_PCA9554 "pca9554"
 #define TYPE_PCA9555 "pca9555"
 
 #endif
diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca9552_regs.h
index 01636937ab..5cf3c90d2d 100644
--- a/include/hw/gpio/pca9552_regs.h
+++ b/include/hw/gpio/pca9552_regs.h
@@ -46,4 +46,12 @@ typedef enum {
 #define PCA9535_CONFIG0     6 /* read/write configuration register 0 */
 #define PCA9535_CONFIG1     7 /* read/write configuration register 1 */
 
+/*
+ * Bits [0:1] are used to address a specific register.
+ */
+#define PCA9554_INPUT       0 /* read only input register */
+#define PCA9554_OUTPUT      1 /* read/write pin output state */
+#define PCA9554_POLARITY    2 /* Set polarity of input register */
+#define PCA9554_CONFIG      3 /* Set pins as inputs our ouputs */
+
 #endif
diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index f5c5ceba8a..ad3608eab4 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -643,6 +643,45 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
     s->len = 0;
 }
 
+#define PCA9554_PIN_COUNT 8
+#define PCA9554_NR_REGS 4
+
+/*
+ * PCA9554/PCA9536 were previously separate implementations with different
+ * array sizes: preserve this to ensure migration compatibility.
+ */
+static const VMStateDescription pca9554_vmstate = {
+    .name = "PCA9554",
+    .version_id = 0,
+    .minimum_version_id = 0,
+    .fields = (VMStateField[]) {
+        VMSTATE_UINT8(len, PCA95xxState),
+        VMSTATE_UINT8(pointer, PCA95xxState),
+        VMSTATE_UINT8_SUB_ARRAY(regs, PCA95xxState, 0, PCA9554_NR_REGS),
+        VMSTATE_UINT8_SUB_ARRAY(ext_state, PCA95xxState, 0, PCA9554_PIN_COUNT),
+        VMSTATE_I2C_SLAVE(parent_obj, PCA95xxState),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
+static void pca9554_reset_hold(Object *obj, ResetType type)
+{
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
+    PCA95xxState *s = PCA95XX(obj);
+    uint8_t pin_mask = (1 << k->pin_count) - 1;
+
+    s->regs[PCA9554_INPUT] = pin_mask;
+    s->regs[PCA9554_OUTPUT] = pin_mask;
+    s->regs[PCA9554_POLARITY] = 0x0; /* No pins are inverted */
+    s->regs[PCA9554_CONFIG] = pin_mask; /* All pins are inputs */
+
+    memset(s->ext_state, PCA95XX_PIN_HIZ, k->pin_count);
+    k->update_pin_input(s);
+
+    s->pointer = 0;
+    s->len = 0;
+}
+
 static void pca9535_reset_hold(Object *obj, ResetType type)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
@@ -810,6 +849,29 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     pc->pin_count = 16;
 }
 
+static void pca9554_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
+
+    rc->phases.hold = pca9554_reset_hold;
+    dc->vmsd = &pca9554_vmstate;
+
+    pca95xx_gpio_class_init(oc);
+    pc->autoinc = NULL; /* PCA9554 has no auto-inc */
+    pc->pin_count = PCA9554_PIN_COUNT;
+    pc->max_reg = PCA9554_CONFIG;
+
+    /*
+     * Only allow legacy buggy behaviour to be enabled on devices
+     * where it was previously available.
+     */
+    object_class_property_add_bool_ptr(oc, "hw-dir",
+                                       offsetof(PCA95xxState, hw_dir),
+                                       OBJ_PROP_FLAG_READWRITE);
+}
+
 static void pca95x5_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
@@ -823,6 +885,15 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->pin_count = 16;
 }
 
+#define PCA9536_PIN_COUNT 4
+
+static void pca9536_class_init(ObjectClass *oc, const void *data)
+{
+    PCA95xxClass *pc = PCA95XX_CLASS(oc);
+
+    pc->pin_count = PCA9536_PIN_COUNT;
+}
+
 static const TypeInfo pca95xx_types[] = {
     {
         .name          = TYPE_PCA95XX,
@@ -845,11 +916,22 @@ static const TypeInfo pca95xx_types[] = {
         .instance_init = pca95xx_gpio_init,
         .class_init    = pca95x5_class_init,
     },
+    {
+        .name          = TYPE_PCA9554,
+        .parent        = TYPE_PCA95XX,
+        .instance_init = pca95xx_gpio_init,
+        .class_init    = pca9554_class_init,
+    },
     {
         .name          = TYPE_PCA9555,
         .parent        = TYPE_PCA95XX,
         .instance_init = pca95xx_gpio_init,
         .class_init    = pca95x5_class_init,
+    },
+    {
+        .name          = TYPE_PCA9536,
+        .parent        = TYPE_PCA9554,
+        .class_init    = pca9536_class_init,
     }
 };
 
diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index 4cfd219522..9cd9a84b09 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -547,8 +547,7 @@ config ASPEED_SOC
     select DW_I3C
     select I3C_DEVICES
     select DPS310
-    select PCA9552
-    select PCA9554
+    select PCA95XX
     select SERIAL_MM
     select SMBUS_EEPROM
     select PCA954X
diff --git a/hw/gpio/Kconfig b/hw/gpio/Kconfig
index 5ea2c5f427..0f416e836c 100644
--- a/hw/gpio/Kconfig
+++ b/hw/gpio/Kconfig
@@ -19,11 +19,7 @@ config SIFIVE_GPIO
 config STM32L4X5_GPIO
     bool
 
-config PCA9552
-    bool
-    depends on I2C
-
-config PCA9554
+config PCA95XX
     bool
     depends on I2C
 
diff --git a/hw/gpio/meson.build b/hw/gpio/meson.build
index d60dc42ab3..8510fb09ad 100644
--- a/hw/gpio/meson.build
+++ b/hw/gpio/meson.build
@@ -2,8 +2,7 @@ system_ss.add(when: 'CONFIG_GPIO_IMX', if_true: files('imx_gpio.c'))
 system_ss.add(when: 'CONFIG_GPIO_KEY', if_true: files('gpio_key.c'))
 system_ss.add(when: 'CONFIG_GPIO_MPC8XXX', if_true: files('mpc8xxx.c'))
 system_ss.add(when: 'CONFIG_GPIO_PWR', if_true: files('gpio_pwr.c'))
-system_ss.add(when: 'CONFIG_PCA9552', if_true: files('pca9552.c'))
-system_ss.add(when: 'CONFIG_PCA9554', if_true: files('pca9554.c'))
+system_ss.add(when: 'CONFIG_PCA95XX', if_true: files('pca9552.c'))
 system_ss.add(when: 'CONFIG_PL061', if_true: files('pl061.c'))
 system_ss.add(when: 'CONFIG_ZAURUS_SCOOP', if_true: files('zaurus.c'))
 
diff --git a/hw/ppc/Kconfig b/hw/ppc/Kconfig
index 347dcce690..4748f1ad36 100644
--- a/hw/ppc/Kconfig
+++ b/hw/ppc/Kconfig
@@ -37,8 +37,7 @@ config POWERNV
     select XIVE
     select FDT_PPC
     select PCI_POWERNV
-    select PCA9552
-    select PCA9554
+    select PCA95XX
     select SERIAL_ISA
     select SSI
     select SSI_M25P80
-- 
2.43.0


