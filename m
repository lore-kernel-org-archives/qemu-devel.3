Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A584606A32F
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oQkewoTP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXuMQ-0003Ky-AB; Mon, 30 Nov 2026 00:55:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Shivansh.Dhiman@amd.com>)
 id 1xXuMP-0003Kp-0P
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:55:33 -0500
Received: from mail-westusazon11010017.outbound.protection.outlook.com
 ([52.101.85.17] helo=BYAPR05CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Shivansh.Dhiman@amd.com>)
 id 1xXuMM-0006wp-JJ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:55:32 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yAoGZCDxUHUyYRE9YuOW3jrRd6oBYbUyAcyWB8dpQw9MP7N2MpaDVxEWpZ/MbXoHnCD9/sRVZLDp5yKbiya0LponQe/dDcxcovP4YUitlBnEReNfZbmqRCMqjiVdj84qxOAYolcYdqGV0WJHYZM7PzhLS3T70tuBbQA7nFcyyWRjPxTLhx6e6fkyDtrIi8zjXo7peOeRlaRxzQiLdNS85TDCG+E2uLlQZvV4+LKI+em/1pJiPuqiHF+vyky2WZNea8zVX8tB37r5+ZUY1kDB46O2biw6j6MZ0ZazcXvhhEnnKKMGYeRMdW4LnyyEzhcCcemurUl3R0f5sW/hc9I2Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A/7YThDlMoXas1O7azw2kB1A4dlA1PmTrwJO8DwIOlI=;
 b=ymwoB+9lgRYyHct45xdXha1a+7+LiSYgOVE37nrGPfhS+PUd4RuSSBhX4U7Vt63R+BgcGPm/RPy3ogFURILVTMgS4+6MXFWruXA1lC+JzguYLwoVA+EOPL9KS1IiCAVlIrAQsIJ5UQdQIV4fkfj+a6NrOgDZmG1af3hsbFUdivb8GduLD+Suj057KK6L1FBOINvwGsZ3+m+8O4JQ3QXl27hukhK4a1fKQIZo6TGD8efOJbRjMeAir8+srDEJvW5myh2AcyHHwx7uk6eX82nWq3P6RJEuBC5ELR6p+buYBsbTW/S7IhRDkxQXuCUac0SLObCAv7kZsxwdHDLdn6602Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A/7YThDlMoXas1O7azw2kB1A4dlA1PmTrwJO8DwIOlI=;
 b=oQkewoTP+sy1M6v7NKMY1bwKtN05lNbxqAU+QBHOujBaKtywqxl6ee8JNtwt6myMKHnrZyO4EZZqhJj+rCXc+ITwck2NFmB4fequ3OqzCOOqdj1XYopAQJSLfy7CVEDIb+jPgvfrC/SLrxMze1e7cyVzZnSxL3sIjhGf8MNjZLY=
Received: from CH2PR14CA0018.namprd14.prod.outlook.com (2603:10b6:610:60::28)
 by CYYPR12MB8890.namprd12.prod.outlook.com (2603:10b6:930:c7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Mon, 30 Nov
 2026 05:50:22 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:610:60:cafe::5) by CH2PR14CA0018.outlook.office365.com
 (2603:10b6:610:60::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 05:50:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 05:50:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 23:50:21 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 23:50:21 -0600
Received: from [10.136.44.188] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 23:50:16 -0600
Message-ID: <712f7df0-a4b3-4ee7-b947-f43afeb93ec1@amd.com>
Date: Mon, 30 Nov 2026 11:20:15 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 2/9] target/i386: disable PERFCORE when "-pmu" is
 configured
To: Zhao Liu <zhao1.liu@intel.com>, Dongli Zhang <dongli.zhang@oracle.com>
CC: <qemu-devel@nongnu.org>, <kvm@vger.kernel.org>, <pbonzini@redhat.com>,
 <mtosatti@redhat.com>, <babu.moger@amd.com>, <likexu@tencent.com>,
 <like.xu.linux@gmail.com>, <groug@kaod.org>, <khorenko@virtuozzo.com>,
 <alexander.ivanov@virtuozzo.com>, <den@virtuozzo.com>,
 <davydov-max@yandex-team.ru>, <xiaoyao.li@intel.com>,
 <dapeng1.mi@linux.intel.com>, <joe.jin@oracle.com>, <ewanhai-oc@zhaoxin.com>, 
 <ewanhai@zhaoxin.com>, Shivansh Dhiman <shivansh.dhiman@amd.com>
References: <20251111061532.36702-1-dongli.zhang@oracle.com>
 <20251111061532.36702-3-dongli.zhang@oracle.com> <aR2ky5WU8CqH8+lS@intel.com>
 <077866b9-eaa2-4671-bb96-6c6776d0f72b@oracle.com>
 <aSUm22dRG6dczdkp@intel.com>
Content-Language: en-US
From: Shivansh Dhiman <shivansh.dhiman@amd.com>
In-Reply-To: <aSUm22dRG6dczdkp@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|CYYPR12MB8890:EE_
X-MS-Office365-Filtering-Correlation-Id: aafeebc5-0aee-45bf-d442-08df4ea5d2a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|36860700016|7416014|376014|11063799006|4143699003|261009223027099003|18002099003|22082099003|13003099007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: RLasJMRzPVfVpHmQ7a+NMX7BeS53N5Ktm2/uCowkrcLY9QAiFk6Z0EBOOasIO74Djlty2QFt00/eCgUOjrfNMi55shexJlmaAUKtYBwyIDsMbv2yDnSGmpC5quBovSDtesAfh+x25DPIUY7WpIAcmYjQyhqffwd+sWxFQfWxrCQez8XUAxVznl4B0FhR/k0FCQogn6mtYtxWX2AmRz1V4tCyW2XvI8I1i3SZ6Mxy+hxJczB5ltbt6OZWfUnIR+qFlK6oVE70ZtjwGF4SEWh12YHk9h7uGLwdHIALKUMbahvga+zpowJZ98jG5O2CwM5BDG+VX0CG5lOU6s4mYEgd8ZHX4QT7gUG4VkU+eekoyz8NClsVgjc1cvsl0WgOAGugGieI1GP7GLd2qil8MlSOK7FiArGwbpWzoDDWQKdbZ8gAoqTwO7mLVZTJ7kiByA6gWm2ci2iQOvDUTA5X/xGW7PDJLf4dcyaDUZEwzin1Hpfts89pJDNCSXze58OpRaP5I2SM3ykY1c/Mpr/THS7rBKuGjZr4aEEKhOR94ejIqc40zcfRALH1fvDNmwipkNM+LuDN6QHkOg9lZQt6lfSWN+HbxA1V4n4cu58zwsFLouYqWmoD+QlWw975BtrRAtGqDAIwUqfTqsNYVLL7/nXgiySeImEKx0nrvQK3Okndceo=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(7416014)(376014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(13003099007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: x3BOm3oIvD5gxm55jDiL8AggdOoZ6oQVXsOYELu8iNP687sZg4MjNhpq3nYyn1gxkUStLxVr6ACwJ7W4IJUhKpaVaikg0K9lLGaM6WbCmcL6KNV73qse2DmEiMfVIqdqE++C0uM1X1AS0G/bw7Wc4GHm0twAy1R0CghPe6D3NUpPw2ii1LxE7tDv08hRS+Pqwouq6o5UsuHVdbJ8L9gP7r7b3kXhfjq+Z54lhNj2QifwPdTpJpVhwXytQ+8RSxPzH7bSuUxdgz3+Kp7Cuq7ixf/NoPGIr6LifL2auij0DSwckXEDCydwPp40groHh3hByFp1MRkf1LZWC/Y00EnyYkx175+G430QMJOINDqcKvcv7X13v3ugIVnAwvI630EraHnER969LCKX5DHObDrzJ2NjKlGK5Mb8bjythNQzRgFtLDZiT4vziLxJbmW1KmtX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 05:50:21.9834 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aafeebc5-0aee-45bf-d442-08df4ea5d2a3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8890
Received-SPF: permerror client-ip=52.101.85.17;
 envelope-from=Shivansh.Dhiman@amd.com;
 helo=BYAPR05CU005.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 25-11-25 09:17, Zhao Liu wrote:
>> Please let me know whether you would like to include Patch 2 on
>> "amd_perfmon_always_on" as part of the "compat_prop" patch, or if you'd prefer
>> that I re-create Patch 2 with your Suggested-by.
>>
>> Either option works for me.
> 
> I took some time to revisit the dependency issues with PDCM again, and I
> do think the approach mentioned in previous reply should work.
> 
> Ok, let me pick your patch 1 & 2. I will rebase these on the CET series
> (since I've also modified the dependency for Arch LBR). The entire
> dependency fix series may take some time and may need to wait for
> several weeks.
Hi Zhao,

Gentle ping on this. Patches 1 and 2 from this series don't seem to
have landed in master yet. Are they still in your queue?

Some users are seeing Windows guests fail to boot with "-cpu host" when
"+pmu" isn't set [1]. These two patches fix that, so it would be great
to get them merged.

If it helps, I'd be glad to rebase them onto the current master and
resend them. Let me know if that works for you.

[1]: https://lore.kernel.org/qemu-devel/81a1f791-37ef-4d26-bcf7-024eab4cd810@tls.msk.ru/
     https://lore.kernel.org/qemu-devel/6e957095-2a66-4441-88c2-8027c4a99c26@redhat.com/

Thanks,
Shivansh


