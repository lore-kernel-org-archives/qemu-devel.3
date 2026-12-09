Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B508606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gzNuHPP5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbDrz-0002iB-FJ; Wed, 09 Dec 2026 04:21:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbDry-0002hw-4V
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 04:21:50 -0500
Received: from mail-westus3azlp170120001.outbound.protection.outlook.com
 ([2a01:111:f403:c107::1] helo=PH8PR06CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbDrw-0007BQ-1I
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 04:21:49 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AtS0GokVcriXxSJsSFham5oPgPDIAy1N26CpaEeSAyaipYSTq/nzrWjLCiRXwoUnoXYAnFdkd4zofim4ZI4dXi3FtjMCmaZoxHaC2B7GFUaH05vKaxtQBB7dbkP5uYyswuuiaFQf+b8yiGXG+thBh+777nisy88UAGo+48FdHEHBhmbQmSVxLR0I21ljXCXdTnH5gzd7p80BKgE+Mtm4l//TnyXeajt0JkVpfJYyQqOSugL8SmhEwTfHNYHIJw4gWVUgDeZCTFUD/wIE/0zfSKEvuOnDdi9QO9fAfH7U9vkHxAqGNx9VQZ7+LKbf2xytvpsN1qhqEnJvAPMOXnzJVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qtLef8+//tTmu1FoBcCAYv3KJ1MKBMmf6Cmz9j3UM1A=;
 b=Le+AyPp0ab2VtFzuql7qSIDICCGux3AbjsAdVMWYojM+vWBdXnvHdjRFBPY/Iv/0o0LFbZUen3y+je9CpcUtA5AS50CbyBBORohSJq1CHpy3qZSEPX9tp15Mx+MEn5sIPqSkNsVH+rPDVZvKsF10+jcXOmuuiqe4/l1HcujdYZAEEtu31JYNfjA9/atVnqRZ35Uy6LRoSDw5RJH/enHxPiLoNTe3ewHXQdzHbP6CUXVNURLTeEGbaIAbXBnYOyvhU156yV9vjLpDKSfz6pBfFVJfemd/hh/uWuLfaIMhq2rCEHvlKhXBgYJeO3dKebFyvXo0C43hQ7PYBGPdz+s6lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qtLef8+//tTmu1FoBcCAYv3KJ1MKBMmf6Cmz9j3UM1A=;
 b=gzNuHPP50TECW5LPLXRcqKgqJ/JhLL4Ch0THz0BnQpzMRdMf6u+vAVoE1AefpiBv2HR6ghE8stoqxHcLbtVelrKKZU1FbYY0aoU59FB+VMWkE/iDFeXkI58kVgp4sljy5OtNFPxvWr7bPwNsXPwpwgB6y/c1xOhx/7IWyir1vVyxLNHFjvUflRf5I1ci9ae5JIleGiuAbKOQNZxLvsjYNd2OyhXuBBBa8uktMZ06pT94lDAx1UEvEj9fYNnRj+R8N8WFDaAKQ0uOi/wl5jQZAAR9UMr+k8kEJruwcH5ZnEq1JYb8njIn2BDWn77f4IMIk5dCqnZy3FlaaNefHLijJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by DS0PR12MB8454.namprd12.prod.outlook.com (2603:10b6:8:15e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:21:42 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:21:42 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 linux-cxl@vger.kernel.org, "Michael S . Tsirkin" <mst@redhat.com>,
 qemu-devel@nongnu.org
Subject: Re: [QEMU PATCH 03/13] hw/cxl: Reject undersized maintenance commands.
Date: Wed,  9 Dec 2026 17:21:33 +0800
Message-ID: <20261209092133.21327-1-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203220123.3082009-4-jonathan.cameron@oss.qualcomm.com>
References: <20261203220123.3082009-1-jonathan.cameron@oss.qualcomm.com>
 <20261203220123.3082009-4-jonathan.cameron@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0059.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::20) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|DS0PR12MB8454:EE_
X-MS-Office365-Filtering-Correlation-Id: 9702fd54-40b8-4b77-62b2-08df55d5d67f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: I16g0w/zEGfJwnsEVHfHypR5ZM2i4EIrSXndjIcOHL/hsEpJLDeEiam8ZIpmn7A9Ne9otZX9j3UZn+1+mfFZmVbnfh2ppEQ1F2Q7f5pzquzmjZDdMD6EV4R+COZsUFAwoQA+Fd2cP5nqxY1DKCMd01+51dQigUw8IyeMSEtmLKME7HxksBkvowHqeAt5wAygAJifgtQapF7YjrfLAEzhLuv2WYvzBczXuaOB33gfvEARXQxFUMXHzUya4tQocmHSkeBtMRUOR/zIcEiiWj/CZvm1nehf6t3fPzE0ysGugxcyv/63ahyMk1ZoM63AQQF5hMLKTRt08cZLPLDriqvx54YK38SnqP+zbDpybKjO0ZUMSziNrSdZZLEZVL7JklCAeVgTzWK2t/SI594me9ijwpJc67Efa7RhpUq11Vryudz67OAFz0IPEeLPlr1lidP8RdaUBXq5DFP/0n8VeNBwlPKKIy3wr/A9Eer1i96lnb/qDKbUKv5CxTcOOC/IFdjHdJ9FjD5HapgGZtvv+OCp1D67Hz/bXg9SDyTfwrrDYdiQn0xXokL/8GGIIPKj4eVp0mtj0O2SKsngz2K6U1sOffodGnCO0U5AxKQakjcM6gtgPLE1M2TmBrxOtjxGUKJb0yTY3nUgeQcoKZZkdhbBnA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9358.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/9OIPT9LVADdqQBIINwLX0W+g8lEdh/KvhZDNtBncLMNVDvJhwpl0u+OQ1HT?=
 =?us-ascii?Q?M5mB3y+oZMiOUkvSmoLKUayEgS6M5gliYWq45FrpDejbBKanj7d3eI9Jsbfh?=
 =?us-ascii?Q?w9sIAUlNOKefAqQ+4rqh+ygFeAepkTNHNVqoTEzPNmO+EoWzoCXhsehuBUHy?=
 =?us-ascii?Q?1ZEaMwFKYrhUS2rP+7X0J0og60u6aANhQm8/AMBBn0yLvgOnQotq9dSUfc1a?=
 =?us-ascii?Q?beNb9gNrNu7KGp4UTdJnnlVPLLcjkMrA1Hu4E909GnEIZlBpSgMYCIK0X9Ii?=
 =?us-ascii?Q?SBfO2I/Cm2VhoICuehkx3Suh7pOWJ+Lv4dFWKpUywu+hjqFZ/toCSGjB02C3?=
 =?us-ascii?Q?bhwrxiAYg92gz2+SY8CpJB9qJiPZ/ruVrcp+ae6mZOY5xmhJe2ADq+9ZNM1v?=
 =?us-ascii?Q?e1CWE8CD+6TOIa6cZ7c2qlC2NDUNtA133KrqKT264qTT7jp1U/xEcokOiYCv?=
 =?us-ascii?Q?nK7RML/HoQEBC6lT3pxThUJUXA0Y1TQ/pE0LgU4tayUvAisa25dWBJQH4SHF?=
 =?us-ascii?Q?Myc/kGuFMWYHX1eMw7f5EWRHIz2NjZ2HTrS83q41WSd44u3ZSFnZwNbMllsC?=
 =?us-ascii?Q?ZLvB3sg+5t+4U4hOYX+m8Y9G2+jx80nTD2p9EzJD83swu0Ucr0F4nlq2VWOd?=
 =?us-ascii?Q?dPFE/i5evIFB0iWgW/lqevtELDNfMbQZIsKbka1F8iD73Ghy8FLZQF/f74Jf?=
 =?us-ascii?Q?3PR60Cil1yc0+I6ERBqPWcwN9/rOLP9LLbBcDUrNo5O0mnFjON+GvJ8EwV1D?=
 =?us-ascii?Q?QvRUgjiYhwvtVlb+sGMGVz1CuiwtvDALdTSRACjEkhWot03ddRt2dnLNF1WY?=
 =?us-ascii?Q?wrKWYgkgRqsUFTDv9u3Kfk/xfwYsSJi60TeeqbV5bS1NvmVCmUgpPSjqIdB3?=
 =?us-ascii?Q?cUQPrebVbW6mafnwxzC4h+/Ms3eLil7k7u1ViGgX/lElQ+9e3El/VmCpHD9S?=
 =?us-ascii?Q?Jqe4vtc2nZlG0HhNCZ4aXXGiNXGlC5wAFHuu2izInOC3Ur7/wKZ8HPR5dW2L?=
 =?us-ascii?Q?ANsGFLPcFzh88uH0GuhOBsSPPlBfgMt71zrp68OrGxD85zIfPOBbA2o/7q3z?=
 =?us-ascii?Q?jxKFt6Tz5ud6+1zV2KLPUGYaW13cUcpVf50ji7RePbL2/KsS7CIaNWZJ27sJ?=
 =?us-ascii?Q?3lRhinWziPBbfyPoLEpqbQXQbS2ajO1hjjXVF7LPAFRv5ZSOy/htgPPPU4m1?=
 =?us-ascii?Q?YanBcWuW/uMhxfWXhsN2BgVEzL6sIq+oOQ2QECQ48JU2fdeIoUvIXKcl6GrG?=
 =?us-ascii?Q?0xpP4VWKQmUrucSwfxdNjTHOhN0eJkV1IYpXNvx9TRgyWmRnxyFBeaLR945e?=
 =?us-ascii?Q?roteVl2DaqkJRtn0SQzakzfvh38sQZhSl2wl6029vFpoeiSiQUp2TXcS3PFf?=
 =?us-ascii?Q?jEf/yvjbLS0lV1V4hT/8BiMIU9+WkQPVAdl9pRX5G+EIOgjtuHe6ntt6SyiP?=
 =?us-ascii?Q?iuJ+CtBhRHJHbi5ehVNjjtK1duEnqVY5FtTS6XcmaIhAzmM2pjg79sVhDsjp?=
 =?us-ascii?Q?H2kdXh5CX1/yJjLiRJL3aPgNYtbTN0Iqcel6FPOE3Rh0+OdkVsE5o16d2xS8?=
 =?us-ascii?Q?adeQ1jzv1rkhST1lK4N6S8xlLwwVtgf5rV1nRrE02LSjtTowDgA21p3D7ShH?=
 =?us-ascii?Q?/0uMNPv7bsFmoN/8bqUFsZErMfvz8qR+W+5DxHdQHSaljKRNhiK0m0b4hxLI?=
 =?us-ascii?Q?C663XOs2UDW7cuURyVAc5vcomkDrLUWPczTaxn9PIfS/OK7PAS8p7GPAmFre?=
 =?us-ascii?Q?yzAASnx86Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9702fd54-40b8-4b77-62b2-08df55d5d67f
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:21:42.6343 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E9PJ3Uhzx76A3REF1jqeD03mdP3Wl3z6+UVgZyxNREoHeLQ0Bc8qA5RHqT8ZmLyvyXbbJE+7T5KHw86e2/23tQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8454
Received-SPF: pass client-ip=2a01:111:f403:c107::1;
 envelope-from=kevinhuan@nvidia.com;
 helo=PH8PR06CU001.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jonathan,

I tested this patch on nvidia_stable-11.0 (base 961dd358946d),
using TCG/qtest on an AArch64 host with an emulated CXL Type-3 device.

Before the patch, an empty Perform Maintenance (0x0600) request
terminated QEMU with SIGSEGV. With the patch, zero- and one-byte
requests return Invalid Payload Length (0x16), while a valid
two-byte No-Op still succeeds.

The 14-byte sPPR and 16-byte cacheline-sparing queries succeed.
Their 13- and 15-byte truncated forms now return 0x16 instead of
succeeding. Identify remains responsive after each rejected request.

Both builds passed the CXL qtest and 98 unit tests. Four unit tests
were skipped on each build because crypto backends or socat were
unavailable.

Tested-by: Kevin Huang <kevinhuan@nvidia.com>

