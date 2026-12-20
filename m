Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776FD606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 16:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VEAgJkuG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfK19-00034c-QF; Sun, 20 Dec 2026 11:44:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK17-00032p-QV
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:13 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK15-0006Ib-VI
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:13 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso8723002eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 08:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797785050; x=1798389850; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qcPXAadt11FVKTPEetE5fA5LGfnkNZM+DAut1D9lFpQ=;
 b=VEAgJkuG1DfqWa6KR8DQQDS6qVuAFjvEifp/nSbTnzTyRpen9bRfDsvcNJna9vUkM9
 pDmIn3IchXGIGiAJKCyWsIDr5ma7qwY28YeSUzY8sV6rioXMg95taEAHmMQ6lT6xHP+M
 IDvwIVvLofj9rKKFb452cOJcIEY2fEXC5+Er4HDGtixpz6ZsrfGJ4idZl9s0/t0m4g23
 dK07EXtQjUeQtruSEl9DtS6v2N0EoYJ1NWu4tdkfdn8QomiIxGpvAx9tyEyVF+ySWp64
 E4ztImjTpqfuz3DnJXrJf7zfGG76LjEYy3WZzeWIV5lvYM7LKLDyFx5DuJORDqJH2c5X
 p4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797785050; x=1798389850;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qcPXAadt11FVKTPEetE5fA5LGfnkNZM+DAut1D9lFpQ=;
 b=nZRnDBkkpgPj+23ySlC7LpxY96xDFaDzJQkaBYMY/pKOFY9VTIx8XWd3ZOsGsMKdXL
 sFHM5RUgLaZtYh/C2y3JWyQXB8VI3OThx4oh3NdW0W5CzfIm3JgI9sEC3ypwgF11JkjA
 lwOu/FQ003V2IjdFi1iJCFO0/E/azBht90rZfE3+3IAitQTNdS/dL0jZfSEi5FDuSvYl
 x3nD/TqBqNACZh5/JZPnMUBn1MXSIfIkJUDN+9jURbHTyxZ6ZZcNv1U7ccYvymuXEPWH
 YJLd85TyFtksj8Yb9kGRXESTtWdcMekrlIDwdn3lqtRhvrlGxV9EewF7H+nclKLC2sRw
 jzPA==
X-Gm-Message-State: AB4q+uE8OurweJl4asPbx0ZnLvqvpXPvG8YtFg1s/HPecr1G/2TiVHdz
 TL34FeXxRXLegurG6vW5N3hD2Xduj21F7V2D/MlVMcmOU3D3cyk29iRXk+2X1IuY/pI=
X-Gm-Gg: AZFdTZcJTXvFSH66TK+nobgQ8MByJiMklK8OW2WUsNh3mw7f4L2cqaO4eLx8FG6Tq5Z
 oLFQ438F2n2Wk/uJYsblYNKzoM1cMu+haYmXjdE5c16Np0MGUSsu4CaQUgD9YHTz7GQHJfMu0J6
 TZeQ6Az7jTl/AcNPFnOR7jFDErmMaZvT8INq71cCu9ZwCJeQ9s7dVmRTaGGlHHp38qEWUMs+jmn
 atL5o23IT2xfqJ9TLxO0xtwcm9A6TLCZOPR5VFuzhNK0ftTONOJvcD53d8ioe+enLPV/gbWg59p
 GFh67nkzsGq07vjXn+bIWW8ToYEZKhylDpMexS+x8/D7glqM1BU+QR4n5v2/2Q2v6ymExJtSdpn
 VgKXWiLoBGYht0aEOCVyWLP49jaNpfZP1sOcRZBkRdjmYJFJpKEldvpIx6rNEMYUWuVBvHP0Cog
 uiHRZ1FAdLZHkYzUsNthLzitXAgbttRq/dQiSaq4nuwPPhl7exmGFi+DKm8kKkkRBdsgG4jcnWZ
 WpM/gXZs4u/WXF0ygvg6UwuXeH1GAkvcaxhLlfdJhtCcbs9rHuk2cdXq2cGfAehNBOTHGo6DVze
 uEi5dEJdN1mXVEK8OhTX89KmGItWPYx93X6htCmJMw==
X-Received: by 2002:a05:7300:220b:b0:386:bb1a:bd09 with SMTP id
 5a478bee46e88-38a9cf769fcmr6967523eec.12.1797785050146; 
 Sun, 20 Dec 2026 08:44:10 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a366873sm16573400eec.18.2026.12.20.08.44.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 08:44:09 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v2 1/4] linux-user: reject a zero length after page rounding
 in mprotect
Date: Mon, 21 Dec 2026 01:44:02 +0900
Message-ID: <20261220164405.472904-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220164405.472904-1-takano32@gmail.com>
References: <20261215145511.1169613-2-takano32@gmail.com>
 <20261220164405.472904-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=takano32@gmail.com; helo=mail-dy1-x132b.google.com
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
v2: only the tests changed in this series (see the cover letter);
rebased onto master.

 linux-user/mmap.c               | 2 +-
 tests/tcg/multiarch/test-mmap.c | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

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
index 2bfa5291270..848c1970294 100644
--- a/tests/tcg/multiarch/test-mmap.c
+++ b/tests/tcg/multiarch/test-mmap.c
@@ -30,6 +30,7 @@
 #include <unistd.h>
 #include <errno.h>
 #include <sys/mman.h>
+#include <sys/syscall.h>
 
 #define D(x)
 
@@ -452,6 +453,14 @@ void check_invalid_mmaps(void)
     fail_unless(addr == MAP_FAILED);
     fail_unless(errno == ENOMEM);
 
+    /*
+     * Attempt to protect a length that wraps to zero when rounded up.
+     * Use the raw syscall: musl's mprotect() rounds the length itself,
+     * so the wrapped length of 0 would never reach QEMU.
+     */
+    fail_unless(syscall(SYS_mprotect, NULL, SIZE_MAX, PROT_NONE) == -1);
+    fail_unless(errno == ENOMEM);
+
     /* Attempt to remap a region which exceeds the bounds of memory. */
     addr = mremap((void *)((uintptr_t)pagesize * 10), SIZE_MAX & ~(size_t)pagemask, pagesize, 0);
     fprintf(stdout, "%s mremap addr=%p errno=%d\n", __func__, (void *)addr, errno);
-- 
2.53.0


