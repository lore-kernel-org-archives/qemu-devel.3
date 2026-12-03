Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A452606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=utexas.edu header.i=@utexas.edu header.a=rsa-sha256 header.s=google header.b=Zk9JJnqw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7ef-0003ah-Dt; Thu, 03 Dec 2026 09:19:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gordonworldlee@utexas.edu>)
 id 1xYxou-0008PH-Cm
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 22:49:21 -0500
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gordonworldlee@utexas.edu>)
 id 1xYxos-0006F9-4A
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 22:49:19 -0500
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-863bc454a85so2156370a34.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 19:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=utexas.edu; s=google; t=1796269755; x=1796874555; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aR1a6h8Upf9lPTsy5615XCwf4OnYziDE/mfDOr6fUrU=;
 b=Zk9JJnqwm1AoucVQG+m9i47PPe2Z2qHZcj5FDomBJs14zgSJMmsglBJyrJfIjuUnaM
 8zcDb0KgYxojQo3KEva2KkQeBTnzBEbDMuaFa66SjB18WDyJuNDrqvD9I93K6b3H+DMW
 xCyBUTKJgzVgjWvC2N2V5ZIQrEhczy3RlJyJCQu8EWsgBG1tnQqrDXJnz5zZ9eVQLqNt
 adlhlC4vjrtpClxlLDBVaALWbqthJl1qDCMZbPE9hz1GfIMe63rgvx6+wUV3qSFaC0XF
 /BcYcLvboRJtlJ0bEDCCC8pqB6lIzxHJ7KVWnVDhn3nJNpaPBy+jfPpSR0A1ZIwQZaeD
 fDKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796269755; x=1796874555;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aR1a6h8Upf9lPTsy5615XCwf4OnYziDE/mfDOr6fUrU=;
 b=o93o6CHc9Iin3bd4zHZ20PDnlKt4+paEiymK/j1U2g9QNYH63BcdJGZTWO6LpcNi0J
 5WceDx278vmPIZ16MjHfzf7guvoIbjv93aTTsA70kXv4oHW7B1t4M0AhNApgHSlDAouQ
 QATbYsJGlamPmqZnmsMwSmvcWgzuR2PwNg/b+pxxKs+gY5ijrnhO+ImdirZhDndU7iRh
 XtwsspZ6+3+mWTwPOl7e9MsRET1RtoYje3bB5BFeFik7GfbmKB9/7HwUEatTe7pOUPdf
 WjYpvb9mLWGPsfsVLQI69CKSbTx6G54fs5OIIkNmJ7/tJN2PsIXQRo4EYCd6L+rj8KSy
 V60A==
X-Gm-Message-State: APuU4Z+J5Ig65wiCMdxERQss/+gDtLIyWYUBwiHzWQ1gh6MEaPD/mAPt
 +g9/EhR1myTQvsF3bPZZ1TbAevf6LED3bvVw8jgcWehUF6j2DmwJQRuZM/UX3b7q5PrgkhGaOhz
 e1ffxyA/UsaklgSkpKF3FFKgK8tKiLnwE0219tjNjo15qtj5iwre6dwFFz5MVGGXfIL9FrzjklG
 2KqGyQ8mM475R/Y8QfPR7tK32gSiImNWKhbkeXVC1ONRDet8ghsos=
X-Gm-Gg: AZFdTZdy7P9kRdIScXsyFoiWL6OLOLyqb5nmjrhQUT/9rOpDs+HwXhfSqR5je1fgsfq
 O7yIylqdnZE/Pznn78pxjFePZTxHTba6Rgug+is8mHuxAPr7FiWS9KeN7u6WOdKugiWgpIX3Khq
 D85aSIQY45j7l6jAFKfqCIz4nlRzg8DJ0FCd3HAsFD/egQJ8LZXxSq81BuNQ5zlBiZtbQW6mXcs
 3SpBH2idFuaowqRwH+DeJdkJ7sy7vXULZkk3NtAGoiMCJ4jfp4uWDGJgQIp6AxMNGa0tthaSiGk
 KLvZamoS49wfnLNE7NhnCvC4oP91tQIDY2Gs5YagfDuXU+4rNSrrsjlFLlEljPWQr8wGR3QFLbD
 9HOmp8h5QR7RT/Jw+sojGhYQS+XutvaEb37vMR5DcFG37oWwnw6MvFct91FuXqR+h6Y0z1HtTOg
 kQdXD3TjKLufbzK8HfzJXP5B3JmX0eXPNwGsalfl0mG8pkT5wN68cMdH3zE4VQaE9E41C6GlDXE
 fyqObrZ9IZJzoBgLlERWXKu5UR1GMUkRKo4M6w3V01cC1Qeliayjv6/lxBc0NxfYcIKP5z4uPCw
 NDNxYfnxwvkxXL2L1nH/X8KL8R8mvvlwuo7qKDF3rxZ62Ks8iKYxSFcCpVVVkuaV3HtQOmerP7Z
 9kBaUdaARoa4s5xUt7GN8/LGONDTw4vEttbPc5t0oJpQaGE8OjTUqf/sVJKoq9wEPpje7hamLzV
 W7rHmwRw==
X-Received: by 2002:a05:6830:2709:b0:862:b748:25c2 with SMTP id
 46e09a7af769-863159a6f90mr42751600a34.23.1796269754605; 
 Wed, 02 Dec 2026 19:49:14 -0800 (PST)
Received: from wireless-10-146-113-33.public.utexas.edu
 (nat-128-62-39-19.public.utexas.edu. [128.62.39.19])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm15135685a34.24.2026.12.02.19.49.14
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 19:49:14 -0800 (PST)
From: Gordon Lee <gordonworldlee@utexas.edu>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com,
 Gordon Lee <gordonworldlee@utexas.edu>
Subject: [PATCH] audio/wav: flush output stream after each write
Date: Wed,  2 Dec 2026 21:49:11 -0600
Message-ID: <20261203034911.64402-1-gordonworldlee@utexas.edu>
X-Mailer: git-send-email 2.47.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::331;
 envelope-from=gordonworldlee@utexas.edu; helo=mail-ot1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:19:14 -0500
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The wav audio backend opens its output with fopen() and writes data using
fwrite(), never flushing the stream until the file is closed. When the
guest stops playing audio, trailing samples remain trapped in the stdio
buffer indefinitely.

Call fflush() after each non-empty fwrite() in wav_write_out() so audio
data reaches pipe readers promptly.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4780
Signed-off-by: Gordon Lee <gordonworldlee@utexas.edu>
---
 audio/wavaudio.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/audio/wavaudio.c b/audio/wavaudio.c
index d247dd3ffe..4e0cf1d4e8 100644
--- a/audio/wavaudio.c
+++ b/audio/wavaudio.c
@@ -50,9 +50,13 @@ static size_t wav_write_out(HWVoiceOut *hw, void *buf, size_t len)
     int64_t bytes = audio_rate_get_bytes(&wav->rate, &hw->info, len);
     assert(bytes % hw->info.bytes_per_frame == 0);
 
-    if (bytes && fwrite(buf, bytes, 1, wav->f) != 1) {
-        error_report("wav: fwrite of %" PRId64 " bytes failed: %s",
-                     bytes, strerror(errno));
+    if (bytes) {
+        if (fwrite(buf, bytes, 1, wav->f) != 1) {
+            error_report("wav: fwrite of %" PRId64 " bytes failed: %s",
+                         bytes, strerror(errno));
+        } else if (fflush(wav->f) == EOF) {
+            error_report("wav: fflush failed: %s", strerror(errno));
+        }
     }
 
     wav->total_samples += bytes / hw->info.bytes_per_frame;
-- 
2.47.1


