Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B03A606A32A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=V38iYcSE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQIi-0007Oy-Ky; Tue, 01 Dec 2026 11:01:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIT-0007L3-9z
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:37 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIR-00005t-MJ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:37 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f0634667aaso47427755ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140894; x=1796745694; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xnqm0s5YmaoJmbaFt8b3VTOnHjbommUxSG/K4xsBsis=;
 b=V38iYcSEhGOQoU1zY+l64BcL6xK/BK9Sk2TE1grRPNhOifr7L+IgyyjYMow/0N2hU/
 vXQ8Lsl3bS5xv0EcHhPgpjFhPTE3W9GFGzgXOiladYuaV56G3Dr/IeQQHLL9B8vsFJO7
 n6f9gLjUzMMYjaufx34oJQ1ogRkSpflFRYlTmT7DWR8SQrSAtFTb0JFkZ5vtArbKrThw
 YLDLHJq80Isdy+BjM77p+Em5S8wYCILpDorhxQhtmUJwLZl5MJjpi5ZMa0KwxMue1Lwz
 KHhrsO/vtSpTAfLKGFWLpDRMjzOKX6hqJ/ulkMAvPHmI46hQkmQPIkneS0bZ11Pxh7av
 srEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140894; x=1796745694;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xnqm0s5YmaoJmbaFt8b3VTOnHjbommUxSG/K4xsBsis=;
 b=UYvG790TutvIyxHCbAARqxFZgslkBmAmENyb+T3vvbe3zifDu7l/jMJASKz6N5XG+n
 MscG9pbN9kJR//P136BoQlMU986G3jc7H0MYQi0SSenb1Ne3JVqnhDhb+kawKXsPkRQQ
 z2H/vlTC3f3Kx/Fhdu3gRkl7Qtw5cGwgaUtEBmngN/E1jkBAHmIlmXRzFPicA8H4Qmqz
 gHYliibGj7B22F7dt66q5u1M2xZIfYNoD2Hl1X08bqXl40ASrUTGyMMftZJSlJELiNhr
 KquZQ3UfP1W61CVx1cA/eqy8ZXZX1xNrtrBqNhcfF43jrbRkEi/pE/tiGlgh97uzY/XI
 fvMQ==
X-Gm-Message-State: APuU4Z9S3Dm7b7S7ieWdDpCSN+9CwyO3kxy+bltA2SKxZkj7nI2kznbF
 3glD1thxxoZTsVLHM3kD8Cv9Ew6o2VRtaaH7Bz8+GY91vZocEzRqADx7v9XhnkUDZCOe/WGCkVc
 e5jxDUa2Rf5tNSEXgMYQVGe8Enrt6e/PbuX2ahkk2zBgGvB7IQY9Hcl/FQLQLEiPz+hsa1LiB1D
 YqbNAPeNba5oUOII0FX4uiWljnMuGRVRjilqgS7zI=
X-Gm-Gg: AZFdTZd16NkJLzpVgpsNyM2teFZ0qlafZ/iV/IgpIG6a68kEMTV25NscObNg5qMffMC
 1x97a2LptWVNnpZi6JDn7cG+/OGxxfKKTC4PJX3fAE/JIaSO18BUgUUTxJNCwjxHEgzZd0Qn+XR
 tVP/gqwIbF0BhTxPxWW6A9NtLQn4m/HzkZLWiTdSenemZdO/CmFGN/dllK0ZD+PecxTfeQBG+5/
 nbUGG1ze3GD3jV8pdE2W5iCSf4e6B8wBwXIfhZJwoVpNBbbxPKwqlJURpN/pQA3aZlwu1LhzzYp
 pn/Qa2G1UT+4NlXqCxpAmGq3Sl8aVVjwYqVz+tb9BgHj0X9ZRbA3l2rBvcbSIxxE7Ur7QOEaw3Y
 JDO1+cLCstjplDqXholoLLaHImiYi8fT6mITGy3fC0ZdAn40d7jtSX+GdU4nwIjPcirCrXk9XbC
 /A63pa6T3abUYTACnoCS2a5+0+M9hz5CK8znEUkaZYQUvEWCGYmO+fbT6bHD+3q/BUWRMCqQEjp
 wfYpTNeuObaCOe1uUdRRC9XuVCEXw3IHascBgf0mDek6nGlISTfeflIeXP4cDeZDy5K9WuHBdDj
 IWsLzR3HUhs/jbWN/EbsK+g/vhpw29+zduXOIWHhZT6l/fHtqCLYAztZrIEfpUHgrxCnpWc6GUl
 tCA7MpY3tf4d9NjZ5HF2IVctaLVuoer0V6Lk4GcbuRtU5VzEuhW2HNqgM9r0aCiS4DKMWtKPFWh
 Zk2cL2PD7OWt0SqOk8UdXZ4Ha6zA1Uu9UHNDM=
X-Received: by 2002:a17:903:b4b:b0:2ef:d243:6580 with SMTP id
 d9443c01a7336-2f03f18f033mr279628275ad.15.1796140893937; 
 Tue, 01 Dec 2026 08:01:33 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:33 -0800 (PST)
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
Subject: [PATCH v1 08/38] target/riscv: Add Zvqwdota16i cpu property
Date: Wed,  2 Dec 2026 00:00:28 +0800
Message-ID: <20261201160100.1911581-9-max.chou@sifive.com>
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

Add CPU configuration property of Zvqwdota16i extension which depends on
the Zve64x extension per the specification.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c                | 2 ++
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 5 +++++
 target/riscv/tcg/vector_helper.c  | 4 +++-
 4 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 71363c47d19..2edaeabf3c9 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -250,6 +250,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvksg, PRIV_VERSION_1_12_0, ext_zvksg),
     ISA_EXT_DATA_ENTRY(zvksh, PRIV_VERSION_1_12_0, ext_zvksh),
     ISA_EXT_DATA_ENTRY(zvkt, PRIV_VERSION_1_12_0, ext_zvkt),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwdota16i, PRIV_VERSION_1_13_0,
+                                    ext_zvqwdota16i),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwdota8i, PRIV_VERSION_1_13_0,
                                     ext_zvqwdota8i),
     ISA_EXT_DATA_ENTRY(zhinx, PRIV_VERSION_1_12_0, ext_zhinx),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 0c08d688ac1..8bac69a17f7 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -106,6 +106,7 @@ BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
+BOOL_FIELD(ext_zvqwdota16i)
 BOOL_FIELD(ext_zvqwdota8i)
 BOOL_FIELD(ext_sdext)
 BOOL_FIELD(ext_sdtrig)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 1c51ea94489..54749125acf 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -696,6 +696,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvqwdota16i && !cpu->cfg.ext_zve64x) {
+        error_setg(errp, "Zvqwdota16i extension depends on Zve64x extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 9cca73033f2..f273c8b0264 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -40,6 +40,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     target_ulong reserved = 0;
 
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
+        riscv_cpu_cfg(env)->ext_zvqwdota16i ||
         riscv_cpu_cfg(env)->ext_zvqwdota8i) {
         reserved = vtype & MAKE_64BIT_MASK(R_VTYPE_RESERVED_SHIFT,
                                            xlen - 1 - R_VTYPE_RESERVED_SHIFT);
@@ -93,7 +94,8 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
                         cpu->cfg.ext_zvqwdota8i);
         break;
     case MO_16:
-        ill_altfmt &= !(cpu->cfg.ext_zvfbfa);
+        ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvqwdota16i);
         break;
     default:
         break;
-- 
2.43.0


