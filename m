Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FE6606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TdBk+eXZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYM44-0004p7-2O; Tue, 01 Dec 2026 06:30:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3t-0004YF-0S
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:17 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3n-0000MT-89
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:16 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso82771715e9.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124610; x=1796729410; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=36AaKjwnpTdPPDc6YyUzP1ooeT3Kfc3emEHE0paZdno=;
 b=TdBk+eXZxhBcCBoF45TUIOxwjhSyAp0yt7nQeicryFq+h51/z67NIh/haGOhjmCRpK
 wwxzl+l4NfAXVM7UZXYLinnEfjZz1nyeER0lNgZy+UUNCx56F6ldOPPNZSSsJR5QNBcT
 4cpspE8x8faa0ItqE7D9gcaSh1VV5rA97JfHfq9EWV8yrBkVdtahNm+s0LAjzMnLnnuS
 XPt3AXhkDslqjoZZCtcElwMo98f6HlLK8yLYfl49ZL1yyoKoxw93OYdgtFdGman8yGvC
 aGS1o6B2eh8EMuCYYWwXwIuZE8GwgsjN964X4Dhqe+HW5DtJZn3tLsOm+CTPSDu9/Ffm
 qHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124610; x=1796729410;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=36AaKjwnpTdPPDc6YyUzP1ooeT3Kfc3emEHE0paZdno=;
 b=goVTFWoIPKoTG168/nYESI4rr6c1YU7I48kdTuGDVGqefvpopBVVivT/1CaZmfM7/J
 rf8rL23qugihIObji4dqwTRzd9s/VNFPJptFm1CusEqoGJvIxO1Yk2WXdRpEkp5/YDCY
 /3mXcaP367VBNQUusk3/2Mbs1TrIP0iJgkRQ+g9KbRJqUvDpsd00nX7u5y6CJO537KGF
 X6hwC4WzS73dElejtFAxmkq+r18HuRnJsfkVJkjf0vp72Rd/By7JipS0GmGQKunkxT+K
 6c/gxrz/ZMQHFBz7caKdZCJoQan/53yVl8ZfV/J+mV8d4Z+sRbuLs8PIomoZg7YLLSbZ
 HBlw==
X-Gm-Message-State: APuU4Z9/MPIZIPsiPkk3S0xw0EqWgIH+msBkACvfZTZF+XkDxeav1ryd
 6z9JfBDUMGzASWgu7LuHk++xFBUSZsbI8k3NqGM7MVESa0reSxlOIPbV6xmmPB5zuZA=
X-Gm-Gg: AZFdTZcPEGck07PdFuPTjl7BbS7hglNp889Y3UM7ywAyPO9jKIErzPPj1Q8IxtZZ1Xp
 IieSba/m91m2+seeXiGWJ7tc7UembwE5/s8UYUAuea6lGQvZXIuzd3kikd5gVwYdSLHWiQedzI/
 ZmL7boAMqS0mK+NL904QL2yIky4I2AqrKA6SL/wFOu4PqbMRIXTPdO1VZNM/t3IiPBCv64pNTo3
 gLByEYUlC+nUwKXprD860aYg9s286tB0uUPMaMpWHZfwi1phkUhqobUEmryIF0wDV22BhKeoclc
 iDGGyKEo78lhmhfjpL9TcPeBd7nIYSt7NNF0+ExueEM+ILIKda/D8aC3/6odbtjGqtJd5e7+bqV
 2Cpz6H1GAMbeTjn2FbYxY3zt0TLITH4tKPknwHxxN3BYsE4Wu3AQjSuNeLjZrdhH2mTgtHN/Awo
 A7PIcBQYE+GLW6/KlfCLcNmCGAmhhuUktPPzYWIafc5dHEmBuEacFSHa34tFudUUANwd9zHjXHB
 5gId3P58gxbE7TZJgE9u72coILAkNBViWY1/oMY8rxImK/i0vJBO121hiol/1I+2MiiWPJ2/kNS
 bOYGW2s+tQ00++0MUIxbJ6+zW+bI
X-Received: by 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id
 5b1f17b1804b1-4bb8881f47emr755582225e9.25.1796124609602; 
 Tue, 01 Dec 2026 03:30:09 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853ca452sm957893795e9.15.2026.12.01.03.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:30:07 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id EED695FA8F;
 Tue, 01 Dec 2026 11:30:05 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
Subject: [PATCH v2 4/6] fpu/softfloat: gate hardfloat on working fmaf
Date: Tue,  1 Dec 2026 11:30:02 +0000
Message-ID: <20261201113005.394788-5-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113005.394788-1-alex.bennee@linaro.org>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We already had a test against fma to catch broken glibc's but
apparently there are mingw64 cases that are broken for fmaf on
Windows. Add a test to softfloat_init so we can disable if we detect
the brokenness.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5023
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 fpu/softfloat.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fpu/softfloat.c b/fpu/softfloat.c
index bc244a44ffb..4531de5e6cf 100644
--- a/fpu/softfloat.c
+++ b/fpu/softfloat.c
@@ -5161,4 +5161,14 @@ static void __attribute__((constructor)) softfloat_init(void)
     if (ur.s != 0x0020000000000001ULL) {
         force_soft_fma = true;
     }
+
+    /*
+     * Test that the host's fmaf is not obviously broken. For example,
+     * mingw-w64 can perform an incorrect fmaf on certain hosts; see
+     *   https://gitlab.com/qemu-project/qemu/-/issues/5023
+     *   https://sourceforge.net/p/mingw-w64/bugs/848/
+     */
+    if (fmaf(FLT_MAX, 2.0f, -FLT_MAX) != FLT_MAX) {
+        force_soft_fma = true;
+    }
 }
-- 
2.47.3


