Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F124606A332
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=z2ASF5Ha;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=oZRPLuy3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xebdh-0006A7-9O; Fri, 18 Dec 2026 12:21:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdf-00067b-BW; Fri, 18 Dec 2026 12:21:03 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xebdd-0006KA-K0; Fri, 18 Dec 2026 12:21:03 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFvoKK2694369; Fri, 18 Dec 2026 09:20:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=nJJQFulyTojbOAyb6kjZEeGeLHc5x2/66uESJAnf1
 Cw=; b=z2ASF5HaNXC7jf1O6aVOkb2bPeXXYPwkT5o19PJyN50HxaKdUnDxoRml+
 MnHq5hdeCrV+CmxE1/upNIH7Sl6CLKoeRDyFSqanvrbCvViOuRDlMb2i5Re+vYWw
 Ziwyq6HGbzRidE0WtOfSNyEbfexaX4sN+wdKQE0+i7QATSt89xzM7jgOAXD07FWX
 12MvHP+u3DLVxfSWM1w/gyHM5GvlVb10Ee45ISRea1PeRZofHOv07Vdrqb1dzXl1
 /gqVtVWUj8KGRXFFrErTSQlq6JFA2GiGTujzTkfxdrC4j8GnvewnGAMpvmKyyT6Z
 YqBkGZePajGBE4ChV3mAL7SJ+Dkxw==
Received: from sn4pr2101cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11022125.outbound.protection.outlook.com
 [40.93.195.125])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jm9bcvbmu-3
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 09:20:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KytYNP03bYsx1QNvUUObTEgd6orMBNaTBuHWbXKMsNreeR1A4PPY0OVKrQT/x3ybQgO2sQxjDJXimMyE3AdmzIDblsTYA/8C819y+t82FYErZobB5poAveMHgjjwJ6iZIV9SI2YJeEaJYAQTxkvVQPOld+6TPjZd3nq76Ry42M0xEbYCN/rp2t6NfQ6u03iA6mMO90JZLcTqhsfQWuhUXtuuvfilEWAMquugniZMvF0VgnsQqpd1ZJMYmx+4hmUHmdSzzk79if9FHQZYYW65Bvoz0iiqEuVN3aenqzRgQSp/iwD2BLYH2qIYcbQ9FvbFZgYchP8mk6/P1K9Dkq1iHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nJJQFulyTojbOAyb6kjZEeGeLHc5x2/66uESJAnf1Cw=;
 b=wYjEpmopyoEwkl0Q3i+RxmfZ6EOXd/I9ql8wydAwFYISzneJUTwMHFoJaQf39huIS3iTh0cDI0SGAAZqBrpmgN1HvWc8HjTzHWG6znmcNQbn6wgAtdg/36D4dcXxBIfo2ksHtuG1XAOR6LqD2QpW5rVIX7oMR0rRHHaeXNK4pY+zCaQ+1WDB+EsoxdCZcvatzC0iBv+dZ7ggv3wby+ih9vfPIYFfjssxqgu6SBQP7Jghrf8vGg6EqjC5epcgruJKsUfkWGauN0y7oqk24NTU/2PqQooVCDM087S/QYKStVI/jJ/0K5h9o8LALIL+ahKOyHyNlK7SitjFk2XEaoTu7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nJJQFulyTojbOAyb6kjZEeGeLHc5x2/66uESJAnf1Cw=;
 b=oZRPLuy3tu/Z/Cjl3OJc7FDFLgPo4Ych/Enqsi4KlwfeMt13H2ceuO16pY+E+7JJfC7HdxTUU1WmTknrUsmuP2hVCEKmCzt9qQHUiYtUbwXgf36kMtEQN+g2yigmUd2BQc9NoD33bVXcMEk6GtbzMjtAku1CEZ2aZIoo5n9vFihNoY/8/FnAt7jICMQhO8F++YPiDazhwfnY7wSSQRyaB6TPum8YeyKn+46pnnQD6yt4GOBJPpwEFF8vsF8ZasRVeIVBCcPkVLXqlHu4fwOBFjETQ6pvdAkjo5Uw3hdpm1JlSgQAYiTUqyT4cxTcS2ed210q6WH0Wum9daJ+bOw6tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by CH4PR02MB924489.namprd02.prod.outlook.com (2603:10b6:610:51f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:20:47 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 17:20:47 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH v2 05/29] hw/gpio/pca9552.c: rename pca955x_pin_get_config()
 to pca95xx_led_pin_get_config()
Date: Fri, 18 Dec 2026 17:18:30 +0000
Message-ID: <20261218172024.793692-6-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218172024.793692-1-mark.caveayland@nutanix.com>
References: <20261218172024.793692-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0259.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:375::11) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|CH4PR02MB924489:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b62e374-6a9b-4a7f-d0de-08df5d2b4151
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|261009223027099003|6133799003|921020|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: mrbu1d96BEi7T6jWZ7jnilXalPxLqULI70zf7m7Ec8NX+hhl/ynpaSDxIDAtUuQ8hbn/8iedssp8XOuLEsvJDm0XY9AW6ir8RgmEswJiOi+JdmZX26v5FWNvJn99J4OjT7eWM7bUg+cgA8TvL+ubCk5QdsLKq1chkSPa3O+3kw7dHoSnLiT0dbotcm71QacQUifAVVwldTn9usoefv9LAK6f3mCxOTTMeIkLjc5blb1gd2A3lp4HDxZyVkk9KlGynZTdfWTyy8TBnbsOi48ysdDbe0md17/d5CDGZzW0JVyK7kRXtHMFcRnmsh7kHgBHsc6Erx8ymWeudwUckmOfD8GhUcVflY0b/ei8BzW7sWuAjQ8vn15osV9JjnxnULiIA2QMLiMssltkgJ3ct8JoIDJu+Gn0luQibaQ0KFAz1JJpgLt8yMi1jqv06w32FegNKwhQ2MfIF2c/zqvxR8qI/KPkFQDEizYYXssCuvfQhL16jXzhssdNvdkdS0kPpzKS8q1TY9byFJcegIct81SLs76w4XfbPWbBLxolEvoiligCZIjRT5DzP9YYkQeWmLK7I7Q9kDT+zgGYUVs2IANMge+T9vzuBKONnZIhDl10QrTTua47ASgKplSUCfZ0V8aM/phnAFw+ukWyZbwIz3ow6VJzf2akEwoWGoGzVXeE4ZKArt2BRgVQLlwna57Fcc6AbMTbAdnNN/LcTJpF0vycxM0P/1J+jnEDZEGfzaTV/S6pMSV2sxNtGCP7fIwFzPtc
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(261009223027099003)(6133799003)(921020)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/kwRtEHcrqY6jm84yMj+1tpWDPGp5GLaYZ1/S9X3odmQ1vPs84LM9mFi7Tyo?=
 =?us-ascii?Q?xpW/JidUJyEV0nfpRay8+FpIr2MlrS4+yANCNalrn0s8Oc1umBh4SL6YF5Xf?=
 =?us-ascii?Q?f0x3kMIQmG2rELTYTkaHcQ9I5FgibFShYeddKHKTZWNU14rRlxDIkLL0L4jy?=
 =?us-ascii?Q?jQwo8c7nFvJ14JVWWsWOd8FZnuuGhGjm5HIQJWTctvBHS4kCgpBCcDSWDY7I?=
 =?us-ascii?Q?7kn2i4hMmFcgKgwQTshX3EOwN2mg2lp7CwbghbMMAgkjz/zVoKDxSWrTcfsd?=
 =?us-ascii?Q?AXtkubgxEhDTjOZ5h15Z3gWOifJ6Bh6mkd6YBl4Er+8d+brUmL1U/fjV+YcB?=
 =?us-ascii?Q?bVOuYeGgjcZEAkiHTeEmIcVEvyPaI6PdMm2RKSHY5t7vhIZdjzr51ZTE5OeU?=
 =?us-ascii?Q?S1eYQAj3m6amXQHMo4aQgmRE7nDRUgpXghvaEQxCLQijDX+z/lNGvU8HOjrK?=
 =?us-ascii?Q?4ovypz2mIKJTRmcfTMaYHBVOS9IkdWrDkEj7zKJVfbSdcDrLrN4eR2fclMoz?=
 =?us-ascii?Q?RQ3UGvNoXhiDTjsETJBEUST44gGDA4Etf9/dbMX9KK8/1cATEIJkOtAvPWMY?=
 =?us-ascii?Q?w0n30j6I3o6fL35Qv2turFD5elS1PUiZjwEGfIkowajdmFjHd3vh17p2dXQD?=
 =?us-ascii?Q?FsXYzkC75b4D2EijEnKxZCUNEUFP7xhorsciLgL4gFbhEtwy1ecJiQOKo7jM?=
 =?us-ascii?Q?GxO30eM4NqHEMwcvD7atqElssAt9Z9C1LWlzp0PK5BLtr4b0CmzIsed1rBN4?=
 =?us-ascii?Q?xdvnOcGfDP6iKWu0pR2xCzA/jWwmMfIIWj6voy3EQNdLXuo71tbMmMuiDjhE?=
 =?us-ascii?Q?QBaTWYI19rw/QtcM+hshYD6FFpS5z29FbtKlWhBHoezWt211KZ3zusA2qfYq?=
 =?us-ascii?Q?ymEhaRA5RaPKy3/efpqM1nySpqX+3ZnX+1ywkZlZiE8tezNtWguZ3tOmfVTp?=
 =?us-ascii?Q?qAtkldqhIONz05bWFW9j59Q3no2sci8CBYPrtuBjz+TFiRo9nYyJ7UHDEDS4?=
 =?us-ascii?Q?ZX92FCDud7jRqtQXEd2r3sbi76Df3Tut0FZa8B5VyLEzI9t2GDfUpW3PRA/n?=
 =?us-ascii?Q?uNv9h7p8rzEteQ7TS8YfmSNbBG/Na4ViSK8zigSBkN5UFggN9PCBqvT3RpQm?=
 =?us-ascii?Q?1Ekk6u5tZ517Y7okhL+QdHCmTJGHHbJt7FHT83UYeeez5f9vIFOxK5fjIGXs?=
 =?us-ascii?Q?6Uir75TCq/yzw6ZLsrbqOJLGHvpQxtKORjgJY8iepV/jOFvCuH6OuUD5eYvK?=
 =?us-ascii?Q?JVk2LiM/4aW9AWZ7JMnlHlD9Up+GngAx5IPEZBdUxBsy+JRQKjfmt58+BvVA?=
 =?us-ascii?Q?BdNOJXLao5puCU7AIWZ59OReitOzWnStQBbJld5j1VxpO5vOO0Zvj0685U6C?=
 =?us-ascii?Q?8IVDiYGl9o12IxpuwLCJhQ6R1ji7TGN8TYFlKOxEvqN8IGogUkLgaJuYSl/a?=
 =?us-ascii?Q?GswxvtrZbpUlRGS9vXaSTKP1/Ov23wQIqnwfiJW3SEZ4GKEmy3R2ZMaFMBMf?=
 =?us-ascii?Q?jXvwhbpPQCihDdQkixhMoNfsjbrYBCYeV8fysmniWZ3dbRKXyMYyCmFSRfYX?=
 =?us-ascii?Q?hUCci0nD259sOH0R5B7Hp+ynGcRNfC4btZxuVeK01oxBYOKSTF3ZUeemU76i?=
 =?us-ascii?Q?y2+LYSar4LGaZ2pN0F9dpt2Tv28luoq2FpUAeP7pwGtjgOsu/9Wbn8PGCQYo?=
 =?us-ascii?Q?0oHUR9Xv6Y4EVSoat5/1po4HKxzMETPcuiisyjjdAQHxPcJV0uB3ZVTmCG7g?=
 =?us-ascii?Q?VCILPYR+V3Gklg1BIs/ghYOXxnMudZQ=3D?=
X-Exchange-RoutingPolicyChecked: jkVQqAo0XmOU7leNkxmLG1cRkfLx9eFKaYUFnAzd2+Yj26SlSLud67Hso6bh8gNfYaz6I7h6pN7cr2ZCz9PKYGOS6c+8s6IVGOlcwymAaVZrRQbB26+O63+jUapNIwosX7pCXxITit60amVbffLwPpbjwCBoF7RXwyl3qufLHXEywahA/gd2nYh37aWKAZHqOZZvlNFNFe3RU5+T+vC7IXYpk1Xy/9UekzFP9skT3TCR/M/HEiipENKP662pHmmoonAK9oEv7UfCrxRyIe/3djzZ5CgpE+/qDJ1LNZlhgmuHM0QdoDaQ+qgkb3sBrLSHKWRpEljmlBwKdFfV7m9rwg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b62e374-6a9b-4a7f-d0de-08df5d2b4151
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:20:47.1695 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rct8PDsOErW7CtO/NoviBIKm/YP2DSJvuw54S/hJgdC0A5wGWbEy0ne+PJoV+AcfZr/E0Cv+a4bVM3XlVN6IOeTgvPG8C4M9KI6aEtOwUh4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR02MB924489
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX0dkI8lNTU59o
 lrI0HVZTS/4xKNj3BrRBF5TX9jpABsep9PQSqOmv8UKqCtBwx5f2404iPIvXHF1c3jFFJeCHncE
 qUleOcr4MSc1w3NM2yAkG4kxgyXlVhf/ONGlf/4zdodr9P6jU2LBh4B33ZhtcTdv+NTe62LvYyP
 A+NnHQ0IcCS/RA2WNPfa3vro/HSnIo+GysV1hCY6X0DTrnGM3jLjvz1L9HJpgCAoYFAjrcmt21t
 x7XBPxWcBDtGFMmoQ6M2tv6UoTxVxEOrCkbruNFQme/yhau5/JDHhgokSSa5eNK8VIxnR/xl6BP
 l7SeDNSnQAFQEEwLADV3DVDks0TiU64wmijkyKTtzMuBJblUOobQZVtJyLxL3yphZPgWoKqwS4b
 lPaFRaOnajjdtgleADnq9rN2hFWTl5KQYZXVw0e2prqwYbr0Ji+w2VQLfEjy9IRAhRv5uhh7IKG
 3+tnK5Y7EbIKzzCbpqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXypEsPpRiLxsM
 S9jy7sq5NRjGod7TNiwBuYXAPO16e/35Ysqlasf88jU4mJOHEh426FpQN+4Ss1+TRhIB86yAaLV
 CBSq6USfbP1ZVDYGtHMCJCg0ZhJkGr8=
X-Authority-Analysis: v=2.4 cv=Zsd4uN7G c=1 sm=1 tr=0 ts=6b256b70 cx=c_pps
 a=Cjv2mA+u7YWQeGlDvlytMQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=20KFwNOVAAAA:8 a=JeyfVy3tctrFR3ga8E4A:9
X-Proofpoint-GUID: 1xX7RJgtkNjvUwLSijspNiOcz-jM31bE
X-Proofpoint-ORIG-GUID: 1xX7RJgtkNjvUwLSijspNiOcz-jM31bE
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

This is to indicate that the configuration is only used by led chips and also
to bring the name up to date with our latest nomenclature.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 hw/gpio/pca9552.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 9ab9778fb2..e1c7a9047d 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -72,7 +72,7 @@ struct PCA95xxClass {
 static const char *led_state[] = {"on", "off", "pwm0", "pwm1"};
 static const char *pin_state[] = {"low", "high"};
 
-static uint8_t pca955x_pin_get_config(PCA95xxState *s, int pin)
+static uint8_t pca95xx_led_pin_get_config(PCA95xxState *s, int pin)
 {
     uint8_t reg   = PCA9552_LS0 + (pin / 4);
     uint8_t shift = (pin % 4) << 1;
@@ -141,7 +141,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
 
         if (k->has_led_support) {
             /* PCA9552: LED control behavior */
-            uint8_t config = pca955x_pin_get_config(s, i);
+            uint8_t config = pca95xx_led_pin_get_config(s, i);
 
             switch (config) {
             case PCA9552_LED_ON:
-- 
2.43.0


