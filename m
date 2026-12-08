Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B1C606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=qDUPvLH7;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=g5sUSpZb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxIb-0002Aa-BN; Tue, 08 Dec 2026 10:40:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIR-0001z6-FW; Tue, 08 Dec 2026 10:40:03 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIO-0003Jp-Qe; Tue, 08 Dec 2026 10:40:03 -0500
Received: from pps.filterd (m0127844.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ejog8168056; Tue, 8 Dec 2026 07:39:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=N9SMbK1GMpc9/ccMdwpJ8hj/IO5V61KaT/FOzXNQt
 vw=; b=qDUPvLH7x/u5N2wBgpqr5T8e8v3qfZRj9xuVJU0CJViO8/L5bXgsgNhJh
 qoTNGVXTh/1uwrOJYm1zGldPi+yQQVvUFA57rbdfQASrwnuo78bVfALclRYWrPhd
 gSSL/XCZBNhtyyD5T7pAEP8sY5iqbjYpt+vbEVuJpm59d/7E8dMKfpdMIKRYjMjh
 w5Myd88C28HRq7gOkkLu1lGsNeUbwHqE4wOpavcISZtUrMHO9jNgwddbBvwvXEUS
 ZauLopliq1UCz86+FFHF+o86cje5aysaAWv0SLyGu7q/pIBpj+KcyBtI4JyIbTF/
 DI7mE7/2N6qizE63oiP8dapfcL0ow==
Received: from cy3pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11023088.outbound.protection.outlook.com
 [40.93.201.88])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jdwrhuft5-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:39:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zBxXu7+9h9UlrJlFdq+GuZM0bs+66liOnPGaFAXI9R5cJdE1RS9d/07NOuzcw/n+VpzWf9HVPtZGNedfDhl+Y/o7/bINS/t7AB6jBY+pYeo3MA76HWRQdRyKKFGB16SbqStv2uUDHICFuSRUOPMiiLsKZKEd1heo+sgDhNwV5TrHawlQN9PDn+igrMyh3wg7uxDtELe7QPUc/M5fLXc7WCPM9Ng3GmugYPY5FsmhSltofYyyBUM05ppgiR9UGj6BTzNURzWCyS9W+GsYL9vD7terMMT7OtD/WpOWKmt4ayxFWH+/+oipmNH3Xp+62aSlZeOMJtT05J0HDBi67MFvlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N9SMbK1GMpc9/ccMdwpJ8hj/IO5V61KaT/FOzXNQtvw=;
 b=ufmN2zd/mbSkLo9VRfgT2+uc4MLVVSWzgXe2T8aWvctWaB/vp6kybOxUPEZ3W/Wo+tzXiyVrp5tl6oDhUVpUrn9OTIeJ5g+6XxZXg4m+ncu8lNMIw9Dfw09j+1sH630cgJjfnlt+gQMP5wiiZD3JhQJf6yYWRwxr4yBG8nww1YBG7k5dOd6DatEhf0z3MWFq0i8ZBhBtPKFc6juJ0N3HmR/eG4GPQ0CSKVvLIY9iALRae3Z+R/m6RLUOShQd/NiVmvhPSow4bGYrestiGbunXUrkAtudc8RjvoxbRZo0dDLnDRVqfkHxzGmJOZWLpg92A1mey9mO891Tp3cZ177QWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N9SMbK1GMpc9/ccMdwpJ8hj/IO5V61KaT/FOzXNQtvw=;
 b=g5sUSpZbb3u8+g3CI1MalFFnLxvjpoOOUINxAmXFfYRVaVkq4TmoeLt3TpTBfpJJrcK9xj3iNMsthdcNwmjKSSbbIxicbzNQ2sHryqCleMbAXIVhQ7gqlIRf76YO9kcU947hJoq1mkK9EdeADOjAEmiDB50NclTWyNPBIQE7Q0FwSYghPk8YgOSSYdRxz0BCX8CTE4xBclPjxjvEoWih8R3PDbK/8fMoHnOPfvL3Wz23CiFM/LBchE63mKyGhRfRBd2fv9OebSRwvSc8vqfh8fwVDzwrGsY9Nk7TDba+PjXDZ3DkeJ/TIXyBogH8iw/tkDn6ulfX29BRZMkgrS15Tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:39:53 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:39:53 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 01/21] target/arm: expose SYSREG_ props for REVIDR_EL1
 and AIDR_EL1
Date: Tue,  8 Dec 2026 15:39:16 +0000
Message-ID: <20261208153936.1773531-2-khushit.shah@nutanix.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2c7b941b-1814-4787-b2a7-08df55418084
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009221727099003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|6133799003;
X-Microsoft-Antispam-Message-Info: zpTc49pqyg6iwQxAmW2yWaOxBDaPBuAsESDdZ2gexfR1spruY8RcaZJaoWhHx/t9mPZiUs9O0OfKj9pmVYBztSrhOze1rLBmNcBATJq+lVwBKgOwqJO0s6u7qmf/O6WOcORzIEv1aMG7LBzufVuweCsW50JRk4ZnvDUMnR6oCiZO723GQpXndvF/DsMzdUyg4fSsqsyFEiTpicoHDtcADHXh4fJ205qVHlPp1I3EsZHJpeYS6jr1F3vtC2VpjcZo/EhYl+1rlLpHvE4gUoPfWaOr0Z3mY6nhJA/FY4ZRtKviIbh/TFcdqxN3AcF2zdWNZzRWZ4QeC5qDMj/iU0Xv+00SUccVhaN+Vp4gdQRZ87WgAfb8g0vS/gg7p2My0UFiONKS7Yk6bwhg+Ht8pefK9JQpyro31nzRI+V0yLF0l8EAcRoKREcFBFGZaKyK8/xAdyhkcJLy1CChlkIAuF3hvBNP8c29wPwfY++JDJ/Ee0+/O9tlylqrTurp/vLskFW4NYebHpzMB7COtahtQWU7AHjIolrv8kVCxwdh3e00r9aJgH3hnxsSF4IJQYMhe2iiCreqqcLQkjzAcaSnywrK1kTAifV31KE93C8m6N285DtCS2A2wt+FgpUW1gwOUfJdWA1PfVOwIrSpEHnuXLCuZl56lvFzUzelXHVRG8rUJlE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gDNyl8u359FavLU3R8WNOCjXxqprOMJ1rzWbEXLVPPAVcHWl5PabpW94OnGq?=
 =?us-ascii?Q?XNMxGe7oZpQGyCncRS/ejRQFu1zGiCrsGdTtyUp6z08IWbZH1t2UOfBNQXvi?=
 =?us-ascii?Q?eNKC9YYmI18yQj/Pc7L/EI2qm4GVQEfCEBheDplQOL+JNId58O7FNjO8yro3?=
 =?us-ascii?Q?qMhJHrQvlo3E04GAc5FC6ckCGqj2FLMmKqr4955OAAw3dHi9/+xClLH8hKnL?=
 =?us-ascii?Q?O7uB1n6Xt9TOX/Ttg/LZWwiAOdTsaxOhg4ng2DNZv6ptDvfck/coq6iNNgA3?=
 =?us-ascii?Q?sL3kN0jA8Jm1a9quMgEqk88Hm2GTWz8CAbAzyGtMmHACkSSbXn7oFWxuZVTK?=
 =?us-ascii?Q?Yibk6VyB+B5f8IDNk7RqN+7R6Uawyl7h+9HiHkTnSREWiHwL0cearKGjZaza?=
 =?us-ascii?Q?h0bXPqI/1VQhXLZQjqTNT6raWkgcBPwNDKnSlgiDr+gOtFAP4wfo1DRnMQc0?=
 =?us-ascii?Q?uJybHde5kbMRTee9VEQem2VzGTX9J/XspwVXJbfwQADCN/Sz7ImACy2SwowI?=
 =?us-ascii?Q?wu/2NY+Q1jn8HMs6wEb5N4ukpQvM7JUMXuP6rkrfcRtCqiTaMnpCT+WJDTWr?=
 =?us-ascii?Q?LOB9G0py6+txQHv66+iLFMUZq73YbLVr0qDMTVrk5d0hjinOTc5VQpnsLTdh?=
 =?us-ascii?Q?1/LkDqKQlbH+0qTJcIOrH2gTtSz5grYQMlUorJ1Gx5qgrquVTOEFlYHi7jM3?=
 =?us-ascii?Q?fFGV1F0M2o7/GIBImIpOh6ensInzdUqwt4Axa9a+38O+a1LsGF+v0HZubiWi?=
 =?us-ascii?Q?xgAkSAYcNZGzsEwLqEfopW7Bo77NyA/fo0xh7x23v3s5sJc8cHHYsOSSCAEA?=
 =?us-ascii?Q?Ccu2VEUE7zztMPqRkw7f4dBS54K/BUVJUGIyjD8osfTw81wrqUYErSskvMoz?=
 =?us-ascii?Q?+jzFbspqGBVIPQ4tCZz7yOfQHyEIaBAQgzJgwcgRyAhOEYVXRxHd9JSCuxf3?=
 =?us-ascii?Q?D3mIeBWjcfRJJpdmPjCQceRkGmNTXE6KXHMx7XKRqKpL/5ZNtRfSDhPCe3xG?=
 =?us-ascii?Q?uVF/T0t1KgWrUIO0xN6gar7l6pDTJ2SqCJwlIcLAXlXcrMvnXRnYpWsvJ/+v?=
 =?us-ascii?Q?I+WLHqWjySOaX5rmPoR/LTFyMcMHHh4WWhrVMbF+UV+qvsStha1wcy8PlnaP?=
 =?us-ascii?Q?lGSqf67fzOwwi9C7UbR+4o1CZayIUEeVqtqV8Xg0YSX9YazWV8kVmXmxiIkH?=
 =?us-ascii?Q?4YoKe1dDQFuOhs8+sSBZQaxZXZ0dJ6L8RDUlvKnFWEXsjmmQcJzZo6rklSTM?=
 =?us-ascii?Q?ELrI9HAASQT1VSDn37KbByEoSDd2MZ1wCGb6EjYGIMEk7KxDYs6dDzXxmUvF?=
 =?us-ascii?Q?xNhNDn/aESs6Cb7P/j7aXYcBb9PYvQSyiuHgqgERD39h5LYgzHYOkOfGHqqR?=
 =?us-ascii?Q?SxBvwZKqdCY0R8ZkfOn8nW2xqSAdN+77hHOD3TuJx1RRBX555oRoYgH1wyD3?=
 =?us-ascii?Q?ISKkuc6CL3WYYpnXjA/WP23ClTPlyKGei0ELaez27nfrGhi1QGKwWlKAFW4y?=
 =?us-ascii?Q?FcAT59y7RnobAn78MzOZYNoAd5/cbyi7le7KLncy4U8v6vTftpbnubrCIGdq?=
 =?us-ascii?Q?v/49ke9rPozm21LnNYNuR1/uJw4TMKa0XgMAwsWJgCHqTcC6pZ6qQp+Z9pW5?=
 =?us-ascii?Q?chJqD7rfomlITtQRAbAsLIp8analGZuIo76GegSY6nKH2bNQNDPjSsBlAn/T?=
 =?us-ascii?Q?KLxHIgXJB5rDHvEcjNn3pYJO5L1NT7FunyP28c9zQK+5V6/ouUS7quCYsW5i?=
 =?us-ascii?Q?BJxE3Kor90qfWK++vXFiQLBRt3IliP0=3D?=
X-Exchange-RoutingPolicyChecked: AKzE6IsTUy7GAd6HFK0bmmul9WJpRRSVs+piNP2DXwrwWTtQKV0y4MJgMqfD87ER1RR4DUaBtS7vE6j3zO2DpIKQzfBP8BWeDsMRNEj/ZOgyRYP6IhuMfl0DS6lIxhb7mySoSIEAhL2R4gICd3nNIrta2ZIVrqVXsIUYckRBx6bHTxyaEaRYcLSS+2y8Hv1oAZ9i4phnLtfFp5M2f51t6usO7wrQW6V0Vs9mh3MWGtWqutsZGVR3NME5fsfd4GnI5aEWD1XYFnDl1GuvoNwJwOrIdL0tesDtCgNsloBliibROmmlIp2T3bc2zdbixyY/nVmcDWUa4OezpOcMFSFyLQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c7b941b-1814-4787-b2a7-08df55418084
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:39:52.9204 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LoxNZ6nRXVE/zMyY3KJOhxsfHChFBHLi5xqxRhTzzfjZdvAKFYjxTdQkYVNXqZFy2Sc2hSQwaorCry+5Tnz4NSe8u3qtx+9xoqnGa0Z2xdk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX43T9JcORiSGO
 xkou/IDdjPhMlD9SWNIclhilWs4YTucAubbzrgVrnnWkIlWGKtudOxtWQ1Nhzn5ILEDfy79sJCF
 Z6VzdYDXcffVLi6bgKAMqTRdn/GAy+4=
X-Proofpoint-ORIG-GUID: N2vwzbYk_MLpwZ58Ry8M3G4Q4oyOkgOK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXwf2AqWAB7xZx
 dtzafRtOs01qeM9GDpAwr5Z1AZFvYsFkUmitmEx9IHeEfo8erJ/1C7KYjYYzHADqIQnvMYIREeP
 KYK2C+n1og27yVkJbZg7oUwmO65Gd9KbT2XmJn52rptA8U4AznFa/excFfMJ88+S5aaS7CyCrF3
 3IaoGykWTqhzhDQJyFbxpOw9/3OFqhxCHHSWC8I625R+WxAuYhQyOp18q8/Aabki02SHUjS2ave
 ht+uu69HKJmzrcU3Ck8uSUd0pstjkSlby7gMWkrcDMVkC3G0lsAZs/85MKB2wft6eaLSJIQqcZV
 1yBjRJk94rbcKfp28y53qz7c3tbxQ1f1irWnz3Ohr9NWX9p1tKOWfzyuwlKU9AYJKraPgEOxZpk
 yU5Gk0GRh9jzOTQcI67uhLRJPyFMA88cbK02TyLz/+AWN87NcndPoPqM9kypmwdm4+qfeY5NCKJ
 94Y20rjux8KLpheIB9A==
X-Authority-Analysis: v=2.4 cv=SfNi5fRu c=1 sm=1 tr=0 ts=6b1824cc cx=c_pps
 a=6LakBfju8/0R1hdq1+JobQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=0LlEyIVc8U2lsR7dKhuH:22
 a=64Cc0HZtAAAA:8 a=XlLiKj_x0LtvEK_m1wUA:9
X-Proofpoint-GUID: N2vwzbYk_MLpwZ58Ry8M3G4Q4oyOkgOK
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

REVIDR_EL1 and AIDR_EL1 are implementation-defined and have no named
fields in Registers.json.

Emit dummy VAL fields covering the full register for these registers
in scripts/update-aarch64-cpu-sysreg-properties.py, then remove the
special case for these in aarch64_add_idreg_properties(), exposing
them as SYSREG_ props.

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
------------
Changes from v4 -> v5:
- Property names are now SYSREG_REVIDR_EL1/SYSREG_AIDR_EL1
---
 .../update-aarch64-cpu-sysreg-properties.py   |  9 ++++++++
 target/arm/cpu-idregs.h.inc                   |  2 ++
 target/arm/cpu64.c                            | 22 ++++++++-----------
 3 files changed, 20 insertions(+), 13 deletions(-)

diff --git a/scripts/update-aarch64-cpu-sysreg-properties.py b/scripts/update-aarch64-cpu-sysreg-properties.py
index 86a2d2db84..8c9729bf76 100644
--- a/scripts/update-aarch64-cpu-sysreg-properties.py
+++ b/scripts/update-aarch64-cpu-sysreg-properties.py
@@ -287,6 +287,15 @@ def generate_sysreg_properties_from_registers_json(idregs, raw_json_path):
         # Sort by decreasing lsbs
         sorted_fields = sorted(unique_fields.items(),
                                key=lambda x: x[1]['lsb'], reverse=True)
+        if len(sorted_fields) == 0:
+            # For cases like REVIDR_EL1, add a dummy field covering the
+            # full register.
+            sorted_fields.append(('VAL', {
+                'lsb': 0,
+                'msb': 63,
+                'width': 64,
+                'enums': []
+            }))
 
         for unique_key, bits in sorted_fields:
             enums_list = bits.get('enums', [])
diff --git a/target/arm/cpu-idregs.h.inc b/target/arm/cpu-idregs.h.inc
index b9beda484b..aced4baf4a 100644
--- a/target/arm/cpu-idregs.h.inc
+++ b/target/arm/cpu-idregs.h.inc
@@ -10,6 +10,7 @@
 /* IDREG_END(REG) */
 
 IDREG_START(AIDR_EL1)
+    IDREG_FIELD(AIDR_EL1, VAL, 0, 64)
 IDREG_END(AIDR_EL1)
 
 IDREG_START(CCSIDR2_EL1)
@@ -1514,6 +1515,7 @@ IDREG_START(MVFR2_EL1)
 IDREG_END(MVFR2_EL1)
 
 IDREG_START(REVIDR_EL1)
+    IDREG_FIELD(REVIDR_EL1, VAL, 0, 64)
 IDREG_END(REVIDR_EL1)
 
 IDREG_START(SMIDR_EL1)
diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index d4f98d83e8..ba616fe654 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -1092,7 +1092,13 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
             continue;
         }
 
-        prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
+        if (field->index == REVIDR_EL1_IDX || field->index == AIDR_EL1_IDX) {
+            g_assert(field->length == 64);
+            prop_name = g_strdup_printf("SYSREG_%s", reg->name);
+        } else {
+            prop_name = g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
+        }
+
         object_property_add(obj, prop_name, "uint64", &uint64_type_info,
                             get_sysreg_prop, set_sysreg_prop, NULL, field);
         trace_add_idreg_property(prop_name, lower, upper, field_writable_mask);
@@ -1120,19 +1126,9 @@ static void aarch64_add_idreg_properties(Object *obj)
     for (int i = 0; i < NUM_ID_IDX; i++) {
         ARM64SysReg *sysregdesc = &arm64_id_regs[i];
 
-        if (!sysregdesc->writable_mask) {
-            continue;
-        }
-        /*
-         * special case REVIDR_EL1 and AIDR_EL1 which are writable but
-         * do not expose named fields. They will need to be handled
-         * separately
-         */
-        if (!strcmp(sysregdesc->name, "REVIDR_EL1") ||
-            !strcmp(sysregdesc->name, "AIDR_EL1")) {
-            continue;
+        if (sysregdesc->writable_mask) {
+            aarch64_add_one_idreg_properties(obj, sysregdesc);
         }
-        aarch64_add_one_idreg_properties(obj, sysregdesc);
     }
 }
 #endif
-- 
2.50.1 (Apple Git-155)


