Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AF3606A32E
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=frida-re.20260707.gappssmtp.com header.i=@frida-re.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=opFhXO5Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTAB-0006yD-0Q; Tue, 15 Dec 2026 09:05:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT6A-0005VI-Qy
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:48 -0500
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT68-0004qd-9w
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:45 -0500
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-3aff86b9d91so6894981fa.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=frida-re.20260707.gappssmtp.com; s=20260707; t=1797343301; x=1797948101;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pBf2ClK3XaphsJgDu8k1AWO9NtuQeEwfwPdaeSZuh9E=;
 b=opFhXO5Z4cwmY12PM8LUPJR6/LB8TYhM2tLfD40sOflFlkfJKf5V8mv6oxuiRCzgOT
 noeb0a6ODKzRAJQ6KsDSnSe/c0LbuiKvyJNuCMnXQeLtBnUQlIBo5ZyCwMbNPPnzKUsZ
 BNiLKVUhwmZRx3yIJ3Q8C3TeL3tqkQ5Fg9JWpBXLcWYtIbNZxl/MuUudfyHLfN6We/Gc
 fD4ChFXaIaBsDh+Wh+HMlLUF6aaP+OSI+JRJ72eDt7KmowXS5yE7ccbWfOWR+Y/sml8D
 r0S5QLxwXRxK8COJ1KbUOMBb92s4mg1yZ23RvwmGLqKEoQMfxO6pIKG5OsunwqbkfabB
 qOHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343301; x=1797948101;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pBf2ClK3XaphsJgDu8k1AWO9NtuQeEwfwPdaeSZuh9E=;
 b=UONnsaMOMSVajpM/XEXdO6WdGRpKbY/5RBzUsG9wDaxiJdwPKaurK3Ithk8PoFlSpI
 qqcIzBVtFVjVcD96wSTnrWoJqFE3jPqlQPJo9mdT9rpVSidDzRtpDoSWTf+JPFEDjFVh
 8AN0bfNXLykjqQoxz2Q7PoYxVt8E2/YQd560YvzW3+48SvU75v5IZ51qkBBeXxQqoWAx
 h8XwSVcD3Pp+AI/8GgHD6seKn0kZmOs9b3eX0FoTFxmkYAiw3xwbpCpgakNxAlP1d01d
 yPV0NDGoq3aINe2H4IWwJGyjaAimGSS4GqPtq8o6ZM6cun+HVEzbu1mmFAGwloJJKZ1R
 hvrw==
X-Gm-Message-State: AB4q+uGzzQNKF5pesjuqPNObb/WUL7S2dr6yxkAYlHyAAbT3TUV5ltda
 mkpFqbUQqJ13/NK+55VtkYOjp36haNAdGUJ4HVm1J44ht05VEOvJXCLZlWqi/UZVQOIdF0vuY6E
 zdR9VWKVrPg==
X-Gm-Gg: AZFdTZesKHuXgvevH44doMeyllXpeq8LAW2i5Al+l73HoAZQSjwnM7mcmzXeIQiEJ4Y
 dDNMjDQhRjpTA/Uoq9o5G2zpkC/eEBf6IqVCXvqAMjsPiOmhT6HyQfxHrNNIUTEdlQal3uI9cyy
 X29rTV13IPk1fWrTu0Goa4hqygNH+KEFfZrgrd2SUyw3FuCwgILTtANhJj6zK9jZWoma1euW21i
 cJ6Q02gsp86luGg9FWXKIXSEHnduIsDUJYUic0iivJHkUdvSAjUIoZv3Ym3f7/G1GLAtwg41ev1
 ctj5UxOR8lKhxRSdRlS2O36YB8/cqUaeZCjolg6Bm1ZVp7NLKSiRL9A6adMl6OfUG9ihJkfobl7
 ijQpYydnGt8RBUwVg5YC9OFWGqw9nSj+FmnaYAxMdw+pq+FOYemM9OUMHxPWaX5DyVSdmUBP3nJ
 sP/OPGcgV1dKWIoyyAhhqF1YWGZZ6XWT+YYQo0v26pLBtb1xYWvQ86tEfeUCYG/R+VDQg0Xzjx9
 R/yFxgHMnUe+5Lw46PmjpsCSmhbOo97nM4ex2x/tuixiQnZV0bTPq9AhX8gAK3+VTUBV2TXUX7U
 wIDFzY2wUj4/zHJlJRWkyaA0xJuxjFns/KYCKiff7eEE0QQgRnhoIH+rr7VIqVbjasEHJkc=
X-Received: by 2002:a05:651c:b24:b0:3ab:f9b:974 with SMTP id
 38308e7fff4ca-3b4c3400928mr28894011fa.29.1797343301207; 
 Tue, 15 Dec 2026 06:01:41 -0800 (PST)
Received: from localhost.localdomain ([81.166.38.67])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b8d757b84csm4323611fa.1.2026.12.15.06.01.40
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:01:40 -0800 (PST)
From: =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH 3/5] accel/tcg: Write-protect pages before translating code
 from them
Date: Tue, 15 Dec 2026 15:00:54 +0100
Message-ID: <20261215140056.23902-4-oleavr@frida.re>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215140056.23902-1-oleavr@frida.re>
References: <20261215140056.23902-1-oleavr@frida.re>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=2a00:1450:4864:20::22f;
 envelope-from=oleavr@frida.re; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 15 Dec 2026 09:05:46 -0500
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A page with no TBs is dirty for DIRTY_MEMORY_CODE, so stores to it take
the fast path.  It is only protected once a TB is linked, after its code
has been read.  A store landing while the translator reads the page
leaves the new TB with the old contents, and nothing invalidates it.

Protect the page when translation locks it, before any code is read.
A concurrent store then traps, and its invalidation waits for the page
lock held by the translator, so the new TB is removed.

Signed-off-by: Ole André Vadla Ravnås <oleavr@frida.re>
---
 accel/tcg/tb-maint.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/accel/tcg/tb-maint.c b/accel/tcg/tb-maint.c
index 4313864..8efdc4b 100644
--- a/accel/tcg/tb-maint.c
+++ b/accel/tcg/tb-maint.c
@@ -406,9 +406,26 @@ static void page_unlock(PageDesc *pd)
     page_unlock__debug(pd);
 }
 
+/*
+ * Write-protect a page before translating code from it, rather than only
+ * once the TB is linked: a store that finds the page still writable while
+ * the translator reads it would leave the new TB stale.  With protection
+ * in place first, such a store traps and invalidates the page, which waits
+ * for the page lock held by the translator.
+ */
+static void page_protect_for_translation(PageDesc *pd, tb_page_addr_t paddr)
+{
+    if (!pd->first_tb) {
+        tlb_protect_code(paddr & TARGET_PAGE_MASK);
+    }
+}
+
 void tb_lock_page0(tb_page_addr_t paddr)
 {
-    page_lock(page_find_alloc(paddr >> TARGET_PAGE_BITS, true));
+    PageDesc *pd = page_find_alloc(paddr >> TARGET_PAGE_BITS, true);
+
+    page_lock(pd);
+    page_protect_for_translation(pd, paddr);
 }
 
 void tb_lock_page1(tb_page_addr_t paddr0, tb_page_addr_t paddr1)
@@ -426,11 +443,13 @@ void tb_lock_page1(tb_page_addr_t paddr0, tb_page_addr_t paddr1)
     if (pindex0 < pindex1) {
         /* Correct locking order, we may block. */
         page_lock(pd1);
+        page_protect_for_translation(pd1, paddr1);
         return;
     }
 
     /* Incorrect locking order, we cannot block lest we deadlock. */
     if (!page_trylock(pd1)) {
+        page_protect_for_translation(pd1, paddr1);
         return;
     }
 
@@ -442,6 +461,8 @@ void tb_lock_page1(tb_page_addr_t paddr0, tb_page_addr_t paddr1)
     page_unlock(pd0);
     page_lock(pd1);
     page_lock(pd0);
+    page_protect_for_translation(pd1, paddr1);
+    page_protect_for_translation(pd0, paddr0);
     siglongjmp(tcg_ctx->jmp_trans, -3);
 }
 
-- 
2.56.0


