Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCEE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ENw1Yvx4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQKv-0002mr-FC; Tue, 01 Dec 2026 11:04:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJV-0008D1-37
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:46 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJR-0004PP-Ur
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:40 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f045b921caso68672875ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140952; x=1796745752; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S/0m+lBF0HH25zegD5MuyEhXeph4c16YmjOPsQsNj20=;
 b=ENw1Yvx4Egn+lWXjvzWlUMWecmVS1z9QGYOB9z3O83PMNaAn+pFLcK2HrM+fO8VkRo
 xwGy4ILmhqJ713LB9aUcsHT+06kI3SgEYMIXAxKTDH0ckU6Gye+/Lps6PeAPmhLRJNBv
 4dTu0k8lpfmlJSJdBJuNKWdasXnbXJYpFH40isTKTURszEvLXVBqL3qFgJq8Dxvv5RGR
 4wrXxQyZ7LdkB08D67OTuAfP2E3qa7UIYwhlUo/bf7uLfAEQF9ne2n70HtodB8nS5AGa
 6wpDLeVXA4Wbzi+yvx7IUAwaElA5zA8RbuMzgayJfwPw6Xu5Fc5J03ji44FAEGyOHgQs
 ki2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140952; x=1796745752;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S/0m+lBF0HH25zegD5MuyEhXeph4c16YmjOPsQsNj20=;
 b=b+7vPbm7XApnWAP8PS1v/zO2y6CzhCn1xMGCVLsmON3RzdPLB/FalerzinXfG8hBVS
 I0tzMd5ra3drV/TSW5Pnp08xjivCqRU0jM5OS4qZZMF236ekuruYGPbEjEepI1/X3Qz1
 IGSf4dp6hNQMVJ1KOu9KQubPDjnvZ1aIDaNXSIupSgERMoXKh1Z4TC3q6BnePIegfO6R
 InZyAxpl3q4kMscAr6FkFkT8fE5WG7VODn44lsX6dAlF57yykQpRF4yxW4jyLUIagM20
 hkxPwzKd3k4+ot+DVzlPntYZqtdrg+fLmYTdoOBuKOBrVs/Nmta1wdZXUQynb5pA0Brc
 fVMQ==
X-Gm-Message-State: APuU4Z+ufaKp+3sCzfegd9s0vJ5CYAvDTOnVb1/cyvYlpDPvlUpx27D+
 Zg1ZPtIIzrdhMNNsFJBmz2nnvANiedbTfs4Zj0TnZPBeEQmzARRw3kXqTYUMuBfnonWU58G+u2e
 kxVLvcvzoY1nevvtQQGuem4xSm5CzxXLbb0kHT07MZB93/xakbiQuZwu1234wMvfZzs0OSuPIks
 ux8zpUxvedwtPdIthuQ73Kagq29bsIxp2MXf+D
X-Gm-Gg: AZFdTZfIDH37OGCKWM0W5ttqzTt8NVpGzKnCpsDE7fIFUmj2EBcj9sQLyihcDdrzl3r
 NY6ZfJFLYMiF8GviLxiQ1NHFMcLIX2qKG0K28+xn+0I8JbbYWA8YIEg1BlLM8f3F5LZdogi59hk
 0vhy2+lAKxsUfcOnD3cvzSepZxefKEy7j7Bs5DDam4vq72ryelpRydwSwefMCFh6GZ8DVdF8dVc
 DOcjq4EgglWFloxviES/9YC5bjLQfunQS/sKAahsDi+4jhZmmdtyfK895MfX+NZl+vS7kr+N3BV
 BRro6q2J6ya+JE/s5fdr2zJhQSPXkRSm/e5a1xMvIiAsWy7blq8PVRsGRxNwFlJJmyVqNdeWM8B
 JsNejDnztg/J4CFYgchbn8OQ7oV8F2X2hG6W1PtD05HITxzkguJOwwzq77Gl8RbYt0IMAiiH4c7
 lxvWVXqczY7k5l9QgmwdPJoXw1ByE7y+LL6qIzOyAEFMQntJ/zRHDsHGLE4gJapIEIfEeXJ+0Ow
 99AgAQKE6qB+UYIi0vLpa8iK1bwSh7//UYJMFea6+lzth68WCco96+AUftD/D2/F+t72B5Z3nKQ
 GRE0oUmuaBlC2c1i9C8IlHQvc/24xl8rYYdGsn5g2upUlvwVhlGwnUbogd4KI1UY9uQ37aPdYZ6
 B6POGYjE+o8RDjN193hIh5bIXiRzTlU9yvRFKWwj7VfVJIlVE67wFQdx27VMSekTeghq1lHO54i
 UnezYKTWZWwu3mkw==
X-Received: by 2002:a17:903:2441:b0:2f0:3d6d:a089 with SMTP id
 d9443c01a7336-2f03ef870d3mr399257175ad.1.1796140951370; 
 Tue, 01 Dec 2026 08:02:31 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:31 -0800 (PST)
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
Subject: [PATCH v1 26/38] target/riscv: Add cfg property for Zvfwbdota16bf
 extension
Date: Wed,  2 Dec 2026 00:00:46 +0800
Message-ID: <20261201160100.1911581-27-max.chou@sifive.com>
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

Add CPU configuration property of Zvfwbdota16bf extension which depends on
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
index 48278cf7fcc..49ee8b3d1cb 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -238,6 +238,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvfhmin, PRIV_VERSION_1_12_0, ext_zvfhmin),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfqwdota8f, PRIV_VERSION_1_13_0,
                                     ext_zvfqwdota8f),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfwbdota16bf, PRIV_VERSION_1_13_0,
+                                    ext_zvfwbdota16bf),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfwdota16bf, PRIV_VERSION_1_13_0,
                                     ext_zvfwdota16bf),
     ISA_EXT_DATA_ENTRY(zvkb, PRIV_VERSION_1_12_0, ext_zvkb),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 83a3d8a7f9d..80750db1ccd 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -107,6 +107,7 @@ BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
 BOOL_FIELD(ext_zvfqwdota8f)
+BOOL_FIELD(ext_zvfwbdota16bf)
 BOOL_FIELD(ext_zvfwdota16bf)
 BOOL_FIELD(ext_zvqwbdota16i)
 BOOL_FIELD(ext_zvqwbdota8i)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 8735cf94f35..8684e4c709c 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -721,6 +721,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvfwbdota16bf && !cpu->cfg.ext_zve32f) {
+        error_setg(errp, "Zvfwbdota16bf extension depends on Zve32f extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 3dc9d2feba1..6e4c3196f9f 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -41,6 +41,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
 
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
         riscv_cpu_cfg(env)->ext_zvfqwdota8f ||
+        riscv_cpu_cfg(env)->ext_zvfwbdota16bf ||
         riscv_cpu_cfg(env)->ext_zvfwdota16bf ||
         riscv_cpu_cfg(env)->ext_zvqwbdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwbdota8i ||
@@ -101,6 +102,7 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
         break;
     case MO_16:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvfwbdota16bf ||
                         cpu->cfg.ext_zvfwdota16bf ||
                         cpu->cfg.ext_zvqwbdota16i ||
                         cpu->cfg.ext_zvqwdota16i);
-- 
2.43.0


