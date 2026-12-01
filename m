Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E33B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Y3pTPZFO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQJD-0007wu-6O; Tue, 01 Dec 2026 11:02:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIj-0007QL-A7
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:56 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIf-00014h-Cr
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:52 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so104373255ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140907; x=1796745707; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oBE82k2U85T3owKBlgA28FXwkbSJSQQ9F/Ov6RUICSc=;
 b=Y3pTPZFOFN5XcCUigfknmwxJba0aqARsyJfILRYQCK73aZdfm7TMSrcCnkN90HteNY
 V1ZgoH/fx6WbGGs6ZLj8Yph11C4aI8O+M+Ce9tiCCl1eMfVuN2XYZbw8BTMfGbPJzzkK
 ellvlWPYyJWE4VkFVru/DjRFC/s0n4BU3sRr+UMv0NLi66mq8WGTRjjnh5OJTE1OJiW8
 CRDcCWcVJgYlAA85n7Q9ymMb1FZbMjfOyEBIf5iatTUKiLh0w4qEZZMgJ4mJYDl/F044
 4fu9R6BeUH7SxCIaOBE+7ggeZaiYMkN6ViT8qGc/pRnBVv78DOhzpfaXb9G6cbHCyRWV
 kPnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140907; x=1796745707;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oBE82k2U85T3owKBlgA28FXwkbSJSQQ9F/Ov6RUICSc=;
 b=ie2GVd7hsGEo8ICpv1+kDQHK7HyWKTu8LU/+LrkflwxJ6tVCyENrGSL51OnnUxgAzO
 9EnWim9p/hmXk1NEvB0NuEYT774obeKFCjSMx55Ua5aOxaSY1s641Qs0Cvy4A6jn+DaA
 hcU51nvD6aIhJRYLVJ8PTJCyhWua/UMVUkUbMNYGd1glcb+VTlzR4rowJGidbszPckTH
 eym58WW5JWRsVq5fUtchVqhJeBKSeY2dVKhgdt0mm7+hFb6qIwzlEiT4+D05hIhcO4g7
 oLV96nxzFdbD6Z0baCMsoSD4gs8yEU6hTlENc6uBpxzahtW9omcsmvcUFVy6VOFU1I4x
 qzsA==
X-Gm-Message-State: APuU4Z9hGZDRQz9FjO4JE2tH2XNDkip8jBBtjqzwvnM2gYTA0rqU0qFy
 HvGG6WRCcizX45aC+ueoJH5aREo8cnOfYqpHpx63uiFVOsNtZJ41fVmmGdFFAqkCQARhpyPg8HF
 ZK09rJCoNvhACJCLENeMcxPq5Fpp+nlwUZAiYX/m0pd0uUVAdoGrAVI41fHoRc2lGrtDETIjVLu
 ygcKwxkzcyYc+T8XCn0m7zAGnHNk4MjCLt4yIyP4Y=
X-Gm-Gg: AZFdTZcMLmKkd8Eptv6ppoMSwzFIcaibqH8SdxvBgtpTL2aDOIz45Lc0PsI1cvp7jxU
 a4d1NBzaHejQkPNvy1oyj2hxWhzPsp7jTLlf3qgBjNT2A0G1e9sMUGFLJ8bxbQmiquqqupDbGZB
 g3Sz/ijJOAEyo7bRxskM8LdIfiZLi6HkmTu5H9ddzaD4Bo1VvhlzNSWx2dRGOReLOzG9AxFEMUP
 uCjfS5iORFUY5gdbAe0wDbeONE8rmja7Wxw77QZQalIDvWIRMibyF9x5iPZRgM1T8z5b5dRUFPZ
 O3jptfmqpvwdU0gTpsIMuK7539HosewQtlY5ehsD88jHLV/VjVzby1CraF189OTiYVkpIUO+gvZ
 liU16k5dyehl/MTTD5D9IMhbV20kOdSgSk0vv1dKcwRk8OPQvC07zwDROi8ZJ31DCYZWsDLvCmP
 DtLGPikuepI03CNZE2KKcyEhQUffG4KOKg62LPBy6HCWe2EBZOfzd0S5bjyHt8byXmDhoyxp8lU
 3pQSv5hK/1Hqro/pzAqPvxBefWpIIoDDDsuEgsNN5pZB68tKN+j+iwr00wckv+IT3qXIb1WqQiq
 RilJehV/+rwJ/K4mzXVHeCmGCTEW5nRpc3btwYnKziA0WKUeCypr4Mnhvu5alUI1gGd6gd/NmYc
 q4bolDuGB4ssifn8p6mzDrhDt9oXim+e/6lOypTNtozZo1ujCvqiyXYlWLAgzEMLMZBTYmg7yye
 6cHr0E8GhUqHWffg==
X-Received: by 2002:a17:902:ebcb:b0:2f0:bcf8:f6c0 with SMTP id
 d9443c01a7336-2f0bcf8f839mr311495745ad.49.1796140906792; 
 Tue, 01 Dec 2026 08:01:46 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:46 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 12/38] target/riscv: Add implied rules for Zvfwdota16bf
 extension
Date: Wed,  2 Dec 2026 00:00:32 +0800
Message-ID: <20261201160100.1911581-13-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x634.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add implied rules to enable the implied extensions of Zvfwdota16bf
extension recursively.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 51986c44b05..c606c41b6fe 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2896,6 +2896,15 @@ static RISCVCPUImpliedExtsRule ZVQWDOTA8I_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVFWDOTA16BF_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvfwdota16bf),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve32f),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVKN_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvkn),
     .implied_multi_exts = {
@@ -3093,6 +3102,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVFBFWMA_IMPLIED,
     &ZVFH_IMPLIED,
     &ZVFHMIN_IMPLIED,
+    &ZVFWDOTA16BF_IMPLIED,
     &ZVKN_IMPLIED,
     &ZVKNC_IMPLIED,
     &ZVKNG_IMPLIED,
-- 
2.43.0


