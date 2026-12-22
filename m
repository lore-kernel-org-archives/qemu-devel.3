Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0552606A69C
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXDKM45t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoCh-0006Ak-8P; Mon, 21 Dec 2026 19:58:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCM-00066y-H3
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:50 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCK-0000aw-Jw
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:50 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so1684865ad.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901067; x=1798505867; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=01TWwwYMB9cGzN3UUsbmb46IPdzqw0fw3Y0VzYBVSk8=;
 b=SXDKM45t4NAK9l/0SyvaXyoGxLvfFLDvO+IYv+vWWr9ts7I5ZNTjYwA2U0j9DzEdPM
 7NIN/SYc4E+2Xx4ViwIme61QST41VkyLlmVtGxhwy3cqGkPOJNxoI35RcNBOta27VVix
 sUVwihhwIiI3G2Xy3O5f4MCeOU/XLt0xg6e0j5eQJSZ5R5uOcF9AMToT6ENXEWFG7Vwx
 tw6CmfhAl7+DX5E+5EyOZbaZ9xPxY573dIhr57/JyAGkblVg/+xAuo8X9Zx0Y2Pev1XK
 hXuidaqtWcGNFYghYh5+hkIP1ItQicc6uKxZVNDaFwg8Yda+PIdCXRZNlANZLSstL/GP
 +TPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901067; x=1798505867;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=01TWwwYMB9cGzN3UUsbmb46IPdzqw0fw3Y0VzYBVSk8=;
 b=h877mUKKcPsXLkJiqm/JnzKJx3f+gA+1VYr2+uJvUBqJFiqH3lX7813BKFTwLRuVv3
 sw4vcuJ1UgbBikCjWlgBQ98bEoSGKwnIgrVdkrhz0Ryqjbf2QX8+D91OCJEGDvghUoFd
 vcgsklgxDVuOStVfftir+ENBYmagasHzzNXRAxM3+C2zMMZgtlDro2SdnGSDPhGvpk5Q
 xGlfu1xMZd6EyO6X525P9F0I6xqiWIbYsX83cdTw44+R932iA9YCciVewKe0rthGudoi
 spfJQ9wFPJBG6+D0P+zy3RaEx1/AE7bbz7iW8QwjRFxW34HQk9wm6LlkqDzCpcBf2t+0
 1CrQ==
X-Gm-Message-State: AB4q+uE0hCV9Grj3fMGyoRp8t+f/apoEdw1nmOinfNGH2OBgX4XJSkbP
 emkqXfkoCWY8Yf/EJ+1lspamXHX8rTbaazCIi4G0mt2A3gxmSDBHyNfpznl+s9iC
X-Gm-Gg: AZFdTZfoIsypGouIIPIBNGM+mxGz13G3Lsv7D2gWtdQM2IIFJ/EFOVc5Bm2MykQPROA
 TLfGpG4yVGZ7JbtESnQml86OBUC5V159/UrGc0nkNynYDqcuIK2K7EegvjlG11EjBaZvFFV3lJz
 E5wz+5eOUjVgqzWvTz+13sA0rQB+L7Z1We1NVEKNKB17amNfVVDgnUYJfVQoZrbcUvrgeTstl2A
 Om06OZLO2kqf6aHPpAf4YDwwj5atrXkAsHKrCTaHdkSJwHr0GTucHe6T4DLwynruMpuCv0Drchu
 0+MaX9jmdOWbsx/aHRh7cUJxo+k1cLD1nrjF68OeSOmKHuuMnA97AfLBNI+02z8vnoBJ4RfuNEx
 +y6eLoNEwgv1wcMWs1an84aE7+OiSlmd6VH6kuogQkMAC29GBYnlykLNghBazKayRLNj3k9M86d
 U+pqQx0hPpUgIZvSc9UkcXrym6ZWicoho+5jjWtuEfzh/dyLAlIL5V6QFdzHcH5j7f3mGXAOMlJ
 QVkhNmu2KgQeckDWH5GJ2vhPXHFdVNfkd8b7WUShUshqQiuhhe6RtFBoiznHl3bXJ5I5iitDdes
 G6hy3EhBDcKtqvC+dUU5m70hsJUlp80bGqolhM5woVh2TS2pHBtE/A/fOeNpzMO4nnl4
X-Received: by 2002:a17:902:fc46:b0:2f5:6154:e2f9 with SMTP id
 d9443c01a7336-2f7723a526dmr2243095ad.52.1797901067163; 
 Mon, 21 Dec 2026 16:57:47 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:46 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Dmitry Kokorev <domestos48@mail.ru>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PULL 90/91] target/riscv: fix WPRI handling in mhpmevent CSRs
Date: Tue, 22 Dec 2026 10:51:21 +1000
Message-ID: <20261222005122.284896-91-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=alistair23@gmail.com; helo=mail-pl1-x62a.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Kokorev <domestos48@mail.ru>

Writes to the mhpmevent CSRs can currently modify the
reserved WPRI bits 57:56. Fix this by ignoring writes to
these bits when writing to the mhpmevent CSRs through both
direct and indirect CSR access paths.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4722
Suggested-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Dmitry Kokorev <domestos48@mail.ru>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261111200924.49157-1-domestos48@mail.ru>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu_bits.h | 2 ++
 target/riscv/tcg/csr.c  | 9 ++++++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index e063eb0ddf38..1c3b500888dd 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -1177,6 +1177,8 @@ typedef enum CTRType {
 #define MHPMEVENTH_BIT_VSINH               BIT(27)
 #define MHPMEVENT_BIT_VUINH                BIT_ULL(58)
 #define MHPMEVENTH_BIT_VUINH               BIT(26)
+#define MHPMEVENT_WPRI                     (BIT_ULL(57) | BIT_ULL(56))
+#define MHPMEVENTH_WPRI                    (BIT(25) | BIT(24))
 
 #define MHPMEVENT_FILTER_MASK              (MHPMEVENT_BIT_MINH  | \
                                             MHPMEVENT_BIT_SINH  | \
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index b62f063126b5..8202d55103a4 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -1239,13 +1239,15 @@ static RISCVException write_mhpmevent(CPURISCVState *env, int csrno,
     if (riscv_cpu_mxl(env) == MXL_RV32) {
         mhpmevt_val = deposit64(env->mhpmevent_val[evt_index], 0, 32, val);
     } else {
-        inh_avail_mask = ~MHPMEVENT_FILTER_MASK | MHPMEVENT_BIT_MINH;
+        inh_avail_mask = (~MHPMEVENT_FILTER_MASK | MHPMEVENT_BIT_MINH) &
+                         ~MHPMEVENT_WPRI;
         inh_avail_mask |= riscv_has_ext(env, RVU) ? MHPMEVENT_BIT_UINH : 0;
         inh_avail_mask |= riscv_has_ext(env, RVS) ? MHPMEVENT_BIT_SINH : 0;
         inh_avail_mask |= (riscv_has_ext(env, RVH) &&
                            riscv_has_ext(env, RVU)) ? MHPMEVENT_BIT_VUINH : 0;
         inh_avail_mask |= (riscv_has_ext(env, RVH) &&
                            riscv_has_ext(env, RVS)) ? MHPMEVENT_BIT_VSINH : 0;
+
         mhpmevt_val = val & inh_avail_mask;
     }
 
@@ -1272,6 +1274,7 @@ static RISCVException write_mhpmeventh(CPURISCVState *env, int csrno,
     target_ulong inh_avail_mask = (target_ulong)(~MHPMEVENTH_FILTER_MASK |
                                                   MHPMEVENTH_BIT_MINH);
 
+    inh_avail_mask &= ~MHPMEVENTH_WPRI;
     inh_avail_mask |= riscv_has_ext(env, RVU) ? MHPMEVENTH_BIT_UINH : 0;
     inh_avail_mask |= riscv_has_ext(env, RVS) ? MHPMEVENTH_BIT_SINH : 0;
     inh_avail_mask |= (riscv_has_ext(env, RVH) &&
@@ -1540,7 +1543,7 @@ static int rmw_cd_mhpmevent(CPURISCVState *env, int evt_index,
             *val &= ~MHPMEVENT_BIT_MINH;
         }
     } else if (wr_mask) {
-        wr_mask &= ~MHPMEVENT_BIT_MINH;
+        wr_mask &= ~(MHPMEVENT_BIT_MINH | MHPMEVENT_WPRI);
         /* wr_mask is 64-bit so upper 32 bits of mhpmevt_val are retained */
         mhpmevt_val = (new_val & wr_mask) | (mhpmevt_val & ~wr_mask);
         env->mhpmevent_val[evt_index] = mhpmevt_val;
@@ -1569,7 +1572,7 @@ static int rmw_cd_mhpmeventh(CPURISCVState *env, int evt_index,
             *val &= ~MHPMEVENTH_BIT_MINH;
         }
     } else if (wr_mask) {
-        wr_mask &= ~MHPMEVENTH_BIT_MINH;
+        wr_mask &= ~(MHPMEVENTH_BIT_MINH | MHPMEVENTH_WPRI);
         mhpmevth_val = (new_val & wr_mask) | (mhpmevth_val & ~wr_mask);
         mhpmevt_val = deposit64(mhpmevt_val, 32, 32, mhpmevth_val);
         env->mhpmevent_val[evt_index] = mhpmevt_val;
-- 
2.56.1


