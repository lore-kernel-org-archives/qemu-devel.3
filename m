Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA117606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUEiswol
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdO2y-0002sQ-74; Tue, 15 Dec 2026 03:38:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scherer.simon89@gmail.com>)
 id 1xdO2w-0002ry-Bo
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:38:06 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <scherer.simon89@gmail.com>)
 id 1xdO2u-0007oc-KI
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:38:06 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so293076f8f.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797323883; x=1797928683; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t8Vj88kDk8LBR0wZYmlb2+y++IY6UYQDdhCxq9EqRko=;
 b=tUEiswol6Zzl6SlAkd6w9r8zmeInIlQ4maT4Fl4dYJUImu0FvEaYg5ZEmg4HGTvdSq
 J0NmYxFQKNoIJXXKYLoa9BkJK6jiYTPSsmJGox5nIo6cQed+g2xywyVYrixliQu79/2R
 virkt4Y19R1E+ge1WbXS+zJIYFjQ2F1TwB0/VlOmoPfT0ELKwA0YKZOS1T0yUUS49dbY
 koZYQbKOzDy1nIc4W9zl7//Q7q8Hopczj60TuxfxkFNhfqcvmevn6X2g07YortAlFH0A
 hh5+tkcyIg5dp5Dd49GTxOAZ98ZH86i5Oub+CX59nsYvdWBhO2Q9qgu7jd0wpopNEOgd
 iSog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797323883; x=1797928683;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=t8Vj88kDk8LBR0wZYmlb2+y++IY6UYQDdhCxq9EqRko=;
 b=QLPH+I8e5IKcPp+tcQ1v9z/Hbyxpodx9MUzoKC5fTUqZEu8vDGbAky2+paSw9Z50zU
 RIUmjDmUboL7q+oRtFW/HbSJrkCBT57IPpDqYpPGFMFSkWRaoBDAvpJdNkS64TqHaaqq
 Q6htrRnzLBJ5LY5k8mRoU13hAu2l9EAr3dTNhnDgSqC8rFtqz4mdp1LuDezE32O8TFms
 YXkaU6BVEVzwHskFNSOTDnPNnSN22oeiA0BB8W6KKdkmqb7vt3YZtx2eJrrP8M7tsCHT
 KctwCk4RH6JxeWsgbKYQUpitrPDYhTbEq3CAM6UEIQ8UEmTRz0MMBM4Ad3Uu3Uhv33Qh
 x2eQ==
X-Gm-Message-State: AB4q+uEt6jedmk487F1C7lS3h5pT/DDR4BGlYZD5qJvwHLHkixeaC45B
 zDnaabubbdQ7CNHS6FMbYmkwgCXqj8HAlt0bVuelVDe1Z3H5o1E6xXwKBGWrvY/L2FI=
X-Gm-Gg: AZFdTZfriFX17uZxBGJIkS189O8y6yJ6M4iwpnhd1Ax93bPadwcjU/+npWvVYNME56p
 xgo+3EOhQ4eAJlPYte018nhUu/Ga4XPLDTZzlOFSBiFjXNwX5+PGVT2nMjt7uC5FXtWx37BRV1u
 UnivHTgnLYBwywsp8gQ9nXbY0KFUgJQmo9fklwyOW2prx1bEN/yB7DuAcH9hU2WyX8wiFwEOkdU
 1fOFSWXG6AttcoDDcaih1DuA5hbj/CRak+PlrMHw/Q23M/t8ge8JbovfcUyMehJGfHp7fr8dovh
 YtTAMvmREEpJGkPPt0qiOfFBpPgkg2hWqmWs7rjVEZKDNu8BQjEfHaR683KfJNT4ZacBZOMlCRP
 a2peH3u7THGidFQ03Uo3YNOrIScK8WFdht+CCaH8CNfxS+oLixsW0e6tagljTwaesj/P+OadIPP
 sKo3WX0SS7JGjWF+4ozST2qQVZRPB7mXIh8E7TmL/fOXE4iX1lFYcnr3Bh1UkXKYk8bO31VgfjO
 GJSNWnFGZqzLw5/DTgXrvl+wHEjOq31DpM3x+RCr0yq/vCWkmrXRS+8hkZ59Qj7LANO2jdzixBX
 xp8YNCvUj+y3zU9BHOOqHCtEfixHrLuat8K0jhJQuKJjqhXS272I10XOPX5ObsxrMtT/KgIm/Qq
 eMW2yP7eTCbksYWKzIh0tqiDNZZa1igrX11qTgykUUDRTBCVOdZYhsZ8S351kgK9mKwa1yHzxMX
 CRI1c9YCxQc4l2U+6aUfhQPup+7NXO+UdgDdVjGfq65iXUOHgMCqW6oBg=
X-Received: by 2002:a05:6000:2c02:b0:48e:3767:d885 with SMTP id
 ffacd0b85a97d-4e925403574mr1997651f8f.53.1797323883071; 
 Tue, 15 Dec 2026 00:38:03 -0800 (PST)
Received: from ipn165.tugraz.at (tug-swl-g15.tugraz.at. [129.27.238.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95ae5fbabsm2127559f8f.1.2026.12.15.00.38.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:38:02 -0800 (PST)
From: Simon Scherer <scherer.simon89@gmail.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, richard.henderson@linaro.org,
 Simon Scherer <scherer.simon89@gmail.com>
Subject: [PATCH v3 3/3] target/i386: Do not switch to MMX mode for
 CVTPI2PS/CVTPI2PD with memory operand
Date: Tue, 15 Dec 2026 09:37:37 +0100
Message-ID: <20261215083738.67614-4-scherer.simon89@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215083738.67614-1-scherer.simon89@gmail.com>
References: <20261215083738.67614-1-scherer.simon89@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=scherer.simon89@gmail.com; helo=mail-wr1-x42b.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per the Intel SDM, the CVTPI2PS and CVTPI2PD instructions
cause a transition from x87 FPU to MMX technology operation (the x87
top-of-stack pointer is set to 0 and the tag word is set to all
valid). CVTPI2PD's own description scopes this to the "xmm, mm"
operand form only, explicitly excluding "xmm, m64". But CVTPI2PS's
description states the transition unconditionally, without the same
operand-form distinction.

Testing on real hardware shows CVTPI2PS actually behaves identically
to CVTPI2PD despite the SDM wording: neither instruction performs the
state transition when the source is a memory operand, only when it is
an actual MMX register. This matches a similar Valgrind bug report
and fix, see https://bugs.kde.org/show_bug.cgi?id=357059.

gen_CVTPI2Px() currently calls gen_helper_enter_mmx() unconditionally,
regardless of the source operand's form. Only call it when the source
operand does not have an effective address, i.e. is a real MMX
register.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4394
Signed-off-by: Simon Scherer <scherer.simon89@gmail.com>
---
 target/i386/tcg/emit.c.inc | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/target/i386/tcg/emit.c.inc b/target/i386/tcg/emit.c.inc
index 873755e5050..adddfc764c9 100644
--- a/target/i386/tcg/emit.c.inc
+++ b/target/i386/tcg/emit.c.inc
@@ -2096,7 +2096,15 @@ static void gen_CRC32(DisasContext *s, X86DecodedInsn *decode)
 
 static void gen_CVTPI2Px(DisasContext *s, X86DecodedInsn *decode)
 {
-    gen_helper_enter_mmx(tcg_env);
+    /*
+     * The x87->MMX transition only happens when the source is an MMX
+     * register, not for the memory-operand form. Confirmed on real
+     * hardware, contradicting the SDM's CVTPI2PS text. See
+     * https://bugs.kde.org/show_bug.cgi?id=357059.
+     */
+    if (!decode->op[2].has_ea) {
+        gen_helper_enter_mmx(tcg_env);
+    }
     if (s->prefix & PREFIX_DATA) {
         gen_helper_cvtpi2pd(tcg_env, OP_PTR0, OP_PTR2);
     } else {
-- 
2.43.0


