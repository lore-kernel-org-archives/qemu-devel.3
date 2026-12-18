Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D47B606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=IV/RuUI+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegGR-0003fy-63; Fri, 18 Dec 2026 17:17:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xegGI-0003ch-Eh
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:17:18 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xegGF-0007pG-2d
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:17:13 -0500
Received: from DESKTOP-TUU1E5L.localdomain (p50892ec8.dip0.t-ipconnect.de
 [80.137.46.200])
 by linux.microsoft.com (Postfix) with ESMTPSA id 392AD20B7170;
 Fri, 18 Dec 2026 14:17:08 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 392AD20B7170
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797632229;
 bh=cHgYWEFBiCZ0433P9aRGQ5KYwNUDNd3n0M5G3QOJfis=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=IV/RuUI+TDr3jv7PEWO1HOo/Kg5LnEUL1CbU/ULuhDofWlNYQhMVFmzn8LsFxvnvk
 NYgDk4aT1EhhMnBO/5/KLwgQrpmAoC0CVGLsWsP6zesebuZ5itr0V+rTkTueUa7IQY
 0J/PL/gu/ZCN3ZHnxveEK+LXPSXJ1Y37+hsVD9As=
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: qemu-devel@nongnu.org
Cc: Wei Liu <wei.liu@kernel.org>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PULL 12/12] target/i386/mshv: feature-gate tsc-deadline msr
Date: Fri, 18 Dec 2026 23:16:17 +0100
Message-Id: <20261218221617.266954-13-magnuskulke@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
References: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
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
Reviewed-by: Wei Liu <wei.liu@kernel.org>
---
 target/i386/mshv/msr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/target/i386/mshv/msr.c b/target/i386/mshv/msr.c
index 5696b7eb83..8ee6704b6d 100644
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


