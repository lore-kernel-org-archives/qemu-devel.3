Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78DE606A33B
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XhV1JiY4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTwL-0005nf-Rs; Tue, 15 Dec 2026 09:55:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTvz-0005Vc-Eg
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:55:20 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTvx-0008LB-1J
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:55:19 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8e8f515955eso612833b3a.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346516; x=1797951316; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zGxp5+21d8Zvd/WzsYiY4bmwL/MZ+KH9MvFm+iv+IAo=;
 b=XhV1JiY4T8CKmISpGCWYAYr2i4mbGAGP3FiaAHZXNRuDph/ATwPtG3m8RSkZL6sDHw
 2QpUpiWZHH6n2KzHTzkTVqdpGaML509ZUkU8U7rGcRgiqEsSRfdNrDQMbXy66zrJezA+
 K8B72tW3ClSg3VPCbTm28cyQTs7wlm/W4LR0wCTM/Lj2Jw2MFzml9A4fEcF5OEYTg3mC
 1kzwS3mXCgTRBb83UBOrsGg2CSBZEHdWhnoGQMgAhHCXi3kfdf/4J+047R6DPX9H7jnN
 5+Lm+rHaPZzm4daFaH3tP78V49Jq8vHJg6kEbPjKy6yeKjaleXUUj/ANnRBIERpx7H2d
 ObsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346516; x=1797951316;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zGxp5+21d8Zvd/WzsYiY4bmwL/MZ+KH9MvFm+iv+IAo=;
 b=ofsNAJo3MecEePoaMRFoi0nTfuLtM48OOu7aWWKxMjuW655jCVVqn7nxjaIf/q6k8d
 bYhP9hz2Mj3Ak1gRjLrQOckT/pRckTWkB60gY57s+JAPaPXaRoWCFPGw8rwedCGFefw9
 bbItLNezgk74Fmvdg7GIkSvaabVDzIXkARxw4OvQZskjc3wWrmdWudaturnYGtI64huN
 C5KehR4HRJ4/tcvfv7vR9bFSnSTdDj3Nh1pKAj/nBqMjF18Pj2dHUJmzhFQZucVeJKoI
 aKUbqhtmsCL7rVJUgKQQBlTg8TveVGS7uw6DyWBgti3GmwgR9g+HUoP2u70A7lftN40f
 ZxjA==
X-Gm-Message-State: AB4q+uGgl9HAw+zGV9d/mzH1IfxfC3RqiW+SAZ+hus3AOm4axTjCFOKM
 PUX04g1ZVbyJfcfLnybggfYy183wbSWdfOUvaV50ME8w012W/7AwP5iwdGS978cN
X-Gm-Gg: AZFdTZc2xwY+v6wZaEA1IYma+xCJULpsCEFRKiotIIz+Ms5VemctNGRGjuSmEaCLKUB
 EDuxdCDALs7V17ZmULJ51q2NX3W1QCRulnMcapA5/8IjgEqwYlhoe7ciTNkDV1sO4GXC5ko15Rj
 5h8xxm+g7PU+uBCC0ewkkMb77XEMuHudKb2BrrPtRXHIi8XmWepPDpDYwCsdjfSRWi9KK99RxKJ
 Ig9sA9S7+J8ycWQ0s7yQO21WqQUXsh+hp1I6qBpPLlOx93RtMn7NlaZmjJsIbdOxaVamU+t7tKZ
 NVP3cWpOHp1M2CCxKDOfyTp75t2XRFCdxit6My2HbRoQ/CDf6x24/eJrcTNO9JydWd0Wy8CMq3W
 sIX9vGoJlgoIGV3sVyCyJ3WrfjSyTs7JTlWFKhFxzt6ooUGE0MOq5VDlHNQQGgUjFrm25rWB/SP
 NhZ91TBd3aUpp4Evp6VJTmkku65YUfMTEl24MDI0IlZyiTTArdSdJmmN525kf3IJwdXip32S4sp
 3Y6N+BON4RZxzVBre3nlRR9u2DG9LyG78lYW6RmrCHxchTPqe2DLaoHDJ9S7SXMnrXLFDGNsTIR
 rzBlIcA3JmriKf4qOjVB+Rpz4Jz1k+uWzU6kKDBT4g==
X-Received: by 2002:a17:90b:28c5:b0:3b5:d94a:fdeb with SMTP id
 98e67ed59e1d1-3b93157239amr2276174a91.6.1797346515557; 
 Tue, 15 Dec 2026 06:55:15 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351ee680sm4634853a91.9.2026.12.15.06.55.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:55:15 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 1/2] linux-user: return EINVAL when mremap's new_size rounds
 to zero
Date: Tue, 15 Dec 2026 14:55:09 +0000
Message-ID: <20261215145511.1169613-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215145511.1169613-1-takano32@gmail.com>
References: <20261215145511.1169613-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=takano32@gmail.com; helo=mail-pf1-x433.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

target_mremap() does not check that new_size survives page alignment.  A
new_size that rounds to 0 reaches mmap_find_vma() as a length of zero: a
32-bit guest hits the assert in page_find_range_empty(), and a 64-bit
guest gets ENOMEM where the kernel reports EINVAL.

Return EINVAL when the aligned new_size is 0, before any mapping is
touched.

Fixes: 4c13048e02d9 ("linux-user: Use page_find_range_empty for mmap_find_vma_reserved")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/mmap.c               |  5 +++++
 tests/tcg/multiarch/test-mmap.c | 14 ++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index dd957db55ab..a3d71fdd0a7 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -1114,6 +1114,11 @@ abi_long target_mremap(abi_ulong old_addr, abi_ulong old_size,
     int prot;
     void *host_addr;
 
+    if (TARGET_PAGE_ALIGN(new_size) == 0) {
+        errno = EINVAL;
+        return -1;
+    }
+
     if (((flags & MREMAP_FIXED) &&
          !guest_range_valid_untagged(new_addr, new_size)) ||
         ((flags & MREMAP_MAYMOVE) == 0 &&
diff --git a/tests/tcg/multiarch/test-mmap.c b/tests/tcg/multiarch/test-mmap.c
index 2bfa5291270..0e2c0f5f89e 100644
--- a/tests/tcg/multiarch/test-mmap.c
+++ b/tests/tcg/multiarch/test-mmap.c
@@ -458,6 +458,20 @@ void check_invalid_mmaps(void)
     fail_unless(addr == MAP_FAILED);
     fail_unless(errno == EFAULT);
 
+    /* A new size which is, or rounds up to, zero is invalid. */
+    addr = mmap(NULL, pagesize, PROT_READ, MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+    fail_unless(addr != MAP_FAILED);
+    errno = 0;
+    fail_unless(mremap(addr, pagesize, 0, MREMAP_MAYMOVE) == MAP_FAILED);
+    fail_unless(errno == EINVAL);
+    errno = 0;
+    fail_unless(mremap(addr, 0, 0, MREMAP_MAYMOVE) == MAP_FAILED);
+    fail_unless(errno == EINVAL);
+    errno = 0;
+    fail_unless(mremap(addr, pagesize, SIZE_MAX, MREMAP_MAYMOVE) == MAP_FAILED);
+    fail_unless(errno == EINVAL);
+    munmap(addr, pagesize);
+
     fprintf(stdout, " passed\n");
 }
 
-- 
2.53.0


