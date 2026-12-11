Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87072606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I6GRfMmo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHH-0005o4-5C; Fri, 11 Dec 2026 18:43:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGN-0004NE-Mx
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:56 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAGM-0007gX-2D
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:55 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so1148010a12.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032571; x=1797637371; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oXCuOrZvVyTN4xBgkYfW5e21kemJmMX6+Lzf6xCwpk0=;
 b=I6GRfMmodUVsC5Y9Reum6n1QLPUR8ziN8de+8RORQNqt3airCutCLqohgT8b0bTI3V
 rAj2Ne00xnga8XhvbXk+dKrt6s2Ak1ko0vzluwJQP587bJ2xquUruUjO4vwyDTUPsxym
 mOc41E255oyebjjHn98d6BjgxIbDP5zXtlTyZLSBMIUx9DQbaSsEio8LUyx6r0nXgKgv
 PToyqYpS8WAxcM38V7CMnspEXlU3t0HWuh56vaYF8NAOqF3d3D6VmaggKmHtVauI70zY
 FhjpA2lXJQoYiID7IgkiRa31l+a0gQfv1yRpUDoOiEj3/zw6fjhdfN1JG6K1fFGEaUSL
 pt+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032571; x=1797637371;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=oXCuOrZvVyTN4xBgkYfW5e21kemJmMX6+Lzf6xCwpk0=;
 b=MgmJ5bl7ds9GgX5MtUyjZy+CqfcF+j7jSK8JiNjDpjWNi2BosHRMCok/YiB9LaEsn1
 TmaAriW4ubVQKeENKegO3L2MLzpOiqgepNtvhr6RPIWMJdAFeNiCFSr5jW32dg6bGyG1
 3PXK7SLhDbF8BKYEa/bLGAirk1k7X9hncyp1sE8iqfYLJcfjbYBytA1cU20UHpInTBm5
 FLGCrthrWcL4Z8qYT5smd1QMO0JiHptbiz0zFQ2wlqh+7IUxqcz+YRJqwl1ENWT9NEMD
 LDQni74bKb3oAy1v6ACPmlF1bD+oMHpMqBuXr8ZyiPXh1E7ZZiLpt3bn9y6GGJv/WX6z
 U08g==
X-Gm-Message-State: AB4q+uHYL242MMJoLQYRXb4m79Cxbhv29IOxyvoUJ5GO1guw6/UoR+nK
 Vir5gRPD/nYtzOdYFQE0pbJMoLPctNonEvKakRD2sCIHNl8Pjfr+mbmUJoh+iVKifLVS9JggFCW
 cZCof
X-Gm-Gg: AZFdTZeynBkekAq31g/4R9dIWrSfm4E3HzB4Bl1uSBa/RDZ8/VV/ZWpOYnr0ZSv4X8x
 Unuhu81b952pLrA/43kSiZo/L9j+ZI4GRv8O3x+FKLcGrmi2YlU8UBLG8H+ciQbf/L2UrY77bDR
 Z0hbBe+X9sjOcidk+XoqDwx2v9Oon5N0xhXPel9lJU5kXo/0ELQkGVvTixpjeGk4UhInpbQZjNb
 29Oi5Smn5yZK9JaxdTJdmWjafeo5yXS0L9mIg+Z1ZtCy+rGTAUP+Jvv8vX0sncq5TxMxypcGdj5
 yriwYenuYUjY7hGLhkublnjQ1L/VBq5UUPzyv6wm2CMp/HCTy8XXvHvafp0/ute/af9BN/PPoHD
 yF+1Fd04UU76DQqGIeAtknwQIlJJJslImheOSMy/9zVT31NGihkWZnEyt1eSvY7hT8zsligITB6
 xvnXXsu+I85ohWKd/eljy/JIE9HlJ053AfffQwur76PTFEbz68bdBShs+Dh7S+ZWL5MPL7VVzo2
 um4UwRduMsQTonSo8FDaY2aCCFMNzQQyZicmr93OlcCErakRhDfMR2W+xamV7vC9n2IoWTBLBFZ
 aAledKPXVDTCDVT9aKLVx5zn+oAxUAvqvNBJgKOypMpE3kfUro5LSXn7gA+gplIAvjzbrmge
X-Received: by 2002:a17:90a:e7c6:b0:3b4:691:d073 with SMTP id
 98e67ed59e1d1-3b8ba871603mr3847457a91.55.1797032570916; 
 Fri, 11 Dec 2026 15:42:50 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.49
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:50 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 19/51] accel/tcg: Remove tlb_n_used_entries_inc
Date: Sat, 12 Dec 2026 10:41:30 +1100
Message-ID: <20261211234202.2345016-20-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expand the function into its only caller, using the
existing CPUTLBDesc local pointer.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 0b6fa71ca3..3f7b78f93e 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -325,11 +325,6 @@ static void tlb_mmu_init(CPUTLBDesc *desc, CPUTLBDescFast *fast, int64_t now)
     tlb_mmu_flush_locked(desc, fast);
 }
 
-static inline void tlb_n_used_entries_inc(CPUState *cpu, uintptr_t mmu_idx)
-{
-    cpu->neg.tlb.d[mmu_idx].n_used_entries++;
-}
-
 void tlb_init(CPUState *cpu)
 {
     int64_t now = get_clock_realtime();
@@ -1167,7 +1162,7 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
 
     node->full = *full;
     copy_tlb_helper_locked(te, &node->copy);
-    tlb_n_used_entries_inc(cpu, mmu_idx);
+    desc->n_used_entries++;
     qemu_spin_unlock(&tlb->c.lock);
 }
 
-- 
2.53.0


