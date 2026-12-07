Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B69606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CVIRTQvR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaavE-0000lh-9g; Mon, 07 Dec 2026 10:46:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaav0-0000hU-B7
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:22 -0500
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000bY-NN
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:22 -0500
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c52640e8b95so448659666b.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658378; x=1797263178; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RpchVY5NF/8NqBZPF8AS+k5Kj6/JdJLAjpiS4B/YrdU=;
 b=CVIRTQvRNTxZk0w/wP82Hq34zRpTBdPshfJvPEeF+K3Gp8wdbg8W2c33azMCDCZFUi
 nSRtCEIKGqGI1fPGs650toB+JgQL4MJXFBvxZ8+XAYlY+1IcE88N0WmmUxRHLbTzITD7
 djfLpjVnpdwQf6DOF9rt5GoAnZwEEpwf+KFIo80CB/32vBRIwJ0O4xgpxLfdEj7MTXwB
 9mPKlY4Czx5yNTN+N6VY7GuydIjZjgSAoTmxRqIb4gj3QUyuI8QCHL6AlH+Tu766iN2q
 lUIRq5+mVqZ/IRsvsixZiFioZykHFvyuV+WI/cwe2OhDgz1IipZS5+xRUjQplnRs9yIj
 MkGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658378; x=1797263178;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RpchVY5NF/8NqBZPF8AS+k5Kj6/JdJLAjpiS4B/YrdU=;
 b=lSCavMeQ5sLViHfJaXg3Hrio+LDBlIO+8XPAV+vPJc5hmZlCGM6d1X4W1Sz2kOKx4S
 sXTfWJK50O+9Bd4O75hNgjq5xvA0XJNI/cu9fFzzdBlXBrxSyBgK1b73ECly8RNY4+gP
 Zv/O3jOatHmwJ/ZcOoPxucaLZmMFVJTr3ClTM0VngoBLoyzUKD0Ng66jhgHNsfR5Qmqj
 tkiDfZQC57NWSgQYciGNZMiE3oSRQdPbX6LtNQvEQJ5GavYZw4p7uqg8zs2SmPZ+Q/gu
 NGrtBnZ1HdZ3ljMu4xt33eEb4yM6UMV0TX69iXdP2aP9zJ4MoBLiY2++fRcKQh5+Q8Do
 Rj0g==
X-Gm-Message-State: APuU4Z9TVEcN3XxR4FaYNFI/TVV85KB6/qY5wNdzY/Dic7QrpItTVnnz
 bmRPsk6LCjXbebYX5y+4qSYEi+Mh8Hscx/uhYBd8xpBSs7+hIlrhEsDU9IGQaaGKwLDm2moNt7E
 XdrBNw0I=
X-Gm-Gg: AZFdTZenpea1PXT/s8Fabs92IRQ8hOo+IlZE4g9sqe9KslHxNUrUmWjO2t4+9ph35gj
 1gu6Nkj5iajEMTQAG1Fjo2BICU1vzTH9oEF2Xcmbt2G9dfCTJNPAKGKSGYXZ3E7Ma9zNuOMg8m5
 5kLnkJf9YU3dTBaZUglabrwyWajcYRHs0tUxKquabHU6Whob6h9gxxcua/lMhbJUFLLjHnTMSx2
 IVnOSmJFKRs3s2nComXX1cV7F0SYjCWaMME8VVQXMT3cpLgBa2XFZP0vlk1O8GRR8RT/a7dodCz
 jDoVN6jYSWyWY1rK2KFXhnMa6fD0l5/BpWYdrqWJpnTqED4PvCuuWe9kiqVWLCvvKu5itgIu/Wu
 AsOri8oByo0Ksn7P5zQFqu76U8QkxPjpb8J96QFAsOlnR5OAlrv166HHUNGQLQ4XQkYbefjOfUA
 fjBOCS0HJHBjtG6cs48YQhJF42/qMIjP+qbV7+dqoPPNTmpWGEpj+tAvD4hL3cncZxyWoc2BUfT
 CvCA9Jzk3X2x9opaRevhvlmiQdMD07BSP9pGb2iBRCoowPCBRgfWmz0MO7AIdkbOfB/EecBfNNN
 CvU+v47c7WS8nXPdKM7vGBvbaEtBuO2uDb686BxW279c+wewQ21iWZP5I5Gy0sMYZW30+Ru7pmp
 A9SZ36okdQJh1grtroiYc1xTt/fdlosvAJeZDKWFmuyHI
X-Received: by 2002:a17:906:d555:b0:c46:d493:501a with SMTP id
 a640c23a62f3a-c52621f7019mr676893066b.22.1796658377803; 
 Mon, 07 Dec 2026 07:46:17 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.17
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:17 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 09/10] target/arm: translate-a64: don't use goto tb when
 tbflags_invalid
Date: Mon,  7 Dec 2026 16:46:06 +0100
Message-ID: <20261207154607.18329-10-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x62b.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When tbflags are invalid, avoid using goto_tb.

This is for FEAT_BTIE.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 624b12c786..b167637440 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -544,6 +544,9 @@ static inline bool use_goto_tb(DisasContext *s, uint64_t dest)
     if (s->ss_active) {
         return false;
     }
+    if (s->tbflags_invalid) {
+        return false;
+    }
     return translator_use_goto_tb(&s->base, dest);
 }
 
-- 
2.54.0 (Apple Git-157)


