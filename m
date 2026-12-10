Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A75606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F142iwC6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbU2B-0000kV-27; Wed, 09 Dec 2026 21:37:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbU28-0000jv-Lo
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:37:24 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbU27-0007oy-5N
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 21:37:24 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67dabd38cdfso1681025d50.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 18:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796870242; x=1797475042; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lw6YmhUwuyO4ax6u377LDNJWKpThjtdCVHbUh8SFgCA=;
 b=F142iwC6RJTDGvHb7nM56kH6o8KdcW+HFOtbNtRhGiWolw9vTr1NOokqwc8RBKUkB+
 V3lnEM5DeATCw96DHm2kcoNfes48FIMa+T4Ng3Aewgv8qRN3qrRlaahs6UhEkFIhRM5L
 DK7uy1+D2m1KU0WQmfGV9whi2Yr4I8Zt6Misc3lwGT6I36vMOUvESB96sVEndJXUbPxJ
 9ym3W5L1VvSzMlO/fEsyICZa5QnillhHiM33y9hfHm5AiX3D7p5Jta/H2ISCf1SSs2td
 1zynzgNDGEzc0MmE9h9a7Y4MbffmPEufdRAK9AfOVaE7tNZAgJnmIkXvriLQKTvUGG7V
 SCNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796870242; x=1797475042;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lw6YmhUwuyO4ax6u377LDNJWKpThjtdCVHbUh8SFgCA=;
 b=yQ5Htk6JaPd3iIhE7EYP6SRCTirW057DZeV0PcfovgskfIHtcbm8E1sO0l7uf+NpV/
 P9lBTGI7153n7UPAXRRNK4OasJTbZUBC+rL5y4fVQquNsuw6CQHE2j7eFAYtia6cAVIN
 pXy82acah6dnQEZn9dZFinC86wbz1qkvKUO0PwGyXShs+J5tVRp5fKjDOldgVZIVuFwV
 IKCEaq5B3jqyrfbG1omtox+yObgvtCPwggFUbp/iXsSoUrY21uQMnUueVNJCQb6nvai4
 X9o+CdVb2RFlp/GfvE7J6oYvz0sEvBzzAyWswIBY36b/A8eq6Jqox0pcwcDxqPZeWdIr
 akpQ==
X-Gm-Message-State: APuU4Z9fpIoYCse9hNcaFeB4QltsR66Hh4n5iSbJdYaPczY+FwTHii1S
 2oHCbYyx6b04a+RyUtiTbkL6MTCXg4ZCaKPoH2E1ySIoGjqlIpW39z1H
X-Gm-Gg: AZFdTZfgsLGLnMIz76yaQ3I2GRIlRVlO8DLeV427f/2apgHeRNkIgZ/JMb1r2iMdaeM
 XpBdsMc0v0RBbsslwVDHCcLeOr//hzxMYuzjsavRSl0oX1LhhhGs4O+sX4ROMpTUZHK4moGoOCr
 Qy2SYPHSgkt2uOadC9CzpF/lxiuv31HjrgeBI1XND9zW8aDu7PFYzeWTlj+r/iYFpR4TDn8RqLi
 +rvw6uVO1Y4J/olmmddoMMW35vw5KgulsJA35sVtrcBSBBxw7yvDW1Frs09yRBtDtd4zdk2spCI
 oV/0FlbMI3ATxEyITQOWngFgmNzrO/Q8hnZVbes6Y95+2pVXlKro+vr6Iw4/eEHqKc13Bphswsl
 0ZRtiBS23v7l2MYkMRug6HG5UO7AiKemd5QpFvhzqhD6GXVMom8eo1FgvjxslVoo6gg9aYnH3Z5
 EYOkT5tXCQSWcXzGdu0TVhr7tMEj0WZFuJOWxoJS7IJnyErQCTPPcGAaUgsVIT3VhNnxlWUlqXI
 WMt+ZX+bvctIBaKgU4hBrlWQX8Mh23IGdwpbfyCqB/oLt1ykwnAd0E0ucQe6P87NmgWEwmLD4Mx
 JFS+iZ7nBxG4ddtNfSuK6dHEiVzXrHImMYuSYQjysrX3El7NU0ptmBTmyjSAMVuY7cVGpBk9ice
 VLOZihz6DvwUn7ED5SBrsQaQODnogYCr1gDsCtFZSew==
X-Received: by 2002:a05:690e:1309:b0:67d:b673:fe with SMTP id
 956f58d0204a3-6802d7683d2mr1973028d50.0.1796870241934; 
 Wed, 09 Dec 2026 18:37:21 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-6802c369eb4sm2282880d50.1.2026.12.09.18.37.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:37:20 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 21:37:17 -0500
Subject: [PATCH 1/3] target/alpha: Record masked exceptions in FPCR for /S
 insns
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-alpha-fpcr-status-s-v1-1-c5ad1d876ad8@gmail.com>
References: <20261209-alpha-fpcr-status-s-v1-0-c5ad1d876ad8@gmail.com>
In-Reply-To: <20261209-alpha-fpcr-status-s-v1-0-c5ad1d876ad8@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Matt Turner <mattst88@gmail.com>, 
 qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1966; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=pfUhsqF538ZXSn3e9kIYSS5E+w2cd2RC7BiBKqijWIg=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlBGLC21dOP3T/gPzEZYf6etaLTL2bnjNnkcD/iF/Tz
 55c651/r+MjC4MYF8NMMUWWuPWKLLPadiz1OS39C2YOKxPIEGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIziIXJ6DBqZxcWlqUW6aQVFDnn5JYklmfl5xXr5Bal5BekFemmZaSUZGflFxalAI/TyUkt
 MXR3djAwNTCwdLcycLBxNTZydnQyd3BwdnV2djCzNTQycLR1NXC3NGbg4BWCu2VXNyPDrKed1uw
 +P18/1vnQ0M9CJy0ZH6OtPvTeRkYs2nru99L0Gw/9Cp773BbbaPPGPc0Q5ex7POfJeo++YpOcjx
 Y3RJVKRn1gB
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb136.google.com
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

The trap qualifiers (/U, /V, /I) control whether an exception traps,
but the hardware still records every exception in the FPCR status
bits.  Commit 471d493047 ("target-alpha: Set fpcr_exc_status even for
disabled exceptions") made helper_fp_exc_raise follow this, but in
helper_fp_exc_raise_s it only added a second "exc &= ~ignore" and left
the mask in the initializer, so for insns with software completion the
masked exceptions still never reached env->fpcr.

Code built with gcc -mieee uses insns without /I (e.g. ADDT/SU,
DIVT/SUD), so FE_INEXACT was never set.  Many of glibc's math tests
fail because of that, and the narrowing functions such as f32addf64
return results 1ulp off because their round-to-odd step depends on
inexact.

Record all exceptions first and only then apply the ignore mask, as
helper_fp_exc_raise does.  Which exceptions trap is unchanged.

Fixes: 471d4930470a ("target-alpha: Set fpcr_exc_status even for disabled exceptions")
Cc: qemu-stable@nongnu.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/fpu_helper.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/target/alpha/fpu_helper.c b/target/alpha/fpu_helper.c
index 9eb6405876..7ca3e18a4f 100644
--- a/target/alpha/fpu_helper.c
+++ b/target/alpha/fpu_helper.c
@@ -86,9 +86,12 @@ void HELPER(fp_exc_raise)(CPUAlphaState *env, uint32_t ignore, uint32_t regno)
 /* Raise exceptions for ieee fp insns with software completion.  */
 void HELPER(fp_exc_raise_s)(CPUAlphaState *env, uint32_t ignore, uint32_t regno)
 {
-    uint32_t exc = env->error_code & ~ignore;
+    uint32_t exc = env->error_code;
+
+    /* The qualifiers suppress traps, not the recording of exceptions.  */
+    env->fpcr |= exc;
+    exc &= ~ignore;
     if (exc) {
-        env->fpcr |= exc;
         exc &= env->fpcr_exc_enable;
         /*
          * In system mode, the software handler gets invoked

-- 
2.56.1


