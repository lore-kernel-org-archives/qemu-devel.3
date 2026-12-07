Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6779606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKFmoGz3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaYca-0002St-Cn; Mon, 07 Dec 2026 08:19:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xaWwV-0004Mk-9n
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:31:52 -0500
Received: from mail-pi2-x08.google.com ([2607:f8b0:4864:3a::8])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xaWwS-0001wn-TH
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:31:39 -0500
Received: by mail-pi2-x08.google.com with SMTP id
 41be03b00d2f7-ce15b1436b3so65087a12.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 03:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796643095; x=1797247895; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xY9EulhZhsRs9Z+IAEo9ReC5cnBQX0XeLWzYulMy5rY=;
 b=fKFmoGz3d7rhcstU8U/Ur9pLXkT6EML/M4vkVM4dTrTFpb5TPTIoDBsO7Xy3+kttz2
 09SSSgOUHB9kpbUfCGyt5p4aAZSyez7gg4Q7WDPUGPk7dYIaZUSLWUUdPhswHcttT0Zy
 QnI+ol2/pmGX8hOsdbVH3RIDTnxVew3Tjg61sqkAr/ssvPDiHYumhaZA2KkpXyqFSDqP
 0BCKn6xjdiIeUit3F4endjQfVhUX6hQiXREfkuRwexGIAGR06e8Riu8BHR7uWvi/n1jL
 gOrHICQirZacCYYKnUy67nb5gftdaJCZ6+sUtGYawJvkN4dmKl4b+Vr48bmoqPV/hR4I
 OMcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643095; x=1797247895;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xY9EulhZhsRs9Z+IAEo9ReC5cnBQX0XeLWzYulMy5rY=;
 b=CUzLkUzqJPm4iuMcydCqAzWsCj6s4bV6iRRQCIEqyvFIDwrO8U9Ca7HTWAqdmQhTTV
 yNfWSPm9NpRDmPLdlkUnhgaUSvV2B83ktyeYzyqQTRAbIXUhziezftGtTdyoqcwkJV9c
 0ayOCXIsQHqcBRcZ4zhzXE2zpI3/Yf/aUFZsYnWv6uHBz26IDfJdYAe0kxGxFK/Cu08R
 EoYBFN9ujtlteTsXpRwQb0Uah90j6sHStAOQMbaUErUdZFu7sjucNrq4dbAhWZQ6R0p5
 yYtXsVfn/iZkhIs1z6tBQU+YdvzZt1cbe9VWTbKYB8CvcpBnMuNpIc2+ZMbniq/GlLfm
 Xakw==
X-Gm-Message-State: APuU4Z+tVUH+w+2ydxksj/OkuU8CSN7I3rANo7+MG/nPwcMDsqRL+8ZN
 xBYXmxGlZQw1NFiUOFV6rlAMlVFUyPYHFjtk4VScvNs/g4oDsEccVe9SYN1r1HYJUUhpRA==
X-Gm-Gg: AZFdTZcibrfWnQKtSw1uEAGzgUOh3rnelHOI+0uA4ZK/pxXI1nIbFMEvNQqvV5BgvQO
 tpMjzOnRr35zgOTJVVO+93yVRCEVqpQhpcGnDLV659UoPXEEf4BfjZ/PuTbDSjrH00OEEqp1Q/t
 OyD888v6MPi3vlLLFnwpqR+anAdHU3aY+beRnTS3srQvv561uhWaH8X5tfcjr6mPO+N/I4AmA9d
 RNUwi5Cq6UO+3vY45TRfmVRuTL5AjioQ8+c1Qx6KakCxjBKl7VZ8HxCc+dhmDm8sHS53mVFwOPE
 PRkmAZBS33SO4zuFRuFnvl1d3OxVF3D+Q1B4VGlg9ddoTBGx99VZK8xQxtHLpQ0B2LEgrKnmFNd
 Tq+E85H25oFBlZuJVOQJ4LlTAKUmwZP+uErHE5oOGwgaLZZeskAdCxZvnQ2rN2k7QmOb4Scq/iY
 N5V4TJSnm/ImUj8R6SxUVEleisfS4Cr9C2R98tbRxeXVjFmLIjEvl/pji0LGJmuL7A97lwpDEYf
 U33hIFVY1yvYi+rU0qNsKuPaMBl0ssPm9vuTXC00YSdg/0xkK9uHMHqEX7zim/1ZRsueIF4ajSw
 NmaM3LHgcCTRmuctz9AZ4P1wYlr5kSOsvZYyHE5nIK4QQTjBbxOuQ4hA
X-Received: by 2002:a05:6a00:851:b0:8e0:8137:5277 with SMTP id
 d2e1a72fcca58-8e0813766b1mr4993486b3a.0.1796643095410; 
 Mon, 07 Dec 2026 03:31:35 -0800 (PST)
Received: from xitoulaoxi-desktop.localdomain ([210.41.102.189])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de13397305sm5857209b3a.44.2026.12.07.03.31.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 03:31:35 -0800 (PST)
From: Youyi Xiong <youyixbear@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Youyi Xiong <youyixbear@gmail.com>
Subject: [PATCH 2/2] ui/egl-helpers: fix framebuffer readback on OpenGL ES
Date: Mon,  7 Dec 2026 19:31:06 +0800
Message-ID: <20261207113106.1929-3-youyixbear@gmail.com>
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

Running "-display egl-headless,gl=es" fails on drivers that strictly
follow the OpenGL ES specification (hit on Phytium FTG340) as well as
under OpenGL ES 2.0:

- egl_fb_setup_new_tex() allocates an empty texture with GL_RGBA as
  internalformat and GL_BGRA as format, which is invalid in GLES.
- egl_fb_read() and egl_fb_read_rect() read pixels with GL_BGRA, which
  is an optional extension in GLES.
- egl_fb_setup_for_tex() uses legacy _EXT FBO entry points, and
  calling glReadBuffer() aborts via libepoxy on GLES 2.0.

Switch egl_fb_setup_for_tex() to the core FBO entry points and pass
GL_RGBA as the format for the empty texture in egl_fb_setup_new_tex().
Keep desktop GL on egl_fb_read_desktop() and add egl_fb_read_gles()
for OpenGL ES to read via the mandatory GL_RGBA / GL_UNSIGNED_BYTE
format (using GL_PACK_ROW_LENGTH on GLES 3.0+ and row-by-row reads on
GLES 2.0), then convert in place to host-endian ARGB while preserving
alpha (for PIXMAN_x8r8g8b8 and PIXMAN_a8r8g8b8).

Add a unit test (test-egl-readback), verified under Mesa GLES 2.0,
GLES 3.2, and desktop GL 4.5 Core.

AI-used-for: code, tests, translation
Signed-off-by: Youyi Xiong <youyixbear@gmail.com>
---
 MAINTAINERS                    |   1 +
 include/ui/egl-helpers.h       |   1 +
 tests/unit/meson.build         |  11 ++
 tests/unit/test-egl-readback.c | 193 +++++++++++++++++++++++++++++++++
 ui/egl-helpers.c               |  64 +++++++++--
 5 files changed, 263 insertions(+), 7 deletions(-)
 create mode 100644 tests/unit/test-egl-readback.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..fdfe85491e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3570,6 +3570,7 @@ F: qapi/ui.json
 F: util/drm.c
 F: docs/devel/ui.rst
 F: tests/functional/generic/test_vnc.py
+F: tests/unit/test-egl-readback.c
 
 Cocoa graphics
 M: Peter Maydell <peter.maydell@linaro.org>
diff --git a/include/ui/egl-helpers.h b/include/ui/egl-helpers.h
index 533d9afc37..5abf9cfb2a 100644
--- a/include/ui/egl-helpers.h
+++ b/include/ui/egl-helpers.h
@@ -33,6 +33,7 @@ void egl_fb_setup_for_tex(egl_fb *fb, int width, int height,
                           GLuint texture, bool delete);
 void egl_fb_setup_new_tex(egl_fb *fb, int width, int height);
 void egl_fb_blit(egl_fb *dst, egl_fb *src, bool flip);
+void egl_fb_rgba_to_pixman(uint8_t *data, int stride, int width, int height);
 void egl_fb_read(DisplaySurface *dst, egl_fb *src);
 void egl_fb_read_rect(DisplaySurface *dst, egl_fb *src, int x, int y, int w, int h);
 
diff --git a/tests/unit/meson.build b/tests/unit/meson.build
index 37b561d4a7..a8cb2eb911 100644
--- a/tests/unit/meson.build
+++ b/tests/unit/meson.build
@@ -175,6 +175,17 @@ if have_ga and host_os in ['freebsd', 'linux']
   test_deps += {'test-qga': qga}
 endif
 
+if opengl.found() and pixman.found()
+  egl_test_deps = [opengl, pixman]
+  if gbm.found()
+    egl_test_deps += [gbm]
+  endif
+  tests += {
+    'test-egl-readback': ['../../ui/egl-helpers.c', '../../ui/dmabuf.c',
+                          '../../ui/shader.c', '../../system/globals.c'] + egl_test_deps,
+  }
+endif
+
 test_env = environment()
 test_env.set('G_TEST_SRCDIR', meson.current_source_dir())
 test_env.set('G_TEST_BUILDDIR', meson.current_build_dir())
diff --git a/tests/unit/test-egl-readback.c b/tests/unit/test-egl-readback.c
new file mode 100644
index 0000000000..a4f8b9872e
--- /dev/null
+++ b/tests/unit/test-egl-readback.c
@@ -0,0 +1,193 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "ui/egl-helpers.h"
+
+enum {
+    WIDTH = 5,
+    HEIGHT = 4,
+    PADDED_WIDTH = 7,
+};
+
+#define SENTINEL 0xa5a5a5a5U
+
+static void test_rgba_to_pixman(void)
+{
+    uint32_t pixels[HEIGHT][PADDED_WIDTH];
+    uint8_t *rect = (uint8_t *)&pixels[1][1];
+    const uint8_t rgba[2][12] = {
+        { 0x12, 0x34, 0x56, 0x78, 0x9a, 0xbc, 0xde, 0xf0,
+          0x11, 0x22, 0x33, 0x44 },
+        { 0x9b, 0x8a, 0x79, 0x68, 0x57, 0x46, 0x35, 0x24,
+          0x13, 0x02, 0x1f, 0x2e },
+    };
+    const uint32_t expected[2][3] = {
+        { 0x78123456, 0xf09abcde, 0x44112233 },
+        { 0x689b8a79, 0x24574635, 0x2e13021f },
+    };
+
+    memset(pixels, 0xa5, sizeof(pixels));
+    for (int y = 0; y < 2; y++) {
+        memcpy(rect + y * sizeof(pixels[0]), rgba[y], sizeof(rgba[y]));
+    }
+    egl_fb_rgba_to_pixman(rect, sizeof(pixels[0]), 3, 2);
+    for (int y = 0; y < HEIGHT; y++) {
+        for (int x = 0; x < PADDED_WIDTH; x++) {
+            uint32_t value = SENTINEL;
+
+            if (y >= 1 && y <= 2 && x >= 1 && x <= 3) {
+                value = expected[y - 1][x - 1];
+            }
+            g_assert_cmphex(pixels[y][x], ==, value);
+        }
+    }
+}
+
+static void test_readback(gconstpointer opaque)
+{
+    bool desktop = GPOINTER_TO_INT(opaque);
+    static const EGLint es_attrs[] = {
+        EGL_CONTEXT_CLIENT_VERSION, 2, EGL_NONE,
+    };
+    static const EGLint core_attrs[] = {
+        EGL_CONTEXT_MAJOR_VERSION_KHR, 3,
+        EGL_CONTEXT_MINOR_VERSION_KHR, 3,
+        EGL_CONTEXT_OPENGL_PROFILE_MASK_KHR,
+        EGL_CONTEXT_OPENGL_CORE_PROFILE_BIT_KHR,
+        EGL_NONE,
+    };
+    const EGLint cfg_attrs[] = {
+        EGL_SURFACE_TYPE, EGL_PBUFFER_BIT,
+        EGL_RENDERABLE_TYPE, desktop ? EGL_OPENGL_BIT : EGL_OPENGL_ES2_BIT,
+        EGL_RED_SIZE, 8, EGL_GREEN_SIZE, 8, EGL_BLUE_SIZE, 8, EGL_ALPHA_SIZE, 8,
+        EGL_NONE,
+    };
+    const EGLint pbuffer_attrs[] = { EGL_WIDTH, 1, EGL_HEIGHT, 1, EGL_NONE };
+    EGLDisplay dpy;
+    EGLContext ctx;
+    EGLSurface pbuffer;
+    EGLConfig cfg;
+    EGLint count;
+    egl_fb fb = EGL_FB_INIT;
+    DisplaySurface dst = { 0 };
+    uint32_t pixels[HEIGHT * PADDED_WIDTH];
+    const int stride = PADDED_WIDTH;
+    const int rect_y = 1;
+    const uint32_t background = 0xdd1166bb;
+    const uint32_t highlight = 0x55449922;
+
+    if (!epoxy_has_egl_extension(EGL_NO_DISPLAY,
+                                  "EGL_MESA_platform_surfaceless") ||
+        !epoxy_has_egl_extension(EGL_NO_DISPLAY, "EGL_EXT_platform_base")) {
+        g_test_skip("Surfaceless EGL platform unavailable");
+        return;
+    }
+
+    dpy = eglGetPlatformDisplayEXT(EGL_PLATFORM_SURFACELESS_MESA,
+                                   EGL_DEFAULT_DISPLAY, NULL);
+    if (dpy == EGL_NO_DISPLAY || !eglInitialize(dpy, NULL, NULL)) {
+        g_test_skip("Headless EGL display unavailable");
+        return;
+    }
+
+    if (!eglBindAPI(desktop ? EGL_OPENGL_API : EGL_OPENGL_ES_API) ||
+        !eglChooseConfig(dpy, cfg_attrs, &cfg, 1, &count) || !count) {
+        g_test_skip("Headless EGL config unavailable for requested API");
+        goto terminate;
+    }
+    ctx = eglCreateContext(dpy, cfg, EGL_NO_CONTEXT,
+                           desktop ? core_attrs : es_attrs);
+    if (ctx == EGL_NO_CONTEXT) {
+        g_test_skip("Headless EGL context unavailable for requested API");
+        goto terminate;
+    }
+    pbuffer = eglCreatePbufferSurface(dpy, cfg, pbuffer_attrs);
+    if (pbuffer == EGL_NO_SURFACE ||
+        !eglMakeCurrent(dpy, pbuffer, pbuffer, ctx)) {
+        g_test_skip("Headless EGL pbuffer unavailable for requested API");
+        goto destroy;
+    }
+
+    g_test_message("GL_VERSION: %s; GL_RENDERER: %s",
+                   (const char *)glGetString(GL_VERSION),
+                   (const char *)glGetString(GL_RENDERER));
+    g_assert_cmpint(epoxy_is_desktop_gl(), ==, desktop);
+    if (desktop) {
+        GLint profile;
+        glGetIntegerv(GL_CONTEXT_PROFILE_MASK, &profile);
+        g_assert_true(profile & GL_CONTEXT_CORE_PROFILE_BIT);
+    }
+    g_assert_cmphex(glGetError(), ==, GL_NO_ERROR);
+    egl_fb_setup_new_tex(&fb, WIDTH, HEIGHT);
+    g_assert_cmphex(glGetError(), ==, GL_NO_ERROR);
+    g_assert_cmphex(glCheckFramebufferStatus(GL_FRAMEBUFFER), ==,
+                    GL_FRAMEBUFFER_COMPLETE);
+
+    glDisable(GL_DITHER);
+    glClearColor(0x11 / 255.0f, 0x66 / 255.0f, 0xbb / 255.0f, 0xdd / 255.0f);
+    glClear(GL_COLOR_BUFFER_BIT);
+    glEnable(GL_SCISSOR_TEST);
+    glScissor(1, rect_y, 3, 2);
+    glClearColor(0x44 / 255.0f, 0x99 / 255.0f, 0x22 / 255.0f, 0x55 / 255.0f);
+    glClear(GL_COLOR_BUFFER_BIT);
+    glDisable(GL_SCISSOR_TEST);
+    g_assert_cmphex(glGetError(), ==, GL_NO_ERROR);
+
+    dst.image = pixman_image_create_bits(PIXMAN_x8r8g8b8, WIDTH, HEIGHT, pixels,
+                                        stride * sizeof(pixels[0]));
+    g_assert_nonnull(dst.image);
+    memset(pixels, 0xa5, sizeof(pixels));
+    egl_fb_read(&dst, &fb);
+    g_assert_cmphex(glGetError(), ==, GL_NO_ERROR);
+    for (int y = 0; y < HEIGHT; y++) {
+        for (int x = 0; x < stride; x++) {
+            bool inside = (x >= 1 && x <= 3 && y >= rect_y && y < rect_y + 2);
+            uint32_t expected = inside ? highlight : background;
+            uint32_t actual = pixels[y * stride + x];
+
+            if (x >= WIDTH) {
+                expected = SENTINEL;
+            }
+
+            g_assert_cmphex(actual, ==, expected);
+        }
+    }
+    pixman_image_unref(dst.image);
+
+    dst.image = pixman_image_create_bits(PIXMAN_a8r8g8b8, WIDTH, HEIGHT, pixels,
+                                       stride * sizeof(pixels[0]));
+    g_assert_nonnull(dst.image);
+    memset(pixels, 0xa5, sizeof(pixels));
+    egl_fb_read_rect(&dst, &fb, 1, rect_y, 3, 2);
+    g_assert_cmphex(glGetError(), ==, GL_NO_ERROR);
+    for (int y = 0; y < HEIGHT; y++) {
+        for (int x = 0; x < stride; x++) {
+            bool inside = (x >= 1 && x <= 3 && y >= rect_y && y < rect_y + 2);
+            uint32_t actual = pixels[y * stride + x];
+
+            g_assert_cmphex(actual, ==, inside ? highlight : SENTINEL);
+        }
+    }
+
+    pixman_image_unref(dst.image);
+    egl_fb_destroy(&fb);
+    g_assert_cmphex(glGetError(), ==, GL_NO_ERROR);
+    eglMakeCurrent(dpy, EGL_NO_SURFACE, EGL_NO_SURFACE, EGL_NO_CONTEXT);
+destroy:
+    if (pbuffer != EGL_NO_SURFACE) {
+        eglDestroySurface(dpy, pbuffer);
+    }
+    eglDestroyContext(dpy, ctx);
+terminate:
+    eglTerminate(dpy);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+    g_test_add_func("/egl/rgba-to-pixman", test_rgba_to_pixman);
+    g_test_add_data_func("/egl/gles", GINT_TO_POINTER(false), test_readback);
+    g_test_add_data_func("/egl/desktop", GINT_TO_POINTER(true), test_readback);
+    return g_test_run();
+}
diff --git a/ui/egl-helpers.c b/ui/egl-helpers.c
index dfe27caf42..00ef1e135f 100644
--- a/ui/egl-helpers.c
+++ b/ui/egl-helpers.c
@@ -16,6 +16,8 @@
  */
 #include "qemu/osdep.h"
 
+#include "qemu/bitops.h"
+#include "qemu/bswap.h"
 #include "qemu/drm.h"
 #include "qemu/error-report.h"
 #include "ui/console.h"
@@ -121,9 +123,9 @@ void egl_fb_setup_for_tex(egl_fb *fb, int width, int height,
         glGenFramebuffers(1, &fb->framebuffer);
     }
 
-    glBindFramebuffer(GL_FRAMEBUFFER_EXT, fb->framebuffer);
-    glFramebufferTexture2DEXT(GL_FRAMEBUFFER_EXT, GL_COLOR_ATTACHMENT0_EXT,
-                              GL_TEXTURE_2D, fb->texture, 0);
+    glBindFramebuffer(GL_FRAMEBUFFER, fb->framebuffer);
+    glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0,
+                           GL_TEXTURE_2D, fb->texture, 0);
 }
 
 void egl_fb_setup_new_tex(egl_fb *fb, int width, int height)
@@ -133,7 +135,7 @@ void egl_fb_setup_new_tex(egl_fb *fb, int width, int height)
     glGenTextures(1, &texture);
     glBindTexture(GL_TEXTURE_2D, texture);
     glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, width, height,
-                 0, GL_BGRA, GL_UNSIGNED_BYTE, 0);
+                 0, GL_RGBA, GL_UNSIGNED_BYTE, NULL);
 
     egl_fb_setup_for_tex(fb, width, height, texture, true);
 }
@@ -188,10 +190,54 @@ static void egl_fb_read_desktop(DisplaySurface *dst, egl_fb *src,
     glPixelStorei(GL_PACK_ROW_LENGTH, 0);
 }
 
+void egl_fb_rgba_to_pixman(uint8_t *data, int stride, int width, int height)
+{
+    /* Convert RGBA bytes to native-endian ARGB, preserving alpha. */
+    for (int y = 0; y < height; y++) {
+        for (int x = 0; x < width; x++) {
+            uint8_t *pixel = data + y * stride + x * 4;
+
+            stl_he_p(pixel, ror32(ldl_be_p(pixel), 8));
+        }
+    }
+}
+
+static void egl_fb_read_gles(DisplaySurface *dst, egl_fb *src,
+                             int x, int y, int w, int h)
+{
+    int stride = surface_stride(dst);
+    uint8_t *data = (uint8_t *)surface_data(dst) + y * stride + x * 4;
+
+    assert(surface_format(dst) == PIXMAN_x8r8g8b8 ||
+           surface_format(dst) == PIXMAN_a8r8g8b8);
+    assert(stride % 4 == 0);
+
+    if (epoxy_gl_version() >= 30) {
+        glBindFramebuffer(GL_READ_FRAMEBUFFER, src->framebuffer);
+        glReadBuffer(GL_COLOR_ATTACHMENT0);
+        glPixelStorei(GL_PACK_ROW_LENGTH, stride / 4);
+        glReadPixels(x, y, w, h, GL_RGBA, GL_UNSIGNED_BYTE, data);
+        glPixelStorei(GL_PACK_ROW_LENGTH, 0);
+    } else {
+        glBindFramebuffer(GL_FRAMEBUFFER, src->framebuffer);
+        for (int row = 0; row < h; row++) {
+            glReadPixels(x, y + row, w, 1, GL_RGBA, GL_UNSIGNED_BYTE,
+                         data + row * stride);
+        }
+    }
+    egl_fb_rgba_to_pixman(data, stride, w, h);
+}
+
 void egl_fb_read(DisplaySurface *dst, egl_fb *src)
 {
-    egl_fb_read_desktop(dst, src, 0, 0,
-                        surface_width(dst), surface_height(dst));
+    int w = surface_width(dst);
+    int h = surface_height(dst);
+
+    if (epoxy_is_desktop_gl()) {
+        egl_fb_read_desktop(dst, src, 0, 0, w, h);
+    } else {
+        egl_fb_read_gles(dst, src, 0, 0, w, h);
+    }
 }
 
 void egl_fb_read_rect(DisplaySurface *dst, egl_fb *src, int x, int y, int w, int h)
@@ -199,7 +245,11 @@ void egl_fb_read_rect(DisplaySurface *dst, egl_fb *src, int x, int y, int w, int
     assert(surface_width(dst) == src->width);
     assert(surface_height(dst) == src->height);
 
-    egl_fb_read_desktop(dst, src, x, y, w, h);
+    if (epoxy_is_desktop_gl()) {
+        egl_fb_read_desktop(dst, src, x, y, w, h);
+    } else {
+        egl_fb_read_gles(dst, src, x, y, w, h);
+    }
 }
 
 void egl_texture_blit(QemuGLShader *gls, egl_fb *dst, egl_fb *src, bool flip)
-- 
2.43.0


