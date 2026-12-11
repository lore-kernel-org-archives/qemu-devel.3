Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AC6606A334
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bWfyKxg0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc0NU-0006sp-Jx; Fri, 11 Dec 2026 08:09:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xc0NR-0006sY-0X
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:09:33 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xc0NO-0003pf-If
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:09:31 -0500
Received: from DESKTOP-TUU1E5L.localdomain (unknown [167.220.208.39])
 by linux.microsoft.com (Postfix) with ESMTPSA id 8AA5A20B7168;
 Fri, 11 Dec 2026 05:09:23 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8AA5A20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796994565;
 bh=x07W+bLp1d2WXfYaWRpzzDaXhsXfCnhp8zF6vsKGHow=;
 h=From:To:Cc:Subject:Date:From;
 b=bWfyKxg0Tr28wyokat+7AAC06jV/Ehoc7JlnjD9Fsp+t/pTZaU0Ez5CUiR2thaX4z
 I8mv28TjMV0IuHZpIxKnq45EMLh04pPozzkFXf1t4w8INIYHAdcuyHgYKiODYZwzsf
 HHurC3tmThLFfaveK1fs8LLyPxAejsWL9N3gQErQ=
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <doru.blanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 Magnus Kulke <magnuskulke@linux.microsoft.com>,
 Wei Liu <wei.liu@kernel.org>
Subject: [PATCH v2] target/i386/mshv: feature-gate tsc-deadline msr
Date: Fri, 11 Dec 2026 14:09:25 +0100
Message-Id: <20261211130925.321926-1-magnuskulke@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=magnuskulke@linux.microsoft.com; helo=linux.microsoft.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_MED=-2.3,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On certain AMD SKUs a write to the TSC_DEADLINE MSR will be rejected by
the hypervisor. QEMU fails at the VP state initialization on those
instances. The hypervisor reports the support for the register in the
processor features bitmap. We add a case to filter this MSR from state
migrations depending on the `tsc_deadline_tmr_support` bit.

Fixes: d540dcc5e28c ("target/i386/mshv: migrate MSRs")
AI-used-for: RCA
Reported-by: Feng Liang <feng.liang@microsoft.com>
Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
---
 target/i386/mshv/msr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/target/i386/mshv/msr.c b/target/i386/mshv/msr.c
index a06844cc99..318bf27035 100644
--- a/target/i386/mshv/msr.c
+++ b/target/i386/mshv/msr.c
@@ -309,6 +309,8 @@ static bool msr_supported(uint32_t name)
         return mshv_state->processor_features.ibrs_support;
     case HV_X64_REGISTER_TSC_ADJUST:
         return mshv_state->processor_features.tsc_adjust_support;
+    case HV_X64_REGISTER_TSC_DEADLINE:
+        return mshv_state->processor_features.tsc_deadline_tmr_support;
     case HV_X64_REGISTER_U_CET:
     case HV_X64_REGISTER_S_CET:
     case HV_X64_REGISTER_PL0_SSP:
-- 
2.34.1


