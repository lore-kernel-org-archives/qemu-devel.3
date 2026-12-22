Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ACE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyCeeA74
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBB-0001cn-B7; Mon, 21 Dec 2026 19:56:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoA3-0005Ul-3t
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:30 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoA0-0006OL-1h
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:26 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so206050b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900922; x=1798505722; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=THeDhdqpK7oN0OWpebBUhYBDiZI0aSvw6z3IQEBFE6k=;
 b=uyCeeA74OBeGwTYzfY5gLeoAnAVjclesCRWivzLOAiZsxsF2uuiiOPIfQjhvEQgmuq
 LWCAaMdHkiOMyQDa3/+6HULKkJbG2KENdlep9wWslQhegUR3MstzqH103wzmfQylPlnC
 sdnVksUuJi+kFo35OGRUxqSs72Lf5eYcU1sdqgxbhjvrRk9O2v7NYZFa4WeBgs/U9AD2
 gSVOykWsR8aUqT4E/DKStFDaF6x6n2NvHOZ99WObg/paW1hajil29JnQbfa4IaL3I53x
 pJOqSttP4FQzat5o6hPpSFmAYp/+0A6C7wWv78hkQg90vGEPrEZZ24z41nCV8JCrV51I
 /ZJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900922; x=1798505722;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=THeDhdqpK7oN0OWpebBUhYBDiZI0aSvw6z3IQEBFE6k=;
 b=kCIk1jm+zifScnnCIoa9A756xcHOW3q0dYxX5jTKnWNCUeawQz1s0qRAQqCZAAiS9b
 CFvce5Pd5wDJGHDzMb3QyVpIyk6iBCFl8nZbqN4+DThtDZmQMm3hHeB4R6QNA+qDXW8X
 MnqSUHDKRzRSoz3zCTqqmKudNI6FKQbDXMaqGqrp6nbVv/gyWvSNoofE7DZBi3Og1iXw
 V35OY+s9bfp3PcVGvh7+u0CfFv6qJDgAn887MprLDG9atH/moeVGD0H3xnj/nAaiyFx5
 KLbTlD+coh8k/W0tLgZInlFbgvWmWF1IxChaDng/6gxv2Zgao5tWN7ixZSKrRr5km0LW
 aP7A==
X-Gm-Message-State: AB4q+uEwGtWUjd0Q2kukr1CkZiW5MJ83pZek+v2ac6S7ir8fewhsYTMX
 +M2euJRAqT0M6RkAthL1UERN4+6k/0NwR1ALSQMm6GEhnBrdkSw+Fc7eCg2WD5VI
X-Gm-Gg: AZFdTZdjrGF9LsAJHsdBbJsfJ0dldCF1EfiydJPHTrtoy7WndSH8kQj93E61ZGuekny
 o5g8sfIMfIM9dGKbNN1Z41m8qAPvFAlmOpdrIvNtY4L07O+OJVte08iDZ8mxzJBg7vbyiFVrdfS
 0WSdwKqNfjFJpZR4VeK2oRjUP5DH06DHa+P78Xc2OJT79+bZBLsRg9F1ZAc3kHXdvDmjxAK1Abr
 HHigx+a0e9KqvgopJxMEqw8E+CbUWLs6qvpTxrd3yMiMRC1oj7cb3c2mGRO4sCeNhl3yTug8Xl5
 O5lbIsktEf0ppHOAyUXzznGMR8nFdZlDCOeWHp/fdIshIee/xR6bSRUvfzmWtFjAsbi2I+m2v+8
 s0NQXeQgAxGN++AXe4BLL+5ta7CvKIDDkquz6M9Wig+2hRo6xVaAOF0400o9cWfiwV9AxDFMPsI
 hzKL/vy1DZeCOwCr9GJKSavy0+bzul4VPkWRh4v2WYOkUPNvXF+lG7SiesjeVMimsPDMmFShuRW
 AczivBv0s9/bJP1Gyq+GgdPZmdA/h5Ei1qge01HmAb67vcKrtjiN2Lha18iqh+o0ZwbDcOYOQl3
 VbJdk2dj77uzSuWS5l4tgLeACx4Ix2UrQMEYi/ycN/YDry49g23kdfWR7oHpk5BNji+E
X-Received: by 2002:a05:6a00:928d:b0:8e1:21a1:75a2 with SMTP id
 d2e1a72fcca58-8f274e38bcamr321777b3a.45.1797900922259; 
 Mon, 21 Dec 2026 16:55:22 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:21 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: "Christian S. Lima" <christianslima@proton.me>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 37/91] target/riscv: make mstatus.SPELP read-only when S-mode
 is not present
Date: Tue, 22 Dec 2026 10:50:28 +1000
Message-ID: <20261222005122.284896-38-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x435.google.com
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

From: "Christian S. Lima" <christianslima@proton.me>

According to the Zicfilp specification the bit SPELP in the mstatus
register should be 0 (read-only) when s-mode is not present.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4456
Signed-off-by: Christian S. Lima <christianslima@proton.me>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261113214854.40425-3-christianslima@proton.me>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index fb31be181716..cde444211514 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2131,7 +2131,10 @@ static RISCVException write_mstatus(CPURISCVState *env, int csrno,
 
     /* If cfi lp extension is available, then apply cfi lp mask */
     if (env_archcpu(env)->cfg.ext_zicfilp) {
-        mask |= (MSTATUS_MPELP | MSTATUS_SPELP);
+        mask |= MSTATUS_MPELP;
+        if (riscv_has_ext(env, RVS)) {
+            mask |= MSTATUS_SPELP;
+        }
     }
 
     mstatus = (mstatus & ~mask) | (val & mask);
-- 
2.56.1


