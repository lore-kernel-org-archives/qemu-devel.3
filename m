Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2DA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vdz7wcnN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSLr-0002P8-IS; Tue, 01 Dec 2026 13:13:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julietmathis2004@gmail.com>)
 id 1xYSLl-00027Z-4o
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:13:10 -0500
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <julietmathis2004@gmail.com>)
 id 1xYSLi-0004PF-AZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:13:08 -0500
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-71aea92f666so7807591eaf.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148784; x=1796753584; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5NrqNKnUjmcid6vyHbHF5XoYAVBytzRB7FLtWA4VVC0=;
 b=vdz7wcnN7OFuXDi5iRWIc4wCIxMrA6gktZ8QrsplC2L3Frb7XMJlXcdtdMFwgAZEn5
 R5BmOnpzZtBm0VOxVydM6yqfx5QP+qcuNOXHbEjC1WjEIyNPnrwxnQprv+Fc3MnEdCJV
 wjIvE89QK1o41+EbgWy0flJWHO8hWDNiniZwgDHdZ0ZyvuQeUkvCwKZlXWH/k0q2NTQm
 m5ilauV1rxY6nTTvm9xE7ltJFmM+/RpNsn2DNVrLx7AdNWjdu5xCLr4nlV5Fd6J7vFS/
 yJuOeFvk8Eq0PC+x/r1pW2hPyplVylcHQaFY0/2162ZJ5D3/U2XAFfJ7dwVcZJJtKIZM
 5zVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148784; x=1796753584;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5NrqNKnUjmcid6vyHbHF5XoYAVBytzRB7FLtWA4VVC0=;
 b=NvS4a7CVB1kuNKXfdP3x3eTkMN3aegvNb25+1x1QbYbA0jJmskdaQ7MvXXncY0Gjwv
 ZXebplu+auLvd0I10c3vJmIlOkB1E4E2yfCrVN6J6PJpmr823OiwZR0fan68uqXDTec0
 Wwk/cCocNajWkzoUGmb5E5zS5hjdCl7w+O1LQSDgU3wXkzDEEXJa+PNPb/ElrqlaP33o
 Z2SAwEP8X60SpkSek8TVxswPIxnSCNRIC7e+PXrjeCOOGwohsseQ+d5yhMjx+3o00kVD
 zhLAPgp3Gc8edwPXlWE+yD2qdVDaJ8znTWRJmUCKvCGnlwEL7pFL/QlBLRhE3OA3bJfQ
 deoA==
X-Gm-Message-State: APuU4Z9bONtD+r9HztmKMlg8OCMT7hjRr+/d7fgstADCAYA5VDm7n681
 fcz13G5ORaii0z4VqSDLiMI+qboo/bWhc2yds0N0Eiy1bcHdOLGqaTkOnfH9Ion7
X-Gm-Gg: AZFdTZd8znjmNKqbOjSiShQpfr41lvrh+2j7vdO0UZjLfbBZE5fZ8IunseKwFfc4exI
 BwfdUIfo9br7fqK37BjVK9tJK23+2v/xpDrNP826Gpt89AZpHrbB8dZX6n97KH1FdarhyqUxCvt
 Uxq7H8pbtDAS1xCqXrjvjUPaC48AF7hurrM/AYzz6C31xUGGoAai/JZW+TdgTj/8ZMGhstiCuJ9
 5DyVJaex/FHuVUc7c1NHJWgC1FoJ1r/UF6DFx2DOk6XS/ctVNkiXVeaXUycrnsDz4/h/MbFgHnZ
 mjev32ujeSqOowuloMWakEf1hfb7XX5ImOsPZJYS5l8ZlkJ1xcGNHlErca7uEoIv+agGC+gwpbz
 ys2EOIVFIeVNGIG5t6467Hrir9msTvqC2nJBFAP9zmrUhgSJAEY4LiPUFU/IYRqb7ZdG6Gi9EM3
 aN17jH6gE7dtHec3671NTiBckcpQcvyNBchwbEdQw8dm5dV4C8N0+HqqPhTOJzcPM9TX0UVWsxR
 pq/1NcB85L+7w5tDnXXO4vazpKKRGR+bHs6e31fi1qK0WlYV2iz6FtHb3PXwynGpH8V+Mu9mKXa
 LsDsbu1mieOGa+EhEiHdmUusoB43BcdZgn8mnXu8NlYlZyLkyye3gnvr0bLWeaPyh80S8PKZmkB
 pteNvO81Wlj6wE4Si/I5/8DQBcXnw3szPuz2Nnd+4E8wqD1FLue6ceu1LcSAmIUMT
X-Received: by 2002:a05:6820:1627:b0:71b:911c:9d67 with SMTP id
 006d021491bc7-71bc240a4c3mr4566037eaf.42.1796148783608; 
 Tue, 01 Dec 2026 10:13:03 -0800 (PST)
Received: from larptup (nat-128-62-96-241.public.utexas.edu. [128.62.96.241])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b380e5472sm27724520eaf.14.2026.12.01.10.13.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:13:03 -0800 (PST)
From: Juliet Mathis <julietmathis2004@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Weiwei Li <liwei1518@gmail.com>,
 Chao Liu <chao.liu@processmission.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Juliet Mathis <julietmathis2004@gmail.com>,
 Samarth Sarda <samarthsarda@utexas.edu>,
 Dana Coates <elladana.coates@gmail.com>
Subject: [PATCH] target/riscv: fix scountinhibit clearing non-S-mode
 mcountinhibit bits
Date: Tue,  1 Dec 2026 12:13:01 -0600
Message-ID: <20261201181301.2133-1-julietmathis2004@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2c;
 envelope-from=julietmathis2004@gmail.com; helo=mail-oo1-xc2c.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to the Smcdeleg specification, scountinhibit is a masked alias
of mcountinhibit. mcountinhibit includes bits for counters delegated
to S-mode and counters that are not. A write to scountinhibit should
not change the mcountinhibit bits of counters that are not delegated
to S-mode.

write_scountinhibit() calls write_mcountinhibit() with the intersection
of the value being written and the env->mcounteren, which clears the
mcountinhibit bits that are not delegated to S-mode.

Merge the bits that are not delegated with the bits that are delegated
from the value being written. This preserves the mcountinhibit bits
that are not delegated to S-mode.

Fixes: 6247dc2ef70b ("target/riscv: Add counter delegation/configuration support")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4831
Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
Signed-off-by: Dana Coates <elladana.coates@gmail.com>
Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
---
 target/riscv/tcg/csr.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index af444e3e6f..da2bd767c8 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -3164,7 +3164,10 @@ static RISCVException read_scountinhibit(CPURISCVState *env, int csrno,
 static RISCVException write_scountinhibit(CPURISCVState *env, int csrno,
                                           target_ulong val, uintptr_t ra)
 {
-    return write_mcountinhibit(env, csrno, val & env->mcounteren, ra);
+    target_ulong inhibit = (env->mcountinhibit & ~env->mcounteren) |
+                           (val & env->mcounteren);
+
+    return write_mcountinhibit(env, csrno, inhibit, ra);
 }
 
 static RISCVException read_mcounteren(CPURISCVState *env, int csrno,
-- 
2.56.1.windows.1


