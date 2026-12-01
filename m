Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0C9606A332
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=VNoOqo/Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQKk-0002YD-2P; Tue, 01 Dec 2026 11:03:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJS-00089T-8O
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:39 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJJ-0003sy-Jt
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:32 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f0414c1062so71763105ad.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140945; x=1796745745; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nYAzsfdwjHjSfyTcmRg51yZUbifamOtnDZ4gVRU3ATQ=;
 b=VNoOqo/Y5EqS3NuPSL/wNVbKAsyHbt8eXucbk7havn5p6HtV32ONduoALGDHIyDTxU
 W270SgXMWIqoCrUxZDOid/vLbt3/VsLYEbIZcSNFs4FLN4A2g9c5EaqYVVGSEq+0WKQg
 Zrzrd+VJckh3c5p0mU5MyKlAaeN+r2mb8+xHR/vQXL01h9vqZupnzY3Ji4CQcTRTsoKn
 zUerI7PcqCjMgRtYFKQBJUKRFi3NZ9WoKOiICkqudOq7eTLd1QiVbcp2hyuoXjrpD+Ys
 IDl3uK6JUrAbmYMoj9mwjUSWzJ5DnDk/nowKs7OCNhESD2qzB0eFpltIdU7oEWqopjqu
 6vpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140945; x=1796745745;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nYAzsfdwjHjSfyTcmRg51yZUbifamOtnDZ4gVRU3ATQ=;
 b=mUx8Zk2+6VV4gOLvJ3LmrImHph7GWRalwWoyGVaObC4dR12m7dlST9axX+l0s9kYjX
 C3gNVM3b1YNh2FUf90YI+X8oE64A+YYmkG0SyZBQbzJlbeYNOH2WumYONplIRxlxij+u
 1azR+zcpKgeSfUXkqEqRjl57vBlaHgPMKZcKm86X+t5BcRyZgkQeVo7uzsh4ZYupVL5N
 W9hGDsqF2bTfPgVKszbvHmwhJQn7ChWk4UCG8cQDXPJ5kEy/+4oD13khxOKO/0UCZbf1
 jhlI1RqBcRAlSQ86CBFLLUyzSA273OjaXOf8XMOICZJm5MgACbvKiIWmYfCnypllNpgn
 NBWg==
X-Gm-Message-State: APuU4Z9VxQ6xcZXZtqtbsvVDQnYI6tQMxhjRsqtqPNc+ce6e52xQKX41
 dNn2dXJ0tRAEuGTT/CeAF3l2XApE4ASDaRQpfvw6l/wrrSTuT0TAci1i9q8+p0QP5tziR/CrDLR
 ZEb8ZHWAG7LeX6jCYJ00jRuZDj8R4yYEr2B6kfu+QE6fcM8xiZMB9dcfm5vU9ynS/uRW+/aev7w
 EDuHYlfrJ13G3EVfSCgPoXGRt8qahE/XytXD63U18=
X-Gm-Gg: AZFdTZeRKxPxyXBJQ1WH4b3pWxLfV713xQw5ZimsYojJ/p0EootTpO4dwGVdK5Xc3cQ
 md3sdAFep5F5S+2BGJJrmTOUYNRVd8ba4eGKz+8GFaprlJx80t9eQiBClHsmdO5AwINn4ggVPsu
 bJB4uxJdAtxESAT9IzBPLjywIpX2MsdCo0HqweVQqFoakllm7VMP3qMMBZ2KUm9BYf6qgI0SQld
 TEg7s/b3p9uWGAuJvH/P/hOWZ5eZ1bILg1+1L+mOYu2XMrrAUPu3t3UCCwSAowC3gEGMIETzGVG
 W9rJjX1Rym9zmQrYABNPaPiZA1HIXRjTd3jPR1koCRXgkglCu0kl1MBaJyAzQr9ybaEZ4L+sxZg
 +6ESnB2Di0LLEyoR9p8bmGEyHQiiVsBs7bJ55XSOkIsKy+dGyjejbBt2l+gtLShi2rxwCSSeXK6
 ueHXJJaJI4jCcUIGyWRuk0swhY//BHSXT389vTsPyo3rImSDr0/GG9cxI0vtb5qyTFY1VKlkXRZ
 6whNK5toXHcFbGlUNuP4hv6Dd5Ot8qHWv+5ghd3l0R7kxWGXDK8gsgqsDXH3ptE7x5j7pG/HJ2W
 RS3w9u4GT30VuAVi7z8rEIOmPvfV5gZRiHlPoWZcUa+W4SVUjHe7MGD6wRcIQfQBsLasA6imxds
 GmY2Gsh6feUVIxYO7ddodzQ75dzmjGxAyrMKD7Ec1orHOovwudhyByQ5HgBxtXyDYhSg2i8u+Mg
 OLSB9rjdGyRSaaqQ==
X-Received: by 2002:a17:902:da48:b0:2f0:382c:5597 with SMTP id
 d9443c01a7336-2f03f1a52aamr366038025ad.62.1796140945229; 
 Tue, 01 Dec 2026 08:02:25 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:24 -0800 (PST)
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
Subject: [PATCH v1 24/38] target/riscv: Add implied rules for Zvqwbdota16i
 extension
Date: Wed,  2 Dec 2026 00:00:44 +0800
Message-ID: <20261201160100.1911581-25-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add implied rules to enable the implied extensions of Zvqwbdota16i
extension recursively.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 8f0908db28d..48278cf7fcc 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2929,6 +2929,15 @@ static RISCVCPUImpliedExtsRule ZVQWBDOTA8I_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVQWBDOTA16I_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvqwbdota16i),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve64x),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVKN_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvkn),
     .implied_multi_exts = {
@@ -3135,6 +3144,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVKS_IMPLIED,
     &ZVKSC_IMPLIED,
     &ZVKSG_IMPLIED,
+    &ZVQWBDOTA16I_IMPLIED,
     &ZVQWBDOTA8I_IMPLIED,
     &ZVQWDOTA16I_IMPLIED,
     &ZVQWDOTA8I_IMPLIED,
-- 
2.43.0


