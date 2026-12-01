Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA0B606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=jhb1yaDo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQIU-0007Le-IW; Tue, 01 Dec 2026 11:01:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQII-0007EY-LJ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:26 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIF-0007RE-Pm
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:26 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f03f3631b2so59409335ad.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140881; x=1796745681; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=59hAZ3hl+5D0w+yAmU8+Ldwg8lWW7+dIIbQdEZFTcVk=;
 b=jhb1yaDoRDyedVnRjDhq+LjaTYYtU3PGfMb6wBlUxEugKZxVn8bSheBorZzfjS+d2J
 mhbz9OXgen2v370MvQodypXA+O0RYxFn6yTRPde22FMUPPaCxd7Tf6vRxsJ1d1mGGtiY
 VP63TJtwGtWF8D9X+8g5GBw4JMkRDdIihfxjeU5bHYJikWTCT8SkHc+OG0egTQF7s2Tc
 ngJqJ5Eenje6idyLpAYo6AQKF/mlsLZLYcJnXfAtnlS/YtxSjLbIUKbqCRrPPIY6JXk3
 PhnTNFSh1cBHHb3l/AwCTU0Gzn3uZkK6b4UCashGlhLYDcP6RTR10Yyz5BFWSixDVmQ+
 fvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140881; x=1796745681;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=59hAZ3hl+5D0w+yAmU8+Ldwg8lWW7+dIIbQdEZFTcVk=;
 b=qnINh5PDtZwCWuHMTDYBLYQNYHVuqlu70lz0UIomlvNqhFBttd9kVEGTDoQ1EYv5v8
 b3jPKRvsHkVQZIrGMRVUjmfUxAtXvJmCnaZ0hdUWvLBAuCBTZGlQ4WnIc2cDHfZwKIge
 tXh8/ysyXwOxU7+j6u7RWDICUD5l7/StHwLVWVYv06gj1bIEEMHepoFZKz9mDssVsNSX
 HtmkVUKVm9y4TlhW74ipszFBlv1VffZuet5MRNG3KtZ0BGrzeJ2Uy5eqvuZsU/0h+hWD
 epGdU9U3+40NVvgDxz0OnDQTSE3kfra73UviGUhavXoESIgphH51KM836BU2F7QLruaa
 7SJA==
X-Gm-Message-State: APuU4Z/hCOO8nwET71POTjGsHpByURaNU42rM2ryVI0IKAHwsFwTbeL0
 i428nkFNeo/oC/ayaA9u7S8uf2tHD9JtuNJFie7XIvTiHvhQixsaq4wfaAjleQ1nCwqwyBC7z+M
 T05u3xQhRplE4Czd3Vh19Z6LhDjR3BDrpL0t9tx3X0AFuxfLdhJ5zDNnpyEordeKa/bBGU+wct1
 cffZD3AguKM4019apkI2ODVme6HFahplHcwjbdqCA=
X-Gm-Gg: AZFdTZfBcaPg4ZE9i/jdx0EEBQowb4v7EgHZYO9hDbyG0MqdDarugV1Ot7DtdPhTeyb
 1ESNzE0NNOW4gFbkcPNWCm/C21aGmnHv5BenbhDDAuD2gAFTUjV3TizkijkPUJCyF/gL8BYCS9d
 Iyftwz/e9hfzY8vN2Ek13BSrLM7sD4+h5m9GzL23ReAYocqw7COIYaUKHks27AdAFyNtHO8QIql
 MnxAlyCIi2dBoGO5qrQaKMcba1W05+Ay9e4OZKvXQeVqJtXMTxjpOTHURkJyJQswJnuRtuD3PR7
 Zor8BQQVzbX7F+r2MHaESNKVR6xNQJYc3ELv8tXOt3j5ue9y8Zswwo9fucyMo9IIFBT+PHxmwGq
 FUf5Zl7fi3xFN+e74R3OVNgtR7Vt/OZ2SdTR0myCUn5Op/TY+BUiQSXQvndiAk9AtsbhscqunM8
 PtoOFR1FTdkqAKEofkp2JRMrwZnNHOv4LZJ73FId1O5dVmYa2aXjMZoagu5VSucz9i1RTbU8/mx
 Ye0oQen/qSxl6EtVbf0EiYc136LhEXukr3xxbwU4VeyD1ZS7ZwBNp2YWPnzSG7FEaUEi6h5Om3U
 f0eiGdl2Snycsv7rblVSB9KFUk8yZvWhmkWOG7eNNyJn79EGHDY0H4qk6phQPjGFRTW1ZHsfO61
 N77OSwOg6zBe7f47xA59FukWNWkmaksYHmyxbPkw6X9LI3RaunO25BRuqboGsw1YNOMMtzUJF82
 8yruCEfP6DyQcKlf4=
X-Received: by 2002:a17:902:e5c5:b0:2dd:c053:82f1 with SMTP id
 d9443c01a7336-2f03f21c48bmr329510475ad.40.1796140881432; 
 Tue, 01 Dec 2026 08:01:21 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:20 -0800 (PST)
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
Subject: [PATCH v1 04/38] target/riscv: Add cfg property for Zvqwdota8i
 extension
Date: Wed,  2 Dec 2026 00:00:24 +0800
Message-ID: <20261201160100.1911581-5-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x635.google.com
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

Add CPU configuration for the Zvqwdota8i extension which depends on the
Zve32x extension per the specification.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c                | 2 ++
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 5 +++++
 target/riscv/tcg/vector_helper.c  | 6 ++++--
 4 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 2e5c27639b5..6a98759b787 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -250,6 +250,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvksg, PRIV_VERSION_1_12_0, ext_zvksg),
     ISA_EXT_DATA_ENTRY(zvksh, PRIV_VERSION_1_12_0, ext_zvksh),
     ISA_EXT_DATA_ENTRY(zvkt, PRIV_VERSION_1_12_0, ext_zvkt),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvqwdota8i, PRIV_VERSION_1_13_0,
+                                    ext_zvqwdota8i),
     ISA_EXT_DATA_ENTRY(zhinx, PRIV_VERSION_1_12_0, ext_zhinx),
     ISA_EXT_DATA_ENTRY(zhinxmin, PRIV_VERSION_1_12_0, ext_zhinxmin),
     ISA_EXT_DATA_ENTRY(sdext, PRIV_VERSION_1_12_0, ext_sdext),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 85fc3ad8bb8..0c08d688ac1 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -106,6 +106,7 @@ BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
+BOOL_FIELD(ext_zvqwdota8i)
 BOOL_FIELD(ext_sdext)
 BOOL_FIELD(ext_sdtrig)
 BOOL_FIELD(ext_smaia)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 5834ec1524f..1c51ea94489 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -691,6 +691,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         }
     }
 
+    if (cpu->cfg.ext_zvqwdota8i && !cpu->cfg.ext_zve32x) {
+        error_setg(errp, "Zvqwdota8i extension depends on Zve32x extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 172ae0f11dc..4ba0a89f4b5 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -39,7 +39,8 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     int xlen = riscv_cpu_xlen(env);
     target_ulong reserved = 0;
 
-    if (riscv_cpu_cfg(env)->ext_zvfbfa) {
+    if (riscv_cpu_cfg(env)->ext_zvfbfa ||
+        riscv_cpu_cfg(env)->ext_zvqwdota8i) {
         reserved = vtype & MAKE_64BIT_MASK(R_VTYPE_RESERVED_SHIFT,
                                            xlen - 1 - R_VTYPE_RESERVED_SHIFT);
     } else {
@@ -88,7 +89,8 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
 
     switch (vsew) {
     case MO_8:
-        ill_altfmt &= !(cpu->cfg.ext_zvfbfa);
+        ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvqwdota8i);
         break;
     case MO_16:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa);
-- 
2.43.0


