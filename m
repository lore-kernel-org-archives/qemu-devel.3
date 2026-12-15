Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D779606A32D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f4wJBjZ2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTLn-00045y-9z; Tue, 15 Dec 2026 09:17:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLa-00042n-UT
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:44 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLY-0005C4-Na
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:42 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso6763355e9.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344259; x=1797949059; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R8+D3ugAMRZlnAv4G6C0LTSO/tS8YgXKvBG0CYmPTbc=;
 b=f4wJBjZ2cggBVTOVH4Mbew6T+1DJz4YiYq/CKHY0Vg0KnjsPuLUZP49MGVhP/OB3Kc
 p96eSstZDVpFEPMbKdmqB58siPDWgftQd/sXGdvp/7tvFbRdDmS1UnkJ30nPK8EF9e90
 mvDt7aGWxejk7rMx7mmBeEqUpdUqDJpHysLegNM0C3h9jy+JbuAi07bgcEBClf61gtP6
 JtWv86U72n7jNa49mjKStCrCJEWeYkwlVRffwlEDezUeL6LEV1Yn35fwED249I4qA21s
 Vq1AD+Da9z1EMWxw2NgQxddYivF2hiH7BwK9GCboBRIbX94InrmVL//fhfVL7vhOZz1U
 x/Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344259; x=1797949059;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R8+D3ugAMRZlnAv4G6C0LTSO/tS8YgXKvBG0CYmPTbc=;
 b=xVU330w+hxTM6cY37asdxxN4LWIKy2K3ZWxwnnQ40+FqRBjIqmhzBpkfFy4L1fte8J
 HzJ/M2X9ONWMGm4TiN8KJHLmcyUC2LOOhoq5GhDEH7vhKZwl2GeEPbQ+PmVnJm+BdWKt
 Y4gIk7GFIAGJ/XWCBGYDT2spQSIjWNx8mWSVU0DwwAyVjadQCspm34hdFEgvxo7R+n/m
 vvxrtwcE6aLpQCWJhNBygVjaZmqpk7efXf8/VepXZ2BcrjCj5ZMkrBPEJk5/TybMGjgy
 dumQMbF3peYmP4XGkjgWGPsf8qi+AbntiHW0SvQKsVnllwKA5kNm5b5q1ygNLoTpNhmH
 oiHQ==
X-Gm-Message-State: AB4q+uERGp727ZMddmqYHbIqPXCqJ4W2a+naN5GdIrDHj7hyhsP0D4fS
 pp3RnAfEzTtGR0bi+BgAaN3J8o82O0lMEno069C5woZSTZKuuoJeD3mTpCEsSRyY+TYhsuwOBl1
 nShb5/ZQ=
X-Gm-Gg: AZFdTZe3M62OpFGDM2XGhUAeLqL1PYy/l5w8hlNFgdCo3P2aod82mpfJa9hXwp/ZuYs
 J9jb1AEzOKZN4Fty+on0eqFmQEKiOUoaJ26J7NGQrRvweTHyonTEWOPNWGV1iWt1uy+EIeCEgg9
 vBbr4n00fhR/ruxceC/AO43QVbCLYQ136UlkoeV7SKGu3KHpM1WLm1A+jQTQo7qYFICyTViO6XE
 H1OPHlqnrj3SHexUBjKjZrmy/VW3oipQ10jSlh5xdVg0pYsE6pLGZVDH6yKSLllJLsMPhavO+k7
 GvjDr56yqiJHCP8RyZJobv182YJq5tgmG9zI7UDAkjn4e9lNHgd77c4QoF6T9o276pVpvaw0kT0
 aPbCMdEVJ54ZLjunofzc9WkFyORagfazFb/ppRDzWZAxSqZd5NTEr3BEuDDt2+RqVqVsLm+5mX1
 pU41cUdrgRkNssDb6TFe0xMTlBET6+h5MUFs1LNe2gVPym8eXJwQ1O39/NwYXDW3j4VfsA0uz+K
 WlqE+fxtahmU8Xym/KHisqlQnIPXHX4zu4tQvlHFJG/VDeQwLzvhYOk9dZ+U4C7WthapXjM04eX
 BkKz73OnsscgF1a+U8dica3AUd/uDXxUvvhZIBMppgi6FTSYxAJ2afiyo5olnA8mNQRetvOBFbc
 TWYcIAHGHpbWbstHnJ4ecuHQeJ7W3kJhHnH+0fjwkH5TympamuBuTlWyQ4FtM5QZLJMwdoz4eQn
 eEiOqsUYTcZu2xD6mvLjRQZSUEXWEXgyUKtZvBezmRU/SMHc4bi2E=
X-Received: by 2002:a05:600c:1d06:b0:4a3:5991:718 with SMTP id
 5b1f17b1804b1-4bd8c2d96acmr44802385e9.16.1797344258949; 
 Tue, 15 Dec 2026 06:17:38 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:38 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 02/10] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
Date: Tue, 15 Dec 2026 15:17:26 +0100
Message-ID: <20261215141734.52419-3-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32c.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the specific case of an EAGAIN, 0 bytes are written but
that's a transient expected state instead of a failure.

So in that case, return 0 as the count of bytes written.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 chardev/char.c         | 20 +++++++++++++++++++-
 tests/unit/test-char.c | 11 +++++------
 2 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/chardev/char.c b/chardev/char.c
index 972550ba1f..b402ddfa73 100644
--- a/chardev/char.c
+++ b/chardev/char.c
@@ -142,6 +142,21 @@ static void qemu_chr_write_log(Chardev *s, const uint8_t *buf, size_t len)
     }
 }
 
+/*
+ * qemu_chr_write_buffer
+ *
+ * @s: char device
+ * @buf: Buffer to be read
+ * @len: length of @buf
+ * @offset: Offset
+ * @write_all: Retry until the write is complete.
+ *
+ * This function returns a negative number in case
+ * of an error, or the number of bytes written otherwise.
+ *
+ * EAGAIN isn't considered as an error, but as a write
+ * of 0 bytes.
+ */
 static int qemu_chr_write_buffer(Chardev *s,
                                  const uint8_t *buf, int len,
                                  int *offset, bool write_all)
@@ -154,7 +169,7 @@ static int qemu_chr_write_buffer(Chardev *s,
     while (*offset < len) {
     retry:
         res = cc->chr_write(s, buf + *offset, len - *offset);
-        if (res < 0 && errno == EAGAIN && write_all) {
+        if (((res < 0 && errno == EAGAIN) || res == 0) && write_all) {
             if (qemu_in_coroutine()) {
                 qemu_co_sleep_ns(QEMU_CLOCK_REALTIME, 100000);
             } else {
@@ -164,6 +179,9 @@ static int qemu_chr_write_buffer(Chardev *s,
         }
 
         if (res <= 0) {
+            if (errno == EAGAIN) {
+                res = 0;
+            }
             break;
         }
 
diff --git a/tests/unit/test-char.c b/tests/unit/test-char.c
index b88b557133..dbc8b05fec 100644
--- a/tests/unit/test-char.c
+++ b/tests/unit/test-char.c
@@ -668,20 +668,19 @@ static void char_hub_test(void)
         g_assert_cmpint(ret, ==, 0);
 
         /*
-         * Write to frontend, chr_be, until EAGAIN. Make sure length is
+         * Write to frontend, chr_be, until ret == 0. Make sure length is
          * power of two to fit nicely the whole pipe buffer.
          */
         len = 0;
         while ((ret = qemu_chr_fe_write(&chr_fe, (void *)"thisisit", 8))
-               != -1) {
+               > 0) {
             len += ret;
         }
-        g_assert_cmpint(errno, ==, EAGAIN);
+        g_assert_cmpint(ret, ==, 0);
 
-        /* Further all writes should cause EAGAIN */
+        /* Further all writes should cause 0 */
         ret = qemu_chr_fe_write(&chr_fe, (void *)"b", 1);
-        g_assert_cmpint(ret, ==, -1);
-        g_assert_cmpint(errno, ==, EAGAIN);
+        g_assert_cmpint(ret, ==, 0);
 
         /*
          * Add watch. Non 0 indicates we have a blocked chardev, which
-- 
2.54.0 (Apple Git-157)


