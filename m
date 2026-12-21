Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA03606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bs20O6B7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVTp-0001fg-5K; Sun, 20 Dec 2026 23:58:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTn-0001fN-C2
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:35 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTl-0000FJ-KM
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:35 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38ab585c86aso878610eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829112; x=1798433912; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EnCTDaRKJyeQC0dopR/UH89L3mNV6SrMrJgKfVU56rU=;
 b=bs20O6B7JhrOaX62If7KUrG8d5IvBDCaFsPxHK6l0W9LHKeJD7+rte64Xy4bdJe7lj
 W8c804j0rf1+SL2P71OBp/IsF5lD1OVRk081rH4IMDwRtTOtMiYnUj0vFcjpgnWTb049
 03bwG9iYvOThtsZt3W6EqN9Anm4Eut+EcBVBuuwjgwM693KYtbugrYjAM24oiKpIfBhG
 zG93kDML0Y1s1OCA5Mk3+5FZQtX4Mt7vDFORP2pThHSS5RoWEZgH9gY6tpWKan2Pamkf
 Oxlmi7yX2k4Wnsv78ASSDDSrsddcpYmRPtsiRZY+iJ2UICue4djI92kmpDLDODcWPJ9s
 1gZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829112; x=1798433912;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EnCTDaRKJyeQC0dopR/UH89L3mNV6SrMrJgKfVU56rU=;
 b=IrVspBfd9TB30tGZvaFedk1n1DSHxWrJDePMnkO5NqrmKqIeYBnrsRii2AJg+1vdeN
 Rc8UolceHrRKoVujqJA2V4ZUedvk8YCW+h5h6pdSfNmYbGq8lefeCCYobAaS9WZRd0Dw
 ju0anVMQRR5wlA57V4GR/Ak4eYU3iQzB2QQBZQCveZgMARRpz5kRD3ju+vFfs9V9mO8p
 FtuKzLDytH2nklC7jjH3tFzsc/ja6Phu2ZAscMnPSt7xoyA+eWnF5hPGnrVkJpMXWsfc
 cBpJT27rh4XLB8X1sbszIYpnkVfOoBlpzK4XHku8UZofi9Nu65Q13GbDuQ3NOE8ShWf3
 W4Yg==
X-Gm-Message-State: AB4q+uEZ8o2rfFUy8/xTloY9ErhfyMX8Q95owuAgNt5vCyIhCJeXraZI
 q0lNBK+Gq2nQgWWv5IYJkkeKMUOvBYcncLyxhLpnDuzsbVoiyhN9gFz0tcdbp3zkjYxxOjvEmu0
 92kRFXKk=
X-Gm-Gg: AZFdTZdCAg9PTMpXqGKxyPuHBk/flYsX0qXxlbiOL4ClhAJUs/ygrB4AGXTsh3mu/GT
 bfY8rFkGdgUscKfEpiOyYVi2BF7cZRzZBfMxG8oyOAPae1/qGEk3jBy6Kk9eFlqBfsw05CE9HEi
 WJe6isgib6QuGBlXmMtnTuwDOkdfTUbXSbP2Khgixwnl5t/jsyXdwccTiMlC0SA6I0SQANUby61
 xCqa2Syot1os1kzZO/k1DER9u30qcvHOi4j2ZIfxD/Q3m/Rz+mrd9k5Tt3ttSeH/6hLEndeLWJU
 kpuwLtpyg8JBW80vxGgPDBnGarqnVhugKeaMCdDiHcCDgX9SF/7WAkTuUZhrxZO+fUiq+lrXiyh
 4fwuiN+ljYz3z7jnr04AGdZvemUg0OBUIvK8rzUoxRgUvo5J1RA5eAcL4U19xz5b/hMND/oZAbh
 J1Vx9dU96B17+1pWX3FKWkqR/vgIc/pAnCEM9rMy+tas4s1mvDUPJobwRYw+Wu2uJNs1xdUJWYc
 BDJbRBrt18QEExQ6JzQRiGVEJEq3WDaVH6uUhtu+3IrVf0b1hbmUI1Wav2nof+drPOo6/dRCfcC
 guC0im7bypxgZf/MUYDHafhCHCk1jQVYkd/odbWC4lK3dNMeJqOqGdg7mIE43LLvX8UB6FXP
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id
 5a478bee46e88-38a9a38f3c2mr9296884eec.20.1797829112006; 
 Sun, 20 Dec 2026 20:58:32 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:31 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PULL 03/16] target/alpha: Report the FEN fault at the faulting
 instruction
Date: Mon, 21 Dec 2026 15:58:04 +1100
Message-ID: <20261221045817.3069207-4-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Showta Ishizaki <zakinko@snowrabbit.org>

A floating-point disabled trap is a fault, and the PC saved for it must
be that of the instruction that caused it, so that the instruction is
executed again once the OS has enabled the FPU (Alpha Architecture
Reference Manual, 4th ed., 19.4.2).  raise_fen used gen_excp(), which
saves the address of the next instruction, as is right for OPCDEC.

NetBSD loads the FPU state lazily on a FEN fault, so the first
floating-point instruction after a context switch was skipped.  Under
-smp 4, sshd now and then failed to start, rejecting LoginGraceTime in
sshd_config as an invalid time value, and FP results in user programs
were wrong.

Fixes: 9d14a0428012 ("target/alpha: Honor the FEN bit")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261209051038.E97B4C92FC@bambi.snowrabbit.org>
---
 target/alpha/translate.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/target/alpha/translate.c b/target/alpha/translate.c
index 6f18b8d1af..6b014ebf8e 100644
--- a/target/alpha/translate.c
+++ b/target/alpha/translate.c
@@ -2824,7 +2824,13 @@ static DisasJumpType translate_one(DisasContext *ctx, uint32_t insn)
         ret = gen_invalid(ctx);
         break;
     raise_fen:
-        ret = gen_excp(ctx, EXCP_FEN, 0);
+        /*
+         * FEN is a fault: the saved PC is that of the faulting insn,
+         * so that it is re-executed once the OS has enabled the FPU.
+         */
+        gen_pc_disp(ctx, cpu_pc, -4);
+        gen_excp_1(EXCP_FEN, 0);
+        ret = DISAS_NORETURN;
         break;
     }
 
-- 
2.53.0


