Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AC7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=bPGVRRKJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQKB-00014t-Oj; Tue, 01 Dec 2026 11:03:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJ4-0007sl-DK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:19 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJ2-0002uu-OO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:14 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso71918815ad.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140931; x=1796745731; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hqs+YeRyfsA1teT0FcrWTQmZWtlqZyQ3XJgOWdtbTAs=;
 b=bPGVRRKJDX2tyTK/Z6X8ZMpwjQmKuZdRnOWZQo86AqpYLadyVM9Kui5fa28jIG7yt7
 jJHZaUmwSfVW0ETJ9BmZ/osLGRHblLoxjQW37V6+svfjtztmijjwFHmXHaKYRUkdZMbS
 ACV8V9KmR/GZ1GvCME0sJbGUX98NWmxZf/Gogk7w1OquktDMos/nj5gssruaQBaMrJUO
 0JPSdzemdXsa4Ac/cDv26xFBa8DLNtC2NleTnVquDVbvxz9t0pFoXXSPVr1zueaGMiIb
 /8g55nukZWyj26VMihJHr7ByKMF77PdScGAiDmNkC/9Js1ZgZKqhxdMjrArFEUV9VZuU
 hjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140931; x=1796745731;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hqs+YeRyfsA1teT0FcrWTQmZWtlqZyQ3XJgOWdtbTAs=;
 b=GzrliJNjKLJeTbtOPFFr999YH+tzcx2qMnYiHZL0TIVuNjdd+toLW/o3dIzqBYEtEa
 RHCWsjiLF1AfOjP39O/rswlnjOVEfEr7xbNuUuZSKBrufRarwyi8PGqbU4a8VShs0nxF
 ETnOwieG7NkfNLiRsZ7jF7dLwQUC9oFHmcQp2VDC+nnlC6TLvWDiy6czyr+dhotTDvQc
 jxmKBSRj7S8gezbKCbq9a7oSHwtPvtdb8nc2Nh+yunw4LAG13dAzr7cI5h/XwaNRW4dD
 les6dF335bv+k7wrZctV5NCnOfh/8n4WrwSm0GKQN3hifBEVOcy9rDUEs+Vpwrw17Uks
 V7Ew==
X-Gm-Message-State: APuU4Z96GAaYsrA9aWRKT29QNda1asbVsRxaTeUQS2XGYcmcYeJ98Rpw
 azk7K+IGc0beO4unf8juELpFnCOhF9ID7362ebawuwRgqPdk/5lHhb+JBYOMqPtuofrPATwN2QG
 edPpThMX5Strd0+RLEGOQ6y+qyqEnizocpme7K9pKRMtBTQRGPR1VG8+DH90UswSoNjrzlQ91I2
 dmb3U2yoydyomNQoLPQirCWNXrPiD3kLS6K7vpwuU=
X-Gm-Gg: AZFdTZdAT9R6toGmh5SbKH5dhMc3JR+aMpAEJUqGBs1ou1E90YQ1raUO5vOzRqRYY2e
 infT+g88xjctbq1siw0VbZgaqjRI6PWA+3DgCQTlkV0OftEhXbDRJ7ivKADubCSh0Y9oXdNLhkn
 H9wV3UNbs/41alvZjEu/0mvT6Ur9Z4bxLQ9/nJ32ZefrBmqMaYGDDx6jRqawn31mDcSwscAnt+o
 0AAp0JGfrL1KRWk5/9tbGsKe7UgRJprFxEpATatUKFtASD79z8uM9mRqXk+2WDHU0uB4RNHCj/q
 iUg/pCq7ah3BbD7AxFG3JaChfMIVmJqSgbntQAqUlAu/lk8ydCSXSQ9EcONX+z1m5nNSsjrG76j
 m4wDa/2/SZIqbm6lLe8siFPE9goAZXw9xRtSshgvmkubpgFZBbtXfykn/ne6njMgkotqi200Zwi
 9HoL8CFgFglMPIRn8UsP0WvDfU3wcy5jYs6d71eEOZD7Xf4dohBc1LtRCVlykWf5vByVfrtvf2f
 DRqNdpPeE9fK0JUljyJl9v6TM5VEIQqPJcb79jBftXN4skgmBiXiABVNOxbcNuTS5HRY+1gD/4N
 dwHhy64TIP2e2b9HWDm3r1zJYv3NRtMoUiJzx/5yYwWtTs+bK4EQgPAOPVN2O8lvptDiPF/HvVb
 WEBmxPI+YrclgHRELv5RscUT+4OFL3XTZ5phHOEnNiZO3w0OeezSB3Ajpt8nJjduWYAuZuZRDmy
 IRTUH2x7tdxzO1oA==
X-Received: by 2002:a17:902:db08:b0:2ed:790:b8f8 with SMTP id
 d9443c01a7336-2f03ef5a24fmr415329555ad.2.1796140931025; 
 Tue, 01 Dec 2026 08:02:11 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:10 -0800 (PST)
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
Subject: [PATCH v1 20/38] target/riscv: Add implied rules for Zvqwbdota8i
 extension
Date: Wed,  2 Dec 2026 00:00:40 +0800
Message-ID: <20261201160100.1911581-21-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x632.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add implied rules to enable the implied extensions of Zvqwbdota8i
extension recursively.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 516e7187497..b8fc8d2ac8a 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2918,6 +2918,15 @@ static RISCVCPUImpliedExtsRule ZVFWDOTA16BF_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVQWBDOTA8I_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvqwbdota8i),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve32x),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVKN_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvkn),
     .implied_multi_exts = {
@@ -3124,6 +3133,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVKS_IMPLIED,
     &ZVKSC_IMPLIED,
     &ZVKSG_IMPLIED,
+    &ZVQWBDOTA8I_IMPLIED,
     &ZVQWDOTA16I_IMPLIED,
     &ZVQWDOTA8I_IMPLIED,
     &SHA_IMPLIED,
-- 
2.43.0


