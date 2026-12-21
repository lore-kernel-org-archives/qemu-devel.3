Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14929606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w75SaZWH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVTm-0001eg-6j; Sun, 20 Dec 2026 23:58:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTk-0001e1-Mh
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:32 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTi-0008Ga-Vl
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:32 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38431138772so4527325eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829109; x=1798433909; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iuPIJjWTVfaB7ElMlLcjpjW2eD5cBePrBME3VLxu3ZA=;
 b=w75SaZWH4Nrdon0WgGTxcujw6iPsqQIDVfBitqxaovZYdDPXfvc/St+gokvUSapTVQ
 tHZ4QYYeUAauAnU0MF1Clox5RiIKNxTga2yyQsx/AwI92AIkRTgg6vol6MkiW7lOHj9j
 iM8cHemGKTuEBmCixmtuLnxwX4NFc8MXvNnuSWn3N+jiZdP97tfRsttS4nrhTnsKn2Ct
 WMvazBGwYPzLMu8w9ohdav+hxTDM+EgDgMQ/6AqSZjmsKk27b1f+gxJXYs/3mqoK1DHB
 ncuhyt7diXtqhMTDVK5KYFLu3Hl1OhJqsaOTFWXSDpOBwZIZR/LdIe/mQUgzpbFPCunb
 Gy0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829109; x=1798433909;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iuPIJjWTVfaB7ElMlLcjpjW2eD5cBePrBME3VLxu3ZA=;
 b=uCvCxOeclECzJ6918QFRr7YSMj2/mUi4rpfOkoNpbIv4rhkqPjHfz+ohus7V7aPLRv
 2qzrtKPNBGuX6neZEAjX17UMND5uso4+KfXvtwaKICxElJD32v7GvtWflRK3ZMfQOKUa
 pWxD7HEm+Byf3olQ6euLzxOcJjdG5s6Ed06dYac+7Zi5KqLSXbaTDEX3oVfQMuFCVSAr
 WiLVmYwCr8N/InVHUOOQDTVyFQj6y/jUf78c79by9oHVDdIPGGfKIQMTCnE9cO6baILY
 nuhddUG9tQszxu3OCAj4mBWdoFjnmyE2nTd9yuN5tAkwyx8cbpe8hX10b23Wtbqm/25Z
 x8Kg==
X-Gm-Message-State: AB4q+uHYi2Xo/xaPr5Assr8Cei2DfRKFGKNyRS031VXziLhacGurjpGx
 ZhzQOfNWWPYpTJsU7YfCk6IfKye+TIwm0pgQNxi387GdJ0endMSi4jP9w4u45yje9NQxQUlrKEr
 esM/gCCg=
X-Gm-Gg: AZFdTZfig5FdVgHwqjczkH1ssbmhT4B8pGes16eruqlc0nufHWfuPd1leg8apifSpM8
 A5ilSmECK5uF+PJv4Pkw03lbll1ueqTMnmvM2UzuPYTmoB13rIGgh/VidONmgq3b9Y/JqnSW2WC
 gZU53zFpFFeBC0TzNS1eVNoNoZvqxx5MDVhtChvoEf3yBmBxdCF/e9uNlaLEglwu8RlMw2AnTSt
 UdPoTYNiB6XWA2M+E31UQZDexkzf0VPQnspx7NxeIXIv+NUAXK7vxMKq1UbmLevUVLx3wGTAr07
 r9RrNA1l2VmbAUGA7+Ihqv4pQxZBD9wZMKuoYbYhADH9x78/KVkyNhYMtfu2bO1PrCBnpaZDrx/
 upKtPmk1gijU4Nbe1aGB8kwrgjEcBMz6tiGTynLb2i5KzMJvvIB0EYc5ycRxcNGugz/x2Fa7sq2
 A50SHKRdSaNVjjn9i4BN1ifnI/708QCDooYs+QJYRnc+pm3sbRFpmAhy+q9HGglK9hyWcRIgEuU
 PoVDVLbnMRHyLohflHvCknjgUQlLYc5ksba/VHHh6rrTrfF3y0kLE9vsdLz2CgqVUywPXlg67Ve
 9Ldy5N0hzovNGgfqKPtiQuGecaP+AkF5rPQPRhiJBSBZ7OJXmIyn2fNI4zIDA/dPuWzJcjPn3oR
 Z6t4HyARn7h7KVA7Rhw==
X-Received: by 2002:a05:693c:2385:20b0:38a:b822:b671 with SMTP id
 5a478bee46e88-38ab822b8bfmr2078772eec.26.1797829109444; 
 Sun, 20 Dec 2026 20:58:29 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:29 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PULL 02/16] accel/tcg: Swap victim TLB full entries under the TLB
 lock
Date: Mon, 21 Dec 2026 15:58:03 +1100
Message-ID: <20261221045817.3069207-3-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132f.google.com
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

victim_tlb_hit() swaps the CPUTLBEntry pair under tlb_c.lock,
but swaps the matching CPUTLBEntryFull pair after dropping it.

tlb_reset_dirty() reads full->slow_flags under that lock,
so it can see a mismatched or half-copied entry and miss
TLB_NOTDIRTY, letting writes escape dirty tracking.

Swap both pairs inside the critical section.

Found with ThreadSanitizer.

Cc: qemu-stable@nongnu.org
AI-used-for: code (race analysis)
Fixes: f05d251906a3 ("accel/tcg: Rebuild full flags in tlb_reset_dirty_range_locked")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261211182028.80979-1-philmd@oss.qualcomm.com>
---
 accel/tcg/cputlb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index d79eae58df..8f5f834a87 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1283,12 +1283,13 @@ static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
             copy_tlb_helper_locked(&tmptlb, tlb);
             copy_tlb_helper_locked(tlb, vtlb);
             copy_tlb_helper_locked(vtlb, &tmptlb);
-            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 
             CPUTLBEntryFull *f1 = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
             CPUTLBEntryFull *f2 = &cpu->neg.tlb.d[mmu_idx].vfulltlb[vidx];
             CPUTLBEntryFull tmpf;
             tmpf = *f1; *f1 = *f2; *f2 = tmpf;
+            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+
             return true;
         }
     }
-- 
2.53.0


