Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3A1606A68E
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GX1kUUTl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdYn-0001E2-Km; Thu, 10 Dec 2026 07:47:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXD-0000Wf-0P
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:18 -0500
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX5-0001Gu-An
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:02 -0500
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fffso2761680a12.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906757; x=1797511557; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s3xIl489RQV+L+WkDevhaNMyEknnXT8SRBrOUkd9SiI=;
 b=GX1kUUTlQn5U8ctFLB3pPvrlR7GECWNXXeombXTE8JCM0c5oNk6ahLSwDBHb3e18o6
 REjGa7N6SG6gTftd+mYtzw2svfVAi8P0Rf2BXFiKbDnLMOL1UCItnrnGINNuk/Z1T4j1
 T65YoDNVtgr0r64YLNXEY9uZNekqLUXyc6o/qOCugvCdPM/yAW8C55izI7w2fIYnMfYz
 DBzwFBfEok8bS5gwaS1+y68iuRGCZtghEP6n0KdFUl4dtc2Om+ffovX5Ke/7gfUFuaeI
 LH2RvCQzH0zNKzBRXfZQVbSWHXYPV+dUORy1e9I1ReUzCPpWoWdVTDSLT2/TtBfYlUYz
 jMxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906757; x=1797511557;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=s3xIl489RQV+L+WkDevhaNMyEknnXT8SRBrOUkd9SiI=;
 b=2dE4Syh4EvVUv9T9LOsVfKmtSa9agPhofhc+MKnYAQlCHyQEPl6pCuvC0VXH5REYBc
 cNXszZqR3tuc/Rzuq1te3KGNtTOXQidbimtSqI0ghhv/4Ye8QC8VksE5QSkzbLwNMOaH
 0tGe5DjFLizMkxi286jo+0qmlWsfcv7laaBPfjk5gF3JxqO+vVPvrWAReHCkC+F+JYbD
 /JvO3XoM0YkNtVJ6U0wCbdm97kRRq+c8IRHdd3kUmQS8TedQB+KsrJwRXPfQGrkuFYiE
 nzE3mTmUNOaDYuIlCh+SBMqWea0hFK9xDvP6EdKt1ppg9/dD43qW7gM2yqpwsQTN2qOW
 oOxQ==
X-Gm-Message-State: AB4q+uEBN/vbLc6LPcOV7BOQ+DAElKUihpMYcQN0JyWwNSPjWh6BRoHf
 C2gLfEh9/KUePCkLEuSUPaRE6EBZ50THhjTdlYZVsQL/IX7oijIaoaT7TSRoAs/dovQCweAGrxP
 1+JN0SQc=
X-Gm-Gg: AZFdTZffsqxJ1onr0bR/r/FrT3bdU3kqGpS9Y4wV7KAEpg+Hb0ed4MONsP1E1k9socq
 kNl5J/j+49spbgaItMMCQoBGu5lWrH3SjlXAHQN/c0eawZbPc7KHBSYgy/RDUmNDyO3Nic++QVX
 tpxK0y0x23GosayXJmE5Ik5We55nfjOeWrtaVftjG9yK/s+eBd3/0dnUnqrU9hiAB5PI7Y1zubp
 qt5+jjFQjwjiSCLtWVCpMrS8JVHKJARyEKk18Eby/uuhTjMGMGKwpf2y8ko+S936Quxt8oA7ASd
 NyepIKKLFchVEvsneoB43bMDI3aIHrszRXnQD0lBjSesX6HueuZPd9zIdR3Z0JBFDiPn2zWqUKy
 tF/wSCZ668hdg6Sth7dF7CKmj8Je+mTpzZgC7kIDtpFLHT7Mc/4lE5AxaEp2s/crtyHS69gFKur
 vMEOS5cKlkStODEIEhkZnKoeHrpHAJorx+J2RzIwcn42KJaMwEhU1eoe7n38cPPe1hJtjkR+7lj
 kHOZkTav4V8aVspx029rr97sogd5L1Wp4dI2VTyUg7P/ZSK6rqxS7D+beh/jpVwWNswtnasSDZe
 ch1y5SLDgigK2dP7plVI8u7aNfOM6rsenlOTcDlnZk2CCD306v0tIVmuHzhf4vlA0vsDUoIQbtT
 NBzxy6/10RLEBRkBUe9Njm34VyhfCRBJ4BDf1cAKySwBC
X-Received: by 2002:aa7:d595:0:b0:6bc:6dae:9b6f with SMTP id
 4fb4d7f45d1cf-6be65fc0511mr2895969a12.42.1796906757210; 
 Thu, 10 Dec 2026 04:45:57 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.56
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:56 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 06/10] target/arm: aarch32: add tbflags_invalid
Date: Thu, 10 Dec 2026 13:45:41 +0100
Message-ID: <20261210124545.79727-7-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52b.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
index b16f12518a..aa1723d350 100644
--- a/target/arm/tcg/translate.c
+++ b/target/arm/tcg/translate.c
@@ -374,6 +374,8 @@ static void gen_rebuild_hflags(DisasContext *s, bool new_el)
             gen_helper_rebuild_hflags_a32(tcg_env, tcg_el);
         }
     }
+
+    s->tbflags_invalid = true;
 }
 
 void gen_exception_internal(int excp)
@@ -1336,7 +1338,8 @@ static void gen_goto_ptr(void)
  */
 static void gen_goto_tb(DisasContext *s, unsigned tb_slot_idx, int64_t diff)
 {
-    if (translator_use_goto_tb(&s->base, s->pc_curr + diff)) {
+    if (!s->tbflags_invalid
+            && translator_use_goto_tb(&s->base, s->pc_curr + diff)) {
         /*
          * For pcrel, the pc must always be up-to-date on entry to
          * the linked TB, so that it can use simple additions for all
-- 
2.54.0 (Apple Git-157)


