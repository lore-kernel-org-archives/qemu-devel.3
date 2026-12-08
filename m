Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6326A606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 17:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=csCwbvNy;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=QG0vLJSb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayeq-0007tM-MT; Tue, 08 Dec 2026 12:07:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xaycH-0006EB-4q; Tue, 08 Dec 2026 12:04:52 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xayc9-00084Q-OG; Tue, 08 Dec 2026 12:04:35 -0500
Received: from pps.filterd (m0127843.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EkMYc1950315; Tue, 8 Dec 2026 09:04:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=hq6p0KnBfjB6F3HyCqWWa0ItJj+ob61a1VgS12MVK
 OM=; b=csCwbvNyGXVZcFx5dJUfWPnh3REqTMbO8IzePEhaCsnepZQrF5YOyXeOv
 mHEXvkZQKCewOeDsF09B7ojgT2M5tv8Eflxlti/Qf0DvlKewnu6mYIGFjaar5b7s
 5U0bOkq5oPTo/aJOeuNFr/1wIsrgzsF17ZqF/HFg7RqO9/S+QUvtnWkpogN191IU
 qt8a2KtwzLjwUFPfjWop70AzwVinHq3m7vns+WHCNKqngbMK20EaVRzsPrcwAZTx
 LJWXpp/37pbxPDdbJZWcjHCIiEKlzBCny7wkVTxc+tf5dQllZLJwUa9BPprNW3OW
 K8BexhyENpfR2sczMCZmHAjNteJxw==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11020143.outbound.protection.outlook.com [52.101.201.143])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4je3s3akc7-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 09:04:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MzU9QsCsEQGSbFRaNADnUOgRgS7llXPgV3zmztSaWtMiWX0xbWrn70yz93hbdF8SByeoZ8fmuii+DgLTrYMoefYHJ6ah3rYFcwMT7OMsuIgwvT9nKyBPaDRqWmEfzQO28ouHK8nRbjKGVunfuOHNfW/7vcTRbVfSVOgPgjhaHksm6wnomw1s4r23+AA2mRAp/VYGRw9732oCl+3fbyOR8tehXmTfF2wfDghDsMgCEdfVCWs7Lh16gRuCZnPH1dow8OnJjf1MCVd2BuNo9CwpNJRthQMIVl54Hv8HRVe6MPxH40SS7IYjAPtcyz3spw470O5ug1iAk6lYkITovys7mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hq6p0KnBfjB6F3HyCqWWa0ItJj+ob61a1VgS12MVKOM=;
 b=OU3lEcxrzd83K/hpA4Ps0iKclol35bI3Qp1YIKAS7/6YhOJCwo7QTu4PuIMRj3qnv/1a/bOHBDXo9caQMMZjbz9Tp46aMXiciwHvRvt0B0i+04q89q4t4JyVpF26Q2kMANeVnq3vW/2RB7oFmKdUU05Q1Ux4dI78Y0tLSSkXQ+LWQA1wzacPgaDNPKcesUdwsyTtIffG2NWCrvNZvYJh9OxKIwilYMuoWHogri39LSUAiyXAj2Zw00pbEH/+Yv1m97Py2oang9VjOlNYfEjz54IhkAHCbprjHlO89PGZ7xOC+gY23WvOxcDcsndaYxIjoOC+2Cny0XIgK2fSkOG4Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hq6p0KnBfjB6F3HyCqWWa0ItJj+ob61a1VgS12MVKOM=;
 b=QG0vLJSbEQ0DaecNQ0TmTovOKByYBCDgGDiFfMar0ziCxcpq8EKxhsdgPJh9vdIXmbrLRRgJ2sHD5FplLuRbn0k72aORsud0fyNF68V9ksCtS3lXgmjDRNl9HTI0SZ1LkuUf0STGcUhyCYaa1eoIVQNfCFi0acRWmStrEQgBjd6rfSN3zlCWGp8X1O34vgBKG51AyrJuiMYwOhs+pmg+BQdjFm7ai7WpsLbSXuFhiYB48Hjg9DwS8mGmhUEDlNI1l9rBxbaHLfMVpTiuUxrDdt3HnRgcYb5OycqXugBwr5tXOHQBFuOKgS/TtFbY0eiar0sDUMlmfvn1XzTbs75VRw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by BL3PR02MB8217.namprd02.prod.outlook.com (2603:10b6:208:33b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 17:04:01 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:04:00 +0000
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
To: armbru@redhat.com, emmanuel.blot@free.fr, clg@kaod.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com,
 milesg@linux.ibm.com, npiggin@gmail.com, adityag@linux.ibm.com,
 harshpb@linux.ibm.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org
Subject: [PATCH 09/27] hw/gpio/pca9552.c: add update_pin_input function
 pointer to PCA95xxClass
Date: Tue,  8 Dec 2026 17:00:06 +0000
Message-ID: <20261208170322.2021845-10-mark.caveayland@nutanix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0075.namprd05.prod.outlook.com
 (2603:10b6:a03:332::20) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|BL3PR02MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: 35f80db4-570d-49a2-8b92-08df554d412b
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|7416014|366016|261021123027099003|261021121427099003|261026121527099003|261009223027099003|921020|261102123227099003|56012099006|10067099003|22082099003|18002099003|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: mVlrt8Aep4JZnSjmTp+Zr84d5htQKf+a9zF5ltE52ClbyHpMyOXKT5n2SvKbvaHdrrKEAOSCmqLkP3fsKwPmoPGpqUZOijRUGJkOnF2+isug/yE+cPrlAuykFRt4qUM7vqXZaWBH9NGWzBUZ0v6CwbeBWLg+f4qNJhjF2eH2w8WUL/PHkK5PXCOXqfmK9KDOfFtsf09pFqmnmHZTP/xHe7lddTEv9GouOsszIm6XjVbLwswAez+0N4p0oX+dO2Cs+QDDznKJrkuGpXvAl17tC1RzXYpqoaZLZ7UQ39AhIlQo+3dAOYu93bnQjojklwwO1I91Z0NhPF/tdD7hiekhS/Ovmboiapn3RnrvMGYObkE/FuM6LywL4Zm1Jas7YHFPvO34d25ewKlg+Faef39lz1CN0RvgKVG4QWnnkUIcD368qZcBlR4dPuva9a027FWRBg6dcqDKwZUcHAFRkZ2B2/utmTc3IDlQNJat4V+pnJP2SQ13KF7a4fQT1KXDbaCRDYoWLVeIhoIhAsfo8rrOHrndJVGFXSyKY8VuOZOaQPljH0oDmDwCLXg0RhMFmNoN7U+mBMpw1bL5Xvlp6/OzsC861l2ngyTTa3pFmQT5PP9teY1o3ZRSpwPs6ORJLYzylToK+ygR+7+287LIR04UTRA4Fe2Hnr0w/b1wwp8VCDLq3QfTNJm3XCq5ueupvE/RBUPaFk/V0bp0QPrReCd7r3v/jcGqhINEguT7NG9kiuo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(921020)(261102123227099003)(56012099006)(10067099003)(22082099003)(18002099003)(3023799007)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qnoXsO9Q9EJibNyONcTl8QBjLaXU4uhmeOWuloqvS0PY/VdArr3ZmxhdsK1v?=
 =?us-ascii?Q?kF88MuPZCZSX+dOcyueFQ4m/7yCyalFBFHnWV5GSxknFGwKUto2sxdOgHIzk?=
 =?us-ascii?Q?bH0fVKA4O4Axq1q+GuGvEDCgocKegrIK/WbsUguJOcYqw0tNqEaEed+eEL5r?=
 =?us-ascii?Q?dEgfRTAd3pkDSdD2P+NpkEh+24cVZ5ZKub1yKO0/HZg7fgwb/pX99CiMZHom?=
 =?us-ascii?Q?DB5/aBjVfHkqF40Z6SxXs6vUgUWjcDLjAhQ1GGsBJisaTpORf8w40ShcD6kV?=
 =?us-ascii?Q?BFaESyGl58l1XMhd71b+5vgwXUNj07c2B+KiCkioMg2/TbPpUV+BoOp17egm?=
 =?us-ascii?Q?UEXHe+CJmtwsm8PqFs6SeAEh6YU0jrNv3PJWhT79ob+0M1zvCKIF0iT1m7d9?=
 =?us-ascii?Q?S9xWFx3yQbMCO4PqdQUuBzu0OhoJWM1R/tsbrEn1s/FRiNFlp9yQMdTCX1mJ?=
 =?us-ascii?Q?ucHBYL3NYwmN80PE0llTM/Pz+rMobjtM92nZTgrmQ+HEKWPKQPfd+ZHXYjHL?=
 =?us-ascii?Q?qVL13x0l24yil3uM9y5agH4fXHLjZkWdjNXtittysVSE/mzKgWBRTIa/MHjw?=
 =?us-ascii?Q?V/JWbYxZtIR7flvIkMWwAr0yqByCqQuSY2eeuNNiC7ijNcAK2KVjG2S5H18N?=
 =?us-ascii?Q?YZWQ7vJQLLy76Nu21edIn8x9qqCyGlHefZGmXFooo1JeHsy705NgOZOuTiMA?=
 =?us-ascii?Q?umtgyM1itqV8+JMKnfzod0cqYf7Rwv0jg+gVTT6HIykWGufMEKEJCGqoG69d?=
 =?us-ascii?Q?eF5H1OTUvinoQIYj/S/2wLfXyzYAt/t92p65EJtcuDQRgYXITcyNMscCDs1H?=
 =?us-ascii?Q?70LiEi0GYfpUzTcwAfwaBo1rXGERHY1POBvcUAzB2q/RmC1dzapXGdVx7xeE?=
 =?us-ascii?Q?qNh4g2Hivj9S8kYvawt7FtscZOQZw3AgvaygJuxnCV/b/xiIhQsY6w0D97E3?=
 =?us-ascii?Q?qJ21zT5zh08F+D+te/OZYHFSwuMdpGEw0DEaCYyRVsIxs5wg3XVAAQKTV5KX?=
 =?us-ascii?Q?8TcyqOxl9N030qQk0v3Ncn7yqbRSjjM8oZEu+gR3+YgxS0dycpJGdnbZqxpt?=
 =?us-ascii?Q?bsIvFQbpGkbUAEqbT0QrVSxXyk7uIMifSHrD3N3ZZ5EEIVP1V917a0HoxzGZ?=
 =?us-ascii?Q?EkVmLUyXPBDMqX5EvS06f8HTXLlWNJmtyG6/JIZp/7HR799AB/FNOg+1TcJr?=
 =?us-ascii?Q?xqb/vXbWIMHcuNjU+Iefkxcxoex+j9f3KRSNRZ35kRAZmEEZ5BB7ZiR9fHBQ?=
 =?us-ascii?Q?EFULPxBH9N8XXlYdmd0b+DsqERCqnkaFgp5LZpfvIxGcJhqvcE0nQZ3gGiI2?=
 =?us-ascii?Q?yJQoyvOqbxx7Bn/47cmwnAcZRJ8uMvhfBM5Q3smgyVuXEvNjISxB3s1u+7Ky?=
 =?us-ascii?Q?kGT9txYzu9xH8Qj+h2ZPSiK1OXBQIhJalGTDr8IQe17lcC3KAaZGg5jLf9fY?=
 =?us-ascii?Q?NIS4Li4D4PKfDsPPnUbTRRJ2dBBDsNsQ/B+09l0bZ+ipQGDXKFZ8z6vPDm/T?=
 =?us-ascii?Q?tZwHdKzrUROvxpxuyKGAqXZfhMOXhTw6p1YxzHZjpNbACUMRc2G5O08ZvhuS?=
 =?us-ascii?Q?VefqvG0DtHNCAWZSoeQOOFaY+4SQAL0MoEbB3Ywmdap4SoQZ6sc+EUmr+9U4?=
 =?us-ascii?Q?Vkqelv3h+ARLFLcaF/mn78x2ufCkfmK8gyMknKDsJ++yXBh1tSygKw2NqqjY?=
 =?us-ascii?Q?CvFYVtY9FeTOyEVEtQGH4u+nMgTkayuQBebsbZTQ5mN0JyyEo6l0DSd1givg?=
 =?us-ascii?Q?FDncnctCP+39gAewFd9O4wSiMQAf77c=3D?=
X-Exchange-RoutingPolicyChecked: eYkaWg5wdALzwT8DiCkcxmTfyKsOb5tM8tWCCT2lT1DmM/X6uhF5OM4u9HXSEa+qQEZwmNIJK5gX5vV1P/lqhIkKNaUAohqJNfEv2F5shgKTEKq3nPFAhHnKhrQHN58fcShuEkCWXxYKJFlEi4Mn6D9AVXaoNUtWUxkHvwwSaTDsoRrsxK8jGoLpB2zVsMtgkN+YTgxSLXzLC2ilAWNhaw+/HTVSstbCp3Q2LPRP72diFWvtDOVtkbU54Z+tS7Ehgugd086fe9EG4R7v5z6r3Z29evcht/oerCx8K0fCLNMAs1MtDK+JoFmAMltVagR57WPsLCHOxDLVF5FuWazrdg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35f80db4-570d-49a2-8b92-08df554d412b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:04:00.6563 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QycjxFTZnUwGbJbWX9SmBMduh2KfqzfRt/Yxn3ff+FwmRE9jyKXknIPFElcHv8QPgMjfjnPqjGGDBUc9lA1YA38O/CMR253vUI2ykJBrX9g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB8217
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX0Ee0gI2dHBBI
 nXQorreSWXJDKHbn5HWrsdHY0Y4CnDWR7UIajrnxCBgXIj7rIr+Vy3VcYlrOvj078pA/k+1vc24
 OYw3XpreeJAe+41bGJZW6G5PplLwxFDZWELjKc4CfTC6yattJk9eIZJRfZabsA+sgi/H5CfC+sz
 Sd9OO5DDOADPy2H77KhSG6qwv+jgiZEscaS2nrHaggtQ/qyMD1ibsQfE/t/PYCi0ZCw3CHbG9N6
 ogr4XjelQ07Ww1RsEm5g0qHIo3sYAXOYlbWhXxGI26ME1zgNApDegYF/JPgbtFs2S+3Ld6LQ3mz
 difqB4zHPkGRHWlIUZdTHXkKf9FfvTr1ayH/yaBPbWBuTg/gI9TAOpPPCFHwvr24G5+SsN4x+1N
 ARsfT0JeiZTSoXCImdoghAhEVycm+zh0Mhgjam+IO0z10vI0uoVbdUspiv22dfJtpkw/aU9PH7b
 QJYlNdFbDMTRCxK4FaQ==
X-Proofpoint-ORIG-GUID: -C0DSMv8Y5IEeEGV5dtUHVzU--4EZWri
X-Proofpoint-GUID: -C0DSMv8Y5IEeEGV5dtUHVzU--4EZWri
X-Authority-Analysis: v=2.4 cv=N5W8hG9B c=1 sm=1 tr=0 ts=6b183883 cx=c_pps
 a=BHs4Y4KwHPdQvdroJDo5uQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=dEe9Ve2bX-KnNSUMM2s9:22
 a=64Cc0HZtAAAA:8 a=bsreN7_yTaUc0HtUlJ0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MCBTYWx0ZWRfX7mhaYSzuNu1M
 TV0sePA1XtWWTt3IESJU7hPiLIQl8QqCHOb1UNvb+HiJ2v1bjuoMBdeFjhdQHS6+6MF6dfM8bjP
 UbMAkTXIctxzCeuIC+vLHuC22BnhV+k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0b-002c1b01.pphosted.com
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

Split the existing update pin input logic into a gpio variant
pca95xx_gpio_update_pin_input() and a led variant pca95xx_led_update_pin_input()
and use it from its relevant call sites.

Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 hw/gpio/pca9552.c | 126 ++++++++++++++++++++++++++++------------------
 1 file changed, 77 insertions(+), 49 deletions(-)

diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
index 4fa4da2624..6852cf2826 100644
--- a/hw/gpio/pca9552.c
+++ b/hw/gpio/pca9552.c
@@ -54,6 +54,7 @@ struct PCA95xxClass {
     void (*autoinc)(PCA95xxState *s);
     uint8_t (*read_reg)(PCA95xxState *s, uint8_t reg);
     void (*write_reg)(PCA95xxState *s, uint8_t reg, uint8_t data);
+    void (*update_pin_input)(PCA95xxState *s);
 
     uint8_t pin_count;
     uint8_t max_reg;
@@ -130,7 +131,7 @@ static void pca955x_display_pins_status(PCA95xxState *s,
     }
 }
 
-static void pca955x_update_pin_input(PCA95xxState *s)
+static void pca95xx_led_update_pin_input(PCA95xxState *s)
 {
     PCA95xxClass *k = PCA95XX_GET_CLASS(s);
     int i;
@@ -141,55 +142,72 @@ static void pca955x_update_pin_input(PCA95xxState *s)
         uint8_t old_value = s->regs[input_reg] & bit_mask;
         uint8_t new_value;
 
-        if (k->has_led_support) {
-            /* PCA9552: LED control behavior */
-            uint8_t config = pca95xx_led_pin_get_config(s, i);
+        /* PCA9552: LED control behavior */
+        uint8_t config = pca95xx_led_pin_get_config(s, i);
 
-            switch (config) {
-            case PCA9552_LED_ON:
-                /* Pin is set to 0V to turn on LED */
+        switch (config) {
+        case PCA9552_LED_ON:
+            /* Pin is set to 0V to turn on LED */
+            s->regs[input_reg] &= ~bit_mask;
+            break;
+        case PCA9552_LED_OFF:
+            /*
+             * Pin is set to Hi-Z to turn off LED and
+             * pullup sets it to a logical 1 unless
+             * external device drives it low.
+             */
+            if (s->ext_state[i] == PCA9552_PIN_LOW) {
                 s->regs[input_reg] &= ~bit_mask;
-                break;
-            case PCA9552_LED_OFF:
-                /*
-                 * Pin is set to Hi-Z to turn off LED and
-                 * pullup sets it to a logical 1 unless
-                 * external device drives it low.
-                 */
-                if (s->ext_state[i] == PCA9552_PIN_LOW) {
-                    s->regs[input_reg] &= ~bit_mask;
-                } else {
-                    s->regs[input_reg] |=  bit_mask;
-                }
-                break;
-            case PCA9552_LED_PWM0:
-            case PCA9552_LED_PWM1:
-                /* TODO */
-            default:
-                break;
+            } else {
+                s->regs[input_reg] |=  bit_mask;
             }
-        } else {
-            /* PCA9535: Simple GPIO behavior */
-            uint8_t config_reg = PCA9535_CONFIG0 + (i / 8);
-            uint8_t output_reg = PCA9535_OUTPUT0 + (i / 8);
+            break;
+        case PCA9552_LED_PWM0:
+        case PCA9552_LED_PWM1:
+            /* TODO */
+        default:
+            break;
+        }
 
-            /*
-             * The input register holds the raw pin logic level; the
-             * polarity inversion register is only applied when the input
-             * port is read (see pca95xx_read()).
-             */
-            if (s->regs[config_reg] & bit_mask) {
-                /* Input mode - reflect external state */
-                if (s->ext_state[i] == PCA9552_PIN_LOW) {
-                    s->regs[input_reg] &= ~bit_mask;
-                } else {
-                    s->regs[input_reg] |= bit_mask;
-                }
+        /* update irq state only if pin state changed */
+        new_value = s->regs[input_reg] & bit_mask;
+        if (new_value != old_value) {
+            qemu_set_irq(s->gpio_out[i], !!new_value);
+        }
+    }
+}
+
+static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
+{
+    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+    int i;
+
+    for (i = 0; i < k->pin_count; i++) {
+        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
+        uint8_t bit_mask = 1 << (i % 8);
+        uint8_t old_value = s->regs[input_reg] & bit_mask;
+        uint8_t new_value;
+
+        /* PCA9535: Simple GPIO behavior */
+        uint8_t config_reg = PCA9535_CONFIG0 + (i / 8);
+        uint8_t output_reg = PCA9535_OUTPUT0 + (i / 8);
+
+        /*
+         * The input register holds the raw pin logic level; the
+         * polarity inversion register is only applied when the input
+         * port is read (see pca955x_read()).
+         */
+        if (s->regs[config_reg] & bit_mask) {
+            /* Input mode - reflect external state */
+            if (s->ext_state[i] == PCA9552_PIN_LOW) {
+                s->regs[input_reg] &= ~bit_mask;
             } else {
-                /* Output mode - reflect output register value */
-                s->regs[input_reg] = (s->regs[input_reg] & ~bit_mask) |
-                                     (s->regs[output_reg] & bit_mask);
+                s->regs[input_reg] |= bit_mask;
             }
+        } else {
+            /* Output mode - reflect output register value */
+            s->regs[input_reg] = (s->regs[input_reg] & ~bit_mask) |
+                                 (s->regs[output_reg] & bit_mask);
         }
 
         /* update irq state only if pin state changed */
@@ -342,7 +360,9 @@ static void pca95xx_led_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
     /* PCA9552: Update on LED selector register writes */
     if (reg >= PCA9552_LS0 && reg <= PCA9552_LS3) {
         uint16_t pins_status = pca955x_pins_get_status(s);
-        pca955x_update_pin_input(s);
+        PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+
+        k->update_pin_input(s);
         pca955x_display_pins_status(s, pins_status);
     }
 }
@@ -455,7 +475,9 @@ static void pca95xx_gpio_write_reg(PCA95xxState *s, uint8_t reg, uint8_t data)
     /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */
     if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
         uint16_t pins_status = pca955x_pins_get_status(s);
-        pca955x_update_pin_input(s);
+        PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+
+        k->update_pin_input(s);
         pca955x_display_pins_status(s, pins_status);
     }
 }
@@ -547,6 +569,7 @@ static const VMStateDescription pca9552_vmstate = {
 
 static void pca9552_reset_hold(Object *obj, ResetType type)
 {
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
     PCA95xxState *s = PCA95XX(obj);
 
     s->regs[PCA9552_PSC0] = 0xFF;
@@ -559,7 +582,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9552_LS3] = 0x55;
 
     memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
-    pca955x_update_pin_input(s);
+    k->update_pin_input(s);
 
     s->pointer = 0xFF;
     s->len = 0;
@@ -567,6 +590,7 @@ static void pca9552_reset_hold(Object *obj, ResetType type)
 
 static void pca9535_reset_hold(Object *obj, ResetType type)
 {
+    PCA95xxClass *k = PCA95XX_GET_CLASS(obj);
     PCA95xxState *s = PCA95XX(obj);
 
     s->regs[PCA9535_INPUT0] = 0xFF;   /* All inputs high (pull-ups) */
@@ -579,7 +603,7 @@ static void pca9535_reset_hold(Object *obj, ResetType type)
     s->regs[PCA9535_CONFIG1] = 0xFF;  /* All pins as inputs */
 
     memset(s->ext_state, PCA9552_PIN_HIZ, PCA95XX_PIN_COUNT_MAX);
-    pca955x_update_pin_input(s);
+    k->update_pin_input(s);
 
     s->pointer = 0xFF;
     s->len = 0;
@@ -612,8 +636,10 @@ static void pca955x_set_ext_state(PCA95xxState *s, int pin, int level)
 {
     if (s->ext_state[pin] != level) {
         uint16_t pins_status = pca955x_pins_get_status(s);
+        PCA95xxClass *k = PCA95XX_GET_CLASS(s);
+
         s->ext_state[pin] = level;
-        pca955x_update_pin_input(s);
+        k->update_pin_input(s);
         pca955x_display_pins_status(s, pins_status);
     }
 }
@@ -668,6 +694,7 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
     pc->max_reg = PCA9552_LS3;
     pc->read_reg = pca95xx_led_read_reg;
     pc->write_reg = pca95xx_led_write_reg;
+    pc->update_pin_input = pca95xx_led_update_pin_input;
     pc->pin_count = 16;
     pc->has_led_support = true;
 }
@@ -684,6 +711,7 @@ static void pca95x5_class_init(ObjectClass *oc, const void *data)
     pc->max_reg = PCA9535_CONFIG1;
     pc->read_reg = pca95xx_gpio_read_reg;
     pc->write_reg = pca95xx_gpio_write_reg;
+    pc->update_pin_input = pca95xx_gpio_update_pin_input;
     pc->pin_count = 16;
     pc->has_led_support = false;
 }
-- 
2.43.0


