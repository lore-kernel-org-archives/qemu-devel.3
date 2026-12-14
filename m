Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03E7606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mlA1NI0T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd9TQ-0007VO-Je; Mon, 14 Dec 2026 12:04:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Benjamin.Cheatham@amd.com>)
 id 1xd9TP-0007V8-4w
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:04:27 -0500
Received: from mail-eastus2azon11010022.outbound.protection.outlook.com
 ([52.101.56.22] helo=BN1PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Benjamin.Cheatham@amd.com>)
 id 1xd9TM-0002xT-MK
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:04:26 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XleIaRWyhcwKsz5OVPJlxLi6zkvYbhZDwuEkK3LKVT/ErmrzEzZBXB5Rl+sjpbssGvGbZD7W+n/oNyWcT5Mn75lqyt/TkyKmyOscOUsDdUL4y8HtLDlPIDxfkTCDxSFTGE+xIdgRfMBudgPDk0o5EE/QW1e+SSjC5i060fVxnskTmuqmzl+0kfbyvp5t5ylw5qMn+n81K3f8OoGFoy2erZPBafiQkCyouY5jBssmLospQdRlzErTX6qroJVDa4OvF03ifb1tnHdlAnrRrOebdsCZ6G7cC+CAc1u473vb3piAq+7wlaFaxB1oo2m4o+lnn999FgITrELYO56+ReCP7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H8mwCbUgRzieudUuYLg1CLC86j+ryPlqHVdBN3iv80I=;
 b=j2Rg447JG8ET3bIvwiMaNFUsJ17Uhahqf5JADhRSHXR42mFZeRvwDAI3L8aZmQ6xco378da0ITiBYaC4J1K1bzhMo510KO2jMcoaPJPl0EoDnJOK63XftAD4EQhpH7qYTOIpGQDCK/KU0YuBSsLqGeBSb6PlyeMMsm6Z9aQYLM30RbSDX8phuVO8zZrCdXFCTgLAL8btdD5ht6KuYBuXFSwtHoGu6gPhdimHCXa7vZi1l8lZZuCEZmGkNODWSbYq2lKqhfiM35keePB1zbY4Z/FuGdeksFOM8OrhZPVcfpsTVCkT3BjTIurmJMH9HDNIdjEMGXScX3VDjiOPCP2l2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nutanix.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H8mwCbUgRzieudUuYLg1CLC86j+ryPlqHVdBN3iv80I=;
 b=mlA1NI0TY8PsZ50HTJ1eu9h60rSooNTDZtGgCCf6/aUigSL7+nPah2EbadlovAd2FYi72uYwcdW8FsnROg/cBzFVwkI5ASjy6GnCrFLMVdWqfmxG9OTTeZxgX66SPVmoyyb32ak0kyyPNA8Ky0XH5W8yDUg9rv8twIoYSfYdvGA=
Received: from MN0PR02CA0004.namprd02.prod.outlook.com (2603:10b6:208:530::11)
 by IA1PR12MB7615.namprd12.prod.outlook.com (2603:10b6:208:428::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 16:59:11 +0000
Received: from BL2PEPF000352D6.namprd02.prod.outlook.com
 (2603:10b6:208:530:cafe::5a) by MN0PR02CA0004.outlook.office365.com
 (2603:10b6:208:530::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Mon,
 14 Dec 2026 16:59:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL2PEPF000352D6.mail.protection.outlook.com (10.167.254.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 16:59:04 +0000
Received: from [10.236.181.107] (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 10:59:03 -0600
Message-ID: <c7ff4ab2-fdf3-44cf-accb-6a7a19c8ad43@amd.com>
Date: Mon, 14 Dec 2026 10:58:50 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] target/i386: Add EPYC-Turin-v3 CPU model
To: Khushit Shah <khushit.shah@nutanix.com>
CC: "pbonzini@redhat.com" <pbonzini@redhat.com>, "zhao1.liu@intel.com"
 <zhao1.liu@intel.com>, "mtosatti@redhat.com" <mtosatti@redhat.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>, "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>, "shivansh.dhiman@amd.com" <shivansh.dhiman@amd.com>,
 "babu.moger@amd.com" <babu.moger@amd.com>
References: <20261029195623.2209-1-Benjamin.Cheatham@amd.com>
 <20261029195623.2209-6-Benjamin.Cheatham@amd.com>
 <64034548-B8C3-401E-B99D-D5BF3C8C2388@nutanix.com>
Content-Language: en-US
From: "Cheatham, Benjamin" <benjamin.cheatham@amd.com>
In-Reply-To: <64034548-B8C3-401E-B99D-D5BF3C8C2388@nutanix.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D6:EE_|IA1PR12MB7615:EE_
X-MS-Office365-Filtering-Correlation-Id: 78dc0151-5294-4dfc-ab63-08df5a038f60
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|4143699003|11063799006|261021135927099003|261021123027099003|261026121527099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: BZiUDA8I6/lSim3zDpIvPomL3Kf98QvHh0R/6SNX0EjHIUN4uQSJnHmuSOYm/eJO8psjPmAT0XoFhXk8ojle9ZRw7A0ap3LrJ2SzRQFok4Mm9uYVWj6hGCzdqLHHAuMm37CIcaeJue+4fBGHhmHX7yzBQtlR30vhADcRmE/j8l3ecx9H/EOUHCXyN4i3WIYV48iuW3YLXZx1JbyXSXnOeMTVaMriYgU5NN5BvFZIirTmqynifvXwkheltpXVQW7fMhC+wQhrz0/uSnvpNcU8eiM9Z3W2aJbDTxRdasqM/T01VAMjlzh+djT4vrXx5Ioxi0DaPDBY/mFht+AEwdx7R+8tEiSh09P4YCa0qaJjEiePt3vWMPMh65GH/XbSyYcQD8SffvMwcYNqnkJildDxUMDpyZ4+8V5Ol8nMlDPmvMYcCAfgwEwvg6gfVmaP7UJBkuXoIRXrt8pnZSuhHDg7/5UXVkSeXTUehfyH+rPg49/9tI0z0BCUerCNvR5NryJEe44IqI0mlkIHvNGKEixFhbZ0YnHNBhC1vGtXrkjXXucdWro8LK6AQZpP/+3bYgAi25iZvIS1Vwd0qwNVxwaX6060WpwEiU5Gvf5+qVjLwJxk1UicFEoYIgo3U5kT0ELYTAV0CIuxGoBQYS7rITuONJ5gzDeBKR014ShDPqq+uqnP5CiYWJPCyIgU8IS+4L51sCPWPMq1qs5xlamq1wgtzQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(261021135927099003)(261021123027099003)(261026121527099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ZFoe+Hl8IrmsPo8AzkTaZHuOKWmuez9Vd3o6QoWgqWl8xcUs4aho9sjOl+so7eSCDVjgr7Zi4OYe6Sgeu+dpwQPwQFvaaGi76y0vZ65JELRDwyHm7vGDiMpQMbDWiicWEohP+TLXR4HNl7//3x15LhBaSstEoBpHxH3cddbsFM9BxiGVnf6cPFSSGFHSyeBsddN17QddqjkUnyE7lp1wp6ypt924S1mlXY474TGEW1XaNr7r08GAUT13w89Nq3XRg7YRZ/dJT95jyvpDLvYf2tkfspijtTShxNHQXr7Kcq1EYZtvz0xR3JabXp1t5wk7WS24LBD436K7ghq3HrSjtrzGTkeGBeNRMHqdGo4+9eKnhW5lAhW3yHj2oQtMXJN3/bSaaQ2g8jTlPcXJ2JMFyKDXD1KpaYq7MSQON6CuqkLcTlEibkVq5AV1OodiZaXk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:59:04.5580 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78dc0151-5294-4dfc-ab63-08df5a038f60
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D6.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7615
Received-SPF: pass client-ip=52.101.56.22;
 envelope-from=Benjamin.Cheatham@amd.com;
 helo=BN1PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/2026 1:13 AM, Khushit Shah wrote:
> 
> 
>> On 30 Oct 2026, at 1:26 AM, Ben Cheatham <Benjamin.Cheatham@amd.com> wrote:
>>
>> The following features are supported by Turin but were lacking KVM/QEMU
>> support until now:
>> - TSC_ADJUST
>> - CET_SS (Shadow stack)
>> - ERAPS
>> - BUSLOCK_DETECT
> 
> Hi,
> 
> Is CPUID_7_0_EDX_FLUSH_L1D ("flush-l1d”) intentionally not added? Because, I see it
> being supported on Turin host I have access to.
> 

The flush-l1d support was a recent addition to the Venice model and I didn't realize
it's also supported on Turin. Let me double check it's supported on all Turin models
and I'll add it. I should be able to check it and send out a revision tomorrow.

Thanks,
Ben

> Thanks,
> Khushit
>> Add a new EPYC-Turin version with these features enabled.
>>
>> Signed-off-by: Ben Cheatham <Benjamin.Cheatham@amd.com>
>> ---
>> target/i386/cpu.c | 12 ++++++++++++
>> 1 file changed, 12 insertions(+)
>>
>> diff --git a/target/i386/cpu.c b/target/i386/cpu.c
>> index 8805657f01de..69f6bbb2e99b 100644
>> --- a/target/i386/cpu.c
>> +++ b/target/i386/cpu.c
>> @@ -7307,6 +7307,18 @@ static const X86CPUDefinition builtin_x86_defs[] = {
>>                 },
>>                 .cache_info = &epyc_turin_cache_info
>>             },
>> +            {
>> +                .version = 3,
>> +                .props = (PropValue[]) {
>> +                    { "tsc-adjust", "on" },
>> +                    { "cet-ss", "on" },
>> +                    { "eraps", "on" },
>> +                    { "bus-lock-detect", "on" },
>> +                    { "model-id",
>> +                      "AMD EPYC-Turin-v3 Processor" },
>> +                    { /* end of list */ }
>> +               },
>> +            },
>>             { /* end of list */ }
>>         }
>>     },
>> -- 
>> 2.53.0
>>
>>
>>
> 


