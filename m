Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DB9606A333
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 14:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usdNdRgL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZr61-0001aQ-HT; Sat, 05 Dec 2026 09:50:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZr5z-0001Zp-6C
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 09:50:39 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZr5x-0000MQ-H3
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 09:50:38 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so1599842f8f.3
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 06:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796482235; x=1797087035; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=w37ULgYjt+jmGJsfVru1K/q1AljZqjVvXfxAMlhTgyA=;
 b=usdNdRgLnjEkcRG3aM8J8OgN/S8FIWfYH2R9as6hyOglKx7Q7Ogopa5uIfEPeKYHwZ
 BsAqMBXiKYLLUx8YuedGf6iTvGa6Pv08vPx7tteVK2I7Ym3cZH4F0qHEIJqmW+AcStbM
 8ZfGk5RO0k10E/qSlo4j1rDXC7KNsDjQvCMG9cP97YHogVpiTeWsCxuWiSbR5ZmMF+bY
 uWPReyyRsquIufEzSOBXdh/r1zBtg+DxYJ2J0xPWzuWE4oKBtGCm2wtmRtRZb37HZrTC
 3fy5AReGo7Vt26LCl7N/y92iSEr2y58KDpdA2zmVAN5FP5f0X72vz4GIy1B57h0JUahC
 8RrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796482235; x=1797087035;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w37ULgYjt+jmGJsfVru1K/q1AljZqjVvXfxAMlhTgyA=;
 b=ces9srzkPbQWcJ5g5aGbcIoVxbFMZQ5GbUQ58SB+I8YJRPtDs2AztI3A5Zme9Heccg
 juKQWc8e2KXApLAOFOxD8kQnODtRN1k9oQSUvdJYQhyddPBIF4dF1ymYSXXCaJQqfwab
 4PCkKjNdVAKaueo27BPioh7MmO9rf8l43hjVVXGbssitQoOB3jyS4ezivlv0RRCgGBjd
 XwoJqU8qNK3W/MYUgOkzfLXuvnmRgY3GspYTz2Jg2PAvu2f0VVSlxiARP+uu0XLAxdQw
 DjmRy+sHu5W6YWu/WJiBO9ymoot/Dy5qSAj7mSwjNDlPHMDe4GtGSyYYOTKCohlzVbCu
 9GkA==
X-Gm-Message-State: AB4q+uEC1RIYCN9YDokzuzeXHpRGClOabA4f9EzCZd9u7Ykk1l9ghIsk
 3jusin0Py3Yo+pD7V6k4xFG5gm05CIcPS8ByBxa3BS+x/ILnA+qa4obnLnkPnmAcZe9Lxg==
X-Gm-Gg: AZFdTZeLtdK5PFgeKBPcXvoi4j1es4ANdVq9A2Qy0DT/KcNDyGwBak5DbkSLEvWfOpu
 NVXEepUG42Blfl2POq7K5/9tmEh8ivHn2JyOhhyujkXS32IXswcJHfCp5JtgSQbD5zLqD9K+IbJ
 XSw9z9kMeKrpoM4CwgLtG9qmlekwUwKLzzg3IwX3xjk+5HMp1sCF2AtwDfOpYQmT8ij4vZxf97c
 F7en+X0fY3WQVUKU4Mk+3Cg/RVvOvH7tJ0D0zOjoitaKItKTKVSz2cFHzsfllhi9L/dvgCCG/2m
 f/CjgAHJp41qWdpiQ2IBcTaigGX/N++1wSLt85t9swmOP8oWiXziVRspNr56MVlnsR/UrMKTXcb
 S7o29j/eKuTcWJY61OkvWIKWnfscr9SHi1tg7P+q/NSXHKocqBBsnaAfIpStOdiT5X7sQobxIXX
 +vMHyj9YwhY3u0Tyud+0PqHm5Spnm7MB9RSkrkXpB1mc9K4m2YBvvGNOx8pcdRtkR06uxHLYZfL
 LIO8G95eDrdqyBOIBrd8yKzPfFwc4RBa2O54trogv/NMWjNV8Zx9VQToQ/9S8WmF5zPV4w3BeGF
 olTQvfYZlqj9Yk0I/ipPMsI0NE+CLs2TECKfBapNLaO+TMroHaGORD8pE0O6z25PyE+T/Rnon4w
 1EHFs
X-Received: by 2002:a05:6000:2483:b0:4a8:eed3:760 with SMTP id
 ffacd0b85a97d-4d1ea97db89mr10706898f8f.31.1796482234504; 
 Sat, 05 Dec 2026 06:50:34 -0800 (PST)
Received: from DESKTOP-ECOGLG7 (ppp079166142084.access.hol.gr. [79.166.142.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b07dsm11326009f8f.30.2026.12.05.06.50.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:50:34 -0800 (PST)
From: Nick Sampanis <nicksampanis@gmail.com>
X-Google-Original-From: Nick Sampanis <Nicksampanis@gmail.com>
To: qemu-devel@nongnu.org
Cc: Nick Sampanis <Nicksampanis@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>, qemu-stable@nongnu.org
Subject: [PATCH] target/i386/tcg: fix SVM intercept for MOV from CRn
Date: Sat,  5 Dec 2026 16:50:18 +0200
Message-ID: <20261205145019.1385-1-Nicksampanis@gmail.com>
X-Mailer: git-send-email 2.51.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=nicksampanis@gmail.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

In decode_op(), the X86_TYPE_C case only adds the control register
index (op->n) to the intercept code when the base intercept value is
non-zero. Because the 0F 20 entry in opcodes_0F uses the svm() macro
with SVM_EXIT_READ_CR0 (0), that addition is skipped for CRn reads.

As a result, every MOV from CRn checks the CR0 read intercept and, on
exit, reports exit code 0 instead of the CRn read exit code. Without
NPT, a hypervisor that intercepts CR3 reads gets no exit, so the guest
reads the shadow page-table root instead of its own CR3. This was
noticed while testing a nested hypervisor.

Check has_intercept instead of the intercept value. The corresponding
X86_TYPE_D change for debug registers does not alter behaviour because
both DR base exit codes are non-zero, and is included for consistency.

Fixes: a1af7fba5a00 ("target/i386: convert MOV from/to CR and DR to new decoder")
Signed-off-by: Nick Sampanis <Nicksampanis@gmail.com>
---
 target/i386/tcg/decode-new.c.inc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/i386/tcg/decode-new.c.inc b/target/i386/tcg/decode-new.c.inc
index a10641995e..b063ec5a38 100644
--- a/target/i386/tcg/decode-new.c.inc
+++ b/target/i386/tcg/decode-new.c.inc
@@ -2565,7 +2565,7 @@ static bool decode_op(DisasContext *s, CPUX86State *env, X86DecodedInsn *decode,
         if (op->n != 0 && op->n != 2 && op->n != 3 && op->n != 4 && op->n != 8) {
             return false;
         }
-        if (decode->e.intercept) {
+        if (decode->e.has_intercept) {
             decode->e.intercept += op->n;
         }
         break;
@@ -2580,7 +2580,7 @@ static bool decode_op(DisasContext *s, CPUX86State *env, X86DecodedInsn *decode,
              */
             return false;
         }
-        if (decode->e.intercept) {
+        if (decode->e.has_intercept) {
             decode->e.intercept += op->n;
         }
         break;
-- 
2.51.0.windows.2


