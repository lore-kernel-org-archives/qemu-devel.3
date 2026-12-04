Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C594A606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAwBuowa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZXAg-0006V1-7p; Fri, 04 Dec 2026 12:34:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXAG-0006QU-Aq
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:33:44 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXAC-0003TR-KE
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:33:43 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-3866a784546so1718558eec.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 09:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796405618; x=1797010418; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oh0I0qDQnrpDWxeDmSIZKQvvuV5768QTCYSLsommmiw=;
 b=sAwBuowaXS8gX7M7spqb+Q3mhBbXMP95UNlQpSslag3s32o2xTQ+oXdCr5Qu86ILSR
 ZRNXSk96VddVMOTa3gCWEsmk3fUxBEXcVVuox3K7GSfgtOkpiLSQmvVovbe/z30IX31Y
 71tCJEK7vFUaK/cvXkAAnmaXX9VTSUKkenl67ZIq1t2dayIE4c2I+EJu+R7fhI/uJIn+
 JAz0PAS3dK5vUpeJbhmsCdBi2ZctXnSiOr9NmeRp9RODUgQ8798KYMMKOkOeN3fI12Sr
 XbJ9imeg9vQVfEfdrVIj1XaXJ6fHnW14+GkLcrTgDqgFgL0pOZ5Idp0hc0s08xbcjpXX
 Kihw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405618; x=1797010418;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oh0I0qDQnrpDWxeDmSIZKQvvuV5768QTCYSLsommmiw=;
 b=uvosogJgC1HpLpV4eZmIEXVds+vteD9lcuXN7E3srD1Yao48CaYhoxfe5gO2i//AVd
 umcMvnl6Jn1xV8uKHJtIC0QyIqf0Hs7K99lxpNvLRr+OyUtxfPYBpRw+ezGJHmbpjQi5
 9jkBDnTnJZKZngOZwKqi9qm5WK0xkw946UVrnt/xxgpC7is/wqe1hl0c9Nv5BKAN1QYo
 iaBFYHDUG7+mY4hPjlLH7ilbFL/hk/CgWv+qhJyz0HlFIZLTKPp70MtvTq+cgOq9gtDk
 7KlX+4fd+AMwI20h3zgCsJJHC+8kEuRVrvXQOVZlF2R7dDbw47Fb12ieZMW63I4PmrKH
 h2JA==
X-Gm-Message-State: AB4q+uFa9NG+R6+6cBkrC7PzViXxkS4incs5+fZJu2DGT9qcuRBmrwXi
 TqM1uy6//pLaCuE18dpD50OQBVNrO0ujAuhnpF2k+i/dGMVzm965twfwjbIrWqmUh7eaMw==
X-Gm-Gg: AZFdTZcqS+J86IS6IM7f6Uy+H6/MjXEcdNu91vUGZH0hZyeOQ+H5ASxkEFXvB7CgGhi
 13ZCeVhpooojFfHGrCDV4+Rni3T8mzvdBueyw/ze3UoekVUCHl0kULFx1jAZqqiL1WybqO7jQ4L
 wE2upAKSf+B9MZV9ve+1pnpHZ2zTHQrLy1kzJCeARbWLusUZr0mUp+eW7jOMhAE458IK6dHMFHj
 Ub/1AslTZMMEoTox8nhCZD96Njnj+A5KmycHUGuq1Sh5T7yNwFty6aA69egFIObuMq5MvU89oPX
 f71wARQ79zowGB6K60pQn5v0aQxH189RQgGCiawX63lqsARdWS9a5q3NoqcyUZaIrX2+YPut23D
 leJACkJN6mr4X+wMfyl1U+k0hHyNZgEj3v1yuDynINup4KKKtZZvc8fSuijJKTvdyCVesOP0SzK
 qOt6SwlmUs+QaRR5NJMlgpuZ5dUIiIZyhrOvdKHSpjQwI2+Q0suiM0UM9im0Dw5fWTIkyD++RRE
 6+EprGiKZczQh4Jtipug9DUlpW6vtGiR+CHhGwNpGaNitQDJYW5l1zYvn+hHmTOMjYatdjUmcQs
 YsXz9EEkG7idpxui0c4iRZVeV++MGId4q624SsQLwzevI6sOxl81kcJg16HUp9w=
X-Received: by 2002:a05:7300:a506:b0:385:bc4e:dbbf with SMTP id
 5a478bee46e88-38752169f20mr2746667eec.37.1796405617962; 
 Fri, 04 Dec 2026 09:33:37 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224312fsm9784278eec.26.2026.12.04.09.33.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:33:37 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH v2] hw/arm/armv7m: Register reset handler for all CPUs in
 armv7m_load_kernel
Date: Sat,  5 Dec 2026 01:33:33 +0800
Message-ID: <20261204173333.2007543-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132d.google.com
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

armv7m_load_kernel() previously registered armv7m_reset() only for the
single CPU passed in, which left secondary CPUs on dual-core SSE-200 /
Musca boards without a system reset handler when SWRESET.SWRESETREQ is
triggered.

Follow A-profile's arm_load_kernel() convention and loop over all CPUs
with CPU_FOREACH() to register armv7m_reset().

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5090
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
Changes in v2:
- Follow A-profile's arm_load_kernel() convention by looping over all
  CPUs with CPU_FOREACH() inside armv7m_load_kernel() instead of moving
  qemu_register_reset() into armv7m_realize(), per Peter Maydell's
  review.

Tested on mps2-an521 with the dual-core SWRESET.SWRESETREQ reproducer
from https://gitlab.com/qemu-project/qemu/-/issues/5090 (3/3 PASS).
 hw/arm/armv7m.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/arm/armv7m.c b/hw/arm/armv7m.c
index 68a1cbd631..5bdf3b6caa 100644
--- a/hw/arm/armv7m.c
+++ b/hw/arm/armv7m.c
@@ -639,7 +639,9 @@ void armv7m_load_kernel(ARMCPU *cpu, const char *kernel_filename,
      * way A-profile does it. Note that this means that every M profile
      * board must call this function!
      */
-    qemu_register_reset(armv7m_reset, cpu);
+    CPU_FOREACH(cs) {
+        qemu_register_reset(armv7m_reset, ARM_CPU(cs));
+    }
 }
 
 static const Property bitband_properties[] = {
-- 
2.43.0


