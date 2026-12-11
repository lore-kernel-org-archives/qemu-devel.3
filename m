Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9EB606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CSzBy7eN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAH4-0004wg-RJ; Fri, 11 Dec 2026 18:43:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG4-0004Jv-7a
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:38 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG2-0006NU-MJ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:35 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so949154b3a.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032553; x=1797637353; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YrwWZcyT+/SB1Cr8Yp8kqm9ja1HrZlfivGK+Z07COoE=;
 b=CSzBy7eNJ1jkFcFGS9LgE53Cz3IcP9qeV+3DTXpjp5bI5hhQ4TLM4HwSfgEFjMJkEk
 2KyhQ/nNAnxGvGGtD/MYeZlgw+GzgjK5fvDA/N/fO+D9ixFltV5WXCg0RZKul4Z8U3HD
 V6gBk7BkX5xyeKXFp8FrRG3iRR/lY9RwS+caFXC6Td5SO8CfM14KRPlFOWCPM/PRC4Yz
 MuKXX8UrEG7X4Lx5G7h66UalpJJVYBxTy+yayYe9WD0HuFK5VKFcprV1eXp2TxFsEMtE
 JiCXamL3UT5JkIbLuCl/aHPdEO1TicPTEzcUEMlujbVwGRJGVqqMC3BBIgq4ZXkim2Dp
 bhIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032553; x=1797637353;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=YrwWZcyT+/SB1Cr8Yp8kqm9ja1HrZlfivGK+Z07COoE=;
 b=rL2Mh32hUfWy7TkqFnsXKp+Ub6h4BUBmUC2P6IJ7hEhaU+9MEjYEQM1YsmZOzexEkk
 sSOhpEhuE8oJuHYPoLs0wdHLIVMIa/gpWxoYeDAH7eqFxGb8mtWU84HrXC/1Iq5oUmHW
 jcGlHNYQT5Ab6/BQdoLkWSvVSl0aG0slZrHR5EQea28S+Eal+F7PbjfDlulIoK3TJv7U
 qm/4wcb7uKbvYabvGSk5wtDYaHiAxpYuz4H9Mo8AwjLwGJBorwMN6WSRbizouViulYjg
 2HnPSK4NddUIZ0MbKmZvLYO1iJJtjLnl4Jpr1qPxJfRFZQffeOA2Zs/PiLFBomM3iU8L
 dpXA==
X-Gm-Message-State: AB4q+uGXe5d/5TC5VNIh/uYGoj7J1V7JdYEQMh4nTEwkaYHGhy7+RB7E
 TryupKTxo15naeWzKBVQcM+T8AvyPFVrcSHb+ywGwo5Lmrz+H8sF0vwvVee7Z2v9Z5aRXZTDF60
 /SluQ
X-Gm-Gg: AZFdTZdTRyEkTjJ9WE0my9y0ASoUXnCfKxKl+sFxhlVbwevBEVhpu/eq88JXjQI52QD
 HRCIsJBrbgHcZAci2fDBKqOF1qr+CjG1UbIYs3nbRf81/YcpV9x6I58fkV/8kYBI5I86TKIEpPS
 H7/0fleX3JrfN92llf/56O3XIFG00bY7KhaUdjSdkWJITynw0aviDUYyU4PGBJKxlrFdbkVI7AB
 QIu2c3M4AEq0mLgHy/IZqywuphUFTOSwppNxsF9u3PhFcZRsMuO1TMgbDoT8xlK47dRDNiq+4g6
 pxo6pf9ibLX+fM3vXS5JxpTXDmmfxo0Q0URfF5nYBapjCNBucxpenGAT1xPJbOJWDrTKeKaaPdo
 LkNB8Vx0VBUgjzCloHHrcfYZN625UdMiePo6AmkaS63YOei7sVFgVIkP0DzxqkKQSkVxd01uW4R
 4mJNU6dxGViUDlxpi1526DlsqjOa1dNmEetYzUWkRBlrXBxGrijdtOcs6VjCsVCg1h+CHBFHXvv
 yl4peWUXAiTKc8EKIYM2DHMtNnWPEr5galSSvqcEYJkxIpQqqCQGUIc4K74TX3W2nCLTpJAgTx0
 b9Mx4pK6lRlns3hnipVEZLrhvGHIAVsrENnMWk02O7RdoknP33VmqbtFGmh4U4jo5yk021q1
X-Received: by 2002:a17:90b:3e82:b0:3ac:97bc:4c7b with SMTP id
 98e67ed59e1d1-3b8ba69573amr3678057a91.14.1797032553250; 
 Fri, 11 Dec 2026 15:42:33 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.31
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:32 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 11/51] accel/tcg: Remove IntervalTree entry in
 tlb_flush_page_locked
Date: Sat, 12 Dec 2026 10:41:22 +1100
Message-ID: <20261211234202.2345016-12-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42f.google.com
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

Flush a page from the IntervalTree cache.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index f070e3af52..e7a3f2066b 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -521,15 +521,23 @@ static bool tlb_flush_page_locked(CPUState *cpu, int midx, vaddr page)
     CPUTLBDesc *desc = &cpu->neg.tlb.d[midx];
     vaddr lp_addr = desc->large_page_addr;
     vaddr lp_mask = desc->large_page_mask;
+    CPUTLBEntryTree *node;
 
     /* Check if we need to flush due to large pages.  */
     if ((page & lp_mask) == lp_addr) {
         tlb_flush_one_mmuidx_locked(cpu, midx, get_clock_realtime());
         return true;
     }
+
     tlbfast_flush_range_locked(desc, cpu_tlb_fast(cpu, midx),
                                page, TARGET_PAGE_SIZE, -1);
     tlb_flush_vtlb_page_locked(cpu, midx, page);
+
+    node = tlbtree_lookup_addr(desc, page);
+    if (node) {
+        interval_tree_remove(&node->itree, &desc->iroot);
+        g_free(node);
+    }
     return false;
 }
 
-- 
2.53.0


