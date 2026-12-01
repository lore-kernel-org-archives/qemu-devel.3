Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD5D606A338
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=m7sTAtw8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQKE-0001IR-5i; Tue, 01 Dec 2026 11:03:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJ2-0007l7-E0
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:12 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIz-0002fj-DC
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:12 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so73233695ad.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140928; x=1796745728; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2dG2YMQZTLLOMsXhHMK16I5spGQZZj/bP3m+DWvOI6E=;
 b=m7sTAtw8Ciol3rTDazByGXuwL/kCCJrRJwi5FZOK+I3hCcokDZpCWiFVlI4bmRWJlL
 RLv8ssp0+X0Dm8c7NX+PTT/W5wkqrnq62ESIQSA8lH1ezmCttpmpDpfdX5Ft2ezUGLJF
 VuPn1iSZ4pgslbNYra6R537Bn8FmOchwDPPJ24B4nrxaMkpTER/VIfhzrYqXFi2mBGmw
 mMSHzdrzJFemUZBSseGLDpOy+hjnTs9hJEPWwogc6XjdKzEd4nXRfgtERwGoy+kQMMiV
 /cbibmDRkaENOgi0+/OU7BUf+ellRgbKlGBpwlLimEKM6ksFok+L4JjtFhE/FCMMmrOa
 tFjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140928; x=1796745728;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2dG2YMQZTLLOMsXhHMK16I5spGQZZj/bP3m+DWvOI6E=;
 b=OHbMuxEnSXnxEeYAOl2R0Sx6r/koOIy1ZiU7hu7pI0VqvUV6jnThtC5Uhr1fblPbin
 aKoPF1mT//w/qXDfj+qsXzn3oFfcaw/+tx4QviSyByGq5GKaiMmtRrNUxSVbuElNI7/y
 GJ92y7vb5bI1lfSESM1wC/ACVqBJok1Q99RTtx258NQC4tfiGjL5g295KV0J5iAn/Vpp
 t54BVAk3f8l+losWuMysm5WmsqDoIGJUC945uK06unIw7tslGFYdtnjIAlxgxStEZWNc
 mDZY5lrj+XZp583GaaKELoFm/lqddHzB5RvxVZ62f88Q8vzc0ih49UCkUAfApXeQ/ujm
 8bUw==
X-Gm-Message-State: APuU4Z/0A/eO1N7NjjbtQg2mF7RzgBJFpM1QX6oCYy/QnDGN9c424mYe
 JkRJ147yLrILHgqtPX4WYTjFIJjV7xr2H2hQJ5eUF6q6Y5Zf0SV0e7PCjLf+7LzOaG/Bu/qiKwI
 MkJYPrXinYFBNaLhQ33R/iZYXU7WALsbjilF1f5ZAIQ9o3JRrz/BRp9xQlOQt4NwiTbSXiWOo07
 13hVkt703GGE0WBKdCiRE8P4XVYA7Z4oEBZgWAtjI=
X-Gm-Gg: AZFdTZd6klM8+Egdaw69lgMXbw5y/wbgyPO1bWc2+eP/cr4hkymT6jCiBrcf1IxctjL
 u451oe3QV5KIi0QYOcNsAf0ZbnBYjt5VAacNZJdQ9AtuW5dfk1CEy3mbDxLlbsLQqWFfHTLhahx
 A64/DnyxJwXDDV+AXI2U68i1pkhL48Orqo+ebSuKvE63UxR6ovqze/3EF7SYIsAFHvNwR6Yg9ON
 2NTsv8f/+I1DAU3HANc5VySdy8DGZeNnBgbt4etWThqrAxWPyL6aiya95c49kD/tHUid+km4Phu
 20jGvaO4x4M6gJns6I1DRNiwbDzZfKj9wofbMUela+UlGWHtJ9ySEluDuL6AIv4rO+VO+36xk0V
 TzEO8d853DaXNgTssZEGRzIzW0n6pOFpR75lGHVQxbW0sQKNsbqUXRFbq8Uw8kQpL/3GN3PWv30
 7uBTDMTgcDax/ZuIGRlwWreB+/cdl5V9RpH2EjfPi5mQiIPuiZJyu2WI7vLAjKKVgdIitwONV/G
 45Zf6ifVL8B86tJY4zRkiVudHiIsIn83PyBWLKkrU39PXiB8jmYTd1grHCdIZfkkR5dlWEYQLfc
 kHIgNe7/zgZqWJwk4rIgupijg1d9pmZmbRat9vwZVN0UMDPDGGppWUt9t1vhOx8koTsksMMY1aA
 pRGsV9k1y+QEhxURuLn6N2nzR6F9CbilQVY/hjGThyXEjxecZ6Mb5K39bKh9BCpyTlcc+gcqaB2
 0T3YSixUvLnlchC+M=
X-Received: by 2002:a17:902:fc4b:b0:2ef:d82e:87ba with SMTP id
 d9443c01a7336-2f03ef870e9mr397032145ad.3.1796140927862; 
 Tue, 01 Dec 2026 08:02:07 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:07 -0800 (PST)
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
Subject: [PATCH v1 19/38] target/riscv: Add cfg property for Zvqwbdota8i
 extension
Date: Wed,  2 Dec 2026 00:00:39 +0800
Message-ID: <20261201160100.1911581-20-max.chou@sifive.com>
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

Add CPU configuration for the Zvqwbdota8i extension which depends on the
Zve32x extension per the specification.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c                | 2 ++
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 5 +++++
 target/riscv/tcg/vector_helper.c  | 2 ++
 4 files changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index c28e674bd3a..516e7187497 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -254,6 +254,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvksg, PRIV_VERSION_1_12_0, ext_zvksg),
     ISA_EXT_DATA_ENTRY(zvksh, PRIV_VERSION_1_12_0, ext_zvksh),
     ISA_EXT_DATA_ENTRY(zvkt, PRIV_VERSION_1_12_0, ext_zvkt),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwbdota8i, PRIV_VERSION_1_13_0,
+                                    ext_zvqwbdota8i),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwdota16i, PRIV_VERSION_1_13_0,
                                     ext_zvqwdota16i),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwdota8i, PRIV_VERSION_1_13_0,
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index b18abdd8b9b..3d822432d48 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -108,6 +108,7 @@ BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
 BOOL_FIELD(ext_zvfqwdota8f)
 BOOL_FIELD(ext_zvfwdota16bf)
+BOOL_FIELD(ext_zvqwbdota8i)
 BOOL_FIELD(ext_zvqwdota16i)
 BOOL_FIELD(ext_zvqwdota8i)
 BOOL_FIELD(ext_sdext)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 72ce0b4fbd0..782e38b608e 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -711,6 +711,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvqwbdota8i && !cpu->cfg.ext_zve32x) {
+        error_setg(errp, "Zvqwbdota8i extension depends on Zve32x extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 4b16ee9d1d7..7cb8dd0a07d 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -42,6 +42,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
         riscv_cpu_cfg(env)->ext_zvfqwdota8f ||
         riscv_cpu_cfg(env)->ext_zvfwdota16bf ||
+        riscv_cpu_cfg(env)->ext_zvqwbdota8i ||
         riscv_cpu_cfg(env)->ext_zvqwdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwdota8i) {
         reserved = vtype & MAKE_64BIT_MASK(R_VTYPE_RESERVED_SHIFT,
@@ -94,6 +95,7 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
     case MO_8:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
                         cpu->cfg.ext_zvfqwdota8f ||
+                        cpu->cfg.ext_zvqwbdota8i ||
                         cpu->cfg.ext_zvqwdota8i);
         break;
     case MO_16:
-- 
2.43.0


