Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1862606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=YbEQ6Oo6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQJ0-0007gx-MD; Tue, 01 Dec 2026 11:02:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIi-0007Pp-No
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:53 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIc-000101-Ju
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:50 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cde84cb8803so3611167a12.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140904; x=1796745704; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sjFAk7FbtUQvpvHrBbIth1UiUEnXQ3CsjLO7l6HogBU=;
 b=YbEQ6Oo6NOw8ucAnJqQEA9neBok10tntzGdQJJNg3BcZn8k4lOt0NHiEHA35DvFny0
 hKSDabtjpy23JdpWP+CXVh1RSYSD7cyF0w8JMgLiecL9KpELrEiIuxwfSkcvJKgvBJu4
 BSxla/4CgHlYCDsSaA5wZCo2j8eYb+rWGeVxSp4sIjYbDI5kQINt5SaeXhr0Zi8V6J2N
 rRuO0GwweoV6gtnMir5bEkdKS+Q5pdG6+7o3qYvj3WsjMl5Km3S40joRfYfff1CnW6gQ
 ohLr1NKBR6AOT+mf4CLGhwcNSUBXvG0nQQyWBiP9e/USCTVhOby0/CvbIkvkM0scx+CT
 h6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140904; x=1796745704;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sjFAk7FbtUQvpvHrBbIth1UiUEnXQ3CsjLO7l6HogBU=;
 b=wzSgsqzW4hsczyj14qIMUnVXNx9eJZPkhC9NwuxlcssU219wMn5zgZhaxi6rTym8/S
 pxv5hiuixQOrGZYobpltTPqf6UtA9XHeecltlGLf2Nk5DQe19w6p2pnd0c0wocDE091h
 sK5Wr70/oMxc6KD1A5scPWEJGFvYGiKohmvi1g7bpHSKaQZ+UrIu6riWcpgYaxDH6IH6
 jBvPv9fqp0E7ArLHlc/2svKfDjjIbiBz+55uy+vUjF2vU/ULMQ95gv3pBtSGMiJuVgEb
 LSrM0RPZGCJ6Z0z4vJgpCJ74znP3XPqyXm7mY89EMeTZNP+5hmeMY34m4//1wEUC2CRT
 JXgg==
X-Gm-Message-State: APuU4Z+PNi3fLdtCpQ4heF1w6+DgCPCqmllEcPYIZmmao4521YK6pbGv
 D6tqjNEv99m9MO5IKLJ7+X29qkKBAsS9gL8F/7gwLEc9jL6Mo+6g6bT89d08rT2wCeWN2zdIPmu
 6bBP8KjMjY2Z2aputs2WmvtRsyfc+KV1c6tRT9k1qTN/meN0bZ+oYuVmcJLzivJCeLLtouRgB/K
 XBlIxytg7K0XRIav5tt5T1xfg/CKk+tsuwx1QdlJI=
X-Gm-Gg: AZFdTZfDwMaL91rbzM7QJnD+JoDHk3nHcCWXCocOOQW5V2DdjcIdEhJ2Uw0z7M90ZUA
 DrSVwbXVMdwWAVgcBbU/e+Q/Tl2C6lNHQtOe6Hyj0UTLp+eJXIOo3wZwvAp/jTxydrB8F0LzXl5
 rues+yzcxRhiY7j9EBt/KIhxPjmhpXhgZD6LhYttLUvq13I2MeRr0RAtVdfOEY59mhaqWEn63Fz
 IsZPlbJLnS8YGDJ4Z+v03n3P2O8VHplxm8oEa0aIQSaVbqw36/Npym4b2aKR+TqsoyzEcxs86Vh
 4U7z4SkemmfKFxHkSq3mpMMTxCVW2O4oQ3yCJpl62MFglSiHhBhNV0MCLN1bqU7sGvT6j+297p5
 /8l+9/ROheikMm1GM1KBa9c2FgwlAolKDx/WEge4S65CQov4K1nvtzEY4LHArcDqnGd7RZbAW4s
 qUNl0GsIs+mW1WFIihTaCVyWm/olDbg8RQ68EX7oMRchY8Wmw1EEZeMpanBOVEOTl700FSrELY6
 KRLdlHXNQ7aY1a+3J4mQSls7uT2TkjIlRd0R8PqHjYCJDsazmiOG2I8LoyRFj7q9KiOKNfgiwyl
 loUbxmxv5cg7i4daHAq1rKIxeFfvzJ9BURpJcf0hKr70u0uIWGgIUsbI+bWo1iYOIgE/yt73A6x
 8Y6j1wLu35UTMlhJCqbXd01sZ2FBFshJIe2DNxGlfE7fbnoN/8gMsgCPqTAh+8E7SNATXi/gb8g
 79RHDJbKILQDs5aAJQ4Fpx6lc7zhDGKrkYWU0=
X-Received: by 2002:a17:902:cf0b:b0:2ed:4c7a:31e4 with SMTP id
 d9443c01a7336-2f03ef59365mr378243055ad.1.1796140903643; 
 Tue, 01 Dec 2026 08:01:43 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:43 -0800 (PST)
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
Subject: [PATCH v1 11/38] target/riscv: Add cfg property for Zvfwdota16bf
 extension
Date: Wed,  2 Dec 2026 00:00:31 +0800
Message-ID: <20261201160100.1911581-12-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=max.chou@sifive.com; helo=mail-pg1-x529.google.com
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

Add CPU configuration property of Zvfwdota16bf extension which depends on
the Zve32f extension per the specification.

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
index 652e508f12f..51986c44b05 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -236,6 +236,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvfbfwma, PRIV_VERSION_1_12_0, ext_zvfbfwma),
     ISA_EXT_DATA_ENTRY(zvfh, PRIV_VERSION_1_12_0, ext_zvfh),
     ISA_EXT_DATA_ENTRY(zvfhmin, PRIV_VERSION_1_12_0, ext_zvfhmin),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfwdota16bf, PRIV_VERSION_1_13_0,
+                                    ext_zvfwdota16bf),
     ISA_EXT_DATA_ENTRY(zvkb, PRIV_VERSION_1_12_0, ext_zvkb),
     ISA_EXT_DATA_ENTRY(zvkg, PRIV_VERSION_1_12_0, ext_zvkg),
     ISA_EXT_DATA_ENTRY(zvkn, PRIV_VERSION_1_12_0, ext_zvkn),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 8bac69a17f7..30c404863c8 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -106,6 +106,7 @@ BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
+BOOL_FIELD(ext_zvfwdota16bf)
 BOOL_FIELD(ext_zvqwdota16i)
 BOOL_FIELD(ext_zvqwdota8i)
 BOOL_FIELD(ext_sdext)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 54749125acf..91e009072e6 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -701,6 +701,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvfwdota16bf && !cpu->cfg.ext_zve32f) {
+        error_setg(errp, "Zvfwdota16bf extension depends on Zve32f extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 936a9557b8b..ee327b30d7a 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -40,6 +40,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     target_ulong reserved = 0;
 
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
+        riscv_cpu_cfg(env)->ext_zvfwdota16bf ||
         riscv_cpu_cfg(env)->ext_zvqwdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwdota8i) {
         reserved = vtype & MAKE_64BIT_MASK(R_VTYPE_RESERVED_SHIFT,
@@ -95,6 +96,7 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
         break;
     case MO_16:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvfwdota16bf ||
                         cpu->cfg.ext_zvqwdota16i);
         break;
     default:
-- 
2.43.0


