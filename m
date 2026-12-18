Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20904606A688
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wQj9fjv3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVb-00017E-4J; Fri, 18 Dec 2026 11:08:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVK-00012q-OZ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:24 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVE-0002ID-RX
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:20 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so16213665e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610093; x=1798214893; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pxMnMW9WxaLi/P8U2gP8GxpUrSQQEdnGpP8KjxynWPs=;
 b=wQj9fjv3u2zjdBBo4pBFqhNacnDII8FXQA0JWpeGGtaO8SLCQDfwOfeJFePhpt5qFw
 IMj/unShWmUc9Nwq9Om40oeWtStzFCxU1CT16/DhTkpyTDaAaHYVLsAhCfU/Zph6frqW
 pBjwJAJIC5+n3rHFMAKkNviKErcwT3OVkzEk+KJ2cj2Rswmt5WLif45oC5jlQNoZp8Tu
 7yLhKJ2eg62AQ6C3o988g63ABgIxy4oOiCKpLlFtfPdlW+cVFqn/dv7cSySnQ88PB+At
 0s70wiTeVNBmeiiptBp6Jl9+beTTLlYEHyGo8KHkXQRivLqnIJWRGj+s2GEETw9Ek7sl
 ZtoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610093; x=1798214893;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pxMnMW9WxaLi/P8U2gP8GxpUrSQQEdnGpP8KjxynWPs=;
 b=L9oFV1jwf5GxVdRH0EQz3cmYOcbZUQ6VRhCf3Arf2kxWtYc36t8T928C2VbkG9uDzn
 yyH1igOSpiVf+h6WmDejP0u7z6Kt6km3OZZvZF3X3QshPehZ26pg7Fv2ygnHeQSe0Z5G
 7eRx0ztdCslF9lcRv1K4fU+LbLchWktqhZg3TrsdKmhyGMuD8FTl4ddpJ/LUuHMijiFS
 NQQ76psGjvqN6hbOdNeVXu68ScA/hz7wIjwpVgbLThuQbBetqmRz05j5MmqiLc5JhV+N
 HZGO5HhmcPr+zBIoo2VPt+jmRpxFe9P+lKXIWfPTCRLenHuDJublPn7fy5li/hHWmOdw
 /IaA==
X-Gm-Message-State: AB4q+uFSGFH28/QSYSVWsRRBdtHXLy6+gquFmseCn7XcXus4H3WwRwn1
 Cwnk/BYHwJ5o1A5ZsC/I81lm4TQ0z7FZL2vRDp6kYVQMpRWXSZEce6wH2ykd0NKa0KgWhRfTLeF
 OMMt5kwA=
X-Gm-Gg: AZFdTZcAfyZvjH42l2vZau2garMyPn70oCzt8rYOobb1KQdQJGLGHeNpGzMEjcoLDpz
 tt3+Xu1ZTB5GLsUb4mXsFgGWf/q0nJ220hL1bxXOf8PGkHOY5wHpBLWnWmZ7oZ+FsGWU9B/t4ea
 4Rz9EwW5Tl/gEbzdB5yzTztz44QfV344fmSVWBUaCcVSOA6qZTfk2M7heeAcUqQEiS6LWbV2WBG
 bbFs5ygSreIFnrZEtW3EMqUcrQZZ9qcrdmMINhXMRTHty1NZn80r1M6uZmn89rMeP7DL4498Z5F
 jJpnFIyL/eFdRw4Gyu3C5vfWijO4Aop/sngEfAn+C8axLg9jPirBsAaAFyUu9TzHUrrPh+ueGHk
 Tqa7Z5CLQIQ7svEJUK5/XanwnG9/wp2UKY49M8vAbyq5RcHWzxX8jPZF3zrajlaR5f+k4jtVD5x
 zz54DLLUizanRKhg19eXb78xX0FgeGw/xM8prJnKTU2crhaGfm2EXdbBHmUr78dausX9B+rsiFr
 JTr/G6qyHsCUvRdQAKMygMTYYLuil1sJqVCjfRNy4foFtlashsnvCV2xotIpFDoIVWSHfyHEPy2
 GSyc8Uaj3WvBIFpmZcNXxYg/aNvFdRkO8lJ95/YK8EHGy17PIE3TTF9O6Oibt7mEjgzjQ6BW860
 cIRdESBJI0o1R6F4LqNBoljxiRt9T/8xKpUmUJCw/fcunGgKeygOY5AQKnb3hC4SIhMTui5kWXB
 cT
X-Received: by 2002:a05:600c:4690:b0:4bb:a602:6c8b with SMTP id
 5b1f17b1804b1-4bd9e0bba4bmr109865005e9.14.1797610093518; 
 Fri, 18 Dec 2026 08:08:13 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.12
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:12 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 37/42] target/arm: Avoid 32-bit shift overflow in
 tlbi_aa64_get_range()
Date: Fri, 18 Dec 2026 16:07:31 +0000
Message-ID: <20261218160736.656188-38-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x332.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xudong Zhang <boxzxd@gmail.com>

In tlbi_aa64_get_range(), num, exponent, and page_shift are all
32-bit unsigned ints, so:

    ret.length = (num + 1) << (exponent + page_shift);

performs the shift in 32-bit arithmetic before widening to uint64_t.
With FEAT_TLBIRANGE, num is in [0, 31], scale is in [0, 3]
(exponent = 5 * scale + 1 in {1, 6, 11, 16}), and page_shift is in
{12, 14, 16}:

- For 4 KiB granule (page_shift = 12) and scale = 3 (exponent = 16),
  num = 15 yields 16U << 28 which wraps modulo 2^32 to 0 instead of
  4 GiB (and any num >= 15 truncates).
- For 16 KiB granule (page_shift = 14) and scale = 3 (exponent = 16),
  any num >= 3 overflows 32 bits.
- For 64 KiB granule (page_shift = 16), scale = 2 with num = 31 wraps
  32U << 27 to 0, and scale = 3 shifts a 32-bit unsigned int by 32,
  which is undefined behavior in C.

Cast (num + 1) to uint64_t so the shift is evaluated in 64-bit
arithmetic (maximum shift count 32, maximum length 32 << 32 = 128 GiB).

Cc: qemu-stable@nongnu.org
Fixes: ab1cdb47bf89 ("target/arm: Introduce tlbi_aa64_get_range")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5101
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261217163242.393469-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/tlb-insns.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index 1291a278d7b..2966dd303b7 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -865,7 +865,7 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env, ARMMMUIdx mmuidx,
     scale = extract64(value, 44, 2);
     exponent = (5 * scale) + 1;
 
-    ret.length = (num + 1) << (exponent + page_shift);
+    ret.length = (uint64_t)(num + 1) << (exponent + page_shift);
 
     if (param.select) {
         ret.base = sextract64(value, 0, 37);
-- 
2.43.0


