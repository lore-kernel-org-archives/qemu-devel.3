Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693F4606A33E
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPgVJnOq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTt5-00036t-8R; Tue, 15 Dec 2026 09:52:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTsu-00033H-Au
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:10 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xdTss-00053s-7O
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:52:08 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ce12f7fb764so305074a12.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346324; x=1797951124; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F+V7X3LME8CuQvbSXei3nhmv9Xfait1h5WWklLN7QL0=;
 b=dPgVJnOqGm5VmzlWcOzvd0ynErZ0PfhPjDjeTnSiKr0QoboqK3JmwkQB9NA80Wgdn/
 IDyL4rNGrHWedXYJrjx/q9svSKrcamlgtDQ1TWr9llmZockAL3IMYIl9M9v2P+k1ZoIR
 3FVZXg9K0VXYYrvv52v/rprB6P31P69OTAxAKXlPV5RQ69DgBHwLsaLw+CLzW6o4fyC9
 fogcOQgqzDLQ1njbhhEO+ra+x8qqOonAYSJ13cG9h6upytf5hNgv18yVNKa/l4HsRHba
 jDmK457WflJ3RROkMVzyohVIAwYJCnESHjWF5TrSBM2OawGBdDvh+/JIt4qi6sJeZAER
 yvtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346324; x=1797951124;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F+V7X3LME8CuQvbSXei3nhmv9Xfait1h5WWklLN7QL0=;
 b=OzFwZaHEHxu5uNTFX9HI/rdxzymtwIRj7XsOW7HIcEUeui7j1obevQE+cmzg+DW5oT
 Ts8NQmWgGGADpYymD1R8ZjLfPM1Y5Cl3b7Qs8cQjJYgfTHdIqPWY8jVA85kueK03VG5i
 cS0l7Ya7IpUtFHIbPspGS2I8Pu2DMKehTAavz3lK7nne/nVXxqulZInvXbi79JKQK+94
 Rx2cPmFToyvUhcWo7aabPwyoUoNxlgd85hXFop193YP2XWIuC6FnEONYLgLY78Zw17qm
 RxIbK3FGHIN0jz6572jfl/ROjpgdxXeWsRN9mgtdcYvaKAFCZoigOCFEGV3gHD561iy1
 k6SQ==
X-Gm-Message-State: AB4q+uGexge5WevpxM/ITM/8F/hDDcz6yJcWmM2asT7tjeVvI4jKd8+E
 4Q1aAxXPT/fIeJY5Za0XUl1bNgZjjTmgGsgPPGjq/nor1JAPvlGxpjMsW+lum+hw
X-Gm-Gg: AZFdTZfbR91xfJ6FhCbFpce0PXLLCFto1XzZRbKPDZrLkN4E952iT0M+/e95aOzGcC1
 bNEirBou3hsI5O/JlBaY+0JIEnOJVrxRgQSQk4wCpsGf12inOAsqA1FOSa1O/rxOpczcz3/TXR9
 suA3JCsYREZGuvaMvNjT2mlXv6QtArkFiXPtSaCIkvmKxiT/gfJsLU7lIclMZJh8Lb49noCDrhH
 hfsCklam73RIyisSK3p1eY0idxktkAqk4gvDBqDtY7wQxhDS+6QgtYUy/dnzMa7iYZO6FSkjOUW
 YM4q/Z+3NoI+iYjB8WWZAqqmKknuBZ8wNfd8X9382fcfHtMNmQJhCWpVaKyrC+YbQewfNQ2BjO/
 E/4q4EsjxszTMqag8LmbgWUf4cAuCywVt9/Ah9DIUAt8KPzuvaQ6v02cXKbOyu999A8ei+ct2YD
 n6T7hMFnhpjLfdVmEtRm5yIgsWru2NPebFWQGnxwdr1spccdQip7BqQinZrwKVCtcd0YouThX/F
 ecTPboX0q8XlvrDf/1VD3w3v7UC+h1KPaWIbdDA8xaR2wuueN4CuJzR7lGaLLngC/6u+dApSOrs
 oLq3DR8IfnarywzCh9/36YTqueY/EF/T/W5yrLFPhFXxSLPe8tHrUkkTz7zJ33g=
X-Received: by 2002:a05:6a20:10c5:b0:423:25d:dbb5 with SMTP id
 adf61e73a8af0-427032f4ee2mr2475017637.8.1797346323427; 
 Tue, 15 Dec 2026 06:52:03 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3c84360bbsm1996562a12.6.2026.12.15.06.52.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:52:03 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 2/2] linux-user: validate the filter in
 setsockopt(SO_ATTACH_FILTER)
Date: Tue, 15 Dec 2026 14:51:56 +0000
Message-ID: <20261215145157.1163543-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215145157.1163543-1-takano32@gmail.com>
References: <20261215145157.1163543-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=takano32@gmail.com; helo=mail-pg1-x52d.google.com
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

The kernel's bpf_check_basics_ok() rejects a NULL filter, a zero length
and a length above BPF_MAXINSNS with EINVAL before allocating anything.
do_setsockopt() goes straight to lock_user() and g_try_new(), so those
calls return EFAULT or ENOMEM where the kernel says EINVAL.

Check the three conditions once the program has been read and before the
instructions are locked, in the kernel's order.

AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
 linux-user/syscall.c                             | 6 ++++++
 tests/tcg/multiarch/linux/linux-sockopt-filter.c | 8 ++++++++
 2 files changed, 14 insertions(+)

diff --git a/linux-user/syscall.c b/linux-user/syscall.c
index d1d5dece825..4a8f8880683 100644
--- a/linux-user/syscall.c
+++ b/linux-user/syscall.c
@@ -2442,6 +2442,12 @@ static abi_long do_setsockopt(int sockfd, int level, int optname,
                 }
 
                 fprog.len = tswap16(tfprog->len);
+                /* Like the kernel's bpf_check_basics_ok() */
+                if (!tfprog->filter || fprog.len == 0 ||
+                    fprog.len > BPF_MAXINSNS) {
+                    unlock_user_struct(tfprog, optval_addr, 1);
+                    return -TARGET_EINVAL;
+                }
                 tfilter = lock_user(VERIFY_READ, tswapal(tfprog->filter),
                                     fprog.len * sizeof(*tfilter), 1);
                 if (!tfilter) {
diff --git a/tests/tcg/multiarch/linux/linux-sockopt-filter.c b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
index 41fb1c55128..bf42bb0ca99 100644
--- a/tests/tcg/multiarch/linux/linux-sockopt-filter.c
+++ b/tests/tcg/multiarch/linux/linux-sockopt-filter.c
@@ -72,5 +72,13 @@ int main(void)
     errno = 0;
     assert(attach(fd, insn, 64) == -1 && errno == EFAULT);
 
+    /* EINVAL comes first, whatever the array looks like. */
+    errno = 0;
+    assert(attach(fd, insn, 0) == -1 && errno == EINVAL);
+    errno = 0;
+    assert(attach(fd, NULL, 1) == -1 && errno == EINVAL);
+    errno = 0;
+    assert(attach(fd, insn, BPF_MAXINSNS + 1) == -1 && errno == EINVAL);
+
     return EXIT_SUCCESS;
 }
-- 
2.53.0


