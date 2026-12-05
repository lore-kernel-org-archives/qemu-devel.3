Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B37606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 21:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RzYhuDN5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZxV2-0007Sf-5b; Sat, 05 Dec 2026 16:40:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <PratikRajesh.Sampat@amd.com>)
 id 1xZxUq-0007RF-Uh
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 16:40:46 -0500
Received: from mail-westusazlp170120002.outbound.protection.outlook.com
 ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <PratikRajesh.Sampat@amd.com>)
 id 1xZxUn-0007XL-2B
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 16:40:43 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RKs0+UYGXb+Hr/yBewrnQbWsUik4MyDviikF4O8+foyOHWTH958ScG8OdLPR+lJsP1DfC99wljkjn3F0XP7JODry653L/1sRTGlMcI7xFKQ5aaCkS2WWBGFsraq0NiTkDU3ej7Zw2ElPQgsofn23qdLyEJQxJxpVVxnDietKpXya44c6wkIR8Rt/bBCvovK9R4UdkfLd7Vn7ydlTu6fi61dRmWAyji5aySU7IUnljhDlu1XLEIEamaHIMk05tGvM/Dw0AaVSQLCJOm19TNwa24+gUgkip2NL/IQkDNnGIlb3OdoiyMvMRCJ2zuN1hOfON8LqASg/rmrNm7tWYoXCRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pfPnxyGuHz0SONd3gbmpn44Xeuqgq9jXPNXYC6myCY8=;
 b=CWxrYui12CzpLRbAfcBauGRzl8eBt7+T5/mwuXaIbuu3/t+q+qcA1ubsmfYP/bnBBOd3REbZmQAvj+VUz44a0a+2NzpoISZ9plkdW7/TIE5DYNWdTJiRQRbFAyXLBfFYidsIPHTAncYwwMleTZu72IAYTNzcERuq5xRTgw2nCynXkzMZ2DnzY79yXpRYYyJjzB2SvhKJCTWIcSqrOsUKWx955EtofOesevB8TCGmWC3jS/xRvhfz0lb+o5Y5YZOeplndVDJRRNgnGXcpCaEazNXQmhEmc4ZrV1mJOI4hNevZ0qIadqrcb4H1L7nB8ANX5fqoce+8L7qxZsicLZq/Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pfPnxyGuHz0SONd3gbmpn44Xeuqgq9jXPNXYC6myCY8=;
 b=RzYhuDN5svASBkfDW9j9CGjdtN9uEnfee8uLBnZ8LHX7daf+GspcyK5x6BfTWFWAKLrLM6tnDhf0kust0aKUkMhgOg0LbxHMRuE7jErWgIQQU+bjL1TDOG0MrZYGRbkhEYpuVF51eowu8oc5hQ8+sTbqEapKJxGnsko4aSf+sY8=
Received: from MW4PR04CA0151.namprd04.prod.outlook.com (2603:10b6:303:85::6)
 by DS0PR12MB6582.namprd12.prod.outlook.com (2603:10b6:8:d2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 21:40:25 +0000
Received: from MWH0EPF000C6193.namprd02.prod.outlook.com
 (2603:10b6:303:85:cafe::1a) by MW4PR04CA0151.outlook.office365.com
 (2603:10b6:303:85::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 21:40:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C6193.mail.protection.outlook.com (10.167.249.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 21:40:25 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 15:40:24 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <qemu-devel@nongnu.org>
CC: <kvm@vger.kernel.org>, <michael.roth@amd.com>, <thomas.lendacky@amd.com>, 
 <ashish.kalra@amd.com>, <pbonzini@redhat.com>, <prsampat@amd.com>
Subject: [Patch v2 3/4] i386/sev: Add core scheduling for SMT Protection
Date: Sat, 5 Dec 2026 21:39:40 +0000
Message-ID: <6ad77d15f6bd33e1dbd84d9618a2374e5899943e.1796503814.git.prsampat@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796503814.git.prsampat@amd.com>
References: <cover.1796503814.git.prsampat@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6193:EE_|DS0PR12MB6582:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ac0337c-2513-4aec-d5a8-08df53185f2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|36860700016|23010399003|82310400026|1800799024|261009223027099003|261026121527099003|10067099003|56012099006|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: CQIY25RXWEswDBjDzGnqt7L8j3wBOpf6j3A3ggAmcPD2VJsqgqugU9DN5wBNKdIxW2MzaA+f+GbvdhTlA9MT1PJC9L/sZdADNCJ/aEJ17tqbB1l3+gW6YL4U3HrXGoAAP8DCKcYTKm0TXu8L/Wo1J84JHiU0teq6Wxw5tf9+xtHJIimwn0+VxDS4TNRSMDfZzL4bW/uKrYLz+YoyNbYUnHlyq6gPmG1qVufI0J+N1vAj5EMZurQ38ON4KvHSwmRVj8FHY54RHARRkJMt9WMOfCqIII78a9yLoiTX8UOu6aufAa9YPDvMp+y8utOcDvaCqMeqMNcrb5F97ncwbmQIE96yl+b54LD6nowAirlsdXM1pSYynsNYP6i0EuZ8hqgPlkpcXWqMrDlDy3szwmGXPHXFAL2Cr3gmjdv7bgIWlz5A9D3niw8LnAF8WQFKyr1+zhw75UTeLzihZH2dV3FKLI4fm2yEdB09DoG2WHc1qd3htx8cDWF3G4OKBuBAQAp0BAfDsV5Dh4JrS19iYZmGSkjRyLCn5o5A8c974AubSGHEHlmXyY9JCBbCBys7woEC0t/EA9d4PyDkZGsdizwnQoBEmLNYvwa9/dw3zcUmW6Zvm+/Qzpg1fde254rVJEi0uvKoVxpYUcInAsC0CLI05EPjtriJel+S4X2Romsbt2caHVUM8eGRxz5p72CIozGNeP26zjNe28ShXu7vtadSwA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(1800799024)(261009223027099003)(261026121527099003)(10067099003)(56012099006)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WebMpFWpcxl8LmdZHz+p626TjnjTkVyoD74EHivLqm13zNPdgVz+Zv641EWmoXa4wPzWaZUU4lXyd4HN541ugay1QB7Hy7hLbF9aSL27yos/E1nFm2VkxcX74Wx9vLTSi1dUBS4Dt6tqKwfs57vJtbk+5Jqrq2xDh3dokoxP20RC9sAD4wtopjlPbE+xOSKcZ7RGR48KKqQNpboMpQWyBmzGe+bT2oNszfm8K9WEd77W946dym3rYeSVKDtgzEY5k6Ayr9KpERO0xS+GAHy2ZoEjTVc5O4tmTuWZ4ZPfL4TgF9PUP21hwUIKqufusD//a5NXd/mjI3moHZyAOuDsai/1TEVSJtZA0sBmh6gBz+MEtdeYDzIMZyoK0pSMKFyCiOloh1MWYZaDuBnStY7GshWvD69ZT1Ur/+ad5dHZy7iUna1khtFTChzV0gjaR5vi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 21:40:25.0118 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ac0337c-2513-4aec-d5a8-08df53185f2b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000C6193.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6582
Received-SPF: pass client-ip=2a01:111:f403:c001::2;
 envelope-from=PratikRajesh.Sampat@amd.com;
 helo=SJ2PR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.14,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mint a new cookie for each vCPU thread. A vCPU with a unique cookie is
never scheduled concurrently on the sibling thread of the same core. So,
while one CPU thread runs, the scheduler forces the sibling to idle.

The core scheduling mechanism cannot affect isolation. Hardware enforces
the requirement that while a vCPU is in the guest mode, the sibling
thread is in idle.

It does decide whether the guest makes progress even when the vCPU
threads are scheduled or pinned on the same core without being stalled
in a KVM VMEXIT_IDLE_REQUIRED retry loop.

Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
---
 target/i386/sev.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/target/i386/sev.c b/target/i386/sev.c
index 1b5b833974cc..711d28780983 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -18,6 +18,7 @@
 #include <linux/psp-sev.h>
 
 #include <sys/ioctl.h>
+#include <sys/prctl.h>
 
 #include "qapi/error.h"
 #include "qapi/qapi-type-infos-common.h"
@@ -2040,6 +2041,31 @@ static int sev_kvm_init(ConfidentialGuestSupport *cgs, Error **errp)
     return 0;
 }
 
+static void smtp_core_sched_setup(CPUState *leader, run_on_cpu_data arg)
+{
+    CPUState *cpu;
+    int ret;
+
+    CPU_FOREACH(cpu) {
+        ret = prctl(PR_SCHED_CORE, PR_SCHED_CORE_CREATE, cpu->thread_id,
+                    PR_SCHED_CORE_SCOPE_THREAD, 0);
+        if (ret < 0) {
+            error_report("vCPU %lu: failed to create core-sched cookie: %s",
+                         kvm_arch_vcpu_id(cpu), strerror(errno));
+            return;
+        }
+    }
+}
+
+static void smtp_core_sched_notify(Notifier *notifier, void *data)
+{
+    run_on_cpu(first_cpu, smtp_core_sched_setup, RUN_ON_CPU_NULL);
+}
+
+static Notifier sev_snp_smtp_notify = {
+    .notify = smtp_core_sched_notify,
+};
+
 static int sev_snp_kvm_init(ConfidentialGuestSupport *cgs, Error **errp)
 {
     MachineState *ms = MACHINE(qdev_get_machine());
@@ -2058,6 +2084,11 @@ static int sev_snp_kvm_init(ConfidentialGuestSupport *cgs, Error **errp)
     g_free(sev_snp_guest->kernel_hashes_data);
     sev_snp_guest->kernel_hashes_data = NULL;
 
+    /* Setup core scheduling cookies for SMTP after the vCPUs are all up */
+    if (is_sev_feature_set(sev_common, SVM_SEV_FEAT_SMTP)) {
+        qemu_add_machine_init_done_notifier(&sev_snp_smtp_notify);
+    }
+
     return 0;
 }
 
-- 
2.43.0


