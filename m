Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42603606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=P3OxFMPa;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=Ym1Lzg0z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJL-0002ty-Bc; Tue, 08 Dec 2026 10:40:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxJ0-0002N4-5r; Tue, 08 Dec 2026 10:40:40 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIp-0003aO-5T; Tue, 08 Dec 2026 10:40:32 -0500
Received: from pps.filterd (m0127839.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ekv80540495; Tue, 8 Dec 2026 07:40:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=tZt9tI9n4n9luTLgT/pcRBpv+TNEWFskN3IyhH43a
 ws=; b=P3OxFMPa/O4DTBUX1Se47QDPYDJdif/BLcSys7Xt4G2Mr6px1VvQ6ijw2
 49BI79zwhx8RaHn2JNEddwYAt78hW9qobSd8iUQlqc9pEeZqB8p3noHgukJSI0l9
 mvg8DFUpLoFa+W1ZIcVWk7vgyKgpCc6xRxBZEM/6fVW56qGpk1rNYhlC7aXe9IIo
 SwKg1iguWTXOVkH7ZM9b7lWThVNe40r7mjTRzpQdvPT6p4k9OhSpDYZbF9q8SnIs
 CqlVXP31Rh5ZuSxSHaXdts0Qbl0xgLY0rSICJWqpiCB1Bi6i66l54LELs3M1FUAh
 4uuupzRA4i+aRJV9wxTG1+5JiFzQQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com
 (mail-northcentralusazon11020136.outbound.protection.outlook.com
 [52.101.193.136])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jeggfgm1m-6
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MUulr7Qh+VS72ot68FaSMfJke+IpdFQYwTQByyoujJfuaa1JPV1ugiUGVxWmjbbO5v7WkIFYzXnMAdpKx/KlUQUiOEiJhaY3UKyJYnCIBfSCgE2vN+vK6EgiYurS0IKGpI/JRthUcDqt7qeqLqP8G2SCjR0CeAzl0H8yKteWTg9hkm97GfMpvDxgh/Xy801sqqrfBGeSsqhjNtuodFHiuKphtGy2Hsl16PYEqqHLSwF6VxkeYXJkph9+QsBHWFh4W9WP4Zvgx2vSulsu112YM2ykq0cj0Vf+y0cLSRsabpEcOiAzvencG9UmvVQQT2km4wzdJAPC3AZyWxM6Q+xm+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tZt9tI9n4n9luTLgT/pcRBpv+TNEWFskN3IyhH43aws=;
 b=nXpA5f6Oj/a1r3TDJbhKk20u20MyY9fo3QEqonzwooG0wOAhVYvo3mcJFvePB6QJjPjTRctTKRBDXKnET07YdiZoTv7PinFWPQIOmx9K4fdvjmj6XKmfqzPZKGZIh3+WeIQfy6IivSM7bA3aAMdkodgahD5HsrR2pwjXjKwX6JtkrDZQVJIirn+Nr/aNe+uyUQqTohFpM9ERSro7EKMPpkc4v1cLbqvo5y7gejnBQLMuSN0+dccFQCOAvTMUAtYl6XP2bh2WS6PJ/gbUZBgoxFyVuiojZiJN8NKdg15BDhGMseNDAgY6w0rsRU0QyIEE5kHfuQP/JRVSf84J0YJzuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tZt9tI9n4n9luTLgT/pcRBpv+TNEWFskN3IyhH43aws=;
 b=Ym1Lzg0zvUOi8mQ21yGLqqfTnaqBqyOEDzVgu8bcVmZqy/YQ/wOeAGg2ccGOvBPin/zyvIdA1HuTB7T56gxo2yo5Vw5fSgbQVfzXDSewc0vwTrX7B4ILT5Ve1JCP7S5V4mHll0sRmIWKhIUal68Nf/lC/uuzk37FavaKN5BWE/6twQoPPnRWkszwU9D/COD6NCI8UZvEjO43QNRNwqT1D1n4qWI4pN1D0y32XOEnwObQehq2preHhhFsUJJj5Hpka0vp3kvwXvCXVg9jBtpQbubJfN6Z/83TXn1+EonaPMR2M9lKxbHx5QOkU55Vl9IiOpGX7eVjvVswfknM5Wvtxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by SA0PR02MB7337.namprd02.prod.outlook.com (2603:10b6:806:ed::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:11 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:11 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 21/21] target/arm/qmp: hook blockers in
 query-cpu-definitions
Date: Tue,  8 Dec 2026 15:39:36 +0000
Message-ID: <20261208153936.1773531-22-khushit.shah@nutanix.com>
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
X-MS-Office365-Filtering-Correlation-Id: 1f64ca2b-1c3c-4a5e-e321-08df55418b97
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261102123227099003|261021135927099003|261021133027099003|261021123027099003|261021130227099003|56012099006|261021121427099003|261028144727099003|261022113327099003|261026130827099003|261009221227099003|261026135527099003|261022105027099003|261026140227099003|261009223027099003|261009221727099003|261009220027099003|261026121527099003|261022115727099003|261009223327099003|261022075727099003|3023799007;
X-Microsoft-Antispam-Message-Info: UvL2YHMa6fDk0/2B5AEwC21Tsyip7LEchA0If9B85HA+tLsb2fQ2GnJWMtfk4CCnyOKD+jhgVD/Yc8jVUj/dlagnExsO7aZhVF21c1kA2RgRqxO0rszEj7O9lAV3co/vd8tpIx/f7ji4I9Jg150eVf38FVaLQrWessZBay72d1H8QySgesENdZf3NyFBmaqZpkOQsUpI4QxUMnmhcdJ0kwpSWjuLRHN68EwVFv20ROz7UUYqwrxpxxco6L+JrZssDHjNRls478csFcfkMukEvYkJ9ON0kp2LelKtHPj4cs9QoJxflZS8sDYF370tidWm8O8f85JYjUoYHwDHuxxlprdo2YY4edq+rII+K47YayFWn+bdy7NO8nRQblw9/xtFgbmqsFEqk4qzFRBkMNRfz/BPoYLqn1OF/p1PDU2Vsc+zDYBUSSjJBNrBI79kquFH3CkUgWBMp0taOlmHR4SkZ3fR2JXxlX43CIxus+YcaDFwWKq/YF2UnG04qGB+Uv9MAHQw8E+v8d8AV0JZjjf4w+yMrwyQVWsuG6NMAR2uFO7/dUbKph+UpAk9fjSlHcRLAq+RZc6MGipwefskNITQjkkTluzHqZY5oG2DBLBlGmdXyt5pNGJut9QEY7EMxHDHYAY9PgNkh/4ZZAjgb+chp8eagE9AYYP2bHAJHqxzAoM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021135927099003)(261021133027099003)(261021123027099003)(261021130227099003)(56012099006)(261021121427099003)(261028144727099003)(261022113327099003)(261026130827099003)(261009221227099003)(261026135527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261026121527099003)(261022115727099003)(261009223327099003)(261022075727099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2eFB0GTeI3uDqpm7JWqMXCm+rZXglpHJAJrO64A66csmuA2ucDBsiAZNJgqg?=
 =?us-ascii?Q?b1b13TUGW/h1WJfWp0ViJ8eDL3NMMYOd0gw88DcdB0VkvQ1/JNnwI4Bvsihw?=
 =?us-ascii?Q?iTkfmfwJTtikSp5Em+dQh8rhObHPpcu4XV371gmrXBqJtu9BnofARkh6OMgc?=
 =?us-ascii?Q?RaakRgi3FK5e4qW+vmpMBoiE/f3FuO4GZZZe4EDUGJejSAx5/wQ2Zf4aBYS2?=
 =?us-ascii?Q?0Jjv60ni9YQ1mVpVuPUbqBvX3pYeJCAjP0q9HACk415zDhMzamc39XD0tA0+?=
 =?us-ascii?Q?vVVmwaqm6LoD3TLG6VRKvZ+yDm4xqrBduDWmwLhpNWkIuedvHF4gGk5FnY5x?=
 =?us-ascii?Q?E6hbpDLEASodHjge+urebq8YkuCI6DEbIEljxpXtqodxeZe3ryv/jR4ipZ+O?=
 =?us-ascii?Q?12oq91ObHucGPxYWAL6DZz5/6WbxK7at1zBtC0ktENuFALxMXb0Ig4bTwS0i?=
 =?us-ascii?Q?ScTbCNMSRpGH55qg/ZYSBHd//J/fZOO5/ynYWU1wKqkUwlWQaMTDhEaKA7O/?=
 =?us-ascii?Q?wiEqFVOLvSyMQfsbgQcJAfwOZzYCPUTFSXiRdnkxE8EG8/U1B/s1jxjMyGhd?=
 =?us-ascii?Q?oWIO2fN28bueMKwRWbl/rdImjkSKDstBNAYpia9JEAP+KzpgiYn0O/JbFx08?=
 =?us-ascii?Q?Yoesh8E7gTOntFAd4BZCI/QGDL7z6FHBiMvlmI1vpElg04VW2z8oukBLMjYr?=
 =?us-ascii?Q?B7nJ41EFggnHzPLiptPca3L5i6n5FFjD00bb8VPw9sAvEGESMwfevHLicXvN?=
 =?us-ascii?Q?bZANjmQeVJ7ViSU87Isp3D0g7q0Izy1xIHxYx+KSzbA+ApippgI1/8pZhqH3?=
 =?us-ascii?Q?F6sIcdvD4HpOZxAQiTzwGaDXVo2/QOTPh22gdawdTige5sgAfu8QVBKnKxz1?=
 =?us-ascii?Q?cHJcwi4UlrEanJvCAqxjeFJWGB3hMr0vAE3lLHzbxYzzXUTkfvdjxN6eP00t?=
 =?us-ascii?Q?uej78AeOAFRLZ+KNF2+EwGHf8DqyqyFlXlGGzkZ7pbDqJ97MrmdSLB/sUFJF?=
 =?us-ascii?Q?iljMGzw406Ae7Kk25dgp1prgXNOY/oGberuZB3yJx97rCbro1y1Xnx0os2xf?=
 =?us-ascii?Q?3P8/1rhbRj/MlNj+A83CWPMj2tjQmK/QD7EBULlXhivZMs8hCR/Zcaf20EnC?=
 =?us-ascii?Q?kQhqh4gOU6XfwnYm1WMjhIRsTlxlIDpP4361jQtK/mOrBhNjr3M4Ioww+hF/?=
 =?us-ascii?Q?BKEVtIafmov+skGrSxZnmwVQx4r6VI9zdF76QyXnlKXNEqU8BjHr0gLKBf3i?=
 =?us-ascii?Q?TYLGQt2o3/dfl7oYi2+Pcgj3EKYxsKw4S0Vri8cMDzqzRwUhN5JtnaeF6+e2?=
 =?us-ascii?Q?IydNIuQua+5BUA2iahZdDSXa3mNZRK7rhNitYYdxrGqbYXKoIex70S8Xt9Mo?=
 =?us-ascii?Q?9UutT7IsfFgvDbHCmlYDRM1nvWuUyL/n/ZKMd4sUpZhCI00AGrx4OINOTQDD?=
 =?us-ascii?Q?8D9X74I+9M51RxZPyh+5fkkYaIezqwRNFFbiRr0/WcOXhZpdwkK4zDRIMzBy?=
 =?us-ascii?Q?Ew+q/+TpDh6YKUE78kLRtPvumjhGudUFAEuTm+SaajRFIs+S2khTxalIhpp2?=
 =?us-ascii?Q?61QZOjOCo+b+a2fxyj2ZleAuIoG4srAFt6IkTK2gcHZ7kJJ4sSDhNRXeNf9X?=
 =?us-ascii?Q?UhBUKw+hhNxZv10Jrl85YhRGx0y/D3j72tHzXkUmBXZxR/E5h1fVROhltHnB?=
 =?us-ascii?Q?dALOyRye33pVFb9HdrFToX0Dy7Haf7+lskaUq+HFs7TG36TNczY1Vo5csTX8?=
 =?us-ascii?Q?JX/WeA8eE7ENbP3JFqJmCkZIB8HWb2k=3D?=
X-Exchange-RoutingPolicyChecked: XbnIGUKCyBZF5/tCLWc74b4Fu2jwqw+viFGCHFwNeg8gM+mE8qR6s7xs7TXDAyWQbGC0/7VPoe1Dw2Dfro2y8bphysln05oKFiImCQ8g8IgkuI5eZpTp7i6d6HOGmw/bK+lYySAJlMiNFXY6rxnrWCfaML4EvaZKKSoj9qc+V+2+oJkoQ9HM/y3dl2SvQUep8XAeSq7cxX2mExPTz0Ds0OtAGQ3ZO/UOVjWb/qSrYyvwuBP07ov/L/ROTdWiDLT1/ETThB5s8vjjCZAdVu6iBV4m8rNJrKpWAAehYYIviP0Q68IPbECfog8vnfw/TTHK9dxYuO4P5JS/KSfPgp4gQQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f64ca2b-1c3c-4a5e-e321-08df55418b97
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:11.4608 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o3JS1ub3DwokruRbYxOine7NnyjPDWfa5QrnhsIWcKJRCTb20AekUTDzNqXOjX2oYMdyiqFzaVpmtpS18Xup9F1dGPntXMqegHhfwN7ur+k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR02MB7337
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX9NlyYBSkmScA
 UDBq+37Cu/xiLKkPwZONblOi8qcbGE5YzqEro5r34KtJz3EjkYKWjAyZZ0mkNFB6yLukfP3nR2v
 vDKforsy676Pp7CG6jZn5PCdJNU8mBU=
X-Authority-Analysis: v=2.4 cv=WtC+otfv c=1 sm=1 tr=0 ts=6b1824de cx=c_pps
 a=7KKYEoKmDP67vAiH5G4Tpg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=y4UcunY2MAxhM4LwGdWI:22
 a=64Cc0HZtAAAA:8 a=SzxwD13CyDmIpHXbUNoA:9
X-Proofpoint-GUID: w5HUPdr47sFNq7qMsEvqka0aveqramdb
X-Proofpoint-ORIG-GUID: w5HUPdr47sFNq7qMsEvqka0aveqramdb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX4SDGtVDuyJlD
 zGms7r2Cxoi2eQPt4r7LQfMqhgRuVb5QlSjnv9se272xXZOpaYeriLWJhxhB/D0+OVNn72MalOy
 Ax2LtrWPZyp0R8DAingWzCIVMeYoS3bgQZomEWkA3sqwzjNGQEc2Nncuq/v5zblJwcl51ka2MY+
 pz9JoFY/vLmd6vZyqnhzCL1tLc1mMZQzYdtAaANqd15TbU4W++3dFHSVSWW/ZBsBGGrtcMWiu+w
 HnD56AuFbmjm9yLp1oAMj/DkdQ0roefopVEt/Nlm/4Uf2xyka852OihBbOPyJvINqiiAz56cDGr
 cTW7LmRyGmK2izN09mfb7hsBD+kSKejOxTwnm7qPhg/aS92IrvEarEvaueffz+nkojPyKaWbcl/
 uk0vPZ/QmC0ENir5i/gdM+r572OWESCI07cT44ovNBjp4XC9Z4IRRjKUqTictKdelWObw+oPwWE
 VS7Oafa1ucjgLo4yZKw==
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

Report blockers for named CPU models in query-cpu-definitions.

Efficiently do this by validating the realized ID register values
against the host values. sveNNNN properties need special handling
because they are not stored in ID registers. No other legacy CPU
property needs checking as we do not install them.

This way, we need not instantiate each model to check if it can be
realized on the host, and we also get granular information about the ID
register fields blocking realization.

Example output of the qmp command on Grace hardware:

        [{
            "name": "grace-v1",
            "typename": "grace-v1-arm-cpu",
            "unavailable-features": [],
            "static": false,
            "deprecated": false
        },
        {
            "name": "graviton4-v1",
            "typename": "graviton4-v1-arm-cpu",
            "unavailable-features": [
                "SYSREG_ID_AA64ISAR0_EL1_RNDR",
                "SYSREG_ID_AA64MMFR1_EL1_ECBHB"
            ],
            "static": false,
            "deprecated": false
        },...]

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
-------------
Changes from v4 -> v5:
 - Now consider the machine options.
 - Populate the blockers in cpu-models.c now instead of kvm.c
 - Rework how sveNNNN blockers are calculated.
 - TODO: documentation.
---
 target/arm/arm-qmp-cmds.c     | 49 ++++++++++++++++++++++++++-
 target/arm/cpu-models-stubs.c |  6 ++++
 target/arm/cpu-models.c       | 64 +++++++++++++++++++++++++++++++++++
 target/arm/cpu-models.h       |  4 +++
 target/arm/kvm.c              | 15 ++++++++
 target/arm/kvm_arm.h          | 13 +++++++
 6 files changed, 150 insertions(+), 1 deletion(-)

diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
index 084c3f50e2..28e3c0e51e 100644
--- a/target/arm/arm-qmp-cmds.c
+++ b/target/arm/arm-qmp-cmds.c
@@ -473,17 +473,64 @@ bail_out:
 
 static void arm_cpu_add_definition(gpointer data, gpointer user_data)
 {
-    ObjectClass *oc = data;
+    ObjectClass *oc = data, *oc_host;
     CpuDefinitionInfoList **cpu_list = user_data;
+    Error *err = NULL;
     CpuDefinitionInfo *info;
+    Object *host_obj = NULL;
     const char *typename;
+    int fdarray[3];
+    int fd = -1;
 
     typename = object_class_get_name(oc);
     info = g_malloc0(sizeof(*info));
     info->name = cpu_model_from_type(typename);
     info->q_typename = g_strdup(typename);
 
+    /* calculate blockers */
+    if (kvm_enabled()
+            && !g_str_equal(info->name, "host")
+            && !g_str_equal(info->name, "max")
+            && arm_find_model(info->name) != NULL) {
+        /*
+         * Pass a host CPU object with machine defaults applied and
+         * ID regs synced to the check function so we only need
+         * to create it once.
+         */
+        oc_host = cpu_class_by_name(TYPE_ARM_CPU, "host");
+        if (!oc_host) {
+            goto finish;
+        }
+
+        host_obj = object_new_with_class(oc_host);
+
+        arm_cpu_apply_machine_defaults(host_obj);
+
+        arm_cpu_finalize_features(ARM_CPU(host_obj), &err);
+        if (err) {
+            goto finish;
+        }
+
+        fd = kvm_arm_create_init_scratch_vcpu(ARM_CPU(host_obj), fdarray, &err);
+        if (fd < 0) {
+            goto finish;
+        }
+
+        arm_cpu_class_check_missing_features(ARM_CPU_CLASS(oc), host_obj,
+                                             &info->unavailable_features);
+        info->has_unavailable_features = true;
+    }
+
+finish:
     QAPI_LIST_PREPEND(*cpu_list, info);
+    if (fd >= 0) {
+        kvm_arm_destroy_scratch_host_vcpu(fdarray);
+        CPU(host_obj)->kvm_fd = -1;
+    }
+    if (host_obj != NULL) {
+        object_unref(host_obj);
+    }
+    error_free(err);
 }
 
 CpuDefinitionInfoList *qmp_query_arm_cpu_definitions(Error **errp)
diff --git a/target/arm/cpu-models-stubs.c b/target/arm/cpu-models-stubs.c
index 72425fcc15..fda96d5b86 100644
--- a/target/arm/cpu-models-stubs.c
+++ b/target/arm/cpu-models-stubs.c
@@ -11,3 +11,9 @@ const ArmNamedCpuModel *arm_find_model(const char *name)
 {
     return NULL;
 }
+
+void arm_cpu_class_check_missing_features(ARMCPUClass *acc,
+                                          Object *host_obj,
+                                          strList **blockers)
+{
+}
diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
index 59b29cb8e1..d501c62990 100644
--- a/target/arm/cpu-models.c
+++ b/target/arm/cpu-models.c
@@ -516,6 +516,70 @@ out:
 
 }
 
+void arm_cpu_class_check_missing_features(ARMCPUClass *acc,
+                                          Object *host_obj,
+                                          strList **blockers)
+{
+    Object *obj = object_new_with_class(OBJECT_CLASS(acc));
+    Error *err = NULL;
+    ARMCPU *host_cpu = ARM_CPU(host_obj);
+    ObjectPropertyIterator iter;
+    ObjectProperty *prop;
+
+    if (!kvm_enabled() || !arm_find_model(acc->info->name)) {
+        goto out;
+    }
+
+    object_property_iter_init(&iter, obj);
+    while ((prop = object_property_iter_next(&iter))) {
+        const ARM64SysRegField *field;
+        uint64_t model_val, host_val;
+
+        /* check sveNNNN properties */
+        if (g_str_has_prefix(prop->name, "sve") &&
+            !g_str_equal(prop->name, "sve") &&
+            g_ascii_isdigit(prop->name[3])) {
+            bool model_on = object_property_get_bool(obj, prop->name,
+                                                     &err);
+            if (err) {
+                goto out;
+            }
+            bool host_on = object_property_get_bool(OBJECT(host_cpu),
+                                                     prop->name, &err);
+            if (err) {
+                goto out;
+            }
+
+            if (model_on && !host_on) {
+                QAPI_LIST_PREPEND(*blockers, g_strdup(prop->name));
+            }
+            continue;
+        }
+
+        if (!g_str_has_prefix(prop->name, "SYSREG_")) {
+            continue;
+        }
+
+        field = prop->opaque;
+        model_val = object_property_get_uint(obj, prop->name, &err);
+        if (err) {
+            goto out;
+        }
+        host_val = object_property_get_uint(OBJECT(host_cpu), prop->name,
+                                            &err);
+        if (err) {
+            goto out;
+        }
+
+        if (kvm_arm_idreg_field_is_blocked(field, model_val, host_val)) {
+            QAPI_LIST_PREPEND(*blockers, g_strdup(prop->name));
+        }
+    }
+out:
+    error_free(err);
+    object_unref(obj);
+}
+
 void arm_register_named_cpu_models(void)
 {
     static ARMCPUInfo *arm_named_cpu_infos;
diff --git a/target/arm/cpu-models.h b/target/arm/cpu-models.h
index 144778744e..f6aeb17e54 100644
--- a/target/arm/cpu-models.h
+++ b/target/arm/cpu-models.h
@@ -4,6 +4,7 @@
 
 #include "qapi/error.h"
 #include "qom/object.h"
+#include "cpu.h"
 
 typedef enum ArmModelPropType {
     ARM_MODEL_PROP_BOOL,
@@ -32,5 +33,8 @@ void arm_apply_model_props(Object *obj, const ArmModelPropValue *props,
                            Error **errp);
 void arm_realize_model_chain(Object *obj, const ArmNamedCpuModel *model,
                              Error **errp);
+void arm_cpu_class_check_missing_features(ARMCPUClass *acc,
+                                          Object *host_obj,
+                                          strList **blockers);
 
 #endif /* ARM_CPU_MODELS_H */
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index cad4a58826..83b0ca3097 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1451,6 +1451,21 @@ done:
     return ranges;
 }
 
+bool kvm_arm_idreg_field_is_blocked(const ARM64SysRegField *field,
+                                    uint64_t model_val,
+                                    uint64_t host_val)
+{
+    g_autoptr(GArray) ranges = kvm_arm_field_get_supported_values(field, host_val);
+
+    for (size_t i = 0; i < ranges->len; i++) {
+        const ArmFieldRange *r = &g_array_index(ranges, ArmFieldRange, i);
+        if (model_val >= r->min && model_val <= r->max) {
+            return false;
+        }
+    }
+    return true;
+}
+
 static int
 kvm_arm_set_idreg_field(ARMCPU *cpu, ARM64SysRegField *field,
                         uint64_t newfv, uint64_t *appliedfv, Error **errp)
diff --git a/target/arm/kvm_arm.h b/target/arm/kvm_arm.h
index fb750ceaea..b867148b5d 100644
--- a/target/arm/kvm_arm.h
+++ b/target/arm/kvm_arm.h
@@ -189,6 +189,19 @@ typedef struct ArmFieldRange {
 GArray *kvm_arm_field_get_supported_values(const ARM64SysRegField *field,
                                            uint64_t host_val);
 
+/**
+ * kvm_arm_idreg_field_is_blocked:
+ * @field: The field to check
+ * @model_val: The model value to check
+ * @host_val: The host value to check
+ *
+ * Returns true if the @model_val is blocked by the @host_val, and false
+ * otherwise.
+ */
+bool kvm_arm_idreg_field_is_blocked(const ARM64SysRegField *field,
+                                    uint64_t model_val,
+                                    uint64_t host_val);
+
 /**
  * kvm_arm_steal_time_finalize:
  * @cpu: ARMCPU for which to finalize kvm-steal-time
-- 
2.50.1 (Apple Git-155)


