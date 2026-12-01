Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B263F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=QZdsLKTx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQJ2-0007kz-GQ; Tue, 01 Dec 2026 11:02:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIr-0007Uf-0Z
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:02 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIo-0001qr-Pt
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:00 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so50934105ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140916; x=1796745716; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PomVql+Gi74diQmjarYSkN18ePdgrl5DjBoO8ghSqHc=;
 b=QZdsLKTxVT6A/+nyFCKK6kNUjZdatH8vZ4n2nCf8WqYh0TdRUTqmooxN2W1V7biAtZ
 BZZ7yiDA3Cl4p5Zagl1xfZGTL6YmYx3gU9l1NEX1ASdzH7B5gn7eg9+pH+avQEU1eX89
 OBfbrdfFZGgZfCXPSNo/b7pP3mmr41hpICa18wwfo5M9aeWMNOZ55iORZ/BidMRxZo8J
 8Hc1gfaHQpz/+FfNRUykQaW487y6+FqnX2dXCI2bn0s2mOiYZgApXL2+A8Tpjhxg1tm6
 7gVqY9JfqZfHO8J26t7v2Xpjw6IwEhQ23Qime1ZWyXF1xJ+OUFl9kLBeTk/mKG5W0oKB
 feRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140916; x=1796745716;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PomVql+Gi74diQmjarYSkN18ePdgrl5DjBoO8ghSqHc=;
 b=euhbPGhLlW1w7u0F5+D/VCIuCs9SMpoGgTkIpQX9quWhX+ZWYmDgUTRi/6csPB4lxv
 lHgA2FhbRR9Wo41lR3ja6YlxWQQ1Nv0HoCEttJMaQOJ06wGpnha+HO4iRY2u/AocBBpp
 ZUhFQzCgx50n3EoO2m/pvEO+pLRMYVvrI/cZa69z9YrOgKjvJ1SoVGpFSCRysHW0ZC6x
 RhWP0SE0oiBxCXZX76R682rZgGUNmwxozr7XEXMCZNoRbYS2/KmWtXeXmPJXy6jR3x+Q
 P3DiddV0LJy7Fe3XD9ht1EB5lpTXQmt/K1TFdrCdx5gyvFStmObgOa6nSmmf6DHSl2BY
 JgsQ==
X-Gm-Message-State: APuU4Z+LPt+0YuEpZj0Rae/4BJS+Jsmq9wZGHpoLeQP4ayxKVHmj6oMF
 eKg8mwFXg+uxdZaGqxYGwNnG76W3XbuQ//wO2TJCITHHikhjK/2Y2YqGyTXk8P7J68cIWK6K8As
 e/IJjT0aIrF5OxZPIXlVHazkJhUua38K+JS0+0LCI+fSYMSqVVByQXxROiiB0Elz+r6Egl2hLbS
 H0AXFEzQj6aKmG5UpTL/ly9LoOXssdWvZLIOCi8ik=
X-Gm-Gg: AZFdTZfGQT6vX3LIv51MmOi9RenaCLFPu3tyZhjrhYzYKAOeJEobvt46i5bhY3c6VGP
 qVlvlnvx2Wj202ORXWfvOXlMzfdkiNoEInPEnuhbwDr0mvZxClzuwguMo953S+lIXxcSrO2M2Xs
 ctqUqeMamhmDJ0WrQtxgKPW5KE7s0zlIkz3ZWUsK7ibXuSWkZSL/lcJjdEiDCZr/kDWusF9+TKN
 3+Wci2DhvrSX5jweVLHSQtePaXdhbILssHDxwU3Zj6nkWdP3DQG7frTEGwZYrjmC6hUT7e/nNXD
 1bQ5zNP82GQY3mbQK4kHDJf5+bTuVCSa7wHAXlDKB9GMP9dVdJnF7gFnKH6jmEiA7Z9sCnIrgLT
 9zW7jOpocxTHidbEEU9YKwo+1oKTDqhqFHXgPCpFz4nk7MnjoNw9Pi2LtFTu1QvGVVETOeGAHfl
 a+GA8dptzfULtzb4kbdUcK+52uPgpUvS6BKawz4Wk9Z9gwJkCMKeJ2+vY8RqfupaJufU7Oa6OK9
 jYV1Tl2YAn9oTae8mrPH33bqklskirlGpJOjQ+pyGxOt0MUeqbq2CGC0qZcabh90JvBQRowkMfD
 Ta8fj5f5uKx2JeGOYNqE9YAnxrCokG1xIoU7ZXn97htOaKf4c0Kk7X73L0mke6ekeEoT+w6dWtR
 uG9z/KW5cpu/+bQdf71bp/U63C4CfV2qr5lCJ6jrsfbqvRv3WH7HSseL3sqWnpWxOIA17PI43/s
 poZr7FzRBW7pDgYg==
X-Received: by 2002:a17:903:4b04:b0:2e8:4040:792b with SMTP id
 d9443c01a7336-2f03f18dcbbmr380825025ad.22.1796140915800; 
 Tue, 01 Dec 2026 08:01:55 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:55 -0800 (PST)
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
Subject: [PATCH v1 15/38] target/riscv: Add cfg property for Zvfqwdota8f
 extension
Date: Wed,  2 Dec 2026 00:00:35 +0800
Message-ID: <20261201160100.1911581-16-max.chou@sifive.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add CPU configuration property of Zvfqwdota8f extension which depends on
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
index c606c41b6fe..2f9b9636838 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -236,6 +236,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvfbfwma, PRIV_VERSION_1_12_0, ext_zvfbfwma),
     ISA_EXT_DATA_ENTRY(zvfh, PRIV_VERSION_1_12_0, ext_zvfh),
     ISA_EXT_DATA_ENTRY(zvfhmin, PRIV_VERSION_1_12_0, ext_zvfhmin),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfqwdota8f, PRIV_VERSION_1_13_0,
+                                    ext_zvfqwdota8f),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfwdota16bf, PRIV_VERSION_1_13_0,
                                     ext_zvfwdota16bf),
     ISA_EXT_DATA_ENTRY(zvkb, PRIV_VERSION_1_12_0, ext_zvkb),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 30c404863c8..b18abdd8b9b 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -106,6 +106,7 @@ BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
+BOOL_FIELD(ext_zvfqwdota8f)
 BOOL_FIELD(ext_zvfwdota16bf)
 BOOL_FIELD(ext_zvqwdota16i)
 BOOL_FIELD(ext_zvqwdota8i)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 91e009072e6..72ce0b4fbd0 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -706,6 +706,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvfqwdota8f && !cpu->cfg.ext_zve32f) {
+        error_setg(errp, "Zvfqwdota8f extension depends on Zve32f extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 3320ae7370f..a5b6ad8c7cc 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -40,6 +40,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     target_ulong reserved = 0;
 
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
+        riscv_cpu_cfg(env)->ext_zvfqwdota8f ||
         riscv_cpu_cfg(env)->ext_zvfwdota16bf ||
         riscv_cpu_cfg(env)->ext_zvqwdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwdota8i) {
@@ -92,6 +93,7 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
     switch (vsew) {
     case MO_8:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvfqwdota8f ||
                         cpu->cfg.ext_zvqwdota8i);
         break;
     case MO_16:
-- 
2.43.0


