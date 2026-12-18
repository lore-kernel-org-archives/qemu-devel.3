Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5BB606A33E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=my5nZF8e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegG2-0003W9-2m; Fri, 18 Dec 2026 17:16:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xegFx-0003Ud-Ba
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:16:53 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xegFv-0007nk-Vl
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:16:53 -0500
Received: from DESKTOP-TUU1E5L.localdomain (p50892ec8.dip0.t-ipconnect.de
 [80.137.46.200])
 by linux.microsoft.com (Postfix) with ESMTPSA id DE3BE20B716F;
 Fri, 18 Dec 2026 14:16:48 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DE3BE20B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797632210;
 bh=fPDjlvxYNyxlM9O0ScAVRv9UOU5bsdexCX74RGD7Xf4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=my5nZF8e6rX9bilxQ0CXO1eyxVnMaRxBL+cH7GXsvwDxuyOrN0doHe1fb5zG69ycP
 YNXIgYeinhVSI6j1IE13fIQ91l8GL51/mGMzrBRJcdP0UE9ysdVjG+kWDZlnzuN2ZD
 OhpvepyR0+k3iZgS94QXV/vfJZ6werJBGL3eIklI=
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: qemu-devel@nongnu.org
Cc: Wei Liu <wei.liu@kernel.org>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PULL 05/12] accel/mshv: stop VM on vCPU execution errors
Date: Fri, 18 Dec 2026 23:16:10 +0100
Message-Id: <20261218221617.266954-6-magnuskulke@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
References: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Currently we abort the process immediately if the ioctl returns an
error, so the error handling routine outside the loop cannot be reached.
We also enumerate the enum variants explicitly to make it obvious how
every exit reason is being handled.

Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
Reviewed-by: Mohamed Mediouni <mohamed@unpredictable.fr>
Reviewed-by: Doru Blânzeanu <dblanzeanu@linux.microsoft.com>
---
 accel/mshv/mshv-all.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/accel/mshv/mshv-all.c b/accel/mshv/mshv-all.c
index dbbf1382ce..f3fa7c978e 100644
--- a/accel/mshv/mshv-all.c
+++ b/accel/mshv/mshv-all.c
@@ -796,8 +796,8 @@ static int mshv_cpu_exec(CPUState *cpu)
 
         ret = mshv_run_vcpu(mshv_state->vm, cpu, &mshv_msg, &exit_reason);
         if (ret < 0) {
-            error_report("Failed to run on vcpu %d", cpu->cpu_index);
-            abort();
+            error_report("Failed to run on vCPU %d", cpu->cpu_index);
+            break;
         }
 
         switch (exit_reason) {
@@ -806,7 +806,8 @@ static int mshv_cpu_exec(CPUState *cpu)
         case MshvVmExitDebug:
             ret = EXCP_DEBUG;
             break;
-        default:
+        case MshvVmExitSpecial:
+        case MshvVmExitShutdown:
             ret = EXCP_INTERRUPT;
             break;
         }
-- 
2.34.1


