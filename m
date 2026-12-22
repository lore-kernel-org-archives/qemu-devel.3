Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB22606A696
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Deq4WXgE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoC4-0004WK-W0; Mon, 21 Dec 2026 19:57:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBs-00049S-It
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:23 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBq-0004v4-IE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:20 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so207155b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901037; x=1798505837; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FaPwJd8d1rgmHh4wXCwPuSqrXXm6H+bwlzvsdHNZkS8=;
 b=Deq4WXgEYA9ZMbE/P+jgyibyLkZ2czvDvt1IxYoFk4u6bBC0c2VhHONXl57FsXkWUr
 yy0Jwl0WgPo8zHjAvUOz2tLU+VJ5bX7pyZ53JfltbYLfmPgpApFFhiE9PDm9KqHG5GTa
 C4+zzzZr6xJfuSh48Pg7dAAItqdJPj+hYFOh9G9mzRX+1QDS+eRGviT2z8IWQEpIbty0
 W+KozMZ/GpTZs3yrSD425A9hetn9t3rxUyXS6JWTO80hGreMXJTYyx78niGpIG6pUC+6
 67LS/e3FDSFTqkpQvv3BRtY5DJb6jweI0AM/XQxHJF3K76l4BZitR1r452Dbh2TyCd8Y
 gGyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901037; x=1798505837;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FaPwJd8d1rgmHh4wXCwPuSqrXXm6H+bwlzvsdHNZkS8=;
 b=dfjMQYiw4DAYUNzYSulFwDHMQRgtD0Mj15Wb5cPGOnsp6vcZ6UkUj9GxRH5qJq1u2G
 oqzPOqgQ97jWmNGYS1lEHu0hZnDfw4doevrXrJXSUlcmYQTivKl5mk63S3dRrAkTlXVj
 mvgZcnAWTkQIGRB3oWKX/6z8HdZ5T7XkcV5yr+7TEzh24akV/nuVabGSVmKRJwyl4a5j
 kRB31RQzDM6/3ykOLWg7kx8ey3BixjEwIZ1xXB0Wlz0lXpQZSIG4b+BWoxJa09E6RiyL
 dfTJc/NGGMeP1SlaArIlT2cKUrpeYi2dvn0Mn+n/AemkLrEOc7tO2RTccWis3wuO8WxN
 POvQ==
X-Gm-Message-State: AB4q+uEEoL/nWZ1UEVz6q1Yiu1kqmknYaW2eFpC1SeiUaM6vNgfO+RXq
 uZ5CTYfodBVtiwQV2f4t+b/Wom7LNe1CFyN40Nxq5JoukQaTHjL9wtuV+slU39F4
X-Gm-Gg: AZFdTZcnKhqNsfZ9Z1/FUEgwI5LrU6ppaTksTlGVD4KyJqoyr0MlB8CNuW/twFe9/1N
 ZkVI24MYVcFNFlvnFRYVK2H0qreiiyMhUldGCch9TL+xl+jL1Ws5qsbprgtoxtkpXkP5L81RBcV
 hMBfVK0lWl5QTyQi9E8RstN9CQyWLxQ5wuYCzwvwNNsp5ietDrLuY+tiZ8iKR4eGh7xGd5woUI+
 o8oW6AFfo9fBKAzJH3Hvirbd9u6w2zZrB9GJQ0/FyjVT+u1tdJ95ftWH18oVMMXJ2LTkYnI1His
 O2SPRzpFeZYPU2iUn5slJ7vBsGQEVa17w0KBIcPC7aYXy70NZcua+yECVRKd55STN2IsxE3cVre
 dTDUr+HooJPM8BuKyVr81Xjs7u0sqKwkG6eozTcAjLRVfdUN5Ee3ZD+wK/wxMNY3e62FrER7Ad0
 QkUOtXwFkSmd3JOd0x3WPV1ZmyGoShCGpARWXVCSVnZuURgN56qX40saLdM1/VZq10naNfZS+hi
 wTz7qNtpME+2H0u3n0VBzXpnn9bjzotgmX4w+Oft8eJwMsegDua3lXbSFyIvm+mGzvVFT4Ur9AH
 3zEPxmBobs3d9bAh6Rvo0DKUC/7bMtXvgponGroeiOITFAnJKvUeTTZZRH0jxjtT6Nh6wQaF1qy
 JmD8pCxmHku7LTw==
X-Received: by 2002:a05:6a00:1f0e:b0:8f2:32aa:2bdf with SMTP id
 d2e1a72fcca58-8f274c0ebe3mr300658b3a.4.1797901037283; 
 Mon, 21 Dec 2026 16:57:17 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:16 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 79/91] target/riscv/pmp.c: move pmpaddr read masking to
 pmpaddr_csr_read()
Date: Tue, 22 Dec 2026 10:51:10 +1000
Message-ID: <20261222005122.284896-80-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x433.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

Commit 53cc9747ed7c added the masking of the WARL zero bits 63:54 in
csr.c:read_pmpaddr().

This works, but it works better if we move it to pmpaddr_csr_read().
We'll avoid doing masking for read values that are being ignored and
throwing GUEST_ERROR, something we can't figure out easily in csr.c, and
we'll clean up csr.c a bit by throwing PMP bits in the pmp.c file.

While we're at it, add a macro for the rv64 pmpaddr valid bits.  Next
patch will use it as well.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216003935.8783-4-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu_bits.h |  2 ++
 target/riscv/tcg/csr.c  | 17 -----------------
 target/riscv/tcg/pmp.c  | 16 ++++++++++++++++
 3 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index cdb6ebe032ac..e063eb0ddf38 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -449,6 +449,8 @@
 #define CSR_PMPADDR62       0x3ee
 #define CSR_PMPADDR63       0x3ef
 
+#define PMPADDR_RV64_RWMASK    MAKE_64BIT_MASK(0, 54);
+
 /* RNMI */
 #define CSR_MNSCRATCH       0x740
 #define CSR_MNEPC           0x741
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 20eab5dc33a6..b62f063126b5 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -5826,23 +5826,6 @@ static RISCVException read_pmpaddr(CPURISCVState *env, int csrno,
                                    target_ulong *val)
 {
     *val = pmpaddr_csr_read(env, csrno - CSR_PMPADDR0);
-
-    /*
-     * For RV64, bits 54-63 of the address registers
-     * PMPAADDR(0-63) is a WARL zero field (priv spec,
-     * section "Physical Memory Protection CSRs").
-     *
-     * We'll have to add an annoying TARGET_RISCV64 gate
-     * here to avoid complaints about masking bits 0-53
-     * of a potential 32 bit target_ulong '*var'.
-     */
-#ifdef TARGET_RISCV64
-    if (env->misa_mxl == MXL_RV64
-        && csrno >= CSR_PMPADDR0 && csrno <= CSR_PMPADDR63) {
-        target_ulong read_mask = MAKE_64BIT_MASK(0, 54);
-        *val &= read_mask;
-    }
-#endif
     return RISCV_EXCP_NONE;
 }
 
diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index 5ea52d55a84b..cdcdea64d8dd 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -673,6 +673,22 @@ target_ulong pmpaddr_csr_read(CPURISCVState *env, uint32_t addr_index)
         default:
             break;
         }
+
+        /*
+         * For RV64, bits 54-63 of the address registers
+         * PMPAADDR(0-63) is a WARL zero field (priv spec,
+         * section "Physical Memory Protection CSRs").
+         *
+         * We'll have to add an annoying TARGET_RISCV64 gate
+         * here to avoid complaints about masking bits 0-53
+         * of a potential 32 bit target_ulong '*var'.
+         */
+#ifdef TARGET_RISCV64
+        if (env->misa_mxl == MXL_RV64) {
+            val &= PMPADDR_RV64_RWMASK;
+        }
+#endif
+
         trace_pmpaddr_csr_read(env->mhartid, addr_index, val);
     } else {
         qemu_log_mask(LOG_GUEST_ERROR,
-- 
2.56.1


