Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37046606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 13:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=WIzJn0jm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcjLD-0007W3-BH; Sun, 13 Dec 2026 08:10:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xcjL4-0007OZ-SX
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 08:10:07 -0500
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xcjL1-0002L5-Sd
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 08:10:05 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gLyNjO7XGn97TDhevA5Fnt3CFXKsfGlKcgFUwaVBAmWmqSjeyIKlfEPq8TXEi9lICS3mvjFWwKcK9RGrzVDga99QomVj1KY6L62+GiLKvfEz7IM22sTIGLX/CohYdDyDtPA0iXJvX7ZY0pO+qAjcgZWf8O7gCa2Q+rkJ94mhw5910n8pA/tC0kmCZ2xX5PUYwwXvbLlsi9NltR7d/uBYVjn+w5QHiwM3gIcDwLd99cglf286s2uruYf92szcK800tH3J5SMuO/zpSw7B8WAWtJaO+rueYlKVIXenXc/NZf1QnuAZF+RyKS3LbfNHQMxni5tsQvkobNo6ZahFe++otA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bQLxbWi/UA/7jqmQLJtZiI/e/n6T7jAt2nEUErRmGkk=;
 b=m1M03JJrA0jz6Q0PYhBPYtOTDCOIApIcF9yVH7kGiwSLU8jA4NmDZoZytdz0siGHnrtzao8qqIdDjELSKfqgli2g5kN6uwhMvCn5UVx/g1lx+TCUOw+mT61o4+ORMsfrLG4WraqDNAmDxbL5xjGRqXk95ul97T9xkXfNEE/rfXhANcXU3rjfAbp475ZpISRqPlYtPC33DryNkOTscCgjwemyqJkbFUHmvcX5koRYbxFrPWdWuPJS2WzM7byqxjiBhfd9aAi7diPSSsp2t5x8LBbt52jxHOYNKePghIhM9jOv+4jGFC3XXdR7xlPloHyzqO6XUd/IU6VO9sx4Rz4bIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=redhat.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bQLxbWi/UA/7jqmQLJtZiI/e/n6T7jAt2nEUErRmGkk=;
 b=WIzJn0jmg0Fqjnh8JDXBVcIfwWWvN8W2zImUpz5TYUbZRfVwEblsN7/nPhJ6ARWoJKnd1EC6cI+0sDSdeCWsSFrGBVFGckd4SqSaZVTPf97tVINZXgLB1tN+NUsSP1JhVz/bElpzeLwwF2mJZjHKoQAqlWDN+w5G+Fw5+FhKbWU=
Received: from CH0PR03CA0273.namprd03.prod.outlook.com (2603:10b6:610:e6::8)
 by LV2PR12MB812143.namprd12.prod.outlook.com (2603:10b6:404:300::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sun, 13 Dec
 2026 13:09:58 +0000
Received: from CH2PEPF00016D47.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::73) by CH0PR03CA0273.outlook.office365.com
 (2603:10b6:610:e6::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 13
 Dec 2026 13:09:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D47.mail.protection.outlook.com (10.167.244.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:58 +0000
Received: from localhost (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 15:42:44 -0600
Date: Fri, 11 Dec 2026 15:41:36 -0600
From: Michael Roth <michael.roth@amd.com>
To: Ani Sinha <anisinha@redhat.com>
CC: <qemu-devel@nongnu.org>, <kraxel@redhat.com>, <bonzini@redhat.com>
Subject: Re: [PATCH 0/3] Fixes for changing cpu state across resets in coco
 guests
Message-ID: <jq6v477lvyb4kjdhbutuvev4czzu4zd5hchpuwbsto7fpxdmv7@tzg2r5cwv4e2>
In-Reply-To: <20261207145431.51847-1-anisinha@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D47:EE_|LV2PR12MB812143:EE_
X-MS-Office365-Filtering-Correlation-Id: f935ae18-3527-448c-72e9-08df591a63d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|18002099003|22082099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: FpynSkOhcz3H9Y/I1NLTJRUAa5WCf/3YoGIm02YAUdzN+D/nVqQqWit6lN52ZsF+iassbh+zWAW6cgtA64mT3eCL+mFIl/IJU1C4Vdf1hfEK+qxeOiDhTML17dzjPCwf3nkwI++Y6VokUEbg+bFlAIr5g38dh3Ux/yqARwryAIGUsw1yDzqZSkvx7v2vwYTX8enT0TUTxS5JPeEq8kpIBiB6Pb1Mvj86UoFrEb1gCrP+L8ka7/AD2DW3bEdrFzxTpqEozHqBngTgQT6jjfCj1nVafolj8/tpCcqu+ut+Y2TL8SRXWpm+8PlNphBE6DJc9SOsETxIzrTWMym4Skpbt8M5gqX7jLwmhy+v/brT3guqUMYHsc1Dml7yVY53KRGdbANO90W3ftA/Ixg4BU6MEbNa3d7pQasTaExoqtWmD5erjt3YKaU10VLjqqmOQnsusbKl97ii5LSsOCC5kFxLmWMRFM0YYMcxP/p+5p6e6/fNfQVRqJIuwBZ5x3Z2YfmdLzjqToEkm/4prS1BGFsf52LsvfxyqewrZQasUQxR8kLFKGbczRiChzMjlX7BKASUxC8UvH7BPhePAUV0+fMKJ8wJ7U2Ce/cj6rzOZeGHoXDWxTKBrpEieZS77zU22hJmbyGEkMtYZHMCi531oQvWu0r08JG8OZl4QPic+b+mMaCPXiuw3siBEVQSXJBNwir2LEQ1aApagtBKzFMZV9ClOg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: scfUD1OLsNvFl9j99l5nek6rJaaBeh3BYdN5svW6VyKxpfQLLCIhRxsYA2/zIFKPHvlhvj9CokTyFbNiQzyFiLttta0MAiL/3LXUKZ+Hsyp2pEzSrMqNE1lT7HQ0rjvStdQYIqlwNuoroa6ttWEUv6CtexLt7h1W61+rZyujy2D7Tl/T+RvPyXVaRjTu/3z4HoL9Mw1D9W1Rp1Epz40/+0F6meNOK54Tcn0fsVnoszyCkYS1xeV4NXNtcJF5TSI06dtk6iEhCPIqfb/uuWuPugqEVHnuhwxEFaduGOXiBFS3qj2ZEBdNv4ds5XeAFkhNpA8/nkO1xxXVkrZdp0jMdfz+4K3E9yyzkhHQAoplM7hifmwFNQ1e59Rc79pbTn1HeDRVu77WRxiPPm35Gd26H+RgnJIJ3Xvv8dZzlex43lvziQ0IlGiEcdE7AA0OuIVu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:58.7419 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f935ae18-3527-448c-72e9-08df591a63d2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D47.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB812143
Received-SPF: pass client-ip=2a01:111:f403:c110::3;
 envelope-from=Michael.Roth@amd.com;
 helo=BN8PR05CU002.outbound.protection.outlook.com
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Series:

Reviewed-by: Michael Roth <michael.roth@amd.com>
Tested-by: Michael Roth <michael.roth@amd.com>

