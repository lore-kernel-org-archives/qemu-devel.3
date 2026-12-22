Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A0D606A6B6
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLYGSUTP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAp-0007pO-29; Mon, 21 Dec 2026 19:56:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAB-0005fQ-3j
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:39 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoA9-0007iI-IO
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:34 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b9515fb1b8so110656a91.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900930; x=1798505730; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E119h+7Xr0cOdAhXkrcJbYgPWEFTLvR0dbdNyVwI5cI=;
 b=jLYGSUTPHslpZX4hDYukmXZrLQ8qReK4y8Nv/hqhMzC6RxWIgCqsdGHOyDne0wLB0n
 xvFitNGDxWfxHuwXDT7UtmqARUJstrBbccEQhMgnpbXNuMPnvf2amJrC5bqZwIyPE5/0
 ScFoFj9Pw1nloyaGSZgVOob4a71ZXsY2YZwKns+iCoMkGDGnb/Q3enpuU9LUZDK9BwJK
 XwgVCpcG12Ur24jB7NVkEIQCcwMyEBrY3UecGCuf+z+fv4LsHioCqcRYPqycx5OVxW3g
 DdFc9ReKICBUHf5USJ6mM+vxk8KAWLJ1kbPz/4V4mrWPuYBN/PIaiz197J0AuXw+ermw
 hvgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900930; x=1798505730;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E119h+7Xr0cOdAhXkrcJbYgPWEFTLvR0dbdNyVwI5cI=;
 b=EPge2sDtA9e5H6QDATfg/8AozHjGlFHaDDUGBINIt6qj9+4+jPOI1rOYQH028FEY1q
 +oqTMLlnPn5/sNkXLfdlAlwo2fAesrF6IXh4S0BPqTfONGYe0AOYWehrmBM1RNi8noX5
 UhqFIQ4oyeTkfMh7qOC1yTWAwftmZ7GNW15LYuqodLLOhZS0C3VlVbtMqXgWRhsoUqo+
 tO8TxWabaGI1O5D8bAC/YYZSdQoYijLR94os+CUpLc9nnWWP2e5KjRDzeMNQCYvnUMuU
 jTZqO1pTNGxdOnUVRg4g5ZRjxCc5769V/OVyISXnQBb7wORm8v4R5mR3325aaeq0SnQu
 cX8w==
X-Gm-Message-State: AB4q+uHiYlImw3FpOui619jZZxsVALrOzcYhpInKGNEaikHxFn6qtiGv
 K3xqggPD9Lxv3H39ezl7lOd/YaWp8dJ+dLGsTC8l0tsl1dz74cN+wxn5YroMBA/u
X-Gm-Gg: AZFdTZdZoFog3dPo4XdZgTcU09xib8yrUZZkDGX362a6Y5FteQOqkotxmro1GMPt2G/
 B3rFEm2dkCX8+LDiESvL9GhP0/fUG/oh7UMKIODHDYVig021+nvW0gPpiLzApGioterkRFgzU/C
 K0thSFEgwhBIQw1uCUDUDPESZt51K1GPwGh7BeFSoTtudxOmZP5mWLnbPhlcwOgE4xonPlei2Mo
 5ua629Usx/P6eYmlOmIolRIJjmYc9aLm8607DlshaiinBHu5mj7flYG3I3jsd+6H/0SLiesIglv
 TK09yx9lFcWahAS7gOcUs/yhfLRah5eSWmlVhr6zHlU+QnApK8xInnpGHFNLYftq3PMp3vsBuOA
 oyZA/vlEt25B2TH0SSVWTXTbSH5muuLuy3/WfP07LTFfwVtMNJMIHSzgxhJYtvlyO50ik2IaMkZ
 GYplinRRu7kIi1R9X+sn9rGXyxcxA7LoOs86Xwnz5PvD5bj+gbAkHAwRO1hpnru5AMJgcqWVkn4
 DwUpLga+DqMnYtevAfgXxb5uHpZdZSrZwvW+YmG5m3n8zvpvEvFINS8tqJZpS89VqjBGf8Lbwn2
 GdMLJVoVw+OkzKANWWEOh7nNOvlkzJS5BjnMl2Xk84Vp2r73fc6C9uT8O9N5CMgxaoykn3oBAWy
 9k6x4XKH7pTJnTw==
X-Received: by 2002:a17:90b:390f:b0:3b9:c02f:6b66 with SMTP id
 98e67ed59e1d1-3bbbb5c12d4mr474677a91.39.1797900930344; 
 Mon, 21 Dec 2026 16:55:30 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:29 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Nutty Liu <nutty.liu@hotmail.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 40/91] target/riscv/tcg/op_helper: avoid env_archcpu() to
 access cbom_blocksize
Date: Tue, 22 Dec 2026 10:50:31 +1000
Message-ID: <20261222005122.284896-41-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=alistair23@gmail.com; helo=mail-pj1-x1029.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

There is no other use for the RISCVCPU* pointer aside from accessing
cpu->cfg.  Use the riscv_cpu_cfg(env) inline to retrieve
cfg.cbom_blocksize instead.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261111065815.167869-2-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/op_helper.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index f9c79fe6b900..d7af56ef6172 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -229,9 +229,8 @@ static void check_zicbom_access(CPURISCVState *env,
                                 target_ulong address,
                                 uintptr_t ra)
 {
-    RISCVCPU *cpu = env_archcpu(env);
+    uint16_t cbomlen = riscv_cpu_cfg(env)->cbom_blocksize;
     int mmu_idx = riscv_env_mmu_index(env, false);
-    uint16_t cbomlen = cpu->cfg.cbom_blocksize;
     void *phost;
     int ret;
 
-- 
2.56.1


