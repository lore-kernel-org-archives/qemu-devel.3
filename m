Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524B0606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=RQdN124z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeAqq-0004VU-UI; Thu, 17 Dec 2026 07:44:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeAqq-0004Ut-3t
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 07:44:52 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeAqo-0000V8-FQ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 07:44:51 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f49f3fe7fbso3762205ad.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 04:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1797511489; x=1798116289; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7rBbxHbjTzpyVGQixV58494dOYbTCcJO/lSN/TUbwjg=;
 b=RQdN124zaLho7yKclCM7GctXa3nv614m7XKR7Q8aCei5EbwfUDLyb5Mg/r28gKmF0r
 djr1yg1/FiVkjt7GKBkr1QyFPn1YZ5eNk52d5G7VDUGcFL+HvZEjW/ifBSbMchBeHVrs
 kyU0NVlMTnntpBRsUG8spQcd84YmOyThqwmtEh/hYDeLmG0OH2bWY0Pyu4vR31ZUV2pF
 aKXWWbUu1gOWKKsVqymx2DQw1OVyP90RUvzw+Xt9RyvEEgaXyRX4Ay3jKU+F7rp0zMrr
 FqHcgR/wT88e6LHG7OG6XLIW9uY8cN3BJdYwYEC06fdzg1is05kqzOCw5syHWPAYlQCR
 LYSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797511489; x=1798116289;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7rBbxHbjTzpyVGQixV58494dOYbTCcJO/lSN/TUbwjg=;
 b=ZBYXv7arnYtHb8inryWAuUhq1chG35BCtnzyywYlGApRN/4iEYIzeyqglOCUPuKNzL
 aomW7kin5PAlho2ER/Pzc0bDgwneDaYi0AQRZXky8pNPjFMZrvpv4XVSLZlOId2VCLtO
 iGuRk1Za/nCJR5zDAYg2t4oMWK+JCVeAcrAhsz4gLFmx6uBLCqZMUye/2wdB/CUI9uae
 dpXEDvFEUoxW9zezHKOwrtl1aFNZWhbaD65Qpk7T3UZbflPhcAfOq8dFyyztHV1GeeSb
 KE2H/ROSKz1o42Nyin559ZZaueVJrXZ7koAj8MXsfw15BiiViQwiauhnDwiWfGUtam6X
 gRzA==
X-Gm-Message-State: AB4q+uFQORWu4uGZ3ObDzjbCC1waM3Lx6qwdPJDZAlteWARbGL+6qhfY
 M2nkPJrqIf/fFIFyDGM3vYqGr+r4QU/gig4uuZl2f6/NbAI8moPu0CRdIEnq1G4De5i7Timew+a
 dAZLGCy6EjA==
X-Gm-Gg: AZFdTZfrBNHCmh3U6OilNa+BitFVqiPAwqksr6v0gt2kGqNAwraP+1X/fr4/HWBaG1+
 wjJQFakABEEkF+k3TwN4hCrRQiRFD4TieVCKB67A/K7EmYIGLFVkzp3UXuNDldIOsTrhXogsaAF
 qNzcNNeBRm2bhUtohlE9jNXq3zv9my32pefiJ5BI4xJe12ylq+lZwm0CYylbumhBUqzadFhrHos
 DQk7YIA0hblkWx/XYVPjVOgHQfMhbyXg6yzUTTDn2UwJgoM09Z0L3E59CblsjhgviEtP40/XLc9
 m3vzKUzM3nlwiPDuBJJV5na+NNYQtJDkFKSXOHlfSrrm6TVF4vmmIpdBZCsVBW1QVfJ7A8xGGcJ
 xJJh5FYtHzSTU//+y/cHbPlrfgHjKtk6MfEQCL40ix6+vmow13ZWKP4+6KX/CL4a7dy/2hVpTBB
 n9pv13hcQ3q3rLQDkiQ0L+XMDCNvEqw7bTV/RTelxtR/zYsqdFr1amqbDDUlO14vXJ0+fOqNMOW
 a0wceLEiZQwYfilvsZyHtv0WnYJG7urWGos/jgcIRLXcoOTrEyZlBdxp7FbYJ1KPyTgmWbNSu1A
 jqNpsGTUr7F4Pai3WUlnzWzRIPqF8QvThO75uEIFf+H1F5Nt2d2HW9n9N1U+ogDDxSKiLeFPGaX
 SjS/sHO6EtD45Tgze5S19dmr3aF/VwuMq7URrYLTzYayzfEd/24dovM7z2w==
X-Received: by 2002:a17:903:2312:b0:2f0:2361:6da1 with SMTP id
 d9443c01a7336-2f5486910c7mr17336655ad.0.1797511489026; 
 Thu, 17 Dec 2026 04:44:49 -0800 (PST)
Received: from lpt10xe10.. ([45.249.9.114]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9cad1sm74892255ad.48.2026.12.17.04.44.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:44:48 -0800 (PST)
From: irtaza-10x <irtaza.hyder@10xengineers.ai>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 irtaza-10x <irtaza.hyder@10xengineers.ai>
Subject: [PATCH 2/2] hw/intc/riscv_aplic: zero APLIC target[i] reserved fields
Date: Thu, 17 Dec 2026 17:43:51 +0500
Message-Id: <20261217124351.502357-3-irtaza.hyder@10xengineers.ai>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
References: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=irtaza.hyder@10xengineers.ai; helo=mail-pl1-x633.google.com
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

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5183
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
2.34.1


