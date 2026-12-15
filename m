Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B06606A33B
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJ0qUr7b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTua-0004Yn-9v; Tue, 15 Dec 2026 09:53:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTuR-0004Uz-4Q
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:53:44 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTuN-0007wQ-6r
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:53:41 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso526599a91.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346417; x=1797951217; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=du9RwkJ1weB55ZH3J5ZKTQVqHSTrLJ3ZsBG530rDV78=;
 b=pJ0qUr7bSR6rez35sgq5nxhecnXtH/zhvUC1ZzRi91dgd4jTWDn2RKuU2HbLXNaXg7
 vA9QLZWXcwPA7VCSYKmGuT+HM7oCfgOVgUmf7g1ngX6hl6j0Ijik8VNfVmDJrsNuFNZZ
 fkqkQGLAmb1cFD7AzJCpxbkDcyrZJhYFG+fPLCECtKmx5ngCPchHh/x+p7BhIcdONLO1
 DwgQ1GNc8A+PK2gPU2ERbx3Roq5hPOM4ilyhi9uNEr+tew4R9IgpS/CULGm1ad8da8/b
 DFw47gwgG68a19TcJrPoJuZqqvHA7hm5PLr8N8ibsFjJ5HEcvG3FgMnpyl9vZGM5DBpC
 9Fkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346417; x=1797951217;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=du9RwkJ1weB55ZH3J5ZKTQVqHSTrLJ3ZsBG530rDV78=;
 b=ENyuU9b8pOYDEwi/NFz2mKWlSgM0N/w0vVvsD9L5lTwDurdAwvujUXlNsRcudasi3C
 +ryvNdnWdz/nkQn+DnS6G6ceITn/YTy/6dUCkVx6NW7pMV3rlTfr2OtV9W5uO0R0y7+9
 XfJ857oxvQBaPZXJOqvP+1Pi1Z2OlROug1NLjMdCACie6a6aZrnp9dW/mQRZBA16Vkxs
 1ap+AyApYTadGwlmuVJmckBWNXeOTSLtK3mMnWhbI92nnwPnkSPzmDcEwyVMHYofmZLk
 FGSFKHfqJ1FTqoZAIdc2txhkB4QcI5i01IXmM/Ff+8U+/7EkS8G0D63xPO/2LZWaE4o5
 owXg==
X-Gm-Message-State: AB4q+uENkaW49E59iTrQTIkGzyJ5jkQ5zmUhnClmXc7YltCteYGelzid
 2L4aEY/oeRRZU1vRaI/GMOd1wFP5cemRqGDFwPKmWqgoDhj6iaEUZSqNYJgsQCPM
X-Gm-Gg: AZFdTZcE5DnSe2XnrWK4kyEP35ozoeCeLy4DmfmVdQIyDO2qC7JBnVM/vBlqvLyCJeC
 DgGcsKBlrEtyMm55JugOm2+KvmQoSOV1JBQw/2hDQagTqrTZUJ0050hQ7wNorsV02xd1A+IIFsC
 h+4nE9INr0FSMDRNW+QQhPXBNirILVpH7e5Hb6Uzlf4HBI8PXBGBY8evBbfFimuRXasGboywj2s
 h7/3X+cIvzuIZOpr4JjdwKx0wNw1Jcfxgk0oFosbi547iNDeqr3IXBg9TIfJswah9/W7vGR647x
 gpwXihJJhB3GvdEgt/stw9UPsLWO17lwJJy+S6N9ZyF2n8ws1w3BJyaDqMQWr6XvqoHDZu5MJhA
 EalgaLRWt/iYO+drOobNAtR7TPNV19AIxvl6f0sWVUt6IbDOS+z+ZChLJr942JAj4RyWGTxnCRM
 PbA7CuIMp1N9LkjE3kbnwNE9un6XRU1FEn/zUCFY84IYhlvY8C1kqKZ+BWo+sG+SC4MDGZAnGnu
 WWnlbooCh1D8yWT9LUZqGBhv/Q0cJ3Z0FuQ1nTIbovj5/ccd1nzfooyO7Jk4Z+m55uP9TuOSH59
 5y3JUCT0c9mRJtv89Mrl+8yTDZTOkCBsfvMCVMixJYgRWACals068O51oZX2AkGQ
X-Received: by 2002:a17:90b:1fc5:b0:3b4:f457:9e5d with SMTP id
 98e67ed59e1d1-3b8e9d30100mr8606862a91.9.1797346416233; 
 Tue, 15 Dec 2026 06:53:36 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3c843648dsm1983548a12.10.2026.12.15.06.53.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:53:35 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH] linux-user: reject a zero length after page rounding in
 mprotect
Date: Tue, 15 Dec 2026 14:53:33 +0000
Message-ID: <20261215145333.1166838-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=takano32@gmail.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

target_mprotect() aligns len to the guest page size and then only asks
guest_range_valid_untagged() whether the range is usable.  For a 64-bit
guest a length that rounds to 0 passes that test -- start + 0 does not
overflow -- and page_set_flags() marks the whole address space from 0 to
-1 as allocated.

Treat a rounded length of 0 as an invalid range, as munmap and madvise
already do; the kernel returns ENOMEM for it.

Fixes: 7bdc1acc249b ("linux-user: Rewrite target_mprotect")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/mmap.c               | 2 +-
 tests/tcg/multiarch/test-mmap.c | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index dd957db55ab..4969a479f9c 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -196,7 +196,7 @@ int target_mprotect(abi_ulong start, abi_ulong len, int target_prot)
         return 0;
     }
     len = TARGET_PAGE_ALIGN(len);
-    if (!guest_range_valid_untagged(start, len)) {
+    if (len == 0 || !guest_range_valid_untagged(start, len)) {
         return -TARGET_ENOMEM;
     }
 
diff --git a/tests/tcg/multiarch/test-mmap.c b/tests/tcg/multiarch/test-mmap.c
index 2bfa5291270..825b294394b 100644
--- a/tests/tcg/multiarch/test-mmap.c
+++ b/tests/tcg/multiarch/test-mmap.c
@@ -452,6 +452,10 @@ void check_invalid_mmaps(void)
     fail_unless(addr == MAP_FAILED);
     fail_unless(errno == ENOMEM);
 
+    /* Attempt to protect a length that wraps to zero when rounded up.  */
+    fail_unless(mprotect(NULL, SIZE_MAX, PROT_NONE) == -1);
+    fail_unless(errno == ENOMEM);
+
     /* Attempt to remap a region which exceeds the bounds of memory. */
     addr = mremap((void *)((uintptr_t)pagesize * 10), SIZE_MAX & ~(size_t)pagemask, pagesize, 0);
     fprintf(stdout, "%s mremap addr=%p errno=%d\n", __func__, (void *)addr, errno);

base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.53.0


