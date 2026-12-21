Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93539606A685
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 03:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PRBJquaT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfUG0-0004fH-PC; Sun, 20 Dec 2026 22:40:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xfUFz-0004f0-Fp; Sun, 20 Dec 2026 22:40:15 -0500
Received: from mail-southcentralusazon11012055.outbound.protection.outlook.com
 ([40.93.195.55] helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xfUFw-0007tx-Ur; Sun, 20 Dec 2026 22:40:15 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sxlYpKqSjfkTL4Ky70vOep0rAw16F/b3G3V7NzZRbT0MVbN6dvvslLl8Fv2jffF+LFnr14dLzgECKQOjys9gM9WLsCfe3nK9iqEnZpZqlNYV3925fDb/ZqGj9IM16ZyoZq2gc07riX+wRUoTGFNEQjyrt7+LCGmbVfvc6TN/Q8Lzfs+za25zTBJ7FDcO8wenQAhiUAQzY7hvNI9nNkUAa0ZfJgs1hLftG1pFlbg5e/SSFQ2uz0zQ6iGjzgXM6DvXQq1OCFsw6P4jrR30WlL3grPeZ6MMCU0VnHq4f1sQDVZH3qf4yPsXuUbIoi/BmGZyojb70IS+RxRfMI7BlfmhRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hveJs+LJZAYEdUtS26CbId967SRfhzbVDVDT35jqof0=;
 b=netwbD9+n0UIfgeh6PyfEgtjjYS203/pTA8SgNWHs++rRFyVjw+XbguyKZ/BFr3wIekZaHNGFdT9OGAJ98kkiSOgTjlH0roT6ZxcbWRMh1ZyU4NCHEz4TrQ6ZOXb/SMcPb50qBliwtE33nchuGUVXAws9/bnLWK3BaecQg+0tAfEJ1Xl5iDugzsqb9OlVMjVZSyjMnSTd73qpI4Wsn49o/pFT9dMp+jRomro4qrdiFCG9aC7Fn6XiE6vOzgfNfUaQGljzGylDNyVtctm8GAP2FNtxNIe8lLeXKTvoEn3Kl1SfNyhem7Wah7brtDJJKTltqcQwvfpsRsxl9utn7AygQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=redhat.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hveJs+LJZAYEdUtS26CbId967SRfhzbVDVDT35jqof0=;
 b=PRBJquaTG2xtQ966Bhtm31VJL41y2x7X7junHEHUg0R7UmEoa+mXj19/yGSuMFY5MBpl7zE1Rgoz6IwBJf2spzL62HRcg/sfQpzgHaaCWRcqzc5kv2HpwTBvh1x6ca+Wp9doBt4nacLdr/MCvwFGkqxArO+Wwe4kKI5JmbNudb0=
Received: from DS7PR03CA0285.namprd03.prod.outlook.com (2603:10b6:5:3ad::20)
 by SN7PR12MB6743.namprd12.prod.outlook.com (2603:10b6:806:26d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:35:06 +0000
Received: from DS2PEPF0000710A.namprd05.prod.outlook.com
 (2603:10b6:5:3ad:cafe::43) by DS7PR03CA0285.outlook.office365.com
 (2603:10b6:5:3ad::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 03:35:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS2PEPF0000710A.mail.protection.outlook.com (10.167.23.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 03:35:06 +0000
Received: from localhost (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 20 Dec
 2026 21:35:05 -0600
Date: Sun, 20 Dec 2026 21:34:26 -0600
From: Michael Roth <michael.roth@amd.com>
To: Ani Sinha <anisinha@redhat.com>
CC: qemu-devel <qemu-devel@nongnu.org>, <qemu-stable@nongnu.org>, Paolo
 Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, Zhao
 Liu <zhao1.liu@intel.com>, <kvm@vger.kernel.org>, Gerd Hoffmann
 <kraxel@redhat.com>
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
Message-ID: <ynorrog5kzkphc55grml6rvvkt2icphhlgdsvl4rzhclrgtw4l@pms6hohhmind>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
 <E660E9A5-3B09-4D3F-A62D-29B620287B74@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <E660E9A5-3B09-4D3F-A62D-29B620287B74@redhat.com>
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710A:EE_|SN7PR12MB6743:EE_
X-MS-Office365-Filtering-Correlation-Id: edb4de79-16fa-4b86-9a39-08df5f1367d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261009223027099003|261022075727099003|261026121527099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: rAR8bG9gdGYBogy98DiLoJpnNMxbizzGw6cQpmGEA1PBtyqdfqjtKzAIFSo6wPHQ3kS4cWIoAoastswADhppilJ9devEYcIiYCay53JeK1YraVPJ19AKKaRnksLj+E87AeVO4D69J3+MvSo27bZpeE4nNEAulFDoIDHCBxc8uHmKMcH8q9CAZj4okkw/Y/g8lmlYaykVrfgoQwYc+gL/XjqtImWSIO/5oN5LuGSB+fCwuNoYCCfITZD846b4ZA4W7kzGP2yT2xhKiyJSSX0MsyVn8eWI30ZaQhouzh+dxbDCb/4j+ZiWRrQNAHdKqmhnw511BCYLXD9QDfh3wP7PgHL+RXT7F9T/iEZgZRCpO6wyQhFBO04nye5CQgKYcEtHpr8h9wh6v+6CPWBpkoxXp+AzuZKqOPJJilIzEs7ZoueV4YcNvSJ1DCOEwTA7dOx9EVaI+whA4Nc8+MFI+7cd6BdCGZGYlY3Un4WrLdYdfqU5GVdx0XijkJ8+q2znXuy/b4i8KS6gcgxvldHUJKjVPDvS7mzeHYHU7m7UzNMbiAVgORSp0/vua7X1KEr1KGj7+s62gI4V4iTXWWTnjqkbP/mchQbEs8xo5O3wMoyfNbOtoszC5gBgs/UjUz2P7POI8gMY9QFibNY9NpoHA2VEElXSB7tsJ6/ZXqDM9VIyevy/+Ir0q6hQis1PsxR+x1u2qZdYojnO3OkSr4quzE1bqQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022075727099003)(261026121527099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NauvZ0m40KQ/GioReeOHWD4D7hxOZsBlGREHdb3enBscfPV4QiJn6TCKecur4CDPcIpt6C0K+RAQd4eMDuViSSyr6mn7Gu3rsRujeLPsJek6DCRDKUTzvpSEOadPIoPcgaGMLf2eC1iT9rGRzryxNVd7wxY83L5ZvbxCJ6gwoz9CTXNSnR3t3/BpcnO77YXoDz3Em6YOGxfnPtmzVOojX2tkvutdbR/YImBTuPVkTUF+kDakkqbsQQjk+KHGjnCkkdU87HD5eJmpA0uGzrpMahkwilZsNdLixSy2y2QarTT8M5gzFtFPql2Zxm6kRLzW6YNSJywTGFmBPBxA7u1SVbIwi36jTGF69bTV1S6hB/QUeUmwug3BCCxHRKPNzA1kACXGbXAaiAnj9K0ghrgaCJBald40X7Wu/v8MPZpyGEDzAZcQlSrhZ5M/Y2axNbuf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:35:06.0626 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: edb4de79-16fa-4b86-9a39-08df5f1367d6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6743
Received-SPF: pass client-ip=40.93.195.55; envelope-from=Michael.Roth@amd.com;
 helo=SN4PR2101CU001.outbound.protection.outlook.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.01, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:40:33PM +0530, Ani Sinha wrote:
> 
> 
> > On 12 Dec 2026, at 4:19 AM, Michael Roth <michael.roth@amd.com> wrote:
> > 
> > ATM I'm leaning towards just doing this for v3 as a minimal fix for now:
> > 
> >  diff --git a/target/i386/sev.c b/target/i386/sev.c
> >  index 80c4263cff..738e7607b5 100644
> >  --- a/target/i386/sev.c
> >  +++ b/target/i386/sev.c
> >  @@ -2137,6 +2137,7 @@ static void sev_handle_reset(Object *obj, ResetType type)
> >           return;
> >       }
> > 
> >  +    cpu_synchronize_all_post_init();
> >       sev_add_kernel_loader_hashes(&sev_load_ctx, &error_fatal);
> > 
> > though it's a bit ugly that the kvm_reset_vmfd() sync and the one you're
> > adding in igvm_reset_hold() become redundant, so let me know if you
> > think we should do something a bit cleaner.
> 
> Michael, do you want me to send a patch based on the discussion or are you going to?

Some elements of my original patch are still needed for the non-IGVM SEV
reset case, so I'll send a small v3 of this series that handles the IGVM
reset as discussed, with an additional patch for the non-IGVM case.

I've taken the liberty of adding your SoB as it's the patch you and Gerd
tested but let me know if there's any objection.

Thanks for the testing/recommendations!

-Mike

