Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C996E606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=FHfTmRrK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeeUK-00082Q-Lo; Fri, 18 Dec 2026 15:23:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeUJ-00081b-9T
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:23:35 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeUH-0000e0-EH
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:23:35 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f53ee71e36so14396315ad.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 12:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1797625412; x=1798230212; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rIqNsBp7YEb1V7zhd9qZm+vXxrfrQqQaW5+p0UqhxM8=;
 b=FHfTmRrK+2ziO+n86f8FNW+tufj5JAduC7i47H8OI4QwbnK7717B1J5NQzyPoXUSZn
 5NBsmJYdubjXKVCaBDVOaDwOuLjhOExmcTyWMOrXt7BnJKgeyyfnMfHTENAr7jQuz8kN
 9ryOPA/xnqgwGaf7OWRnCpjOhjjPZCgsBylJZFHe3RXmOTb0C87twdsSPH7cyfjyIKWj
 yBqmOKPCGcV7t6klnS68dV6c8nDZ1Io2rgYzuLzWITEBGCxUAKQHfWpccPNdJO+8qMGL
 hZyJ1gwJcc/EWZXgrEA6qBtLMLXz94e4cHGbsGYlS3JvmZWZ7NAlMZ4FwmxiIv9HyXQW
 zPow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625412; x=1798230212;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rIqNsBp7YEb1V7zhd9qZm+vXxrfrQqQaW5+p0UqhxM8=;
 b=mke+1lrDIKLjZBwzxvabIat5LLu7Z0aAq8zEyDzn4Xo1OW+9JcBdtX8ckPeQaVpqEm
 ZDBGgl2iKevOrWfJAQNpTLjlmt4XuoiDSyez2BgB+DbQecJ+Ya0fJAxM+9CB8lCt1Wgt
 07KcQnrXE36tI8kmpNIhRot/6jig+yzGj+GMt18KmgRcdKzqmPGokdju98II9Tm68Kvp
 IYG0Rxs6rguGUR6G3vbO/GEXThaT0W/fl3+Y3qOwBhQQUPYp0vnx/6Dze4wahTZqoDuF
 qPdSvCciZNuj375b38OoVqhtatMslOlqQmWNqXLf+2wppaWh0VTiUA7+9EpHf2ya+Yv3
 PkrQ==
X-Gm-Message-State: AB4q+uH2dJ51OwMW8kSn6qJAvHUXX8ovSMPHQMSNpGAWdeWagFK+iymp
 Y5XqpDS8NDbUTLtGsW7kB64aYLcxaYzOT1ZPWe9LO75Uh6L2It1zOpG5u8cNEcZLUOH3Os5fMCe
 wylnpRMlZ/w==
X-Gm-Gg: AZFdTZfigyUgVQgPbIQOmzIYt4FTR7ODYszWxAZ1/A/PNDNVO8Y2wuje+/fCeQgJJsQ
 Atg8YA7vUGUWFF4NoU7BfpXPHEI/gJ003zRxLWc+vTTKCOyS3p0JeY4j0ZGnO/BVWKs2wOzmNEi
 /bLqzLgrxQNdyI+XXoF9nknRh3hfZbw97t7nEsrwlBCocE0/0qcnx3g/VRE0U5Nnxhy/nLlmBe/
 t5/BchhOCMk2EJaaFqRoiZU8fVfJkfsEzYODGcQ05cI0ubCZ0loPC9xhdwIP1H2m+UITbDjhwdw
 LkpGxLEkjyLTFIxZF+ofgbR6tOHT3Vha/sGw17SUjmlfMztdtiN1MS6jXe9oa4/fqR7OH1qtDDq
 a/1UxRWMIwloUIXnJCjwVU9CyQ+EMxF13MxHNjDn9eEe3J9UryvkVEfAeT3xx1JadCq8wZmH4ET
 LIYlm5a1YHG+o+Bnzw0DWEynOaRlXsiCmJoC3b69fxvV3djc52ez6jt07hC4xvpJixokEfAmLYF
 rT4TgbIPmojBjsf16uZEJXM6kXuiY1vRZTalQpvk+83K9Qi7/RrIT43QWIY8HOP6WsUAsRDOqzc
 FsNLtm9JHk2A+3dcAma9/tW/fci9lzvbxR7b4kvxzlDr+rm9O2kMA/GCAFiXfkKMBi+/acb83cD
 gvZFwPExZwLEq4mm3MIPawoHIbXZhjIUx7WJexzHmAa+4IHXgTCObXgeoAw3fXRq7aAZ6WttlOR
 dEO/aaePL2CxUbWRQ3p/S4WSGK5xuvH7rC7ykTZTLflkQj4iw=
X-Received: by 2002:a17:903:1a0f:b0:2f5:33eb:ac2a with SMTP id
 d9443c01a7336-2f548eb9214mr57037975ad.19.1797625411943; 
 Fri, 18 Dec 2026 12:23:31 -0800 (PST)
Received: from lpt10xe10.www.tendawifi.com
 (static-host119-73-121-101.link.net.pk. [119.73.121.101])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a293cbsm100739405ad.16.2026.12.18.12.23.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:23:31 -0800 (PST)
From: irtaza-10x <irtaza.hyder@10xengineers.ai>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 irtaza-10x <irtaza.hyder@10xengineers.ai>
Subject: [PATCH v2 2/2] hw/intc/riscv_aplic: zero APLIC target[i] reserved
 fields
Date: Sat, 19 Dec 2026 01:22:32 +0500
Message-Id: <20261218202231.563025-3-irtaza.hyder@10xengineers.ai>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
References: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=irtaza.hyder@10xengineers.ai; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AIA specification Section 4.5.16 defines register target[i]'s
reserved fields as:
1. bits 17:8 in direct delivery mode
2. bit 11 in MSI delivery mode.

Write to target[i] overwrote the reserved bit fields, leading to reading
the reserved fields as 1 instead of spec mandated read-only 0.

Added hardcoded masks to ensure writes to target[i] keep reserved bits set
to 0.

Fixes: e8f79343cfc8 ("hw/intc: Add RISC-V AIA APLIC device emulation")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5183
Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
---
 hw/intc/riscv_aplic.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
index b35dcf2fdd..2f12eb0c3e 100644
--- a/hw/intc/riscv_aplic.c
+++ b/hw/intc/riscv_aplic.c
@@ -856,8 +856,11 @@ static void riscv_aplic_write(void *opaque, hwaddr addr, uint64_t value,
             return;
         }
         if (aplic->msimode) {
-            aplic->target[irq] = value;
+            /* bit 11 is reserved when APLIC in msi mode */
+            aplic->target[irq] = value & ~(1ULL << 11);
         } else {
+            /* bits 17:8 are reserved when APLIC in direct mode */
+            value &= ~(0x3FFULL << 8);
             aplic->target[irq] = (value & ~APLIC_TARGET_IPRIO_MASK) |
                                  ((value & aplic->iprio_mask) ?
                                   (value & aplic->iprio_mask) : 1);
-- 
v2: Added fixes tag recommended by Daniel Henrique Barboza
2.34.1


