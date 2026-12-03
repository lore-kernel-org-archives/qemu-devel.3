Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2D5606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bhqUhfRw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4l9-0008P4-EZ; Thu, 03 Dec 2026 06:13:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jw-0004Yp-My
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:41 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jp-0001wx-Qe
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:40 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso78757435e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296351; x=1796901151; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c8WJ+ACdsM1DjCZc1vdvlieU43PvjDVcvKci0VPZSLE=;
 b=bhqUhfRwYidxPPJNOwbLn7n1f1J+kf1yK3GpUJjQbWfEcnE5JbwP2VPec8i9NalWpT
 WlD9FVoKwOPy4vu2gxk+zl1EvLZfvO0BZWxoQarGh3vGwaGl6DeGBYalIXVhwKSlCR7K
 IrUQEA7Uzoat8AO+BerXfI8WbYMi2oFd4ha7m84+O17OP9TjCuDXsf0c3XMXYXutKRnm
 AZenN04ONsc6/U6BlWwgy+ZZEij1272K1b7piSzvPxaVzUx1ruQFP5+GMUMc0EOXVWPB
 Hb3dLsFgnePl/NXHDhUuaUOnPBsPssqCKOsulaW/WTyLNlZyLtl+7M4rm/tKqy7V0Qc3
 z19A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296351; x=1796901151;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c8WJ+ACdsM1DjCZc1vdvlieU43PvjDVcvKci0VPZSLE=;
 b=cb5GU+mXKPi0k7BBwyQHrgU3KLU9xNQ8k1PIr0jvvcn2FmjPiMEMUcCw5qSP7c88Ha
 UIKAKA2R+gkbt2AJLjBGdawaynVyt6b8HZh6nMZgsU/BDrtjJu98AT6m5WfVcxw1dfAJ
 cPp9070lmBKjyZGswfKzqCRrZ9Y8QxX0sDGrZjOGwUhtS1oYzZRZarqyBPvH7pRM7rO6
 biDT4lyZALLa4QStUPXvhoMnHFb9BKAVi9j+ZHRu188GHTJ8VvPVp+q7CTfXN440INf+
 5U03uihBcdmBRYenqec/J6jAMMaSM/Ofc7TvDjiAmj0ceQJrV4MK7w2dMaghEFJVEPXQ
 3ycg==
X-Forwarded-Encrypted: i=1;
 AL+hErG7UW+WBv8s1R9zJIU8Ir9fEmYMMfhh3x7tSYvPhvpd+H1WWC5mft1IQtpR/6uL8iPYUZx1100QmEBO@nongnu.org
X-Gm-Message-State: APuU4Z8m7EVe/QwP7xtBCtjydUXKphZURE3ddt8QfxagWwBB2thUqTcj
 ZAHRdMXWDbeyMahxyrLHDdpT9GefmW20dNFCTRLI0xMTVjb1zFVmX5XDyzOBpwCa5KFJ+nKg+b5
 N+LOD
X-Gm-Gg: AZFdTZdHCDEDtOaWpjIZUFSBhXEN+H29g33tqaflBALnJlaEQohEibnc89Bsai6ELUn
 CZGdoFIuvKPjz3MpsSoZqlR/8VJjcDAzkI+VSFZPtWR/cfsfUhU4UTz3i/TYuLB1moAAKxOwGjf
 yUxdG23+c6nfeTSEkB5D4BdPIbdRZqc8vRi6k196yXRpb8l+KrLB2pdKnsCgL5DR6ZrRXibwpHq
 YyGI9CfEQ80qT0H61WNBBBQeadqlTfYBW7C2gsDgiy7ZjhnJibtffqyst8o0megZEi3nohmm9iG
 PlAj5/8hYBhU/sWPAL2PUT8VyKskLwsPcbGyNZJgg8Z02t5NDR02mWxClfWZzSwgbFHxs2E5Bld
 qhYGBz4GfXIstAE5W087dL3qcRu4YPImQVgQNkzwUqPKSP8+gO6IZT2HFIaKMITYFKBYNRFVghu
 ybFZF3b9pWCCZ/aU441UxNhQMw6Q63jlo9Gf4aS8RmtTs5f4t5zp1bUXcsGCPm3qHLcFjbwnIsQ
 MXUTuczJjJlGwHN2gRha95TPYdioH2dKQX3BVFr0j0/SxB7xqAuGmS5NgtQwSFemfM+5+Z6ZJnA
 FtCf+Co0Kqw66OAf1jwHqnsnftD8e+J2tRUUsWuBxl0xJAITIiqoIv4ATbzX8Vy5VzqeVOKs2kN
 hrxkU5dmyAfXqDeeyuqbbatcl0PfPRV9oBg==
X-Received: by 2002:a05:600c:3b88:b0:4a1:e672:5721 with SMTP id
 5b1f17b1804b1-4bb8880789dmr972713245e9.13.1796296350771; 
 Thu, 03 Dec 2026 03:12:30 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:29 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 69/77] hw/intc/arm_gicv5: Recalculate vHPPIs on VIST and
 VPE mapping
Date: Thu,  3 Dec 2026 11:11:10 +0000
Message-ID: <20261203111118.1380524-70-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x332.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the guest maps or unmaps the vLPI or vSPI for a VM via
IRS_VMAP_VISTR, this affects the vHPPI for every VPE in that VM, so
we need to recalculate it.  Similarly, if the guest maps a VPE for a
VM via IRS_VMAP_VPER_WRITE, we need to calculate the initial vHPPI
for that VPE.

Add the calls to recalculate the vHPPI for these register writes.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 7efc9969f7b..3aae9357cef 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -607,6 +607,19 @@ static void irs_recalc_vhppi(GICv5 *s, VMTE *vmte, uint32_t iaffid)
     /* TODO: we may need to generate a doorbell interrupt. */
 }
 
+static void irs_recalc_all_vhppi_for_vm(GICv5 *s, VMTE *vmte)
+{
+    /* Recalculate the vHPPI for all VPEs in this VM */
+
+    for (uint32_t i = 0; i < (1 << vmte->vpe_id_bits); i++) {
+        VPE *vpe = &vmte->vpet[i];
+
+        if (vpe->valid) {
+            irs_recalc_vhppi(s, vmte, i);
+        }
+    }
+}
+
 static const GICv5ISTConfig *ist_for_vint(GICv5 *s,
                                           GICv5Common *cs,
                                           GICv5Domain domain,
@@ -2128,6 +2141,9 @@ static void irs_vmap_vistr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     default:
         g_assert_not_reached();
     }
+
+    irs_recalc_all_vhppi_for_vm(s, vmte);
+
     return;
 
 txfail:
@@ -2227,6 +2243,8 @@ static void irs_vmap_vper_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     init_vpe_from_vpete(&vmte->vpet[vpeid], vmte, vpete);
     trace_gicv5_irs_vmap_vper_write(domain_name[domain], vmte->vmid, vpeid);
 
+    irs_recalc_vhppi(s, vmte, vpeid);
+
     return;
 
 txfail:
-- 
2.43.0


