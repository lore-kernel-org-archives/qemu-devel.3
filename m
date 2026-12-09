Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1EE606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=TMCB8yZt;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=f88pSVwk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbIh4-000754-CT; Wed, 09 Dec 2026 09:30:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xbIh1-000749-H4; Wed, 09 Dec 2026 09:30:51 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xbIgz-0003Ii-AU; Wed, 09 Dec 2026 09:30:51 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9ARvrM169352; Wed, 9 Dec 2026 06:30:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint20171006; bh=WrOA2WLyyctxk
 s7/mpuJ8+kkCgWfA4GK2rqHjqbf8lI=; b=TMCB8yZtdWQZuqjdY8ijhsLpJka7o
 Hd7L6AzZ/JSEqk2x/p30cHA9zjSFCDwisag8ryO+W0uQaf1ewX3gNqDQdo+0GVzw
 GbumOLmEIKC2iG7dMXiz8wz0j2EF3I1A2xCl5DnOYwMEFoL+UV9IcTlZJDxLceCh
 WStZ2kawBwfpqKnCna1a8Pc0cA+B0fU4DFolSaswDxQZPvtKkBj8gAHGg4gvGTKJ
 TG82rP6zfiCFbSyW/eClPKTkr396m6HbGCBWTDN25HFQ0WSiurAPKYyKEaBf1Rl5
 OLf4+1nCpaFHwc9gMF87+nU7J5YpYhMoqPCH761RDO+J3VB3TKzg/F+SA==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11023116.outbound.protection.outlook.com
 [40.107.201.116])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jefnk3njc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 06:30:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C5CtyqWbFP79ECp9z2xUPteyrjtSVypcIZ21LX6MlB/DKO55Y56w8MhamnEYDNrvrBOV9E+bHvydrp79YDBTzl+HeysRCzQ/v4tMKedUvFHAXnnwuOTDVcFHpo4D4uYLIhvUn70mTwez7mQG9TZre81yW4V2qkTq6mmSOrbX/CEtIxfpZedamjFsgswYfxQYorHiD8P9L05HFPSqN1Lmwdc2uxz/VAn1RB1X9xJXkqYGAOreA/H3Fs3IBhJAJ2T6qW08iw6QWdC1dX8ELoAB2SIoPqiyBJ52VvjCvmBZnDhJ5DNP3O570jcn7AwJSwFndUvWqdGSUtyxZpT3lNh3Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WrOA2WLyyctxks7/mpuJ8+kkCgWfA4GK2rqHjqbf8lI=;
 b=RPouo2DdikcEEID5dWSG3X/eALAVWRB7eV8fKrx6XYLv5h0R8SCevENlkuBwsQn6LCLRC/abMk4hj7juhwGPm7N3RVONy+o2tLAIRiP3betZv4FTDAVfrdQ9Noz/R3eKIip1nH8VM83SchKg6WFLmu7HXUmvQQUNAR9Xig0Nxs+2xQJ5u6uZnhxgiE61co4czTdBbBxseEbtXTFbMlLlX5qMiv2AwoA1IBfHpSh9+2fxT3CTFhumcPa2pps9lR7S3C3UnD4FI6gb9ngOASGDk/+c/1XGhToGZBe3gK+wfMvhO7J0/Li6hp9OteBBrXRrugxzLME4D0KLSEHbr/EN7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WrOA2WLyyctxks7/mpuJ8+kkCgWfA4GK2rqHjqbf8lI=;
 b=f88pSVwk2K9iinsCgV+u1oTZ/PVDKZ2NfsyBU5R9XCIUNKej7sYSlfhqngLlZPFHHrXhIa5QhhogYOnLosNytLXnnK6la771rRpBLSJtP3WLiz9anptzuoY9HqdFM1R+hnuMur1qUSXRsfFtPhv4EpSBIsMsFjM1nr/QrJ8Nkt/0uTg+eCNv+pImC0l488bEPX1nD2cF3dNWxAyDw+3Qywh+dwgBeL1IZurBHgGJpbsnWu9ygLM//GKjS5GNIcAwK69p+6HuISATuROeeC02JN4PwxQWiocuESpAvugGvqR+vwcvxhuOn+s1HVU+KU/5/nmq5j8zDHQCW4bv8sZJmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by LV1PR02MB459922.namprd02.prod.outlook.com (2603:10b6:408:500::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:30:44 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 14:30:44 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [PATCH] qtest/arm-cpu-features: Replace __builtin_clzll with clz64
Date: Wed,  9 Dec 2026 14:30:39 +0000
Message-ID: <20261209143039.644003-1-khushit.shah@nutanix.com>
X-Mailer: git-send-email 2.43.7
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0021.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::26) To SA2PR02MB7564.namprd02.prod.outlook.com
 (2603:10b6:806:146::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR02MB7564:EE_|LV1PR02MB459922:EE_
X-MS-Office365-Filtering-Correlation-Id: efd43489-8aa1-4af5-5938-08df560101ec
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|261028144727099003|10067099003|261102123227099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: HgHWcwOxeFgp4DDVOpc0zJsuQLChJ+NKxlxXfFgCwzMOwCrath9gLZ0INqR5lHUIU2obuHyiEsBxosH5YYCdRZjbacsoyOr2f5T3rThqx4/ahUjC8+qZ7TPEifCq2JixDmQaG4hN84dpLwRlAzWdDK9ico7nPbh/U7EnsyjzRVWi9kEYaYwhljPcHEq5FhbFCjI50V8qkqPzID0+vB0on0fSk+yk0iNbJjalGl61xnK4ZrocJKDJvWSOW6Hty09dNxPzuQh8XUtX7ZlI0ikHFRml6Vqtuw8O/3TmAeD4tEASxgVMlsWqo9NoCRXQ7mLZ6fky8vvsD34bmWLAa7ZmSHJ7mEclb93IA1tVN+bTNzSAhcZM4shky8puorsKV6eLJuXCy7UTyg/TXm8qxViTmIDTImuVN4/c+tDTghvHH+07HpaBLwGhJeUTVWJXCv80s6gRzI7usJHxmdSuO8gTAsEQ6vHNET1al+Wbdz4Fdnj8gVnTQfcCVbr7COMg08ZaWhUfJII2pt6y5/0Ly2WYcavgaFbf3HzpImWo70FtXOJnw+oGyoELqgCFDxBz9S0SZti2z2c5xiKRfnZUS1tbFz5SkbEEhuQUNf4LKLhrNcna/jdbVN5xwcdUEAl3p4n0VHxMMryzKNVlgGpOL8dGaV9850v5abjtiiDISsso2rA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(261028144727099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PYydV/PkeiP/dh6sLKdAlu/7D3l5NMf6p8qzkEVv/mIXAK3r1NYlC113kuLr?=
 =?us-ascii?Q?W1qLEdeOZf8lKCEVkJipX1RZor7b3/E6d9OKOmOtjFpypZoJpFmoN0I9xVTh?=
 =?us-ascii?Q?z+XehsPAMbnJasa001TmUP0X6o0W6OeqUIqVYp7rbvd8TK7/kvJNX2CqX2/E?=
 =?us-ascii?Q?aumqdNA3JXjcz1GbpNSplmU1+64Fd6XUFFjlM8TNZvPCNZjuiw1ulqRpNiv3?=
 =?us-ascii?Q?d6H+8MIezWDD2Jf27+DSSa4Niz8Ep1gqLKllXHpCALNz8BkXvX4BFOHwPG1D?=
 =?us-ascii?Q?n+AtwkmwG/9LuIuSmWfdO3uLD3yYHcqneBkAAVhfa7/mRwbRAHg+SmKj9im3?=
 =?us-ascii?Q?6YNvA3+XOqECoRcL3uO3FZgnN2Z1jwVDnzFpsTRMmbuHyz0Doq7NAf0ERZBp?=
 =?us-ascii?Q?ru2LC9GmtT51rVHoidOQ0fHDc2OZfAWaKVZO5GtSPkvhMCUTi8BpKPsE3Xwr?=
 =?us-ascii?Q?uSLSvP1kNK1V64iXl57HVRRcPRv8eUcB4OHAPnsXkdRZp/OHUNMp6hmL90mY?=
 =?us-ascii?Q?6kxYOTSKTIvcDSHIxdgYm3ymTshq9MWQLF9kcAYbX+mXgM5KXPvTYsADKEyY?=
 =?us-ascii?Q?YrSdlGl09ZvMYgj1IykHjlIHnEqymtL2z/1tXDWMe/EFjimmnnATBhOcDNRS?=
 =?us-ascii?Q?FWRuGsxTvENxhZheM9ntAZVCLrl4BHCQ4PXSGrY6DRH30wSRWAy+pr6fynT5?=
 =?us-ascii?Q?LKxU0YxYIdhVXgwMrRut+TDIR6hJnQAez+BzY5hiXpHSz7SvEhSdamNaXXw6?=
 =?us-ascii?Q?nKtYjtLhrAjsCXZqUWsHLsyCqT+JK2Ziwv/DyR/NKkojsfJfn2vr/9gh7mE3?=
 =?us-ascii?Q?L13mXqSc9gAO6p+XIqFPev1mDMfQ7o09ixCN/oyYwCj6sAMZMNkIrXOScart?=
 =?us-ascii?Q?u9Lcp2JpWPzxMPwopmOt/fR2zu+CQavsNGcxt8To+DTPpmUAHkTUUNvSRqC8?=
 =?us-ascii?Q?sEjSGxeWUNqpkV2JrL+4P4Aw6ni6z3zBLqXHNJPi0pl72m3nA53+ndhQjff0?=
 =?us-ascii?Q?PX57Imr5LZmrkG4IkP8P2WP6azyOpdxXYmbWFfdw5/5gHKfZVZdnz8gebrMw?=
 =?us-ascii?Q?JgYFgIPuXgH9QHcpp1xf9hx3rwaHACUXMaBD/E/4AZpWwRyFqsHxccMTo64S?=
 =?us-ascii?Q?hhPl28RqM4K0Cu557fZh/q1eH7OS7k0q12WAenobQZV5GuZ+dBywZHQ08LK0?=
 =?us-ascii?Q?/EoM9SYF50ovejsxx4xjy3OLgeBXuSlOl+qb78Df5FzENkc7jXkXndLjhlnp?=
 =?us-ascii?Q?MUozUPy/lLxvXZb6l7CrcERiZTDwSJN37CmjMSEuhGXZ//g6WxlcUMOSYBji?=
 =?us-ascii?Q?AItXCjgapqcSRfTv5VsAYEz+Fds7E2dRJoaXKmNAd6s6gTUrLXEVPsVFrOfB?=
 =?us-ascii?Q?+07mDKLptvqcmn9/nocIyU51VzNTW3UyE2B4/SzjI2ZcnEdbTKiM2oigHzLn?=
 =?us-ascii?Q?gbdy/oOvxaREQWvN6oX2aGMpR1qVJiVuZM4lIpQnEGbnburZqGPKWaGk+L14?=
 =?us-ascii?Q?nNHxQ0H8r14WmfoesCxq5EppIN1fOtJmM+S83JdfUQXSU5lA704QyALIpVAf?=
 =?us-ascii?Q?zJK8i3lagXUTQ13myRKNl702uFXCFg8XMjU4Se7Cd2NtbZm+41rFk5mWZ2vB?=
 =?us-ascii?Q?BWX3GPWH97lHe4SRIuv/vwiC7Vc/StMgopSDaOkdk0fG+jsPNkGW4oRLhLpZ?=
 =?us-ascii?Q?JRrWg7o45bvzseejCOLnTEfwH4S5vg2rF0PLfWfxQ1mM1R/3onVXnpsfBYKL?=
 =?us-ascii?Q?bTHip2e1E8qYsCm7Eo+KHKfRGf/mNYM=3D?=
X-Exchange-RoutingPolicyChecked: VOezpgVF4GupFXKL1DanwMVHDu1PfNWsj2IUCq2uNFhL0G+tHj9AV/7/K363Z65ICk/Er4X509xfUVwSTEx2Qt/Zn/EiCwfEifCAbUiNkIJ/c55Uj2QJ2QvzE0E4O3ImkDFv2fAINCQaMXNBhNfagVgpLCI/eMSRf9JmiC9BJ3bsUYE0OQxf6KBTs72tYVSro09zChA8rqL3qddaWlGaS1lyJH0X8fiw9BKGrsNH3Qfi72OPCr+hLQcs9R2eFmSvVAG6UgWErPa69SZv2MK16aOgOudmrOQL9mvpwZCMJuwXsdDioljEoYKIJa51jO6rKRI25edMGKq9Sl6CE+FgDg==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efd43489-8aa1-4af5-5938-08df560101ec
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:30:43.8870 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E1HULG5Ia9RzHZ6zoxVOr7JzH01dgGDbg/8t7x6hhKNaqISesY5uGd4CvBoxgrazoJKqpL2/KLIgAnXcqGOUiy02kQlBjLAZ/sEHoB3iduU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR02MB459922
X-Authority-Analysis: v=2.4 cv=YbkodARf c=1 sm=1 tr=0 ts=6b196616 cx=c_pps
 a=hnKMlhE5OLNSgTrTPmU3Mg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=o0aXItcwuL-xC2oLTZsA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX1IL53S/AjiHF
 Dx1/hMYBo1+oi1phgrgYOo40YuWtjIMaa8nL1LQw56c+tBZVyX2zNvLdI/N3QIRSg+C9Y8W31mS
 liAML+O6v17Gf3GDlSoJbrURbPuMAGSuU0JWQBT515HsG077vY1N2HjR9eAT5pOFiPUO2RjvNut
 r0PtTzjOOl2C0qplSPzeYVM8s4kcMvVuXHbAntIdJYtmTUUa1KTFsaQilCLTQHkVqJRFuhBnA63
 dwYZhWc3YAifgPaMST8jxZZCjhSV5LQg1UzBoV2sQlLKI/B9oGJqEZqcRuraBlOi97h1wyoj7IE
 ygb9lDabmUHpi0mNV3VN8G4i7VqzNVhtSFDzZpatjW70g+Rd4rcKU9m4s2EOn780cuYOpiLezsA
 BZIPHzbpGBKlCuwfONqFggS51eFfMlAti6GvPlPelt3Pr8Gb69IKGG4kIVA821s34tTM5bFZfWG
 uUfVykguZokI2P91wxA==
X-Proofpoint-GUID: 2LCo5LV3s3Q15RYYA-agIFc2CTU5qt-C
X-Proofpoint-ORIG-GUID: 2LCo5LV3s3Q15RYYA-agIFc2CTU5qt-C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX6I6yu8N1T/tT
 fG0OMbRYyyt3vnmVbPIiG+PFE5/94Arc/gh254l+LrdlvmoUGZQFPUjRqMgl/5NSL9g9WQ6mHma
 l774OlvPZeKR0arK9tQue36PR0Vb5M8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.155.12;
 envelope-from=khushit.shah@nutanix.com; helo=mx0b-002c1b01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__builtin_clzll(0) is UB, which happens when only a single SVE vector
length is supported (e.g., vls=1 and max_vq=1). This leads to a test
failure on GCC 15.2. Fix it by replacing __builtin_clzll() with clz64().

Fixes: 6fa8a37949d9 ("target/arm/cpu64: max cpu: Support sve properties with KVM")
Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
---
 tests/qtest/arm-cpu-features.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/qtest/arm-cpu-features.c b/tests/qtest/arm-cpu-features.c
index 7348fb8d28..98c83661ed 100644
--- a/tests/qtest/arm-cpu-features.c
+++ b/tests/qtest/arm-cpu-features.c
@@ -572,14 +572,14 @@ static void test_query_cpu_model_expansion_kvm(const void *data)
             g_autofree const char *name = NULL;
 
             g_assert(vls != 0);
-            max_vq = 64 - __builtin_clzll(vls);
+            max_vq = 64 - clz64(vls);
             max_name = g_strdup_printf("sve%u", max_vq * 128);
 
             /* Enabling a supported length is of course fine. */
             assert_sve_vls(qts, "host", vls, "{ %s: true }", max_name);
 
             /* Get the next supported length smaller than max-vq. */
-            vq = 64 - __builtin_clzll(vls & ~BIT_ULL(max_vq - 1));
+            vq = 64 - clz64(vls & ~BIT_ULL(max_vq - 1));
             if (vq) {
                 g_autofree const char *name2 =
                     g_strdup_printf("sve%u", vq * 128);
-- 
2.50.1 (Apple Git-155)


