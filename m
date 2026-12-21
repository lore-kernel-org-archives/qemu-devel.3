Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22C4606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJ+1neCn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xff37-0004GI-NN; Mon, 21 Dec 2026 10:11:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takshformal@gmail.com>)
 id 1xfZUG-0001zJ-7I
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:15:20 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takshformal@gmail.com>)
 id 1xfZUE-0000wN-F2
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:15:19 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8f242854902so1529341b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844516; x=1798449316; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ckTP9hzP05Q03Ox0pUnPgVjrFKg6huc4YnsU3l0ccO8=;
 b=bJ+1neCnLtk0yaVILviE0Kd9QqhKUAf4LOvA01uA5xhyJTFyL0XQXraURlStWs7Uep
 CxNpLjRLbNFD0doP0tvkRlJjOcTaZO1pi8nO7U2DFRf+TSHJlFjPqzIWWukXZJ6LR7VB
 KLXbg7aVuHj4LyvjE1pcSpOaqVbNyBJZOCSfzUaDXBm1cu1Kaiy5GOE7lXSZOpeMSHaE
 aGpPvTDCqTXde0ZkqjQywb/wK8YmY0ENZMds2VFnNkVe6xcUHgJuyL13dWZN+F2YPwp9
 EeXz9zDeRjblwg4GgJGyGFFGxxIdGOYww/wtra3b8jft33xdn8TT5PQwPk9RQdSdQOh3
 lu6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844516; x=1798449316;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ckTP9hzP05Q03Ox0pUnPgVjrFKg6huc4YnsU3l0ccO8=;
 b=enZKQGvp2Y9iI5SlXQCyqnPQLPDyB4w9eIWXAMmzByboeJAPWe9zNwA8fn+efIvEao
 0++aKYGV7A2JD6DfluDq4MLHGsbBmpQ+I/cZjaYM0DSnaIB+YW9ZJd8qx20R8ujuGIZ/
 7VXkyY41m8HtBTgloHl63nU6OTTF+MMS7RMuhXyspZEWj4uDUIDTRH+3sg7MwSxoMM9q
 3NZN3zpDa63v/caTb2IdeFon8EvniasUMub76ubZe7VYCLidMjNBYYnLCx8GAhHWAUGI
 P9ISHoWzdXtBvMW8ni+iZ69VfZUeAhaAFgprj2aiMwB3Ek5sNQFydxY0tQL8kU5Efvjb
 7ZsQ==
X-Gm-Message-State: AB4q+uF0SZCP1D1WOZhKENQ4EQRSkVhMKLV2rW5hVc9N5Egnf/xEvZrR
 FwqgLMFkkkmJh2KnVI41IE3Q3krkH0uTVr0NjZtPiPzLz+7GaOC65QnEtlP1dW/C
X-Gm-Gg: AZFdTZfwmQe0Ht0j0rgzSwJnuKSero3E83pa9n8GmBKlfpgtrvTYp0jD4Pd6ffuJEPL
 naYkV9Bvce0D4A28WPlb0m3HWQCQBj9vH8DNMzdZsmAxNkfH8yYptpSBilQ2mzvWdU/amda+uN/
 aCdhDDYNqi4ZrPyNk+iM+bXIjPTzqD1AahahM3ukWCHo7UT2oPyW17k9mASYDJO1+QXQqbi7Y41
 ziaURYzpU8u1E4IoRFTVbL/pSwrUQnqIuQYk+knWNGrXKuA8qyKT87IqIqiWfpZnbN677wgEtYe
 X67OD72r/V8GM9ZNlsIaZTAscT3vLLn2ry1P+/Ul327wrnoUGj2MKeUMMP6T4LbzXL77HyEpWnI
 oqXfK16VEAIaD4yiiHOXVa2b5wOMNSXc6TIsgRVmR2mxmcK+pUMcIPkD1dot6ARcdl7pJcmMD5M
 TtXB6rK7Khz90MS5TXGdw+t1DNYvkQGysMWhHKcfM3UBm+9IRy4tdEKhcqu5tNy7nVbyjEJpb1J
 /9qzg4ZvCYQ4bOXvChnQONQqXSFw9NCuVvh6OX03ksnLEQGekkPQMNG7y/3osHAxTf+2cZstG3P
 37J0jVr7rtcP2UU3b0RQnjQnv2NTmRes8hsdZDvtdiJvQFX9HlkLLlshJ2/QFsfqWCa7FEWup/0
 eYeR4rWuApzpy2hV+T/d7rQnIW4CERanOl2mBZiIgxEza3NnTvsqPvar7ziJLW3Qd5CFziPyUgQ
 OSNzG1f8xCrW0unlFYUBPNNoR82x3TYhqYNYIdIz8=
X-Received: by 2002:a05:6a00:2e14:b0:8f2:453b:5b4c with SMTP id
 d2e1a72fcca58-8f246c4eb72mr4440370b3a.7.1797844516244; 
 Mon, 21 Dec 2026 01:15:16 -0800 (PST)
Received: from wmg ([45.126.171.10]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626801bsm4972253b3a.31.2026.12.21.01.15.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:15:15 -0800 (PST)
From: Taksh Patel <takshformal@gmail.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org,
	Taksh Patel <takshformal@gmail.com>
Subject: [PATCH] tcg: report error instead of asserting on undersized tb-size
Date: Mon, 21 Dec 2026 14:44:42 +0530
Message-ID: <20261221091442.47513-1-takshformal@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=takshformal@gmail.com; helo=mail-pf1-x429.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:11:31 -0500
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since each regions requires 2 pages, a smaller tb-size causes assert.
But the user does not come to know about the error for it.
So replaced the assert with an error report and exit instead of SIGABRT.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5136
AI-used-for: analyze issue and understanding qemu specific coding style
Signed-off-by: Taksh Patel <takshformal@gmail.com>
---
 tcg/region.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tcg/region.c b/tcg/region.c
index 1145f35085..8a7d5f599c 100644
--- a/tcg/region.c
+++ b/tcg/region.c
@@ -797,7 +797,13 @@ void tcg_region_init(size_t tb_size, int splitwx, unsigned max_threads)
     region_size = QEMU_ALIGN_DOWN(region_size, page_size);
 
     /* A region must have at least 2 pages; one code, one guard */
-    g_assert(region_size >= 2 * page_size);
+    if (region_size < 2 * page_size) {
+        error_report("tb-size %zu MiB is too small: "
+                     "%u vCPUs need at least %zu MiB",
+                     (size_t)(tb_size / MiB), max_threads,
+                     (size_t)DIV_ROUND_UP(region.n * 2 * page_size, MiB));
+        exit(1);
+    }
     region.stride = region_size;
 
     /* Reserve space for guard pages. */
-- 
2.56.1


