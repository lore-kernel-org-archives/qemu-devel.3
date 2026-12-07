Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D6D606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbCZ8Ngr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaYcY-0002Rn-SO; Mon, 07 Dec 2026 08:19:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xaWwT-0004MS-P1
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:31:38 -0500
Received: from mail-pi2-x08.google.com ([2607:f8b0:4864:3a::8])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xaWwS-0001em-5K
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:31:37 -0500
Received: by mail-pi2-x08.google.com with SMTP id
 41be03b00d2f7-ce13044ebbcso435306a12.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 03:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796643092; x=1797247892; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1OkMC4lIWHyHSOE3mqzL0q23E6s/1k10jyXpQDanoG0=;
 b=WbCZ8NgrVIqaf7cKOyZ8P4a0oC/hp8IHYKw2r58I4B/WOlLU+H8lD54cb2Lwu6UgyX
 M5CgB2zQJYdBlkxKv4L6bs6oSnnedCJFlvbunsuOgyJF/gmI/SzC/ccvsuvYPIFFGsAA
 D8XV/j6RaWb+8dCDOE5i1XtzL9lU7R0hfmTFsRBBKL5az1ptRi8Ve1OdXKdlh8cvVTXQ
 ficbE2zFW8Eyf8dUUzvwjA/el+Aae+NucFVfP485rL+hiXynDkx2W8yrvJYmLILiUYrT
 sgpzNO74xjZGXCHdXVE7LW/wNgQ2b429PN4AWQg6GjAWJeKzX19yfHo0MH0oPyZfwAFp
 PIQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643092; x=1797247892;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1OkMC4lIWHyHSOE3mqzL0q23E6s/1k10jyXpQDanoG0=;
 b=DE323nUzeHCYU0AIO9KEg2y0O2i8USLRTPS6SJia+QX2RS1Nuv9RNfTIKC4Ty1zhbL
 G4N8288+7JBGvJJdJsMy+a55mH2Xq/2CKOldRF+uAra2USlceHkHLCMeAS3Jd+RsYCCA
 jnU2tX4yEgrd0JjFEmAuABAzxVspCcyKcGebPZ1p+oc5k3/IwJ0UAfUcBbq+juf/lDjb
 no4NuD0T52OuSsembyYwuWKEAGnSglsbK4+T3GPSfePwSpXzB3dRdjFxgObUnbjd2f7a
 OecaUwGucQVsPiITOiY6npgoySPloJ6l1eCu4y8P9K/Vl6fek/BVFa7QUUT1psLFyhOh
 7IFw==
X-Gm-Message-State: APuU4Z/od031fzKmN4n16SkGRkmwq2uWJ3hfLq6YTmBy+GpY+cknNA16
 NRoHCYYsi8t0rU7TbU8Tep7+nhpG4pBxpn0JcYhWwAIx5VZN3lTJYPyF1pvpT1Odtn4Q+w==
X-Gm-Gg: AZFdTZcMAFJHMt/2WNS35A6VXgKzkHcJM438kILlX2N7jtRmClf6t16/0MwcRz9XEmE
 BaR2pWhwsBPdF/Yhz6tG07uhPiG+kVfhWJozBjg5/5im9JPNWXTf/a7I+M+OZnVJrcRuSXmxslf
 381a2hHy6juWZfaGxNHz1WycbodCnBtQaWsXlJVRjQfCrpOLO56tiMvGTcgl5L7CbT798TB6PXQ
 S0u9QUMS6uTedNW56hyw3O14PUP9DhmkV+gVUYnEZbu7Wep2IWXCtAXdIqzK9v/X+z1HQnYJ758
 DkeWt/4EfYiC/LlNVT0vT0rYUwTOcjMw4UXqFn2trwsrpILJ7FPRAoUIs+CbpH03ZkMZWmV9WoZ
 KsiDHy4O/+VI5nESp3/ZWeq2tKAGXo2sXCyXQlfezVSzzoiu7YSTWssggWZqwgcgW+0Y32ZPDU1
 LmgWAKZAjcQFW0afSgq/oh5i+p4RcYlRKafo7zuMwO8K7M7LaaCM770TwrmcW4lh0MGmpfflM+7
 /bDmLEMZq9GTUNhmWYk7Bx7lX9dSaJScEI1w/KWR+1nKbYgGJfGaTsOIqyyZcE5MRhFo5rdEvzC
 qAcilDb+E6WetfsbxMKQUkutFLxjsSizSNSfNXOZmfgkV6MLo8XI94Dj
X-Received: by 2002:a05:6a00:1702:b0:8e2:e23e:7031 with SMTP id
 d2e1a72fcca58-8e2e23e709emr921576b3a.12.1796643092438; 
 Mon, 07 Dec 2026 03:31:32 -0800 (PST)
Received: from xitoulaoxi-desktop.localdomain ([210.41.102.189])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de13397305sm5857209b3a.44.2026.12.07.03.31.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 03:31:32 -0800 (PST)
From: Youyi Xiong <youyixbear@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Youyi Xiong <youyixbear@gmail.com>
Subject: [PATCH 1/2] ui/egl-helpers: fix desktop GL readback stride, offset,
 and endianness
Date: Mon,  7 Dec 2026 19:31:05 +0800
Message-ID: <20261207113106.1929-2-youyixbear@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207113106.1929-1-youyixbear@gmail.com>
References: <20261207113106.1929-1-youyixbear@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:3a::8;
 envelope-from=youyixbear@gmail.com; helo=mail-pi2-x08.google.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HK_RANDOM_ENVFROM=0.813, HK_RANDOM_FROM=0.998, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 07 Dec 2026 08:19:09 -0500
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


