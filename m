Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B3B606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=psiL6XTn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVTu-0001gz-0a; Sun, 20 Dec 2026 23:58:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTs-0001gX-B3
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:40 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTq-00013U-JP
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:40 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-33fb4680717so8118697eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829117; x=1798433917; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H+7N5setRjzm1LAzOfzXhJ81oLqceH2Yar8oL/KOnMI=;
 b=psiL6XTn6gJWV0lvI/urt+KdLbFie+L3PQWXLOAWOwSBCXiZCi0Y9GGO1p+pVsDpVg
 F3LCgFGeZYEEcVcW8UggKY6mukOu+ek6CiS71P/9NUtfIzSSilR4huVhCYI2H+XuExhY
 I01blGM2YoVEWIImo1EwvkhZMR4ShsZ8i1TpqAMHFRkdeP/0Nc7oitdfewlZ0z8KyAmY
 T4c/WSLMFFvtQxD1JdM/8KQBXtjPHmWIKIu6Z7fPerETiN0vmfBJqT6z8Lt8QTzdKDiQ
 SGmMAgFOCGswkGjfPoePaYjo1fTf6a62MNeADl7mRtTeERajdYP62J1TZ4amx1in/5Bi
 7RwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829117; x=1798433917;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=H+7N5setRjzm1LAzOfzXhJ81oLqceH2Yar8oL/KOnMI=;
 b=anb9u/wI/ArLCY+TXznpeYHK4SXZ5VfmSDx9LVtgHXUC7PHEESxqMqfdDftSrjnKwT
 t3y1ySoY3KzpFdFcDQwqGf4IJ5goLW+Pc8Yzywj0xT8YLCUTOWPLsUH6qax9s0QPoyTS
 m3UJ1n7wUWP6/enfe1/Y9cflu3sIyEdMeH3SKDJeVnqRioyU4Pc9xE112OWEmb3V1X8G
 MaVbQc1qmhw0T0r2Po0lfGUhGYUb+NucYnz3yGdJv+OTKRTOuvSz8IuEqUfNOlSoROnG
 i+0/IYopMfw4YBXwCV3hbGZMs223y28JtS36hu+4d4LCkyGilNPMAW7j/6zybGxqTA/A
 uvFw==
X-Gm-Message-State: AB4q+uEwG9qj/84YsNxcZwbgqASOIDnq99DgF7BFB771k58qppJjzOU8
 7tO7AwqeCy16i+/xAPWtoWzU9E0/Z+Gu8MJ3AuFz+NB8NYTyY14AYDD6fSLtmcXPBMQ19o0jt/d
 7NQZ+yNQ=
X-Gm-Gg: AZFdTZc3ZhuefOM+jHEazA/Cyn0ux/dKk0zStT9QhXh8+cG4qUcVP+oTAFU6WPwvouH
 ofcWtbeLjGXWIazBKBZPRJ1Ddjhqms3WHozfGcdxcfOuGe5CMHdqdMTisPLaSHqMv1v4tPKk2Q4
 USHrdjjiIMumEjYBnRvX7d/sjnXeNBkl5vBIPoQQ8E8RMIUIKdtVVO/SnGrgxnal+42IWckucEn
 lPB1jiol4hZcFyjHZqADlqbGMPYGxPftUcbtmTWAKo+gyu7e+/A6JieSzNalJ3fwZHXI/cTaxCz
 2WS+3l1hDsJ1B2WwSDyO4ZgT/CBapdWbj2Bn3L5xfLyT1UnacL8+aPnNkGJnjrwC3AAcrtE8IFq
 Q2O/kZHzn01xTvurmyS1RdR0LYF2u+nSbNLhePBYhBooXzuY0g8MLb7NeAC8DoYdQ+XpbgF9waY
 Gp8mlg/uWx1AxA7TkahSfA4HjXtcz3HniOham0IkQ6SwTOzEqJAsCu9Wh0qoJYk+qvoaDZccXe9
 COOrWvYAKcNX9HZoOEqSiVZd3yB2uKwfPNlTTrKiDUHEDImZJcL9WNS00tlfZhghZ7c2sJjNj2H
 LD1joAnc0s7oj+20UOuD7fh4ik2wfPJHetrk2qY5H+XOq89BszfsAsdEs2NAr3NOcDR/rbrH
X-Received: by 2002:a05:7300:50f:b0:38a:45de:f6d6 with SMTP id
 5a478bee46e88-38a9a3a4c15mr9068921eec.19.1797829116833; 
 Sun, 20 Dec 2026 20:58:36 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:36 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
Subject: [PULL 05/16] target/alpha: honor the page table entry granularity hint
Date: Mon, 21 Dec 2026 15:58:06 +1100
Message-ID: <20261221045817.3069207-6-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132a.google.com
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

From: Matt Turner <mattst88@gmail.com>

PTE<6:5> is the granularity hint. A hint of N says the entry is one of a
block of 8^N pages (64KB, 512KB or 4MB) that are contiguous and naturally
aligned in both address spaces, so that one translation buffer entry may
map the whole block. Such an entry takes the frame number bits above the
block size from the PTE and everything below from the virtual address.

Do the same: mask the frame number down to the block base and take the
offset within the block from the address. A well-formed block translates
exactly as before. A block whose frames are not contiguous or not aligned
now gets a wrong translation, as it can on hardware, instead of working
by accident.

The size passed to tlb_set_page() stays TARGET_PAGE_SIZE. A translation
buffer is free to ignore the hint, so a guest already has to invalidate
every page of a block, and one entry per page is all that is needed.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261008193119.1246259-1-mattst88@gmail.com>
---
 target/alpha/cpu.h    | 1 +
 target/alpha/helper.c | 7 +++++++
 2 files changed, 8 insertions(+)

diff --git a/target/alpha/cpu.h b/target/alpha/cpu.h
index 5b2280c609..7902b28a8c 100644
--- a/target/alpha/cpu.h
+++ b/target/alpha/cpu.h
@@ -323,6 +323,7 @@ enum {
     PTE_FOW   = 0x0004,  /* used for page protection (fault on write) */
     PTE_FOE   = 0x0008,  /* used for page protection (fault on exec) */
     PTE_ASM   = 0x0010,
+    PTE_GH    = 0x0060,  /* granularity hint */
     PTE_KRE   = 0x0100,
     PTE_URE   = 0x0200,
     PTE_KWE   = 0x1000,
diff --git a/target/alpha/helper.c b/target/alpha/helper.c
index 55c7782b4d..6c2a577967 100644
--- a/target/alpha/helper.c
+++ b/target/alpha/helper.c
@@ -287,6 +287,13 @@ static int get_physical_address(CPUAlphaState *env, vaddr addr,
         goto exit;
     }
 
+    /* A granularity hint of N maps a block of 8^N pages with one entry. */
+    if (L3pte & PTE_GH) {
+        hwaddr mask = (TARGET_PAGE_SIZE << (3 * ((L3pte & PTE_GH) >> 5))) - 1;
+
+        phys = (phys & ~mask) | (addr & mask & TARGET_PAGE_MASK);
+    }
+
 #if PAGE_READ != 1 || PAGE_WRITE != 2 || PAGE_EXEC != 4
 # error page bits out of date
 #endif
-- 
2.53.0


