Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFF4606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 21:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RAzH8xSo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZxV5-0007Sq-Nc; Sat, 05 Dec 2026 16:40:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <PratikRajesh.Sampat@amd.com>)
 id 1xZxUy-0007S8-1E
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 16:40:52 -0500
Received: from mail-eastus2azlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c110::1] helo=BN1PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <PratikRajesh.Sampat@amd.com>)
 id 1xZxUw-0000rh-9O
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 16:40:51 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ASFrB13qBBy62uHRb9dQmaEHxHtxXcg2LNYZuFPPPvcK2BrQgdxVCTLwqTsNvinCEDI9HdgSAWeEJMVssvSnQ4RrXoSaTIbQvFmrNbY+9fuIyALUBLJt2AWqqKg8zYOj5YTeF2AHyXFalXzJ30AFXZlpJq3lnCuuDMOPJ5qTlX+K4yvPNjmWt9cBavO/VKdd0jzaL2Sg/AVpv5F5ST2ngkjENtkfhIXWEXrF27ds7BlJ+xE53H6KbxNneuRqdvkeMgcA3dI9Au1eymS/OIEPzROIq9xgfy3RiXWeytUcluXFI3T/03Y+WOPu6HdTbGhtSB+V8bBGHWAgmMKEhedY5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ReS4Gf6wx4SNwBxzy6+d0UxHcpgsHWnfpFrd/trlsc=;
 b=BlBpQcj+2BSLTDvZJiygu8DOSJWUUWg+nfTjP1XepTpOOD8d8v7q98Z37M5peGJC43amhw7gb8q4dMwc79XLCerG4zNJFqfXEVlfuZNZ7MzNJ8aEiY8nllkxz4Y7ib7lNmNvod6B8vIp0QOdz7Eep3MmvCCzbJ3N1tCVug2cY9OnmUe/L3ytQeSn+Up4AhrDwDPHp6jr+kP4aPhJUTev6fq3aIxHYTrDc/qZMloERjKntaJnUR2pSvyCR8i3SoBac6iAbOBCww24+5ZywXDEsEhcO5MXIkv6OkERQGWKbB3yPebiCfqtCiq65o+5WLsB/91AyJjR1oPqa/IZ2mTVmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0ReS4Gf6wx4SNwBxzy6+d0UxHcpgsHWnfpFrd/trlsc=;
 b=RAzH8xSox3MOXA3PG9E9k59+uO1T9bXmyU2KsOatUfeLnkpXdk10DsmBg4pRbb6OmKJlP3o6BbKLuDkuDRJNBhx3p1wPxXVnGpRsWeAGqc5cApyAvP/XfiaF02EMgelkc3/xCCBBIk6OIz9YPAYbRq7Jay4bwuOEMgfPiiqQd/8=
Received: from SJ0PR13CA0081.namprd13.prod.outlook.com (2603:10b6:a03:2c4::26)
 by PH8PR12MB6697.namprd12.prod.outlook.com (2603:10b6:510:1cc::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 21:40:43 +0000
Received: from MWH0EPF000C618E.namprd02.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::8c) by SJ0PR13CA0081.outlook.office365.com
 (2603:10b6:a03:2c4::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Sat, 5
 Dec 2026 21:40:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C618E.mail.protection.outlook.com (10.167.249.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 21:40:42 +0000
Received: from speedway8455host.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sat, 5 Dec
 2026 15:40:40 -0600
From: "Pratik R. Sampat" <prsampat@amd.com>
To: <qemu-devel@nongnu.org>
CC: <kvm@vger.kernel.org>, <michael.roth@amd.com>, <thomas.lendacky@amd.com>, 
 <ashish.kalra@amd.com>, <pbonzini@redhat.com>, <prsampat@amd.com>
Subject: [Patch v2 4/4] i386/sev: Add core scheduling for Enhanced SMT
 Protection
Date: Sat, 5 Dec 2026 21:39:41 +0000
Message-ID: <f8d93336dd13f3f9ea3d7132c1f50edfd052326d.1796503814.git.prsampat@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C618E:EE_|PH8PR12MB6697:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ff86886-19d4-4529-6644-08df531869b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|261009223027099003|10067099003|56012099006|5023799004|11063799006|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: dISa4gGkznHMkPNdsiDiDG9FK/dA19r/GT9GdmBF7BY75W4xCYI50VFOoZHYDgu71vvULIAlo8eXQcnCZg1KRBh9KiHyptyjH3kozDQB1xNcGTmeGUiJkcAVXofvV42ItEKl9unO88G344mHpkNmvzvF8ZEjHDw9l+WsCgpw4Bhmxi+t5Q402ZT716sMJMGzLrlh/lx09gZfJiUoZQ9pAtUUvSzuiQsxQL+mqJc1ZSvXN8ueAV0M5QedS20HJUz/E/Wxr+f9dn9vrUkrWmlvma3B7NBVXsNSf1sL7KI15tSAgNdxSkwOvA1JROYAb1kSyEk/RhgQ9ZGgFOOBnM/RcR+YxoP0UuAxGuuPzARoR4xQqbbc6lWfR7+yxRT9y5XOukHvVqMwYt3L8148UnpchKxE9VezuuomvzjrLaOnKZOYiNTogVNeXel/qpbJ56gHC3xEA8QeCgTYRn+VEIefvlLUSAmW0fbuUoo/nq7pe1/jPFuE7G6j4+x0fA0v8awKchXS3lpWVgLmNsECpQInU44qZsxYEFwxprPrYR51ey2r/v3YJUm7FwLpos3oQGJcV6MEE4Ot6NjVZPCFLxbvRL+7h21xGgpihTFt/RbY6aY/2dMgmAw8SWyczVhb31v5O7rrjYp35NAbLbn+Nv2P6qTVL80Mri1nUweN2GzupWuX+Tr1a2OLaiAjuEv3HvhT3BmhppkGucNTU1dOf5Lf1Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(261009223027099003)(10067099003)(56012099006)(5023799004)(11063799006)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tH5vJoAgMLTJrZyzJcTcCR9cXPfiTcUAIficCVxuKFIKwsJIdHxDJ8aPamx6Grtd5mRArwV/nwOweV1jFXGAXE7b0aVuqJYJtCR5IaIYXeAKk3qu7+aQmwDgx+2QDMQx1efkLFjRJ5T3J41HVhJP1bL6Ljn2YNoUZAVI3kBKrumf4LQMKUMkuFe1YS0bt3DRYSLyBRTfhcdM0066Atu44pjWL14vw43GSxjAobJKSOtUUUTThPhKBNQ6T4axhc5qxmaVY1phwdMcyMSGpDz18aHkBjwadKtG+Dk2XkFiuA/Jg3YR8yuVdYjq140+r59XV+bK+QGq8Vs1G7Sn0uNiDZaKcWeahdDK8HmmaenZb12ERTfomyBSE2rvT++XXcpKX6QFPnG2haxlbEvAeGhbqJAzBWD/ZDZhYbeOLeM4JAB25YZobfDykXP2lXzDyy9F
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 21:40:42.6189 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ff86886-19d4-4529-6644-08df531869b2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000C618E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6697
Received-SPF: pass client-ip=2a01:111:f403:c110::1;
 envelope-from=PratikRajesh.Sampat@amd.com;
 helo=BN1PR04CU002.outbound.protection.outlook.com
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

Group the vCPU threads for core scheduling such that trusted siblings
share cookies and can be co-scheduled on the same core.

The grouping cannot affect isolation. Hardware checks each pairing
against the mask in the VMSA, which only the guest writes, so nothing
chosen here can bring about a pairing hardware would have refused.

It does decide whether the guest makes progress. Co-scheduling two vCPUs
whose masks disagree makes every VMRUN exit with VMEXIT_ILLSIB, which
KVM can only answer by retrying, and that never converges.

Signed-off-by: Pratik R. Sampat <prsampat@amd.com>
---
 target/i386/sev.c | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/target/i386/sev.c b/target/i386/sev.c
index 711d28780983..b10c0f24cea9 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -2041,6 +2041,47 @@ static int sev_kvm_init(ConfidentialGuestSupport *cgs, Error **errp)
     return 0;
 }
 
+/*
+ * Mint a cookie for the first vCPU and copy it to all the others, so that
+ * every vCPU thread of this guest ends up in one core-scheduling group.
+ */
+static void esmtp_core_sched_setup(CPUState *leader, run_on_cpu_data arg)
+{
+    CPUState *cpu;
+    int ret;
+
+    ret = prctl(PR_SCHED_CORE, PR_SCHED_CORE_CREATE, leader->thread_id,
+                PR_SCHED_CORE_SCOPE_THREAD, 0);
+    if (ret < 0) {
+        error_report("vCPU %lu: failed to create core-sched cookie: %s",
+                     kvm_arch_vcpu_id(leader), strerror(errno));
+        return;
+    }
+
+    CPU_FOREACH(cpu) {
+        if (cpu == leader) {
+            continue;
+        }
+
+        ret = prctl(PR_SCHED_CORE, PR_SCHED_CORE_SHARE_TO, cpu->thread_id,
+                    PR_SCHED_CORE_SCOPE_THREAD, 0);
+        if (ret < 0) {
+            error_report("vCPU %lu: failed to share core-sched cookie: %s",
+                         kvm_arch_vcpu_id(cpu), strerror(errno));
+            return;
+        }
+    }
+}
+
+static void esmtp_core_sched_notify(Notifier *notifier, void *data)
+{
+    run_on_cpu(first_cpu, esmtp_core_sched_setup, RUN_ON_CPU_NULL);
+}
+
+static Notifier sev_snp_esmtp_notify = {
+    .notify = esmtp_core_sched_notify,
+};
+
 static void smtp_core_sched_setup(CPUState *leader, run_on_cpu_data arg)
 {
     CPUState *cpu;
@@ -2089,6 +2130,11 @@ static int sev_snp_kvm_init(ConfidentialGuestSupport *cgs, Error **errp)
         qemu_add_machine_init_done_notifier(&sev_snp_smtp_notify);
     }
 
+    /* Setup core scheduling cookies for ESMTP after the vCPUs are all up */
+    if (is_sev_feature_set(sev_common, SVM_SEV_FEAT_ESMTP)) {
+        qemu_add_machine_init_done_notifier(&sev_snp_esmtp_notify);
+    }
+
     return 0;
 }
 
-- 
2.43.0


