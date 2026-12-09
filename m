Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A96E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EBiLvyyD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMg7-0005kL-1k; Wed, 09 Dec 2026 13:46:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xbMff-0005ia-04; Wed, 09 Dec 2026 13:45:44 -0500
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com
 ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xbMfX-0004bz-Jb; Wed, 09 Dec 2026 13:45:38 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JkMdQyMk7B5UgGqWGz4fVqya20pRWSQKLE6+dScXRt1YXj8E+NH2LEEXboGqaJs4RMb6V/KpwO7TFmlkBnjagO2rYtFdLHZ1BeUrYaWzXEoYuGRW1Jax0jKKLOkbjfVpQuU6PQgfNMbuf6H37Rcx147zw9PwsIA59L/xeBK0f7304jWoRYbR8VGHhNgEogEKAbNd18P/WlyWqHF1c0yp6qrzd6q+JSPkBlxMFoAxKG/++OC/tsv4Yv5RmHXZlskXsOTbNCchBLu7qZjHFDL9erBVtk5YkGVHbi1cEAPasPzV9fo744QIffyOPt5HxlLFHJwfEiPF5epaEUUtgh5GeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lFj9mscdjGHpRRSSH+rceT4cAhHzP5v8QYUXHkg0rgk=;
 b=dgICU//Rqmdb2Nzjq2YQ/bobD/dJJQZDyuayKqqU8Sft7C4PMB9uugCOZNFNtbc0We3IJTyfhzhUZ55hbueeVc04+pOUZngIiHs/DQX2Yt051R5Xl988d19+B6s+7K7YTEZwitJxSVdgqQ6EpYliODTW2aSLnEidL24P2FrhWsZGW5EyEOqzFZr2mZ3H8CD0DQVNBwCxmXOCdk7Xr5GrwF9Nk+05X3PeM16MGyJYfaMfFM79cKPTLG3e5GXyKuq0jLo+4aXrW/vmBDFVwwcmUxJ7jlWi2rBddEGW5fRyQyMUlvMjzFFAfe0IsKLbQ7aIc+FzMDb8WNF0WbiCg8hhMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nongnu.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lFj9mscdjGHpRRSSH+rceT4cAhHzP5v8QYUXHkg0rgk=;
 b=EBiLvyyDqnydQEK4Du+2FLCbhq2UpS0H6PpoHeIluFbDs2BGhVY+8m53fYDz6Gfrp2FrckZD3G9I0S5VFANLjNKzhzeIzYRkN9Nl40/z2pkLhuCo58rebrHAtSvceYhzuRDefVOeSnNIWG6/g82HbxNZeyCjLBgWELg0okq6Puo=
Received: from CH0PR03CA0384.namprd03.prod.outlook.com (2603:10b6:610:119::26)
 by DM6PR12MB4089.namprd12.prod.outlook.com (2603:10b6:5:213::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 18:45:28 +0000
Received: from DS2PEPF0000710B.namprd05.prod.outlook.com
 (2603:10b6:610:119:cafe::a2) by CH0PR03CA0384.outlook.office365.com
 (2603:10b6:610:119::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Wed, 9
 Dec 2026 18:45:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS2PEPF0000710B.mail.protection.outlook.com (10.167.23.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 18:45:27 +0000
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 12:45:26 -0600
From: Michael Roth <michael.roth@amd.com>
To: <qemu-devel@nongnu.org>
CC: Ani Sinha <anisinha@redhat.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>,
 <qemu-stable@nongnu.org>
Subject: [PATCH] target/i386: Don't explicitly set MSR_EFER_SVME for
 SEV-ES/SEV-SNP guests
Date: Wed, 9 Dec 2026 12:45:07 -0600
Message-ID: <20261209184507.69057-1-michael.roth@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710B:EE_|DM6PR12MB4089:EE_
X-MS-Office365-Filtering-Correlation-Id: 24ee91ad-21b9-495e-63dd-08df562497cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|36860700016|82310400026|23010399003|10067099003|18002099003|261009223027099003|3023799007|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: kYRLDAPieGcAgWNPrE9N+H4p99JzcogmOkWQO7xhZnbpJ0SryEz+RHZsv3nDTOaJLEP1mDFGx8pVbwBAShV6d42NnrIov8vGtwAa8TRAG4Gywd6OQ1ixOoMrJMrn5O2tfUfEOTmgXLB11hZudLdTh9mBUgiLe39Upw7eoh7SWapOEsCh8gq8F799/hqKtt6Lda9SfFo91c2k0GJcQt0XGVKGO4hMeE7NeQB1hyecl/+DIYUxkuxxIsASCxMF+ugyh2pgOCPnA5lCT/r2uRJA0b8MownZl3B1r8+CS6bypfjzDOVRr2BPPXPX52wBXKt+8Y0136YC0IuUrVnI4jTLOmZ18f9gRPTZGHGMAl3ormreFUPUR8jAN2RSmSi2IokOYLnLlTmkUOPM5baXcqzp00bMcm8OcsCU6JmSiig6rweD+bJHk273vJOsJCbxTfErj0zvo+ZDR28OBjXWQ7lUiHIr4zeO6wDpLEacmGggZg4esaqkbZV4iWZBn7pf6QkWkTYoyBlE92g8H8YhASnIhNZvU0+PTuCRl80yLdk7yqjNz6e48TJ1d7RrOrstnIVJu2tXmYR6XssKKVfEUNHP2AJYAmLeuMP5afoZ6kqQ5OoKAyMY/7GmJwXiEjS6limN5POcVDQActXggZJSR6my++u3uMb/0kvD+mg7UjJmmwg=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(36860700016)(82310400026)(23010399003)(10067099003)(18002099003)(261009223027099003)(3023799007)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tzKiL4p5EpOiWjxOZ0Jex/PeT5CwWA+NMixjE2tNoapQk4D+gMudNYoORK7k7m+FlmaL/B9ipzNjYYdDwBaM9qAKxuZWoLTG+tQ/YuSPubfwoZNV9gmS92Rl591Je+pcYgzEwJbU+1+9Wo6tiS+b5fQXesdTe031fA8OdTrYNmTfQyhtdVGBZ0Ql9XTqAxOzcU1fetysQhcofaugGEKED0kUoUe7dqh/QZLdfMSOe2aejUK/PDch9Xh3mQuglx2S2v9l5enY5JUEHOwYcARB2KQ3/+puTTLt+R3IU4i+dU+JlHOhITLBDdLeJgLErwGgv07qGCs5pEP9FhULHmwB1baEP9N7cq3LqaJrE1Kgg+hGai3isr8e7ENNE7WarDa0zyIpEeARNU8Rj5EKyiG9CPVsjlGq9qozBF9QwZh+4oAg3y032zONVn9fcI5PBAMw
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:45:27.4733 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24ee91ad-21b9-495e-63dd-08df562497cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF0000710B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4089
Received-SPF: pass client-ip=2a01:111:f403:c10c::1;
 envelope-from=Michael.Roth@amd.com;
 helo=SA9PR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SVM guests require MSR_EFER_SVME to be set in the vCPU state, otherwise
they will fail the consistency checks performed by the VMRUN instruction
and so will be unable to run (APM Volume 2, Version 3.42, Section 15.5).
Because of that, KVM sets MSR_EFER_SVME independently of what userspace
specifies via KVM_SET_SREGS.

For some kernels, KVM_SET_SREGS also enforces that *if* MSR_EFER_SVME is
set, then the corresponding CPUID bit must also be set. However, for
SEV-ES/SEV-SNP guests, the CPUID bit is purposely not set, since
MSR_EFER_SVME is not being enabled to allow nested virt, but simply
because VMRUN requires it. Since SEV-ES/SEV-SNP do not support nested
virt, it would be incorrect to set the CPUID and falsely indicate
support.

Generally QEMU does not set MSR_EFER_SVME unless nested virt and the
corresponding CPUID bit are set, but with IGVM (which is relevant to
both SEV-ES and SEV-SNP), the expected guest-side MSR_EFER_SVME bit is
also set in the IGVM file so that a measurement of the IGVM state will
produce the same measurements as one would expect from firmware.

Unfortunately this means SEV-ES/SEV-SNP may fail to run on said kernels
when using IGVM due to the CPUID bit not being set. Avoid this by just
keeping MSR_EFER_SVME clear in the CPUState for SEV-ES/SEV-SNP guests so
it never makes its way to KVM_SET_SREGS and subsequently fails the CPUID
check. (In theory, a KVM_GET_SREGS could result in the MSR_EFER_SVME
making its way back into QEMU's CPUState, but because these guest types
set guest_state_protected prior to launching the guest this situation
should not occur).

Cc: Ani Sinha <anisinha@redhat.com>
Cc: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Zhao Liu <zhao1.liu@intel.com>
Cc: qemu-stable@nongnu.org
Link: https://lore.kernel.org/kvm/pg5doltrdhj45rsp2m4s6dnxjar4cz4i2yw2zsx5zxlkbhbrbo@pcxyzlxpjmru/
Signed-off-by: Michael Roth <michael.roth@amd.com>
---
 target/i386/helper.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/target/i386/helper.c b/target/i386/helper.c
index cb25018ecb..1458dae2ab 100644
--- a/target/i386/helper.c
+++ b/target/i386/helper.c
@@ -25,6 +25,7 @@
 #include "exec/translation-block.h"
 #include "exec/target_page.h"
 #include "system/runstate.h"
+#include "sev.h"
 #ifndef CONFIG_USER_ONLY
 #include "system/hw_accel.h"
 #include "system/memory.h"
@@ -664,6 +665,25 @@ void do_cpu_sipi(X86CPU *cpu)
 
 void cpu_load_efer(CPUX86State *env, uint64_t val)
 {
+    /*
+     * SVM guests require MSR_EFER_SVME to be set in the vCPU state, otherwise
+     * they will fail the consistency checks performed by the VMRUN instruction
+     * and so will be unable to run. Because of that, KVM sets this
+     * independently of what userspace specifies via KVM_SET_SREGS.
+     *
+     * For some kernels, KVM_SET_SREGS also enforces that *if* MSR_EFER_SVME is
+     * set, then the corresponding CPUID bit must also be set.
+     *
+     * However, for SEV-ES/SEV-SNP guests, the CPUID bit is purposely not set,
+     * since MSR_EFER_SVME is not being enabled to allow nested virt, but simply
+     * because VMRUN requires it. Since SEV-ES/SEV-SNP does not support nested
+     * virt, it makes no sense to set the CPUID, so just clear MSR_EFER_SVME
+     * here with the understanding that KVM will always set it internally.
+     */
+    if (sev_es_enabled()) {
+        val &= ~MSR_EFER_SVME;
+    }
+
     env->efer = val;
     env->hflags &= ~(HF_LMA_MASK | HF_SVME_MASK);
     if (env->efer & MSR_EFER_LMA) {
-- 
2.43.0


