Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5C7606A325
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nygq7sBM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf7UQ-0003He-N1; Sat, 19 Dec 2026 22:21:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7UH-0003G8-Ga
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:21:29 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7UF-0003XC-IY
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:21:29 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38aad6102a7so260081eec.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 19:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797736886; x=1798341686; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=H0AjxtPWIMhzS4J+pK0nkZKbmF/AgeucM+O9Obo5hE0=;
 b=Nygq7sBMG6mhsYSNGgTtFAzzSCTVMFxbsxBmdEFWo2aYbJNWlyt2o2195KQ0iMCURg
 +JNT04G64WNXme5V0xua8PXcrSiLinmidpi7ebYzijFYcTeE/AYo7zcE8CspRf41Bjlr
 WAT2ocxI2KaXWerkqM6higes8z2Yd7iS1JYlsRmaZhLxl6+4L2j6QcDIykH/7HGXBgcr
 5G2I6fHVDZZvw1iNMvh7CUgKyQMwMT2a7DpqUpjJcvZkk/JB3ly920V1hGYQo+Zzli58
 gflBpXg9FXBi2BP+XR0phs48M8jRwxSifLHL7pOVIdb0IttkVtEmkDpKe/1SX1vuwbfv
 i1WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797736886; x=1798341686;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H0AjxtPWIMhzS4J+pK0nkZKbmF/AgeucM+O9Obo5hE0=;
 b=D6ofbOt7URigZhMRQlHyEtl5ODNNiFf7aG0LofLu+aU2/mD4x6Pkm4sQTUr+NvC+4q
 s/AZPjCYpdV8/Yxbp+k9eAknsy6/vYYx/swzHSa708krW8mcYZ3bLC4EIeVvIb4xs351
 5MFKUB4DV59dCR4aiPYgU7AWbeRgD8Zz92ei9nuBF9wYWZSa90snkO0ooZSTL+Xx4lLC
 XUYa15c4kHJC/f2qi7d1KfxChhauqeO8qi9WuhJSLdPLtq2pOfnLCnEX969NTwtTGmYg
 Z1OqFcVQQ4idgRaQCds2K3T+HhVl2wKb9KvsipbibzTqc5BWA/UZ8pQUpoK/kbmxBdWE
 KwKg==
X-Gm-Message-State: AB4q+uH6NuyoanD2LuDsTb4smBnGd9TRFpEjKk+TWmkL8q6JIh2jLhBG
 kvMJvW+xflGo/sVCY0/7w7U0Jvds2l/AB9cwdLEbQsG56R57VGZn+mrtYVk0PJSh06M=
X-Gm-Gg: AZFdTZd+ybC2GYm3BtHTYjNETZDB7v7EEokfKBm987zb/qsERks01jnhXLUrDtGP7sc
 pRRt6eNhMRhwbTXPLWIVVKK7SyIQp8nDtRnyouETroCiwUYb3OBIwEfgmSf3EV+DsrIF0lggTpW
 eJ/8HMz95W3D/j53ehTi8pQI2CGwqKLg8DAwNn+wYS9AJjMPnj33A2TSb0Tvgo4hjuyWzjDm06P
 ULLw/olOq4Es9OX1OM8WBKGFBYXAAzlKDStgfvaVBNdAeAv8XlhS6lt9Jm3Q3hQRvKk3LxFFo0A
 0SIVnjCqXGjmrNggiEBHjZlZWXayC6JMtVyN4qwV14HUnnI93jkP+wvl9q3zEulfGaAZuoWPd2M
 JI+GViS3Fsf9oIaxFVcLgK86nnvUl/5NsebIskox65YPYxiSM2e/fGVNQot/QRoD7NAJom3Qzv3
 uBI3xUFW50tCFFuhZA0j3EOef30AIv3N+ypDHUjVW7vdAGnRPQdTw/VSzffYWjQFubUQYSq3QDA
 D/ix9a03tvyOMxTMrj0NsYtnjChUQtCtZ7FwGnxSE30NpzcQO0qDYfEkY3yW3QvAMOUUFftJ8IS
 6l9UeWFs5EpK81r2NTZfFPpVeNKk/b8z1bGZo+8OpwFB3v5ZQkSgbDEXYP6tSU29qBt/tjqTGB0
 Wn3YFeZ4=
X-Received: by 2002:a05:7301:10c5:b0:389:f4b7:eb47 with SMTP id
 5a478bee46e88-38a9229ffe5mr6423044eec.16.1797736886027; 
 Sat, 19 Dec 2026 19:21:26 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a300b51sm10897573eec.8.2026.12.19.19.21.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 19:21:25 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: [PATCH] target/arm: GICv5 cpuif: gic_cddi_write() ppibit should be 64
 bits
Date: Sun, 20 Dec 2026 11:21:22 +0800
Message-ID: <20261220032122.3594938-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In gic_cddi_write(), ppibit is declared as uint32_t even though
env->gicv5_cpuif.ppi_active[ppireg] is a uint64_t bitmap and ppibit is
computed as 1ULL << (id % 64). As a result, shifts for PPI IDs 32..63
and 96..127 truncate to 0, and ~ppibit is evaluated at 32-bit width and
zero-extended to 64 bits, clearing bits [63:32] on every PPI
deactivation.

Widen ppibit to uint64_t, matching gicr_cdia_read() (fixed in commit
4ef00a9fc4a4).

Fixes: 49f4c98648c1 ("target/arm: GICv5 cpuif: Implement GIC CDDI")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5230
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/tcg/gicv5-cpuif.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 46039fe..1f273cc 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -673,7 +673,8 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     switch (type) {
     case GICV5_PPI:
     {
-        uint32_t ppireg, ppibit;
+        uint32_t ppireg;
+        uint64_t ppibit;
 
         if (id >= GICV5_NUM_PPIS) {
             break;
-- 
2.43.0


