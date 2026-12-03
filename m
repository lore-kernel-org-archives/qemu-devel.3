Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FE0606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obK3fJwr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAsY-0005si-LA; Thu, 03 Dec 2026 12:46:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZAsD-0005rI-Ay
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:45:37 -0500
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZAs7-0004Rg-Pi
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:45:36 -0500
Received: by mail-dl1-x1232.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so76728c88.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796319930; x=1796924730; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J+enpWU+3mlmiQ5sst07a7J99zgJef47HXytMjZdNP0=;
 b=obK3fJwrUmETRgBLz0Z5uJBihM3LMfQM14fVt/A3NyEjuKFJGw/tAsFO1i3NllGLe0
 cSRyrLkHDVPvHoQ/txMPhsHcSivMPHCvzQWxb1XZ05F4MawbJ9cNga3PrXHQYtx4VKhH
 WUXqXCpNszGnqjoIbcrekQ1O3sPKZ5s942XN6oFEhDmyOQbBM46xL3shk2Fo8ewi3Tkq
 yThwZXVKFRXLihoqb3ObBqCjHXUgYLyXJiyW81JqJ/+NE+Q7Yhj/zZrooOM/1oGB4eil
 oZnb6inRfsKneKhuv2YE+6mgibaDx6DRNeHz1Wo8uRef+YBYFdsoKF01aPJRVxxw7w6i
 tqJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319930; x=1796924730;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=J+enpWU+3mlmiQ5sst07a7J99zgJef47HXytMjZdNP0=;
 b=DAF80/YCYSydiWcOzdbhJArVBrJO6Vk0i+ZAth2HWJ6ac+QYCV8LATNlOVPDCY9ip4
 ivFDR2RNvN6D4es/RjKFO++c7RoYAR4oSbCYjDao0fwXZ/WPRmJM5hL3EwzXXHqPiCIa
 Uvg69NVFzlkiX0gQ2yiGr/eHjhAU9Itwvze16ERHdfwZJ8gdkysPQeSzjCrxmWO1G5m/
 qtYFuswf4Bbm8IzsCBgQIJz6Rq4+RZRcaXA2amrj2/RMxyIKsCFfRLyB2NzYYPDgh7ih
 jqSjYCIpAQaKqYXws55tG//x92OHTWii07N4pt8l6O/RIZLzucLkvah21zUFmS/7P+81
 fygw==
X-Gm-Message-State: APuU4Z9mGdXVSR8+za5Lj+jwmII8Egbzsak7EXkvBHVqRsLWEawzAkgd
 CjBPE12OrtMGF/jXLRFr36itykvj1IhuPTcb1X7Pqon0rOFnuhItBmQE0uaeORKVKGAW1qwi
X-Gm-Gg: AZFdTZfXCtVir4xvAbiHHHsGqz+z8OGg+wjlt9ipQ1tMMXe1MGEQ718MgWxLmCzok//
 7FpjisrCNtvRcQntcEM/XS0OE6SVSqs+qkIuvdrR9KbnpUDfkVeu2fofpIF+EzbhiMyRPO5N9d2
 FLCWbngsSZV4B5opWBvO85dcxIACV71NrpnnTIBtvdmNK4lgzqHVk1n3bpU/T/cLjcSRJGn7sB+
 e+6MmFXuO4nRiVOYB4EzZ2Y+WP+YyjJeWzWKYG3+hsWYIUaoxd6vHjZcelw6HacErz0pYgNdOIh
 OG/kNBAvIR8QzifB6BODAHP8mTBFFqRsqWfUHAXjZ81HJsduB/FJjvv2Q6bmMGSPqYoK/GsNamR
 2PkRYiWDRCNXgc6RJJvsysgWGlZ+X9HLRVynMlRpqAdtwceSvFGzOR7thcb6McM4fN3bbjZnUl0
 KPVzuwDRTY7M7JDUHTfwQpg/NdTKxazMcNjurZbs590GAebYLia1remEnaoHjipfPKrtg9quml0
 ywlEjBpEAvKqxkiZGERUwOcHwYTwt6eeGQybk2zwdmrGp/mDUXgrHaocOStdz3tsYCdOos9zyXI
 GD1kBMCDeWPMWUUDkt0KbX7MNxrFevht1Hkw+bExS18WuBoRPq7ZdzTPlw==
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id
 a92af1059eb24-1b556903388mr42641602c88.40.1796319929867; 
 Thu, 03 Dec 2026 09:45:29 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5566c3052sm102544748c88.1.2026.12.03.09.45.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:45:29 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] target/arm: Fix AArch64 range TLBI granule check and 32-bit
 length shift overflow
Date: Fri,  4 Dec 2026 01:45:25 +0800
Message-ID: <20261203174525.185374-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1232;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix two `FEAT_TLBIRANGE` decoding defects in `tlbi_aa64_get_range()`
(`target/arm/tcg/tlb-insns.c`) per the Arm Architecture Reference Manual for
A-profile architecture (Arm DDI 0487, §C5.5.2 "TLBI RVAALE1IS, TLBI
RVAALE1ISNXS" / "TLBI RVAE1IS, TLBI RVAE1ISNXS" and §D8.10, formerly §D5.10.2,
"TLB maintenance instructions"):
1. Stop rejecting AArch64 range TLBI operations when the operand `TG` differs
   from the issuing PE's `TCR_ELx.TG` (reject only reserved `TG == 0` /
   `GranInvalid`).
2. Widen `(num + 1)` to `uint64_t` before shifting by `(exponent + page_shift)`
   so 4 GiB 4 KiB-granule ranges do not wrap to `0` in 32-bit `unsigned int`
   and 64 KiB `SCALE = 3` ranges (shift count `32`) do not invoke C undefined
   behavior.

Reproducer: https://gist.github.com/canxin121/2b9f9b72365ddc21539b137eeba73ed2
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5101
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/tcg/tlb-insns.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index b24eb57788..fc2ac118c8 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -853,8 +853,12 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env, ARMMMUIdx mmuidx,
     page_size_granule = extract64(value, 46, 2);
     gran = tlbi_range_tg_to_gran_size(page_size_granule);
 
-    /* The granule encoded in value must match the granule in use. */
-    if (gran != param.gran || gran == GranInvalid) {
+    /*
+     * Per Arm DDI 0487, TG specifies the translation granule of matching TLB
+     * entries rather than requiring equality with the issuing PE's current
+     * TCR_ELx.TG. Only TG == 0 (GranInvalid) is reserved.
+     */
+    if (gran == GranInvalid) {
         qemu_log_mask(LOG_GUEST_ERROR, "Invalid tlbi page size granule %d\n",
                       page_size_granule);
         return ret;
@@ -865,7 +869,7 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env, ARMMMUIdx mmuidx,
     scale = extract64(value, 44, 2);
     exponent = (5 * scale) + 1;
 
-    ret.length = (num + 1) << (exponent + page_shift);
+    ret.length = (uint64_t)(num + 1) << (exponent + page_shift);
 
     if (param.select) {
         ret.base = sextract64(value, 0, 37);
-- 
2.43.0


