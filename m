Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EA5606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sJHJ48lE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcAHH-0005oe-Go; Fri, 11 Dec 2026 18:43:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG9-0004L1-Bw
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:51 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xcAG7-0006iA-2g
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:42:40 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f0621eec70so14198665ad.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797032558; x=1797637358; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mLCTF7OxCXm2EbpwtGnoyiEAK8xDRVP0LVDVGCz4HHE=;
 b=sJHJ48lE6EF5d2ON+lDAM6aZH6DBtdK2pebCosZw1+IIsNbQ7K9QcWlvqexs2pfNFa
 fW17WNo7ZJWmgg1DJm0QZzqWNgbrFfBRrHv3tBIDF2qtqbfecVZL0Ce7C2LJQC1QIz6g
 hahRPP+W3o8FBOXI4k2imgQ0REM/WMF2onFC9R65YP94y54G1G3oNUh2AcYjceDS5yJT
 oicrElHSqltvxAyIn/f3DFujSsBm9hpI3DsVZHuB3ZHmog/BJndcvZ+FZsrPY8QfAtld
 lKC4RkA8qFD0Oqg++1VGqJijLWfMBRF60hJy0QpvEU/DFHOMDKSOYrTLtA4nx6FiBSGh
 jfvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797032558; x=1797637358;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mLCTF7OxCXm2EbpwtGnoyiEAK8xDRVP0LVDVGCz4HHE=;
 b=KaCN8hXiNLBMznoUBgvZRbMRY1d3kyOdvMI55tWDCOBrUHbMxYg9JkwU91jYw4xqDO
 F2C6DLv7P3PttPySfDz1QVnWydDbr/gmVri9LfAnGx1a7kguaxbbZGByZiv/+SRGJOtn
 GhvOHEZvav9E1w5NH+vKIHyJNAVTjt4r07ITxi9WWSzQ/ul9HNUillFUPZwInLs5x7Aa
 To0iEhcTD0zADZxw9UKARqL5yVpam5DAdh37Ty9dLzHM/7ZcnIBkrEpgDlUjO8ln5f+e
 Tl+C39ogx8x9BZZcg0ogcBvT7K1aNLvl8jQ3wlmadkQO5S215I8HJPGoKvdofaicJL6P
 cfCw==
X-Gm-Message-State: AB4q+uFwuw2QPYSLCLwbWLIRrCmJ6eUa4fRXDzB8Jtav+F+P3yFju0ng
 TFU5W8NsjZMPmy5fWWEovinzomMm7GsbG01TDzqPlifm4rPQYZdP4a0qyWPYpCxcLQPymPleF28
 sUMoc
X-Gm-Gg: AZFdTZfhY89jM8ZtLM1IDvhtwEhV+2PvdNs11VI/dPoq5DLwA7nrVARQ1C5e7x8EDn9
 0ru3X9nJSmSwwAhiESx7yP+lhzeMznJKKvE/OEispH52KMNrVTEg4ANEA+GEToApDXYbim19V5g
 5fXZzf9E0TvsZGMPh8W8E8AYq4l3uDqIZ6y/dNpi04Q3nfkqPFwdC9KSeE81cHfARtjsAm2genS
 gUueUz9iBpXrOE74vLIg+Sftu/NmHgQ5V5OrAak0MkhECC8f2M3pdVgzqNkVB8KIk/etRlbWHXP
 rAcGe5KD2eO93imk07P649NXJWH0Y2/+Mk2KBRKy9Zl5OPtfeHnKuf/wTUtqltCe7WwLPWhCh7U
 pbN2wMZtJW/qJcF3kPVgES8VmRG4+/7HmUkoDz0m1C/MzqiQMK0fJMkNtzWorYdwA914MeFZDmW
 nO+yEskCSa2rQTUNHiW0u6LLLzl/8qw3ZQ11fMmpk06EQ5N26XRk9MIiWL4k3Q8ERGe0/KDG9g5
 nX3tyHa+DQPgNkA1WxYJZFqit/F3fKoHH8yhvCgqOZoIo0L/s7q+k1z+GnG8nvfVeRhRi61uDtD
 ztM3YuFCgr85WhhxuCEI0p8aaqohHIw/tysrs0vD4f/SRy/AMvfsQbk6d/B1+ol4bkCXupcUnHL
 h6Gz3lK7npDpPcYAvtA==
X-Received: by 2002:a17:90b:2b46:b0:3b8:d98c:53f9 with SMTP id
 98e67ed59e1d1-3b8e0629d6cmr154258a91.31.1797032557627; 
 Fri, 11 Dec 2026 15:42:37 -0800 (PST)
Received: from stoup (n114-77-82-54.mas2.nsw.optusnet.com.au. [114.77.82.54])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm5653043a91.6.2026.12.11.15.42.36
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:42:37 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PATCH v3 13/51] accel/tcg: Process IntervalTree entries in
 tlb_reset_dirty
Date: Sat, 12 Dec 2026 10:41:24 +1100
Message-ID: <20261211234202.2345016-14-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211234202.2345016-1-richard.henderson@linaro.org>
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x633.google.com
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

Update the addr_write copy within each interval tree node.
Tidy the iteration within the other two loops as well.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 6caa28158e..600dd8be08 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -981,6 +981,11 @@ void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length)
             tlb_reset_dirty_range_locked(&desc->vfulltlb[i], &desc->vtable[i],
                                          start, length);
         }
+
+        for (CPUTLBEntryTree *t = tlbtree_lookup_range(desc, 0, -1); t;
+             t = tlbtree_lookup_range_next(t, 0, -1)) {
+            tlb_reset_dirty_range_locked(&t->full, &t->copy, start, length);
+        }
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 }
-- 
2.53.0


