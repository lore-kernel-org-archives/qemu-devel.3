Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D44606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmjvj1My
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoB1-0000oy-H9; Mon, 21 Dec 2026 19:56:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAr-00084v-At
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:17 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAo-0005B8-MY
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:16 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8f22cb83019so153546b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900973; x=1798505773; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9//P7+CbjovCxQyDhZ8xSu3Wi7Ivhn2be2WoSztGmOc=;
 b=gmjvj1MyThcnJA9DmfNIpUrBGYgihEa0y5aCes3Irqiz0nq0QeP/V6kN3FTawW0ROV
 /35TsBPKeyMtYu52jUwKCsOrr8+TvVa6QCAXxv8AOdu2oMWXFiL8rsFk4lo+ASvgvQ1/
 ri7zpu8mnbtlz7ULWjn1kpw3sG63RrPc3Et/WyVizAgkFfVrATTK2QxK+6UOHEFavvRY
 7dYqSJSVbh+Yp8aglIwcJOJBf7FQBRv8aZgJfsFsRi1T0PZsZIKiAoDU/V1+6fyXS0eF
 Fys072NOV8BcebzyvRGjIzsvHY07czzN92V3RIFYYgiKxMktMPZWj5riDnQzUV0hwOXx
 1zRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900973; x=1798505773;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9//P7+CbjovCxQyDhZ8xSu3Wi7Ivhn2be2WoSztGmOc=;
 b=SeKWLpSiVtOBEeyAl8xgycxA2R+QD+c1AtEq7X4101AL1N4CkxMAaLcDqplAOGt2ih
 u8Mv8f9M39syszWemckyslr3/4mCoSQwwwKxXrqOcORD77ju0p+2udNvRB1Qp8Y+uEMU
 oPQdAHcYd5HFFyjaJpNO9KeOmejgqMhrOYln/BFBVQf6a5vPVwMx2sb5VdQupcLoM2JH
 Td0mIOlbX3XWrMfozqeoOUdmKxvbDExAfc7PjnoPBqMG9LzijKeDSGFKbKuYCVp/YXMv
 JGzBiqGww/IQWe/OgU814tLBYJXRVhoXWh+Cg4k3C0DxjAYxFvUSirqG7wB955foaiPR
 kY/Q==
X-Gm-Message-State: AB4q+uHio2ZRhUsb9ZWUiYzdz7JFlsL1ruAYr+D7krRw4c+Nd1wjavYP
 SN0EgbZw/0tLY4pdUrU9i/N2sV5FgfLAN8syrnEJLMyXNRZdCyOoLbfUD/zT8DYP
X-Gm-Gg: AZFdTZeTSgz8WokVHXAiZd/tOH6fbvdfIpdwevoQuQKgPtqGM3X40Pe/BVbfUCWsu6s
 qkdSHhgKcgJhiDf6yzEt/pjm5aCJXT/ZguhvRo6chDI4Cb5AX41WXHSxFSQp98b2lCwf/vv0LPM
 jzW0sGZ+Ej09gspCLqsi5QSISjPODXI6EhyPnjP6tGX4jNvyfO0W9MMlytVcy264THalWk1pP5K
 5NQrfrCDjx01nYdWPvvF1ZPZN2iZKc0hY3Du23wcG23rJj2znwThLJlC6rqRHaTo5uY7wqyTojG
 3YtsGmiDhta+3qlIjSSDo3hBIU5nzUHRPp3VjYmWdd/z+9XOT28rOg3tjpOiAiHqsdgSwQzlddN
 exZ43d/Dx+g5AXq6MhPkIHU8Pc/yvPNKPDFXjt3HTZ16tnODdiGfxNBvPKSKK3Mr6qJSmxocHis
 QaBVx/sb9G9H+RzIXsPMUmz3kAuE9OZYDj7kJovJhWeMa5hSDHpHXR8gpZHooXC0E2hxIE6vIPs
 vPJdO1lHWU0Qh3VuGfRCaetC1kS+rEJorvTUmijWUoEEWR9+ZUZ4bmPFnIhThhHnTARVmo8xsL5
 AulT27qqestC6AasS46ZFCnTC4ZEBKgkVDq08XtHXJNFn7SQpTtrmUOtmg2uttCBgcyt
X-Received: by 2002:a05:6a00:448a:b0:8e1:40a4:f0f2 with SMTP id
 d2e1a72fcca58-8f274d70a08mr257829b3a.22.1797900973371; 
 Mon, 21 Dec 2026 16:56:13 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:12 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 56/91] target/riscv/tcg/pmp.c: remove no-op in
 mseccfg_csr_write()
Date: Tue, 22 Dec 2026 10:50:47 +1000
Message-ID: <20261222005122.284896-57-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x429.google.com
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

This is a no-op:

  val |= (val & MSECCFG_MLPE);

Doing an IOR with 'val' and a bit from 'val' and storing it in 'val'
does nothing. 'val' is unchanged.

If we analyze the commit that introduced it we might have a hint on what
was the original intent of this line (a bit clear ... maybe).  We're
going to rework mseccfg_csr_write() in the next patch though, so instead
of trying to figure it out we'll just remove it.

Fixes: 4923f672e3d7 ("target/riscv: Introduce elp state and enabling controls for zicfilp")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-14-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/pmp.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
index 021ec978b5db..17ec81f02816 100644
--- a/target/riscv/tcg/pmp.c
+++ b/target/riscv/tcg/pmp.c
@@ -720,11 +720,6 @@ void mseccfg_csr_write(CPURISCVState *env, uint64_t val)
         val &= ~(mask);
     }
 
-    /* M-mode forward cfi to be enabled if cfi extension is implemented */
-    if (env_archcpu(env)->cfg.ext_zicfilp) {
-        val |= (val & MSECCFG_MLPE);
-    }
-
     env->mseccfg = val;
 }
 
-- 
2.56.1


