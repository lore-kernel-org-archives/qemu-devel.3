Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0650C606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 12:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQP2jmpH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXeQg-000273-Ax; Sun, 29 Nov 2026 07:54:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julietmathis2004@gmail.com>)
 id 1xXZy0-00077k-UJ
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 03:09:00 -0500
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <julietmathis2004@gmail.com>)
 id 1xXZxz-00051C-EZ
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 03:09:00 -0500
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-716b58a4365so5281275eaf.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 00:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795939738; x=1796544538; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lEsewkypl8G0H9H3RahvRVbuHsiV0bfa7JEwFl9EFLk=;
 b=EQP2jmpHUSwKtuTIji+taoh8w5LN/1SnO3Mnql8SjwzUhSI9km50+Q0XYkOQMCPp17
 plKaeQrutqe1KADS750bLA2CrxhhwPUQML76Trr/WoiN4UH9BHtUvKX9gK7jiUcrgSMh
 cz0DY0FqVVooXAsHwQ0UwzTMNyZbv5VOBYmDvHGye1I8V/WJFJWb4aj5xSiV0O8wd4KN
 hPM8fmYVKlptTFFU6yO+cMxl+EfeUlp2bdbP2h69QH3FhdxZqemTbJrOJ3dVjpuhNlsd
 MVDvUHRqvtgRRtKCeynIhWYG20TmACUSTocQb3sZnscfUL7yIbNN6MRezlrWysaOICGu
 Urcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795939738; x=1796544538;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lEsewkypl8G0H9H3RahvRVbuHsiV0bfa7JEwFl9EFLk=;
 b=ArjoW3ErYjPi5i65R64UtS2ienBH3yjMrneiNBhdw5+WaBv2lKAusMAhzC2Z5BTuaW
 whGExQ0h8Es6t3dT8DTTFaH5YzusUSRdBh9qlsvnP9OHKwPcAxpfTR9rffcyciIVYPYC
 LXGOAMmGFBDu22ChUquJpDwDESNPZ+BuNw9xs/9yGodpiNha9LP7AL1LutalnyPd/aTg
 k/s3pwzrHrrzUaVdD4f6o/WuLzjr3eVB5ldvr0BwyYOJX49sES47Y19C5tibRrsZieR7
 kTd9PXLdTx3ITcxjb233VOM3707yY2alZT2QEGZlpXew8vt6vy4j0FSakwCCSazr24AL
 2a+g==
X-Gm-Message-State: APuU4Z+6wTTQFo8+0h8RnDF12h0HItJSMg8PTLVjKRgK/RnO0SPyfl9j
 HJ/aExcMnQcEr0VMwBVvRrA5Kzrpl2DurzPFL/Iv+OUo5FQg54SNwe3M1ZTStEwH
X-Gm-Gg: AZFdTZdd7gQwetL2RYPXe7i2Ky677ap9BwnPS/rcBnwtj13PVAkEAiyfbp9OJBpWGNo
 0e1gmGO3nfn6lwAx/uQtPa7yIQ921oldIEhgQTqPo3joSxZll7nGzcdFqMZh0ev8TJpoMj9BY5t
 i3PAkXoqX4pTgyS8Xd4rFcQ7jxulUcqUrZ+rYxYrt8ujkpJJCtvyrhKRp4mKBHyvku4CqpgAopN
 1YJ+aqLYD6rIsIAFQHZvzyI8BjJHHDSahtVQXNXqk4B25kHC0omUdt5mEd6el/QiZSKT0uw8TWQ
 BLvzIwNT7lwMJTdPTZyDgB/sHD0nbFgQ+t6tTe+4P45TqQu7MM3qXckLqZL3ayAdazM2yI3zPyU
 ABDeRFJkI00QWuQ8z2CRz1eXCw25Pp11mlkHjjky3mn+ZSWpz0oUNqgYkD7VKorU5tcxJkjSgoA
 +mO9GKz/Ve9+fxTVbefvgqETe9J3vSL23jibUE4cfC3OOZlcKUCivTuCCLkbJPuer0VTyu4lfvi
 6F0lEquqplj04Nz56gos0SrICITnta/OlAUPt0JCK2d4fHhfRh+V2A6LTMYbIZ3xxtHFy2I05iD
 CboACELp+dzUFE+7wnDLNoHElQS+LzYfvCZNTDCKTBxShLOZCjmT5Jiws/dd23+gCKnOGC84+2m
 frXUifu5WDrZhdaWtnhbm
X-Received: by 2002:a05:6820:4088:b0:71a:e62f:62ee with SMTP id
 006d021491bc7-71b39404b5amr22534646eaf.23.1795939737543; 
 Sun, 29 Nov 2026 00:08:57 -0800 (PST)
Received: from larptup ([2605:a601:81cd:b600:f1ab:1690:fce5:608d])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdbb4fsm24377252fac.5.2026.11.29.00.08.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 00:08:56 -0800 (PST)
From: Juliet Mathis <julietmathis2004@gmail.com>
To: qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, Chao Liu <chao.liu@processmission.com>,
 Juliet Mathis <julietmathis2004@gmail.com>,
 Samarth Sarda <samarthsarda@utexas.edu>,
 Dana Coates <elladana.coates@gmail.com>
Subject: [PATCH] target/riscv: fix VS-mode sireg access to a counter exception
Date: Sun, 29 Nov 2026 02:08:54 -0600
Message-ID: <20261129080854.1860-1-julietmathis2004@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::c33;
 envelope-from=julietmathis2004@gmail.com; helo=mail-oo1-xc33.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 29 Nov 2026 07:54:41 -0500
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

When counter delegation is disabled, the counter range is unimplemented.
Any access to a counter while in VS-mode should raise an illegal
instruction exception.

Any failure to access a register in VS-mode raises a virtual instruction
exception without considering the value of menvcfg.CDE.

Our fix raises an illegal instruction exception on failure to access
a register in VS-mode if menvcfg.CDE = 0 and vsiselect is within the
counter range.

Fixes: 5e33a2082715 ("target/riscv: Support generic CSR indirect access")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4830
Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
Signed-off-by: Dana Coates <elladana.coates@gmail.com>
Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
---
 target/riscv/tcg/csr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index af444e3e6f..ed9ae72c8c 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2923,6 +2923,12 @@ static int rmw_xireg_csrind(CPURISCVState *env, int csrno,
 
     if (xiselect_cd_range(isel)) {
         ret = rmw_xireg_cd(env, csrno, isel, val, new_val, wr_mask);
+
+        if (ret && env->virt_enabled && virt &&
+                !get_field(env->menvcfg, MENVCFG_CDE)) {
+            return RISCV_EXCP_ILLEGAL_INST;
+        }
+
     } else if (xiselect_ctr_range(csrno, isel)) {
         ret = rmw_xireg_ctr(env, csrno, isel, val, new_val, wr_mask);
     } else {
-- 
2.56.1.windows.1


