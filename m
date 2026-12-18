Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C872606A334
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nUSVAKPF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWA-0002rN-1I; Fri, 18 Dec 2026 11:09:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUs-0000tg-9L
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:58 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUo-0000Jq-Eq
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:53 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bc36889656so13983725e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610069; x=1798214869; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=53d9aP1KCQ/rZIUvF1UG/FQq1LMX3UTANxQps5wMXek=;
 b=nUSVAKPFVgu1dY6fLDw3iGrRONrzHA+qbF1l/uNvTCpvi2Ib9i9ifTZn6RYYSo146P
 f33wjR4Jtjfq8Lsj/6a82MZ89RgJWlKDeWUJRMxOMq3KSfU6rYLaC8N1u6u1DEmdEzJY
 DtRbHmMY2TBeu9zb7jjr+SXuycY7OfdMuyXHO2sRJC7T8VklaopmWdmoEhB8MEGq6r6s
 tmjEe7We12uMqRRfILwPegL/wCMzZRQfGXvXb5TRwOowfZAvZYrBGQIa5TPRLn6jeHkF
 jEJmWOD+4WoyuVLWodO/FJjZPqLwlBYF3mBF3C9iJr6ICPZSj83aM5qUDMjTrFYOAqy7
 A8Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610069; x=1798214869;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=53d9aP1KCQ/rZIUvF1UG/FQq1LMX3UTANxQps5wMXek=;
 b=Tv2xEtb5SxFDiityy6SA3GEfcaEfOlpu0iYTiS154nXUFSXXNvDUi9hzjOx/kMS6NK
 U3aYrwWdbJhtzPOArWGTzi8h2c3PC5g0QsDqw8erDuBWQ2LOk+nkPq/BadJng1scRW4y
 IzQm7CuwU3IT9kNeu/HOSOY78/xSlq8AJu/vs8oa0iNsX/zkU9L0KWGPAn3ognK8feeg
 S/mvM3Bv2EHvqskMrQrkBy7Vuu2pvNLApbOet5LQsJowzt9wjN1btgEoGe8l7OOWtANF
 Zcsq61eBN6WJEqX1ll83GuUQgAu99CQa4a8KSB96YPm9URnnHNhmRTRVDXB4u+yfq16A
 OPIA==
X-Gm-Message-State: AB4q+uH4psevx0otsuPeE037z9fu+PcqP04g+x8vI0klbOOtQM8jUE8X
 p3/o3OFlKapoiucZ2tntY/XUqGLIM8jXzwsYZGimdHG99+gj/GhYHOYN5kJrZxZ0OTw8rs8o9Bc
 pG36kBIA=
X-Gm-Gg: AZFdTZf4uZtScorI7uZg4BhWZm+BkUIzb3ygIQwAFy0PhdA61tvrsq9iTr3jS9E/lLa
 8ficjc9GeS4JDnG2EO4qg0uo2ks8RT8YzmTUTjPAGx2SOjx49Uy6vUyA9ZOsTTQt968kEGbJchJ
 3HEuxIDFosVbDnYzV88TRKtNzHX8Pp0D9PK26xI88b8O0BnhbNxNsUKhy4C/xsRKy8edWYtaklN
 oCPj4QsaLUt9uc1n6oIHvYEnpQYhl4tweFMoIY437g1Apy1edxnCpWEfyBzexKPRjYVkOsrML93
 BAXqnql/xUTObeWC6+nFZj3BFa2I/YIlt7mdabzhc3s+pkkc4VjWeDv2cKeoC2t2dwMkiZOTfNU
 xN4Yt7Es9hcHG10Gw9k4choBAek4ptTIpwXq9j+RBPo5W41iKoTRlLEzBPjmlLJ2WB/Y7/Xueu1
 MAGBCIvrmpjrRgdp7NCl1zlNwxYKYR5gtMRBa4g/YFMu5LRfQP6dD4blQ1Q6eyfxVtOT7hKGP99
 X+zCQ0oFIgnCzNRJHrCGC/rR7Fain0Tqn4X1VNIQiBmyO1fMymAeghfGjvf72lLhnlPAcmS/Jpf
 gxdilo9ddMdkYsyHeLCT4cl2fPb8Le7dye7oOEtlMFNMdJ2mCzEqJIGggxxkTcBUK/AWB0RzAUr
 1wwmcVi/0R1c6F9Qm2eggF8JftxMDLCsVyX/lO1qASLMJbG78HVck2oA=
X-Received: by 2002:a05:600c:3107:b0:4bd:971f:b858 with SMTP id
 5b1f17b1804b1-4bd9e0dd1a2mr108329115e9.26.1797610068986; 
 Fri, 18 Dec 2026 08:07:48 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.48
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:48 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 12/42] target/arm: Make FMAXP,
 FMINP UNDEF when SVE2 is not implemented
Date: Fri, 18 Dec 2026 16:07:06 +0000
Message-ID: <20261218160736.656188-13-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x334.google.com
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

From: Solomon Tan <root@wjsota.com>

According to the Arm A-profile A64 Instruction Set Architecture,
the SVE2 FMAXP and FMINP instructions should be decoded as UNDEF if
neither FEAT_SVE2 nor FEAT_SME is implemented.

The feature test for these two became aa64_sme_or_sve when
DO_ZPZZ_AH_FP was removed. FADDP, FMAXNMP and FMINNMP next to them
still use aa64_sme_or_sve2.

Fixes: cc80ed3524824 ("target/arm: Remove DO_ZPZZ_AH_FP from translate-sme.c")
Signed-off-by: Solomon Tan <root@wjsota.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Message-id: 20261207173529.4422-1-root@wjsota.com
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/translate-sve.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/translate-sve.c b/target/arm/tcg/translate-sve.c
index 10375577b1e..4dc2bbed0a9 100644
--- a/target/arm/tcg/translate-sve.c
+++ b/target/arm/tcg/translate-sve.c
@@ -8158,7 +8158,7 @@ static gen_helper_gvec_4_ptr * const sve_fmaxp_zpzz_fns[4][2] = {
     { gen_helper_sve2_fmaxp_zpzz_s, gen_helper_sve2_ah_fmaxp_zpzz_s },
     { gen_helper_sve2_fmaxp_zpzz_d, gen_helper_sve2_ah_fmaxp_zpzz_d },
 };
-TRANS_FEAT(FMAXP, aa64_sme_or_sve, gen_gvec_fpst_arg_zpzz,
+TRANS_FEAT(FMAXP, aa64_sme_or_sve2, gen_gvec_fpst_arg_zpzz,
            sve_fmaxp_zpzz_fns[a->esz][s->fpcr_ah], a)
 
 static gen_helper_gvec_4_ptr * const sve_fminp_zpzz_fns[4][2] = {
@@ -8167,7 +8167,7 @@ static gen_helper_gvec_4_ptr * const sve_fminp_zpzz_fns[4][2] = {
     { gen_helper_sve2_fminp_zpzz_s, gen_helper_sve2_ah_fminp_zpzz_s },
     { gen_helper_sve2_fminp_zpzz_d, gen_helper_sve2_ah_fminp_zpzz_d },
 };
-TRANS_FEAT(FMINP, aa64_sme_or_sve, gen_gvec_fpst_arg_zpzz,
+TRANS_FEAT(FMINP, aa64_sme_or_sve2, gen_gvec_fpst_arg_zpzz,
            sve_fminp_zpzz_fns[a->esz][s->fpcr_ah], a)
 
 static bool do_fmmla(DisasContext *s, arg_rrrr_esz *a,
-- 
2.43.0


