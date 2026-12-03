Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61AE606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=osK+Be9h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ9Id-0006wP-Hf; Thu, 03 Dec 2026 11:04:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ9IE-0006ky-Eh
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 11:04:32 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ9IB-0003YE-6N
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 11:04:20 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso31320f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 08:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796313855; x=1796918655; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tZmWzX2eF4OiT930cit4N1ypFy0AX77sr5HlIIFsSmM=;
 b=osK+Be9huf1gh32AuQ5EXF0ibAc0e+rn8YSOoC+w3yc9NAoeR4AZeDS6AcYfgf9+L0
 KUp/N0XGaxMBCFo8Te5xj4GDVUOYehh7JG/bEalSUNQmbmV2bbhybGX60VY1rO/Ur60M
 dYeqFbPMckSnPLuZk9ursKlMev53cKNvPhPEkYIhvqNbdM3kyW11BnqMFTCxEx450jgh
 AwBWgmx/l9rTz3UI+HroYGE5i0s/AwcjKM6QFBAKpE4xwZOaafjw8TId25qR+6J939C5
 zy+WbhTkGAqnwf2Hs242Qo+9rJF0O38A750sDBB0Gvn3ND+kPGQZr4xj3sQEP+TUybak
 zKqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313855; x=1796918655;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tZmWzX2eF4OiT930cit4N1ypFy0AX77sr5HlIIFsSmM=;
 b=VXf7Kuwaz7mbjc1oBB0bSjeDc8Q3CiR9OCfrWjhANuD44hx8Lmf1xuA/520Xk/B0ME
 C2bKGC4VV+hW9US7z2orKt5xax6KqZQ400JBeahMay8MYXGG53BLR0hrkiizcdaeha70
 ibjSnvcT/D7I4h3OtKzTx0LbYSZUZfeELGwebGldNKk3z4ROKUJn/lBXJlxRvbNU1S6k
 hvQ/q2Ksqbo2Iu/qnhVOkXFoE30bq0Tac3tSQbWdbsRKRfXZ114U9s8K1Dix4rH7UYmX
 qePVZQfFvMfzJi6u7uLn5wj4A9nkOTvCRKx2Rcm+xZ3V9Q2uT6/LZQlhnO+FK+3zh5qc
 448Q==
X-Gm-Message-State: APuU4Z8Q5UqVoZ6CGdiAL6OXLgyuynmhV2XnMtI2vTA3mWNBcqaxAAjZ
 igo1gW9oXVQY20E7wV6aFFjYBLKdyPlHW8SeoiPw3Mmfag9wGzK8GmXBhYokGQhNUE1Ovu8+BJT
 dW/jg
X-Gm-Gg: AZFdTZeGUR0Fihl/tNi1cIIdL8sG/7vJJbWn2RaDbN8pbylYaE3SNoZitj/zuoDPWje
 o2n6uvzwTEn5vPTUCLF9Hj3upIOApcjqciMPNE0s/EI0ybWLJF+KGk5U0iQHstVVplOwfjlWW5t
 U17IlRR3vgaXY7U/KzvVyZsVsnWv+FEZcIqyEevrOcvRXtfbgB1O/tP4Nmc58HSdVq5XAmOJFxf
 Z9MGnuXr7yViIeaBIhVRh7lIQm5KosA25UUrwgZ7mFdb7HY1vvi2jHEdUrrOoCLAjOJs4B61N9w
 BENDHDM/2vq2z934riB6RthCFR0rADSyZAQzpLTYz40fKdJ7WroOh3fjMR3x5pZ83Azq1pStdKq
 Y+idXxA/W9wA5du8kTvQwL8svpswInHWWGc9PD19k3NE7tlsbx8CjP9sbOJ2c4+XbT2S+AJRzsb
 mFIv03osEqc3/tT7h++0KwiMalxW17Bj2JCuvDEj9AAxxLHLdFhob5naM7D4Gr40liBPdayW+GR
 VjmAu63Uvm9RgJM1jPSsF45GozRN7f5r38a0DNkpnWORwxIwP6/9R54ZOnfg86gSoPLm97avkPD
 USJYEXRYgRtkeZ+l/ZjORY9My30zOPzdQ+mglEkAVDVt2+KS2qBJbrtRVliWwl2mhhCFResWriC
 PAFkk02sY7GeA465uFcMcBUpkUAK4xu8r6eE=
X-Received: by 2002:a05:6000:2312:b0:48e:b62:d133 with SMTP id
 ffacd0b85a97d-4abab6de675mr90110044f8f.5.1796313855383; 
 Thu, 03 Dec 2026 08:04:15 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cfde2c7426sm4819698f8f.31.2026.12.03.08.04.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 08:04:13 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH for-11.2?] hw/usb/ccid-card-emulated: Avoid fixed sized buffer
 for option processing
Date: Thu,  3 Dec 2026 16:04:13 +0000
Message-ID: <20261203160413.1857735-1-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x436.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

emulated_initialize_vcard_from_certificates() construct an argument
string for libcacard based on the CERTIFICATES_ARGS_TEMPLATE
format string. It uses a 200 byte buffer for this. Since it uses
snprintf() this doesn't overflow if the user passes a long
directory string, but it will be truncated. Not only will this
fail to do what the user asked, it will also cause libcacard to
try to allocate a very large buffer, because it is not careful
in its option string parsing when it's looking for a sub-option
terminator character that isn't present.

For a command line like
 qemu-system-x86_64 -serial stdio -display none -vga none -machine q35 \
   -cpu Nehalem -m 1G -usb -device usb-ccid \
   -device ccid-card-emulated,backend=certificates,db=sql:/home/pm215/qemu/build/x86-tgt-san-dbg/tests/functional/x86_64/test_ccid_emulated.CCIDEmulatedTest.test_ccid/scratch/certs,cert1=id-cert,cert2=signing-cert,cert3=encryption-cert

emul_args is the truncated string
  "db=\"sql:/home/pm215/qemu/build/x86-tgt-san-dbg/tests/functional/x86_64/test_ccid_emulated.CCIDEmulatedTest.test_ccid/scratch/certs\" use_hw=no soft=(,Virtual Reader,CAC,,id-cert,signing-cert,encrypti\000"

and the address sanitizer complains:

==1738272==ERROR: AddressSanitizer: requested allocation size 0xffff8000123d3923 (0xffff8000123d4928 after adjustments for alignment, red zones etc.) exceeds maximum supported size of 0x10000000000 (thread T0)
[Detaching after fork from child process 1738297]
    #0 0x55555769c5e3 in malloc (/home/pm215/qemu/build/x86-tgt-san-dbg/qemu-system-x86_64+0x21485e3) (BuildId: b25d287eb5d26e4d61d6b02c69801354717b3c6c)
    #1 0x7ffff7119b79 in g_malloc /usr/src/glib2.0-2.80.0-6ubuntu3.10/debian/build/deb/../../../glib/gmem.c:100:13
    #2 0x7ffff712fa87 in g_strndup /usr/src/glib2.0-2.80.0-6ubuntu3.10/debian/build/deb/../../../glib/gstrfuncs.c:419:17
    #3 0x7ffff5e2099f in vcard_emul_options (/lib/x86_64-linux-gnu/libcacard.so.0+0xb99f) (BuildId: 6339b327365bc4d2e4a31ab390cac012fc67fa9f)
    #4 0x55555938dfdd in emulated_initialize_vcard_from_certificates /home/pm215/qemu/build/x86-tgt-san-dbg/../../hw/usb/ccid-card-emulated.c:447:15
    #5 0x55555938c236 in emulated_realize /home/pm215/qemu/build/x86-tgt-san-dbg/../../hw/usb/ccid-card-emulated.c:518:19
    #6 0x555558ca6da7 in ccid_card_realize /home/pm215/qemu/build/x86-tgt-san-dbg/../../hw/usb/dev-smartcard-reader.c:1533:9

Use g_strdup_printf() instead.

Cc: qemu-stable@nongnu.org
Fixes: 585738a6e62eb5 ("ccid: add ccid-card-emulated device")
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
I found this because the new ccid-emulated functional test was
failing in my sanitizer runs due to the pathname length. It's
possible the libcacard-side bug is fixed in a newer version
than the one shipped with Ubuntu 24.04.

This could go into 11.2 as it's a bugfix but given where we are
in the release cycle I think it might be better waiting for 12.0,
as the consquences are mild.
---
 hw/usb/ccid-card-emulated.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/usb/ccid-card-emulated.c b/hw/usb/ccid-card-emulated.c
index 4bd5399fb6e..e43285e3826 100644
--- a/hw/usb/ccid-card-emulated.c
+++ b/hw/usb/ccid-card-emulated.c
@@ -438,12 +438,13 @@ static int wrap_vcard_emul_init(VCardEmulOptions *options)
 
 static int emulated_initialize_vcard_from_certificates(EmulatedState *card)
 {
-    char emul_args[200];
+    g_autofree char *emul_args = NULL;
     VCardEmulOptions *options = NULL;
 
-    snprintf(emul_args, sizeof(emul_args) - 1, CERTIFICATES_ARGS_TEMPLATE,
-        card->db ? card->db : CERTIFICATES_DEFAULT_DB,
-        card->cert1, card->cert2, card->cert3);
+    emul_args = g_strdup_printf(CERTIFICATES_ARGS_TEMPLATE,
+                                card->db ? card->db : CERTIFICATES_DEFAULT_DB,
+                                card->cert1, card->cert2, card->cert3);
+
     options = vcard_emul_options(emul_args);
     if (options == NULL) {
         printf("%s: warning: not using certificates due to"
-- 
2.43.0


