Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23AC606A6A3
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDuqIJZw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbJUi-0004bX-A1; Wed, 09 Dec 2026 10:22:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xbJUS-0004W8-Vk
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:21:58 -0500
Received: from mail-pj2-x05.google.com ([2607:f8b0:4864:39::5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xbJUQ-0002Ws-3P
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:21:56 -0500
Received: by mail-pj2-x05.google.com with SMTP id
 98e67ed59e1d1-3b468d0dbf2so223975a91.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 07:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796829712; x=1797434512; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZRo0XClI1cOyI++DKf6PfXgDa6jIRhOvSO62jGn+l8s=;
 b=WDuqIJZw+XbObj0yPy9+J4xfWxoCjmTGvkm4t/uux7ODBcJhTUeC/qDKp1qQDHCvEa
 1YpLQHLRhFOZ8v6nEtU06P4aLquAJ4c7wBYp3YTZpAUfYo5C320B+eT1EM24hV5XkT1v
 QjYyxrcbNbfVuAVKeB/zx5jPqHrY+YFjDuQbwbLbEEKs2LCUsA/3uaR2/YDVWFXt++WG
 g8Izto2ENxLikmhLaK1axO4SFZ74RsX+cnGznAQTOFAmjES9XaPL0gmsc73VHZdoGPvT
 AEVPSLIGk/QU42YyUfoAGM2CszYI3E0RoLlLLIOh2zlswfRDFk2CkPITRxU1YiixjmqF
 ZwhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796829712; x=1797434512;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZRo0XClI1cOyI++DKf6PfXgDa6jIRhOvSO62jGn+l8s=;
 b=RvQy+elptXlrhpJAGl/YETZmSSACJJg/lT11JWrwdIDDn9vtxf1c2/W4aX4Pji0Gnl
 5hKb2fCT7f7zEXHxXS2mzFy6fGd8MnGoB7xHY9oNNUIYbcmYHhWM8virkc8Or5Y6KZUh
 8Vqd0Ju6PljccDlLgabjAWEx6BjQ8/NDbzMegcwhVuLEcRiwE2pkqIdyX0pJG+2mfhQv
 5VR8tAZotEuqanNsQYDU9gzzkDKdT9HSvsvkmkuFzM1U4xQygM2vzNXN5pxbAXi2XVsh
 UMCx1VN+M5ZL6lTvcwsG6M8yN8pGKNSPY5CE3UzGZLpcccsFE0D4rcunhw5jWcvnDYNP
 /Eig==
X-Gm-Message-State: AB4q+uGwjz2zd+mQ7Nh8vlGOGbh1ipPJdMA6MU/gQ6lDJankJ7Z5k+Hb
 TPLqSJLJV2pU/e5nRPZmCQs4O9CPwVLR8gWOkfuqEL1kGNy02K6mbWcOApCbkvS5U6Llbw==
X-Gm-Gg: AZFdTZdC8uDJhOQM1OHhPwJQcXTF6kbpMpmwX2ajyF8cEMuHVzhOwRf50q4XxIlOEvh
 HVprO1mxf6e7pTS8vHVwKo6nbvuVIyQ7HRUQg244VDBJtTsGvnE67ToGNZhi2uDVeZDQqBYF32F
 12txf93SAkH/CHMSVBundsJJppJVhLVqKv5rY9ATXQKKHCIRrTG5jphqE2NG88PnVWK/2dmHpy+
 BiMULKP8w86WgZVOgWhy3K7r40tLVKo0nMJhjZWZ/S7Z217NS18nKUQBRD7cynHFP2dNpfmSDDx
 Iqipf243BE2l1Sfkjr7AroS8bs7TPJ6mWZKL1ODvYHQ8Ca/34/thkPi03ddLNOOw57gQmHkL19S
 rhAqHve545PApXmWk5U7CDSghO2qhMR8LJzB6mKYn/V5xzY0Y+a8Lt4zVy7u9Pt2B/T81EkWOAd
 KRZ7rjizOAije61rLn83gJJSidCuwFj5/5XxvVIXghF7JF2gQvsdYwuMX607X94g8F3zRN9ofQY
 OWZNrk0t/ZrLVKMexFX/17nv/un4VedPsb2DkiMEviBCsy4YblDDfQtg5BdX9HkLxWTBdffKgF/
 WmjpBSdV6MROG5ncwQ+tCTDj2t7MeO5nExrwANgRV0d84xP/qqadgSQ=
X-Received: by 2002:a17:90b:2d8d:b0:3ad:4a8b:c6fd with SMTP id
 98e67ed59e1d1-3b86f39c677mr3286700a91.28.1796829712425; 
 Wed, 09 Dec 2026 07:21:52 -0800 (PST)
Received: from xitoulaoxi-desktop.localdomain ([210.41.103.66])
 by smtp.googlemail.com with ESMTPSA id
 98e67ed59e1d1-3b884cbb83dsm2568793a91.13.2026.12.09.07.21.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:21:52 -0800 (PST)
From: Youyi Xiong <youyixbear@gmail.com>
To: qemu-devel@nongnu.org
Cc: marcandre.lureau@redhat.com,
	Youyi Xiong <youyixbear@gmail.com>
Subject: [PATCH v2 1/2] ui/egl-helpers: fix desktop GL readback stride, offset,
 and endianness
Date: Wed,  9 Dec 2026 23:21:34 +0800
Message-ID: <20261209152135.1958-2-youyixbear@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209152135.1958-1-youyixbear@gmail.com>
References: <20261209152135.1958-1-youyixbear@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::5;
 envelope-from=youyixbear@gmail.com; helo=mail-pj2-x05.google.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HK_RANDOM_ENVFROM=0.749, HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Desktop GL framebuffer readback in ui/egl-helpers.c has three issues:

- egl_fb_read() ignores the destination surface stride and overwrites
  row padding when stride != width * 4.
- egl_fb_read_rect() sets GL_PACK_ROW_LENGTH, but only adds x * 4 to
  the destination pointer without y * stride, writing sub-rectangles
  starting at row 0.
- Reading GL_BGRA with GL_UNSIGNED_BYTE produces B,G,R,A bytes, which
  only matches Pixman's host-endian ARGB layout on little-endian hosts.

Factor both functions into a shared egl_fb_read_desktop() helper that
computes the destination pointer as y * stride + x * 4, sets and
resets GL_PACK_ROW_LENGTH, uses core GL_COLOR_ATTACHMENT0, and reads
with GL_UNSIGNED_INT_8_8_8_8_REV so pixels match host-endian ARGB on
both little- and big-endian hosts (byte-identical to before on
little-endian). Also allow PIXMAN_a8r8g8b8 in egl_fb_read_rect().

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
AI-used-for: code, translation
Signed-off-by: Youyi Xiong <youyixbear@gmail.com>
---
 ui/egl-helpers.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/ui/egl-helpers.c b/ui/egl-helpers.c
index cb9c1e839c..dfe27caf42 100644
--- a/ui/egl-helpers.c
+++ b/ui/egl-helpers.c
@@ -171,26 +171,35 @@ void egl_fb_blit(egl_fb *dst, egl_fb *src, bool flip)
                       GL_COLOR_BUFFER_BIT, GL_LINEAR);
 }
 
-void egl_fb_read(DisplaySurface *dst, egl_fb *src)
+static void egl_fb_read_desktop(DisplaySurface *dst, egl_fb *src,
+                               int x, int y, int w, int h)
 {
+    int stride = surface_stride(dst);
+    uint8_t *data = (uint8_t *)surface_data(dst) + y * stride + x * 4;
+
+    assert(surface_format(dst) == PIXMAN_x8r8g8b8 ||
+           surface_format(dst) == PIXMAN_a8r8g8b8);
+    assert(stride % 4 == 0);
+
     glBindFramebuffer(GL_READ_FRAMEBUFFER, src->framebuffer);
-    glReadBuffer(GL_COLOR_ATTACHMENT0_EXT);
-    glReadPixels(0, 0, surface_width(dst), surface_height(dst),
-                 GL_BGRA, GL_UNSIGNED_BYTE, surface_data(dst));
+    glReadBuffer(GL_COLOR_ATTACHMENT0);
+    glPixelStorei(GL_PACK_ROW_LENGTH, stride / 4);
+    glReadPixels(x, y, w, h, GL_BGRA, GL_UNSIGNED_INT_8_8_8_8_REV, data);
+    glPixelStorei(GL_PACK_ROW_LENGTH, 0);
+}
+
+void egl_fb_read(DisplaySurface *dst, egl_fb *src)
+{
+    egl_fb_read_desktop(dst, src, 0, 0,
+                        surface_width(dst), surface_height(dst));
 }
 
 void egl_fb_read_rect(DisplaySurface *dst, egl_fb *src, int x, int y, int w, int h)
 {
     assert(surface_width(dst) == src->width);
     assert(surface_height(dst) == src->height);
-    assert(surface_format(dst) == PIXMAN_x8r8g8b8);
 
-    glBindFramebuffer(GL_READ_FRAMEBUFFER, src->framebuffer);
-    glReadBuffer(GL_COLOR_ATTACHMENT0_EXT);
-    glPixelStorei(GL_PACK_ROW_LENGTH, surface_stride(dst) / 4);
-    glReadPixels(x, y, w, h,
-                 GL_BGRA, GL_UNSIGNED_BYTE, surface_data(dst) + x * 4);
-    glPixelStorei(GL_PACK_ROW_LENGTH, 0);
+    egl_fb_read_desktop(dst, src, x, y, w, h);
 }
 
 void egl_texture_blit(QemuGLShader *gls, egl_fb *dst, egl_fb *src, bool flip)
-- 
2.43.0


