Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8116E606A337
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jl9xj0qF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7ee-0003Zm-8U; Thu, 03 Dec 2026 09:19:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4ho-0003K9-OS
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:10:29 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4hm-0004zB-DT
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:10:28 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38431138772so19259369eec.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796296224; x=1796901024; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8YlRdpFXLyMgTjKINghD9v7WiHVLEWL7xC4CTBs6T6M=;
 b=Jl9xj0qF2V9GwsBW42fPupierJfMTZ68YdMoTjFFwzgQvdizFVczoUwb6ijijRgEUb
 tpwHkCr9fXzFz7cKeWg90GDuQPOq3+9fhgM866+E5Qu+NqyFP7Jk4tCSKE2sXk9+XP3T
 AjO334cwFtW9Y6MXT2XiA+amlZgFMM8O9rsSsz1afnTtEoiNV10efrzg3GSdrKDHN02e
 1q3L8kcSAZqEPhdEvWgQiO0WonjM7ixENDu9hw0Pq6QNV0tS8coZlRYdHB1RgFUZ49x1
 ir/1KrupgJR5dwmEBdrYI5GQkhB+FARSrxg1XmfSsYX7MDuqbSIXbLo0XmAyFquwxipY
 k9Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296224; x=1796901024;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8YlRdpFXLyMgTjKINghD9v7WiHVLEWL7xC4CTBs6T6M=;
 b=IJsr6OfF/PhR+drfk4lh+LvDaGWzuLPMv4bzZ2OiBRcSn7PFTmOB0rbaxobwAoXJU0
 ID/oK/wXpQom6F8rgz1hGerbFEzbYWxTTQXR0NfjfFb8w80X4vqLUKaru9dE/mIS+VLn
 s0gWzWVrfd8Nzu3TO6kkmo3Miqllu57IPJDUPyZRfsy4eTk800Orzyr26J7ZWdQtz3jF
 uTPbYzcif2WdFL5STCmstnw8rmMAGdTXiVLCWB5zyuDguB0gK1PjTkHpjMk/nnEDKHhW
 WWrM+u5/L6UQSMT09tBCecMvHv8E6tzN1E7m4qyKyLOFHn2lVesFnn9yw3M1bUQH4wZY
 7Zqg==
X-Gm-Message-State: APuU4Z+0oAuU7LrE9Pwq/MxzetAjWWuQDlCoGnjEFjkwH3cLL+BpjGMM
 OSULPARDXh/U7LAMnGPTDzV1AVL/NlwOQRFqg4CbxsFX4sULt2ySG43GRMQ3VPVp3NQNAE9r
X-Gm-Gg: AZFdTZfYY73Ip+gOghAp8E5E6tE+wDdqkaJ3RKRw+hFTfhTrh5u+hHKodSWAk6ELnhI
 +3XMltYFbOznDj5dS5QCUZR0Qa2iW7NYjjZsTeQFpZoxCFbLvFlqno1tzeJECH42jC6AQWr5T8S
 afLnnLErTvmG3EH5oWKl8Yi3c8n58mCvYCF5oF0mdd7bwY24i5CruA1z12ZLaQ0+i/rA005wUlb
 VTs9uroJyYMG0MW16e+e7r2mIcSHdZrXkFuLdY6sgnawcB/ygqe36tf/d6w3AL8z+mxtsNaqfVu
 +PX62xJSTN8lS7cAcgqUBF19jg4tGeXIDWHhW87lwR6e5cZY0zrj0ghUXvnV62XEIOOZsWv/Tib
 FTCUwOYE1dYFMlaSEIZADn0tQ2/zNa29YJwcAZ+TXVTQFk+risJXFzsPRQ3IaNJDhAs38ygD8MT
 2ZK0Nrn0qCAKNUqK1mELGrOIglzrUY1235xLWfA18Fgz1bkUDUgcTj0xaukUiLTFEIfedYFlTuD
 vHV6HIvDpM9V2ZChrhp8F21SNXw7jZCSlN4CvlkaC9nh/q0og6rwamq+ua+cF+206/VNcGh1oKJ
 Pco+oHsChZr3gvdH0K7zLq8PH7WVRXLzn1ncQDJ0iY3j7hLLE5aseLHi+Q==
X-Received: by 2002:a05:693c:87d8:b0:386:b896:319c with SMTP id
 5a478bee46e88-386b8963d3amr32171069eec.35.1796296224254; 
 Thu, 03 Dec 2026 03:10:24 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672ce402sm120816688eec.16.2026.12.03.03.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:10:23 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] hw/intc/arm_gic: scope GICD_ICPENDR0 PPI clearing to
 accessing CPU
Date: Thu,  3 Dec 2026 19:10:20 +0800
Message-ID: <20261203111020.3402018-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x1333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:19:14 -0500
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

gic_dist_writeb() cleared pending masks across all CPUs instead of only the
accessing CPU when servicing GICD_ICPENDR0 writes for banked PPIs (INTIDs
16..31). Restrict PPI clearing to GIC_DIST_TARGET(cpu) per Arm IHI 0048B.b
§4.3.8.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5089
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 hw/intc/arm_gic.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45..7a651ba 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -1333,17 +1333,17 @@ static void gic_dist_writeb(void *opaque, hwaddr offset,
             value = 0;
         }
 
+        /* This register is banked per-cpu for PPIs */
+        int mask = irq < GIC_INTERNAL ? (1 << cpu) : ALL_CPU_MASK;
+
         for (i = 0; i < 8; i++) {
             if (s->security_extn && !attrs.secure &&
                 !GIC_DIST_TEST_GROUP(irq + i, 1 << cpu)) {
                 continue; /* Ignore Non-secure access of Group0 IRQ */
             }
 
-            /* ??? This currently clears the pending bit for all CPUs, even
-               for per-CPU interrupts.  It's unclear whether this is the
-               correct behavior.  */
             if (value & (1 << i)) {
-                GIC_DIST_CLEAR_PENDING(irq + i, ALL_CPU_MASK);
+                GIC_DIST_CLEAR_PENDING(irq + i, mask);
             }
         }
     } else if (offset < 0x380) {
-- 
2.43.0


