Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD137606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2oRa2Wy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBd-0003oq-HM; Mon, 21 Dec 2026 19:57:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBM-000310-VT
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:49 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBL-0000YQ-4m
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:48 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8f237ff31d0so143623b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901006; x=1798505806; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bt9yLzuHZ6ubYl0pbyC/d+zgbxytdaHCesS85g2Bfno=;
 b=r2oRa2WyzBjL5qarKzOYCo/O800sj2SnXE09Z9WnedDvxQQYDZHYBWljme8eaWaQVd
 u6686ME0+H/EZJntD1OSQV0Q15B9OKYqHNboNPXDk7JZhlkbGNXfDGldlAORqkTjFnz2
 oT41Y9jBAtk3pAym4krZFm2BoDzAYxgtf7ho3lXSimaz9rEThuj3Xtw6yZd5QmeG/fGD
 AH5G76pNd/o66mej7qQDzEU88edJQM0P4MOrgpszWSgOxd0FwRxI/k0ijiw1LcxsVrtH
 QQr5O5qDrMZFFCPSlvmwr8aV3hlExEaqSP986ZhZlFIwOekJDplIpoAk1MNyuatVdTD2
 nEhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901006; x=1798505806;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bt9yLzuHZ6ubYl0pbyC/d+zgbxytdaHCesS85g2Bfno=;
 b=b4SUMK7hwRLzX9nW44hjg3369OiiQbDUM9E7AKiozqk3kV4XANj0KKeTPKcK3KmeRQ
 ovOJyg8VZvSx3xPy/QVx//4WaqQNjsvtFDyU+Wo0uw/yUmJ+IfE0VkwcUKJ0vYJd8GAI
 5q0lwzSeyTU3DHjFQfUCapN4Dc52cE4RitoSm3bTUQb6j2suOjUvFUP0mDq2ZmbEdxLN
 EZPM4xoZIyajmIrZr4rMHT00v6aQfPiiiWcSd9XTC5XO7gwY9QIlRS3WnMd9Gvi6JSao
 fYLZGkiq15jP6yekPPVz5vO80EtmL58F7zli3QzLils8gbvJDuX0hWsaK9/aRofC1uou
 VF+g==
X-Gm-Message-State: AB4q+uF5iRMAtDkrR5qP5ET2YsM8ecpr8hWoIYJpbjpQTJDve9Xe2Lr1
 6cAhuhZcLOcOyw26zwwcOCG3jPZ3Yz1l6hHKJK6nWNhW0O7/qaxf4stXA0eA7OuU
X-Gm-Gg: AZFdTZdQOXns2fP2Andi1mk5r48HC4HH89HvNhe6bjMHMM2917ZySL1vFu9tncM9b1c
 aMlk9RVy4oQsnCoqMURHckNd3NgpqjmduxEEQTLqfos6LLr+7BgYE9PdEsWfFsoAIljT2NFrFN7
 DwIjB/JgBs+wMV0EzT61PoDgIEpPWYzNtp2S6rTF6BghH/8gtaQ09RXM5wMKfQT13aa4dIN7tHT
 heZHrOJs6n+cDNtgQ9AvXXwU+xZkxYukL8xwbfPg77UDlwRQBIK81aMb/sOciR42IIuS2oNh6Kv
 sY3OtjnafM3J2YZL5mVusTRTe1PwHDWVOqylrng17WKbO4BKKxkCjX98pjnqEb3nQ5pNxCmisH1
 ji4MooHAUTAr09fCCFnSkpGXjh18kUyxubIbRYiQ66eeFHT3egaWADxGqzldi83i9VN6XFcVjcG
 M7mqebtUQjM7O8E4iA5UBU4gN143jXV0kpNSo1fs45jFWKM82IoTFTVosd2yShJJBN5PHrmY82K
 ivwi0IE52IsiDyrqEYjeQWS2lqPXJPoc0mZ3jrVr6HHSnVvfYSuJ4TqGaX6gvU+Dzf0JIj5CZpB
 NNizuW0sn+J5xo9iZsxH13MhT0W/if4cK377O0/bcdB/LPI40YwyVmsIQhNH3VRdgpZc
X-Received: by 2002:a05:6a00:a24a:b0:8e0:ed5d:7c3 with SMTP id
 d2e1a72fcca58-8f274c64dd7mr279888b3a.20.1797901005720; 
 Mon, 21 Dec 2026 16:56:45 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:45 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Wang Yechao <wang.yechao255@zte.com.cn>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Nutty Liu <nutty.liu@hotmail.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 68/91] target/riscv: Only save vmstate_debug when TCG is enabled
Date: Tue, 22 Dec 2026 10:50:59 +1000
Message-ID: <20261222005122.284896-69-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42b.google.com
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

From: Wang Yechao <wang.yechao255@zte.com.cn>

Commit d45b9bc65515 ("target/riscv: move TCG only files to tcg subdir")
moved the TCG-only files into the tcg/ subdirectory, so env->tdataX is
now only allocated and valid when TCG is enabled.

However, cfg.debug is always true in riscv_cpu_properties, so
debug_needed() unconditionally returned true and the debug vmstate
subsection was always considered needed. On --disable-tcg builds the
corresponding fields are uninitialized, and attempting to save them
triggers an assertion failure in vmstate_save_state_v:

  qemu-system-riscv64: ../migration/vmstate.c:727:
  vmstate_save_state_v: Assertion `first_elem || !n_elems || !size' failed.

Fix this by making debug_needed() also require tcg_enabled(), so the
debug subsection is only saved when the TCG-only state actually exists.

Fixes: d45b9bc65515 ("target/riscv: move TCG only files to tcg subdir")
Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Message-ID: <20261117012204.3591024-1-wang.yechao255@zte.com.cn>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/machine.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/riscv/machine.c b/target/riscv/machine.c
index 9fc699a4826f..d2136a06ac08 100644
--- a/target/riscv/machine.c
+++ b/target/riscv/machine.c
@@ -341,7 +341,7 @@ static bool debug_needed(void *opaque)
 {
     RISCVCPU *cpu = opaque;
 
-    return cpu->cfg.debug || cpu->cfg.ext_sdtrig;
+    return tcg_enabled() && (cpu->cfg.debug || cpu->cfg.ext_sdtrig);
 }
 
 static bool sdext_needed(void *opaque)
-- 
2.56.1


