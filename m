Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D393606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=BlE8a1mp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQLB-0004Tn-7z; Tue, 01 Dec 2026 11:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJb-0008MN-Ov
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:53 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJZ-0005LV-PY
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:47 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f048476ab9so82754765ad.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140964; x=1796745764; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=70lNMUmW0EHLKVwTyqxlblS9PGhCO4eW7qamqyng8vo=;
 b=BlE8a1mp/3yprS7mFs0k1+8jRXR4ATQajmIdtsHtHdAkG4KsFh4e1RgL6lnOD9H53Y
 UcSm7n9lqKYJXcsESHpvJCXlOm3sJIPEiK9dst6hYH2+rYcIY5Y1clMu+tPyptaB/Qp3
 wcHSbRLjNxE5Q7dWIvGyZFSHAgvsVG2uQpHn166FsRE3BQvexL4lES10opRikvfLTCZ1
 GbsItvswy08RShXj3mVAK6HccxCyZP55rB0yPeEH0DNbYhd80eBMUUrJLRRVMWPjRJfw
 flyWw8CXuzkKQ8z0lB3sSYGXVfRU/MwjklzyvjDVuNosnWjNN2vzJFKdV6tWP0wVPXXa
 +rrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140964; x=1796745764;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=70lNMUmW0EHLKVwTyqxlblS9PGhCO4eW7qamqyng8vo=;
 b=NcoGoQEqZ9pLLDpqglkICVJJg57LXlZZDZPfYyDkpjQMNgOvy7xm2SxeviQeOxhoNY
 UHRselnwPCclAhfn1xDi0a/4ye7Ddf4PLuZQasbkN1cuk34b5MOiu7FAXdqB8WuHnrok
 RUt0i57m+NSKjWn4MqYm2Fz6tqn5ZieLEimh/J4qP4znxJMuwJVjR9//HcS/i6SqDtgF
 tBP2rSAwC9aT7i4pALdZqCkeDX+YvhiFtl7L9Q3B1c+Dz4arB+cvvdp+z5ce9BrPZP9p
 RN7eWvnaIsPHOzKCw6LomhrUVA1al5m9mNSSJCkL2t7OV6EiJRP8SEtXqlUh1yjZXKeT
 rygw==
X-Gm-Message-State: APuU4Z9pxiZCffqSd7LYS9fGqWQDq95ASvdFdSPVHXplyZ67AhR6jK1Q
 hYJw/IiDl3R8aMFbxui9iUB7wGfWy5EViIRrS/iVBldb702IuFa+FjO2uzPeScOky9Ow7u56P4U
 8iq966jq080jkNeRfxjVRp/8AGEXKJ6+xnZVSnRIDcPw8kvRbTwYbK3a8HA2HYy+6I8ZvVvLprD
 E0wRWxBVREk3nJBTHBdY+yMVMAqrUYrNspDvBrdt8=
X-Gm-Gg: AZFdTZeO1AgwYcy01+Ybx1RsKqjktyiSOBB4eEfOvNLDGvot9NVhIfE2slVCOA2vC3X
 m+co3WTHgpMu5kqGQ4lC7wWDSk7HtUDAgQV/W7uXo8SBJFSw0FZd5dpYgTRz9aXg7kEBSItbGrC
 V1B1QjI2/vTELzF/OPHigLtH2XeAdOUEhZ22WvklFRlbUxR8EF4iAcNWQNK9wjdqozlp1X1wkbQ
 pET/MTfQGInn/THnVdG6Jm0p6rt11HYMw1JWxIJlixmmvJHHVHJaakgDmWGY0qAxNeppEng1b3Z
 +UhhIj8R8QmdrTBsWuc1V11sguFzSWALUnGegj8BSwn0wBgR9SNpKYHF/Qmv98JKgGn5K7yNs/Q
 tGykzxm2R7gj7aO/mogAFb8FAXNW9AzPeoXSZFkIKf3PkCAcb0MhNEZSFdPFJnkiKVxote21Fp5
 zX96NqxDgTxJkAdGFwHm0OAS85meP7lhJc3dsSdJrDwiPphAAXdHWo7mMRbKmY/+8628t5jB1cu
 OhM33Bf+u8Td3oMHtS61tvf3E372oxt5x7ifBJ1B0Bi7XFTexJLfIqCEOG6SU4R+0K+fkljEZOx
 VkPiyszyWgOljWTNpW0O/5SRQMfuiXd37M59bmjqHoMHK0dLkcSLsmHP2xK4v1y3/T753xENPPp
 8F0e992g6Dpioe9YdZd+Cs3KVZxwuwRJHw1rn5wuyuW7scBX2d6QqJv78JcWyBOKlB/ohifSHLr
 9ReZpYgfaBZ6VE7Q==
X-Received: by 2002:a17:902:ef45:b0:2f0:39c6:8ec8 with SMTP id
 d9443c01a7336-2f03ef4430bmr394801385ad.2.1796140963647; 
 Tue, 01 Dec 2026 08:02:43 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:43 -0800 (PST)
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
Subject: [PATCH v1 30/38] target/riscv: Add cfg property for Zvfqwbdota8f
 extension
Date: Wed,  2 Dec 2026 00:00:50 +0800
Message-ID: <20261201160100.1911581-31-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x630.google.com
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

Add CPU configuration property of Zvfqwbdota8f extension which depends on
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
index 69997c5d8b4..2e1fcd3d1ba 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -236,6 +236,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zvfbfwma, PRIV_VERSION_1_12_0, ext_zvfbfwma),
     ISA_EXT_DATA_ENTRY(zvfh, PRIV_VERSION_1_12_0, ext_zvfh),
     ISA_EXT_DATA_ENTRY(zvfhmin, PRIV_VERSION_1_12_0, ext_zvfhmin),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfqwbdota8f, PRIV_VERSION_1_13_0,
+                                    ext_zvfqwbdota8f),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfqwdota8f, PRIV_VERSION_1_13_0,
                                     ext_zvfqwdota8f),
     ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfwbdota16bf, PRIV_VERSION_1_13_0,
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 80750db1ccd..0385b58de0a 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -106,6 +106,7 @@ BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
 BOOL_FIELD(ext_zvfh)
 BOOL_FIELD(ext_zvfhmin)
+BOOL_FIELD(ext_zvfqwbdota8f)
 BOOL_FIELD(ext_zvfqwdota8f)
 BOOL_FIELD(ext_zvfwbdota16bf)
 BOOL_FIELD(ext_zvfwdota16bf)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 8684e4c709c..a52637f5ca9 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -726,6 +726,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvfqwbdota8f && !cpu->cfg.ext_zve32f) {
+        error_setg(errp, "Zvfqwbdota8f extension depends on Zve32f extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 855b5b1d734..40da1e43546 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -40,6 +40,7 @@ static target_ulong vtype_reserved(CPURISCVState *env, target_ulong vtype)
     target_ulong reserved = 0;
 
     if (riscv_cpu_cfg(env)->ext_zvfbfa ||
+        riscv_cpu_cfg(env)->ext_zvfqwbdota8f ||
         riscv_cpu_cfg(env)->ext_zvfqwdota8f ||
         riscv_cpu_cfg(env)->ext_zvfwbdota16bf ||
         riscv_cpu_cfg(env)->ext_zvfwdota16bf ||
@@ -96,6 +97,7 @@ target_ulong HELPER(vsetvl)(CPURISCVState *env, target_ulong s1,
     switch (vsew) {
     case MO_8:
         ill_altfmt &= !(cpu->cfg.ext_zvfbfa ||
+                        cpu->cfg.ext_zvfqwbdota8f ||
                         cpu->cfg.ext_zvfqwdota8f ||
                         cpu->cfg.ext_zvqwbdota8i ||
                         cpu->cfg.ext_zvqwdota8i);
-- 
2.43.0


