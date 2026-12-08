Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8B5606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=YPkf41Qd;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=PpxI2Lyy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxJR-0003Ea-IJ; Tue, 08 Dec 2026 10:41:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxJ0-0002N6-6U; Tue, 08 Dec 2026 10:40:40 -0500
Received: from mx0b-002c1b01.pphosted.com ([148.163.155.12])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khushit.shah@nutanix.com>)
 id 1xaxIr-0003Yp-9d; Tue, 08 Dec 2026 10:40:35 -0500
Received: from pps.filterd (m0127841.ppops.net [127.0.0.1])
 by mx0b-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjmGp1834815; Tue, 8 Dec 2026 07:40:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=1mcw5QsMT4SyJJRrZJRXuTYVH3AjBksG3usG1wB5H
 Nk=; b=YPkf41Qd13GGBSq+6VTssDQDOqgD6NsC2B93M+n9r1zbTU+ERXllTuPS0
 eFhxvpCURJS98Y7cF88KvPQEszvRYUN8oUyuh+FtdWdDmFkydKeGY3ZkuehkCGCf
 OlRSBliR0X/KVr2gV1/LbLPtau2gZRWdH75G2Ehja6djDA8ZrHvDhCqGipMWFD1/
 UBVQ+7kAC2oSeOg0SlMLtK+ibGjjMin22iIi2q+Y8jK9Loj7sXVxwnbA2zLrEGrj
 V9/RrGUomKZ+e1ABJdycXongzdevkiPGP4REjdRqCwqxpgDdAwnqPAy2Zxt8jwJn
 NPeJy+b8WOh4MLVnEpkJqmQc7jfiA==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11020138.outbound.protection.outlook.com [52.101.56.138])
 by mx0b-002c1b01.pphosted.com (PPS) with ESMTPS id 4jefnk0q4x-2
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:40:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XoxaiCoZY7jHWhAegN9aq2RiD/zhHWYnfqVLdthsECBBx8e2jl7SLQzdQqBtsFV06qYjOOGMHS10BxPV8YsFkXytmIjUjPco7vkCHF8L1Fno/Xco7YglhOwNOSYLB8w/PWSaXP1Em4Bxs7fcPxzLLKwmr4eMNtuu4Mdtk2z7jlkUHOWvHgx09fRc3zMw8uxXgMxxIbZs6dGOfeOKTbhVhsUYEY4cjVrRXuZt2Gjh91znB43/iEd6mLZTYTWac7aBAW4EonDt9ITXNYeAwYDVvXYV6U2ESNkn5MbKh2L9PvapBD1GxylLlMixzKvyMxhIm8fzD1nAYv4PZvJHJ6LjTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1mcw5QsMT4SyJJRrZJRXuTYVH3AjBksG3usG1wB5HNk=;
 b=Kv1N8NhAa7tvzGotFYGdCS14kMnxwQyDxz6Sw+pwGkF+Mv8CAZvgfSgQrt6cplt+zH3Hzn4PE3QiiEEsw6RLx2KUV8Bd4Y04teuwWxZQ/C+xAJNpN30PNmxhoTygcpamo/VZbVFcEEqX8Gb3lR1Ios5czyDpRhfRbKHrpMqR5Xr3djFGMogM0L4PC25ZCn48tpGTvXXD3bpYkwMhiaWrxlOKD/1fwfzS+uR5Mdh1UB91CtMzyG1eOXrAr+B5T9RzGolsGi9l3fs+50phBXomRn+RGQXKswv/1mDsOsbwWn1wxb+vLQNO+aSZbYf/pBpMXpgsweuH0NXgWDsJoEEPQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1mcw5QsMT4SyJJRrZJRXuTYVH3AjBksG3usG1wB5HNk=;
 b=PpxI2LyyBZvfz3MNJlLq9bHDL+waA95XSKeZMvUjtGvoNjlRUDdMVDwC0dYPHCaevIaRldQm1JLvJz8CBnWnG0iNGWLwSBNQfjjt26tOCDzSUtUhJgcntHkXyaS3VTYHrFd6HJOW+QCc7pwl3tvl50Wrb2rIrjJBjZ7k3Hx7sxA4HrE5R/ilKzfquaKdRl7SzfIt5PPdLUZpxJcmmrLTkvMVkqy5D0mry9hRZhzE7F6VzfSofXRmZGWWXYOY1GNeffA8CUkN755puvLOb2QU3fupJB335JW1487B7cwRNTj5S+2tAPqjkQIc2dYUacmhJzVR4e0Tavz3glfCXwFMyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from SA2PR02MB7564.namprd02.prod.outlook.com (2603:10b6:806:146::23)
 by DM6PR02MB6876.namprd02.prod.outlook.com (2603:10b6:5:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:40:00 +0000
Received: from SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4]) by SA2PR02MB7564.namprd02.prod.outlook.com
 ([fe80::1ea5:acb6:ebe1:e1c4%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 15:40:00 +0000
From: Khushit Shah <khushit.shah@nutanix.com>
To: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org,
 Khushit Shah <khushit.shah@nutanix.com>
Subject: [RFC PATCH v5 11/21] target/arm: add arm-v9.0-a-v1 named CPU model
Date: Tue,  8 Dec 2026 15:39:26 +0000
Message-ID: <20261208153936.1773531-12-khushit.shah@nutanix.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3a5c4a75-9e94-4748-61c4-08df55418517
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: f4PgeaGGpA646cFv6s1vmBJiOtOHdN4v+urp+yR6AlggXG6da2MfQWev/eiu7DxOL4upXildMj2ZPhowVzZ0v1DeFFpp5iH2/+KwizTuFgGqiY9c4kAywh5ObULWRu9GE3Q9R2xGlQS+e2EaE3gOpWED4aUl5mymiipxtMRJROG/iLDQjsr16uO0nRKJu7mziOt/UhD/NxSQfq231u+daPQIyZPne1GBe0SgA6MX4msJiTC5f1TpMhAaxo6xKD8Ak1cNF7sccVOHznccT9Q4TS0bc2oJZLqYlPf+jl1Zqn6k4ArLYXA5cIsCl9g7S+N895jnotAYF3I0gf6d2HarnKtBKoJywHNRWF49+PZ7/96cyAg1bTcC+72NLVp2QF0qa4CkwXCaj1L2ObHRusBzM5GBsfzkQEas0JM2cnwGj/OoZ+4zmWGAJ0NA/VOMYbBWFsqLPTrQAEob/aGwgo3KWF6cd3IL3Nj1PrPgqg2FQrsARO00EyO9XdF5clP4sMW90V+OuRQmS60VjGY5unQWesKX3TCKfF2mTRfQQmmLFY9ZUekKCOjthNYV/oOpOEMnOZjv0xAxYHchTjan0ouetUiKx9hGqu1JJxA1yBh7ebLx6WD945ImEJDHGQBZjZn8QepBzGNRjxQvloek9oNtcs4bxLo9paxI0i+RR/yXJ5g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR02MB7564.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ag1RUPc6yyj8bk9N3aRk7t+cUDUNVtUmIFP286rLJo1L/bs/XSA9U18ev8Qg?=
 =?us-ascii?Q?Bce/l3Eu6xt51ItSRvzMmKe5UWFYdG4YZRZq3T1nx49MYmWSlfyYTj/Eq9cH?=
 =?us-ascii?Q?svn4ZaguvByo+icLodY035tfqyRjiM52FICk9R4XZwuWdRxkVrNu9N5qoQBl?=
 =?us-ascii?Q?8N/mZMA1D3bAWpLnWkh+nhgh7l53BYSzUNca8Zh+bzBiyWT84wjoVIFkfsDC?=
 =?us-ascii?Q?WLDkzCgPL8tL6om4QmNVOikbk9UPhhhYXF0T6Q/cUlAf7ecpB18dkcljP9TM?=
 =?us-ascii?Q?URHyIn5CRMTMRQmOXwq7eNsggj+20+Ef7M+/kgpZqrv1xSUc4P4UXTYvCUQI?=
 =?us-ascii?Q?E8PwdqlI9tUv0decKmKdwQNUfsnGG7B7I/pkY5qpgCFC2zJ1dlnfOtVVMRpn?=
 =?us-ascii?Q?A4eZvim7GXmh8i3nKXi8yge/cjM/ppQZqXd+vmUZf4YvlJ16+UHQp55TmIhw?=
 =?us-ascii?Q?UAwaXgSX/qKwvQav3VZInvrnhayutUhq0FccHu0RmCgmqd+U577Jlvx+rjnf?=
 =?us-ascii?Q?HB/x2oIOnfdk77qpPvLx+GIa875FiQ/gVnjRV2gUIg/q+mG3TNBVbq0HDKRW?=
 =?us-ascii?Q?MUwe+JXJnG0NueOoMUB2yxesDU2svqGpEsm/O9Ja74ENAND0dSzhDpSTxjUH?=
 =?us-ascii?Q?mqcbDX/8g84b5leZ7WagdhBHXteKic0VThWGGSUh42jX/1Evnf3GHoPMZuZ6?=
 =?us-ascii?Q?qyGhZGuDw12sofsvki800oAnCCiy7NCyzhQcVzokP0LTjL2dGzXvmPmCrijT?=
 =?us-ascii?Q?1eAYoVJQBDISN5nBNdexIdgOvaJpWeVn93wss1EJtthB+hMUHIs/C2FvsvB1?=
 =?us-ascii?Q?Xx7PoDxsHWo5YzEf6prOz3DY5OwuGzJTZ2xVGiPLRaIxoJSCEUaqouhgMz27?=
 =?us-ascii?Q?QiqPTfvs+0kK5Wxi6AphUf0IV97DDr3pJh5FEj2P72H0kBlbCvkX+rAovRnw?=
 =?us-ascii?Q?zcs2aKmpUjvD9KzLe3a5pKYx3ciVYeLmk5Xd8W/T/xsugeUQ1bLClgxq77vz?=
 =?us-ascii?Q?SuIWbIaVDICduSZYb6JfEyAhDIf6qLZy8ED428xkr4S/iKaI6GKl27ZNSRIA?=
 =?us-ascii?Q?2DfoVvEfexsU3hiJqH8r3T8bD7+sW11t+t+jAlxWuMD1t7JNDKmU3CafO0u/?=
 =?us-ascii?Q?6qq39lwsMDaR+DOfmb9JPo3ZuNA4epW1TBsukTy6/a+EvueFG/gm4h5LLRJZ?=
 =?us-ascii?Q?tdK7nqrINKoBwvAeJmaev0KdK8RVnZOaDw6kRSOmrVcJuAh6A7cachBtLnqc?=
 =?us-ascii?Q?XGXo3z94pPbPijPL9DayQ/gONLHVfU7tXo7gDvf1Th0w1QaTFbQS+YOH7gsn?=
 =?us-ascii?Q?UnMwOF4kMoPJ0azQqvnyaxf9cKCV08uoucSqzuW+fqCU6B7Dv+xMwHSpIpXe?=
 =?us-ascii?Q?QYDNQkHwTMDJyXXGCBLBGmKwxlRCJu/XQD3sE1UrF53O7lsJ470WPRvQvOME?=
 =?us-ascii?Q?9JSLrZNMt1MF2bA+JcVM+xuZqPxgSHthibh/XOrnP5rhDCkDcGBVx281URdh?=
 =?us-ascii?Q?j3rG9gHOj8ir9zloABCRP25u6yLojRaQolNU8fMhCfnufB2lxnfirY5TMI53?=
 =?us-ascii?Q?KCoPu7guJ8TxO/E8cJZn+pt/PEr0h9Wa0PVlzVe/BgRjY/DdSUfgBAIHJRPH?=
 =?us-ascii?Q?DOROmGx2SD300DK72P7ZbkMNzowuNwP2MlIY8i6Tet9RviG9YU3ewt7/hphy?=
 =?us-ascii?Q?pg7fqorVNzEkmWI59WG1D5VpR+6Sc6bosMfpEdD7aZ2HqvsB/YWZi2kalpVQ?=
 =?us-ascii?Q?CLGSFnenRISB+vsf7QhuEaylH+N1f4k=3D?=
X-Exchange-RoutingPolicyChecked: KPnktHAe/tYrq+/lxXGr2SpQRzp4I8BeLAOdp3grrFwLuqLXcSEoFYNWpCuY7j85E3rW5nY8PqlZb1p6QEE5RNh4ixhleYRwuIVM6VVzMjJhnnrqRLTdQxr9+WEM7BB2QFTV7vals3EZCdxufhbZVCNum8FOOXnirS0L+rBNafh+8WHfryLteOjgI57sva65RdYKJP3IPqFZiTeqcNBI4Z+9icgTMAOg/3yGQrqs3GAuAnPpTsf1ygrxrNEwufV30dHlpP/uMPtPPWKFzDjRV4b2hFhUrNrhBwISOmSCLtb1tvQ4/Y0NNk8jyPV/k2ZF7UQelQ94qMeW+buG9SAYfQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a5c4a75-9e94-4748-61c4-08df55418517
X-MS-Exchange-CrossTenant-AuthSource: SA2PR02MB7564.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:40:00.5726 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SrMLMxfhURz2qaNvkZ5fy4XjWNkjR1y25A5eLoCiuWQE6RmKK/YyDfP7SedFdH8NQBBKKJBqzU+V3GPh5EITzPbR81D1Ypm2bmbHtKPPEn0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB6876
X-Authority-Analysis: v=2.4 cv=YbkodARf c=1 sm=1 tr=0 ts=6b1824d6 cx=c_pps
 a=DeTAa6nyoFilAy9LoZdG1w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=jxMXjlTPpCISP5mWtjnE:22
 a=64Cc0HZtAAAA:8 a=2KDjK-9qQu1NxwtESI8A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX2EDAmoiMP4BP
 +CSkI8hkgbCf45kiaMuZ7SuvvYoHXv9z+9YN6pI1NLlVboCmAHsuJwbj2iasi9lWFdcfR8bV7Ln
 SgXXE2nJaNvlqZp6ZSuNlWreWgbry60fqgVpyJoxX3AywQTE57qmQki8KuoASnhX3Jurw/JypcE
 RK6r3n3VdHfX+tXYU3OXs097fdRtE8X/dzg+LFNyKnew9R7rM1Ep7DUhaDtDfeMsmANyHIMjyfb
 VzkoPag4Hasm2U0N1s/X2NfcAtZZQcey0TKoNLY98qW+r5puII7QPSD4alPJadtZe9SONvulun8
 gGcsraOc1Y7XT8317wXitKn36pBelouQkkgKTuCEZIk/HL6cJAUkNI/5bBWnD2SZkXcplhXBSfH
 LGRWUJ6HS6hFlmRgOKzTNTcuG10Hnu9h4iOmCYGsUsZ51l/4eu8rqt7XgyVpw+m/xnuv1e7lhOg
 NwKsZXd9Ksbqi88MsHg==
X-Proofpoint-GUID: Oai27VeTt8PHvMvU_YzsqqAe5N9R0_O4
X-Proofpoint-ORIG-GUID: Oai27VeTt8PHvMvU_YzsqqAe5N9R0_O4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX8F8KePb6kcnd
 jvNDEKEXIW2tz/2sY6JKY7J8jq7Kaork7vwMQNAS7aik0x76+3jokBviV5x/NgaQfNRKpxxa+UX
 1Kv/8Fwobe7n+RluJlLMcPBnLOhuLbk=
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

Add a KVM-only named CPU model for the Armv9.0-A baseline, following
DDI0487 revision M.c. The property list is the architecture-mandated
ID-register field view.

Pointer authentication is omitted because a v9.0-A core may implement
any PAuth algorithm.

Named models start from a zeroed ID-register view, so features whose
"not implemented" encoding is non-zero (for example TGran64=0xF,
DoubleLock=0xF) are set explicitly.

The model is not realizable on its own; implementation-defined fields
such as CTR_EL0.{CWG,ERG} and ID_AA64DFR0_EL1.CTX_CMPs still have to be
supplied on the command line. However, this provides a useful baseline
for upcoming reference core models.

Final ID register state requested from KVM for "arm-v9.0-a-v1":
[  0] AIDR_EL1                 = 0x0000000000000000
[  1] CLIDR_EL1                = 0x0000000000000000
[  2] CTR_EL0                  = 0x0000000080008000
[  3] DCZID_EL0                = 0x0000000000000000
[  4] GMID_EL1                 = 0x0000000000000000
[  5] ID_AA64AFR0_EL1          = 0x0000000000000000
[  6] ID_AA64AFR1_EL1          = 0x0000000000000000
[  7] ID_AA64DFR0_EL1          = 0x000000f000101009
[  8] ID_AA64DFR1_EL1          = 0x0000000000000000
[  9] ID_AA64DFR2_EL1          = 0x0000000000000000
[ 10] ID_AA64FPFR0_EL1         = 0x0000000000000000
[ 11] ID_AA64ISAR0_EL1         = 0x0221100010210000
[ 12] ID_AA64ISAR1_EL1         = 0x0000011100211002
[ 13] ID_AA64ISAR2_EL1         = 0x0000000000000000
[ 14] ID_AA64ISAR3_EL1         = 0x0000000000000000
[ 15] ID_AA64MMFR0_EL1         = 0x00000111ff000000
[ 16] ID_AA64MMFR1_EL1         = 0x0000000000211000
[ 17] ID_AA64MMFR2_EL1         = 0x1001001100000011
[ 18] ID_AA64MMFR3_EL1         = 0x0000000000000000
[ 19] ID_AA64MMFR4_EL1         = 0x0000000000000000
[ 20] ID_AA64PFR0_EL1          = 0x1101000010110011
[ 21] ID_AA64PFR1_EL1          = 0x0000000000000001
[ 22] ID_AA64PFR2_EL1          = 0x0000000000000000
[ 23] ID_AA64SMFR0_EL1         = 0x0000000000000000
[ 24] ID_AA64ZFR0_EL1          = 0x0000000000000000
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
[ 44] MIDR_EL1                 = 0x00000000000f0000
[ 45] MPIDR_EL1                = 0x0000000080000000
[ 46] MVFR0_EL1                = 0x0000000000000000
[ 47] MVFR1_EL1                = 0x0000000000000000
[ 48] MVFR2_EL1                = 0x0000000000000000
[ 49] REVIDR_EL1               = 0x0000000000000000
[ 50] SMIDR_EL1                = 0x0000000000000000

Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
------------------
Changes from v4 -> v5:
- Stopped setting the value 0, as that is the default.
- Reordered MMFRx.
- Removed TGRAN4 default.
- Updated header comment to explain non-zero default not-mandatory
  field settings.
- Added SYSREG_MIDR_EL1_Architecture 0xF, which should be true for all
  Armv9.0 plus.
- WRPs and BRPs are now set to architecturally valid minimum value (1),
  instead of 0 (previously).
- Removed ID_AA64MMFR4_EL1 from Armv9.0, as the register is introduced
  later in the architecture and all implementation of Armv9.0 will have
  this register as RES0.

Note: I am torn on whether to keep some default Granularity size and
PAuth algo. or not. On one hand Arm ARM mandates "some" implementation
but it is really the "cores" choice on what to implement. Currently,
these values are kept at "not implemented" defaults.

TODO: document named CPU models.
---
 hw/arm/virt.c           |  3 ++
 target/arm/cpu-models.c | 91 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 94 insertions(+)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328..a36c1561c9 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4153,6 +4153,9 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-n2")));
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("max-v9")));
     }
+    if (kvm_enabled() && target_aarch64()) {
+        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1")));
+    }
     if (target_aarch64()) {
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a57")));
diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
index fcc7a06c36..7095913534 100644
--- a/target/arm/cpu-models.c
+++ b/target/arm/cpu-models.c
@@ -39,7 +39,98 @@
 /* Maximum inheritance depth for named CPU models. */
 #define ARM_NAMED_CPU_MODEL_MAX_DEPTH 16
 
+/*
+ * Most of Arm ARM's mandated Armv9.0 features.
+ *
+ * PAuth and one usable granularity size is not implemented even though
+ * mandated as they should be decision of the core to choose the
+ * specific implementation.
+ *
+ * Fields/Features that are not mandatory, but has a non-zero
+ * "not-implemented" value needs to be set here with their
+ * "not-implemented" value, as we do not want to expose those features.
+ * Such fields are commented with "not mandatory" in the code.
+ */
+static const ArmModelPropValue arm_v9_0_a_v1_props[] = {
+    /* ID_AA64PFR0_EL1 */
+    /* only FEAT_AA64EL0 (Armv9.0) */
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_EL0", NUM, 1),
+    /* only FEAT_AA64EL1 (Armv9.0) */
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_EL1", NUM, 1),
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_RAS", NUM, 1), /* FEAT_RAS (Armv8.2) */
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_DIT", NUM, 1), /* FEAT_DIT (Armv8.4) */
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_CSV2", NUM, 1), /* FEAT_CSV2 (Armv8.5) */
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_CSV3", NUM, 1), /* FEAT_CSV3 (Armv8.5) */
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_FP", NUM, 1), /* FEAT_FP16 */
+    MODEL_PROP("SYSREG_ID_AA64PFR0_EL1_AdvSIMD", NUM, 1), /* FEAT_FP16 */
+
+    /* ID_AA64PFR1_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64PFR1_EL1_BT", NUM, 1), /* FEAT_BTI (Armv8.5) */
+
+    /* ID_AA64MMFR0_EL1 */
+    /*
+     * Although any one Granularity size should be implemented, it is
+     * really the cores's choice to choose one.
+     */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran64", NUM, 0xF), /* not mandatory */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran4", NUM, 0xF), /* not mandatory */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran16_2", NUM, 1), /* not mandatory */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran64_2", NUM, 1), /* not mandatory */
+    MODEL_PROP("SYSREG_ID_AA64MMFR0_EL1_TGran4_2", NUM, 1), /* not mandatory */
+
+    /* ID_AA64MMFR1_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_HPDS", NUM, 1), /* FEAT_HPDS (Armv8.1) */
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_LO", NUM, 1), /* FEAT_LOR (Armv8.1) */
+    MODEL_PROP("SYSREG_ID_AA64MMFR1_EL1_PAN", NUM, 2), /* FEAT_PAN2 (Armv8.2) */
+
+    /* ID_AA64MMFR2_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_UAO", NUM, 1), /* FEAT_UAO (Armv8.2) */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_CnP", NUM, 1), /* FEAT_TTCNP (Armv8.2) */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_TTL", NUM, 1), /* FEAT_TTL (Armv8.4) */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_AT", NUM, 1), /* FEAT_LSE2 (Armv8.4) */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_IDS", NUM, 1), /* FEAT_IDST (Armv8.4) */
+    MODEL_PROP("SYSREG_ID_AA64MMFR2_EL1_E0PD", NUM, 1), /* FEAT_E0PD (Armv8.5) */
+
+    /* ID_AA64MMFR4_EL1 */
+    /* RES0 on hardware, arm-v9.0 predates ID_AA64MMFR4_EL1 */
+
+    /* ID_AA64DFR0_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_DebugVer", NUM, 9), /* FEAT_Debugv8p4 (Armv8.4) */
+    MODEL_PROP("SYSREG_ID_AA64DFR0_EL1_DoubleLock", NUM, 0xF), /* not implemented */
+
+    /* CTR_EL0 */
+    /* FEAT_IVIPT: VIPT cache impl. (Armv8.0) */
+    MODEL_PROP("SYSREG_CTR_EL0_L1Ip", NUM, 2),
+
+    /* ID_AA64ISAR0_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_CRC32", NUM, 1), /* FEAT_CRC32 (Armv8.1) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_Atomic", NUM, 2), /* FEAT_LSE (Armv8.1) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_TS", NUM, 2), /* FEAT_FlagM2 (Armv9.0 & FP) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_TLB", NUM, 2), /* FEAT_TLBIRANGE (Armv8.4) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_RDM", NUM, 1), /* FEAT_RDM (Armv9.0 & FP) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_DP", NUM, 1), /* FEAT_DotProd (Armv9.0 & FP) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_FHM", NUM, 1), /* FEAT_FHM (Armv9.0 & FP) */
+
+    /* ID_AA64ISAR1_EL1 */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_LRCPC", NUM, 2), /* FEAT_LRCPC2 (Armv8.4) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_FRINTTS", NUM, 1), /* FEAT_FRINTTS (v9.0 & FP) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_FCMA", NUM, 1), /* FEAT_FCMA (Armv9.0 & FP) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_JSCVT", NUM, 1), /* FEAT_JSCVT (Armv9.0 & FP) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_DPB", NUM, 2), /* FEAT_DPB2 (Armv8.5) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_SB", NUM, 1), /* FEAT_SB (Armv8.5) */
+    MODEL_PROP("SYSREG_ID_AA64ISAR1_EL1_SPECRES", NUM, 1), /* FEAT_SPECRES (Armv8.5) */
+    /*
+     * FEAT_PAuth is mandated by Armv8.3 but is excluded here as reference
+     * core can choose to implement any PAuth algorithm (APA/API/APA3).
+     */
+
+    MODEL_PROP("SYSREG_MIDR_EL1_Architecture", NUM, 0xF), /* probe ID regs. */
+
+    MODEL_PROP_END,
+};
+
 static const ArmNamedCpuModel arm_cpu_models[] = {
+    {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
     {NULL, NULL, NULL}
 };
 
-- 
2.50.1 (Apple Git-155)


