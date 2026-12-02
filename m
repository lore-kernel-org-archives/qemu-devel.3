Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A77606A325
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sieberarens.com header.i=@sieberarens.com header.a=rsa-sha256 header.s=google header.b=n30hGDPW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjgy-0000F5-QE; Wed, 02 Dec 2026 07:44:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andre@meyerpflug.com.br>)
 id 1xYc34-0001t6-MV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 23:34:30 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <andre@meyerpflug.com.br>)
 id 1xYc32-0006wr-0L
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 23:34:30 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-3863db981d4so17344398eec.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 20:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sieberarens.com; s=google; t=1796186066; x=1796790866; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U6VUxELy70IX9TiG2a5EHUD+q6mES+Bhtd6xjMbJKYc=;
 b=n30hGDPWBORtfKhcWUjEYQxAZ2BqMcgKApRfI8wTpRuAS+Ma8wPqpjmEY7+7wKiVqJ
 69H8Mkzup+RDj2CiEwi+yaOFHbGmVx/1fWn/lxmpp9XPpvrpRW6SSqFKkMXENNo0aAqf
 L1s8AUV1ja/vS9TNyg6Q5NEhhPduMoWIN5HekIXdFMb9DR4I9OlyFccK51L5nnK+Dyd8
 /g5OdZExnEk6Qn38sur8o+ZkEypA/I0QC31UNJ6HQViuosN6OYt1v9oTx00zTtrvHZXl
 eApHbO+wzysxGKhsiGcxJ5TyQLAHKGpBiH6shtbxu/bjzSMYD9ILexevb56jzZWtFyE0
 VcOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796186066; x=1796790866;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U6VUxELy70IX9TiG2a5EHUD+q6mES+Bhtd6xjMbJKYc=;
 b=I6p30fO9bgOFjB+CCyEb5rR1F+Qb8t89uEc0UVLfgD2Yi0uH9ORVpRFPPLvF7kj9FF
 9CHTRcY18NTogQJ4Mjf0unYm8bwGykZfJDVE1KMuLzkXRtIoxT0as2J4k+RTX0Cd5yjh
 vdtoKDeHNpT0j4LcGG4TFmzt1D4xwUufjWKr6b/ThAoG03x4EN2Y/nE3ByEpeMv4GKNI
 uKRZyRoJIg4ocuEwSGq+vjfI4kBwUAfc/Za0rLO8oiVD+cMz0HmOkfbTV18NqfevKLMB
 yInaYolvmPBLagzaK7BiBUC8NjF6DocTbCCemxJzQdku0ZwASUOdI8INwr6m48BSiGVu
 kntg==
X-Gm-Message-State: APuU4Z8EzyJeAafirQ8IHlPD38eOkMFNBvfHFIVxmdNeGCY37D+dphXo
 j00drxw400mJGsva95wIR5K0X6abDuR5fd+9klhKoiAq2nUzqSXvLW5Yof21q6my2uutryXl7I6
 pZvLjMQ==
X-Gm-Gg: AZFdTZfx32+O7xVjb/dsqCvS669eIARYMJK8y7ln6uhWaiSyoz+zaPf/EoXXzmo7ssA
 Esll2gsXy4lvfcQM4q+s/qRdUslbEVAZM89x8OISQ/Msa0T3vPZGmHz5YIbbq3IgYB61r7P0cko
 pM+UYy6OH+ZktLQRxszhXb8yaoSILEpqZiJCbby0FCl66wf/vxxNS2Qfi0mKSo4s8gquPgjkUw3
 Pfb/YW9bE1NYBKfJ4D7Aq9ZMs6tmxXS+C2K8JtuQ1SUe7BtoIJEUcgLQdO6L1seTVevx64kO16U
 W9MRdcpjVAt75DH59blZHS5OnfpNSKr3Hir1APiWIVq8MpCPsT/Y3Ix6KY17juSJQRynWyvzFyh
 10Y7P+cF0TMnXxT6a95c02EatFsx3pzev6f8XD5Dhj98LhR50dVf4PQADrBaUvGj8EQmSFavSRb
 OtuQV1GRh3+oJ1nUFMCmZSYEDZckrLwWiXF8UAdohojRbesnwKaggq8w+SwgbmOQ1bGDLuuwmp9
 7NiriMI5szkitlAVn83f7XKf5MFudVUzui9UHiP8BgZ1xVF3KHLHvnEVixzdc7aFvjG+SH4J3Vj
 BBCD3TfyGLUVPIXOAIysx19SLlX9MZZ5XmMFKVlANmRHdnOdPF5qEjtaIF+577JKt6Bx7xdWZlv
 +URUXYeZ5qo7JaMJLNcI7yQH7iT6aOKS425flIJLHjzRHHsKzBw==
X-Received: by 2002:a05:7300:ff48:b0:385:3595:5e87 with SMTP id
 5a478bee46e88-3856fd5b5damr37438585eec.16.1796186066108; 
 Tue, 01 Dec 2026 20:34:26 -0800 (PST)
Received: from [192.168.0.100] (179097071152.provale.com.br. [179.97.71.152])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386f676c3ccsm37708964eec.12.2026.12.01.20.34.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 20:34:25 -0800 (PST)
Message-ID: <9fa796ba-ae76-49da-bf07-21918ffdf6cc@sieberarens.com>
Date: Wed, 2 Dec 2026 01:34:22 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH 2/2] ui/egl-helpers: import external-only dma-bufs through
 GL_TEXTURE_EXTERNAL_OES
From: Andre <andre@sieberarens.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Ake Rehnman <ake.rehnman@gmail.com>
References: <a99c1996-0db2-4afa-8956-32d5c92bf001@sieberarens.com>
Content-Language: pt-BR
In-Reply-To: <a99c1996-0db2-4afa-8956-32d5c92bf001@sieberarens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=andre@meyerpflug.com.br; helo=mail-dy1-x1335.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, HEADER_FROM_DIFFERENT_DOMAINS=0.249,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 02 Dec 2026 07:44:07 -0500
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With EGL_EXT_image_dma_buf_import_modifiers, an implementation can
report a format/modifier pair as "external only".  An EGLImage created
from such a dma-buf may only be bound to GL_TEXTURE_EXTERNAL_OES.  The
NVIDIA proprietary driver does this for LINEAR, which is what a
virtio-gpu guest scanout is: virglrenderer exports a linear AR24/XR24
dma-buf, and QEMU passes DRM_FORMAT_MOD_INVALID.
egl_dmabuf_import_texture() binds every image to GL_TEXTURE_2D, which
fails there.  The texture stays empty and the guest display is black
with the GL display backends.

When the format/modifier is external only, bind the image to a
GL_TEXTURE_EXTERNAL_OES texture instead.  DRM_FORMAT_MOD_INVALID is
looked up as LINEAR for this check.  Then copy the external texture into
the GL_TEXTURE_2D texture stored in the QemuDmaBuf, so the display
backends keep working on a regular texture.  The copy is a snapshot, so
it is refreshed:

- when the texture is used as a blit source (egl_fb_blit,
  egl_texture_blit, egl_texture_blend),
- when the same dma-buf is imported again,
- in gd_gl_area_draw(), which reads the guest framebuffer directly.

The image, the external texture and the copy program are kept per
texture and released together with the dma-buf texture.  A trace event
reports when the external path is taken.

Implementations that do not report the format as external only take the
existing path unchanged.  The only extra work for them is one
eglQueryDmaBufModifiersEXT() call per imported dma-buf.

Tested on an NVIDIA L4 with driver 580.178.04 and a Windows guest using
Venus (virtio-vga-gl,blob=on,venus=on), with this series backported to
a QEMU 11.1 based tree.  The guest desktop (1920x1080 AR24, implicit
modifier) is displayed and keeps updating with -display gtk,gl=on
(GtkGLArea under weston and under sway) and with -display egl-headless
plus VNC.  Before this series the display was black.  Build-tested on
master with --enable-werror (gtk, sdl, spice, dbus-display, opengl).

Signed-off-by: Andre Sieber Arens <andre@sieberarens.com>
---
 include/ui/egl-helpers.h |   1 +
 ui/egl-helpers.c         | 321 ++++++++++++++++++++++++++++++++++++++-
 ui/gtk-gl-area.c         |   1 +
 ui/trace-events          |   1 +
 4 files changed, 321 insertions(+), 3 deletions(-)

diff --git a/include/ui/egl-helpers.h b/include/ui/egl-helpers.h
index 533d9af..b31526b 100644
--- a/include/ui/egl-helpers.h
+++ b/include/ui/egl-helpers.h
@@ -36,6 +36,7 @@ void egl_fb_blit(egl_fb *dst, egl_fb *src, bool flip);
 void egl_fb_read(DisplaySurface *dst, egl_fb *src);
 void egl_fb_read_rect(DisplaySurface *dst, egl_fb *src, int x, int y, int w, int h);
 
+void egl_texture_refresh_external(GLuint texture);
 void egl_texture_blit(QemuGLShader *gls, egl_fb *dst, egl_fb *src, bool flip);
 void egl_texture_blend(QemuGLShader *gls, egl_fb *dst, egl_fb *src, bool flip,
                        int x, int y, double scale_x, double scale_y);
diff --git a/ui/egl-helpers.c b/ui/egl-helpers.c
index cb9c1e8..62b5406 100644
--- a/ui/egl-helpers.c
+++ b/ui/egl-helpers.c
@@ -138,6 +138,155 @@ void egl_fb_setup_new_tex(egl_fb *fb, int width, int height)
     egl_fb_setup_for_tex(fb, width, height, texture, true);
 }
 
+/* ---------------------------------------------------------------------- */
+
+/*
+ * Some EGL implementations (e.g. the NVIDIA proprietary driver for LINEAR
+ * dma-bufs) report a dma-buf format/modifier as "external only", which
+ * means the EGLImage can only be bound to GL_TEXTURE_EXTERNAL_OES.  The
+ * display code expects a GL_TEXTURE_2D texture, so for those the image is
+ * bound to an external texture and copied into the GL_TEXTURE_2D texture
+ * handed out by egl_dmabuf_import_texture().  The copy is a snapshot: it is
+ * refreshed by egl_texture_refresh_external(), which the blit helpers below
+ * call for their source texture.
+ */
+typedef struct EglExternalTexture {
+    EGLContext ctx;
+    EGLImageKHR image;
+    GLuint texture;     /* GL_TEXTURE_2D copy */
+    GLuint ext_texture; /* GL_TEXTURE_EXTERNAL_OES bound to image */
+    GLuint program;     /* shared by all entries of a context */
+    int width;
+    int height;
+} EglExternalTexture;
+
+static GPtrArray *egl_external_textures;
+
+/*
+ * Find the entry for a texture, preferring the current context.  Fall back
+ * to a unique match (contexts sharing textures).
+ */
+static EglExternalTexture *egl_external_texture_lookup(GLuint texture,
+                                                       guint *index)
+{
+    EGLContext ctx;
+    EglExternalTexture *et, *found = NULL;
+    guint i, found_index = 0, matches = 0;
+
+    if (!texture || !egl_external_textures) {
+        return NULL;
+    }
+
+    ctx = eglGetCurrentContext();
+    for (i = 0; i < egl_external_textures->len; i++) {
+        et = g_ptr_array_index(egl_external_textures, i);
+        if (et->texture != texture) {
+            continue;
+        }
+        found = et;
+        found_index = i;
+        if (et->ctx == ctx) {
+            matches = 1;
+            break;
+        }
+        matches++;
+    }
+
+    if (matches != 1) {
+        return NULL;
+    }
+    if (index) {
+        *index = found_index;
+    }
+    return found;
+}
+
+/*
+ * Copy et->ext_texture into et->texture.  Callers are in the middle of
+ * drawing, so all GL state touched here is saved and restored.
+ */
+static bool egl_external_texture_copy(EglExternalTexture *et, bool rebind)
+{
+    static const GLenum caps[] = {
+        GL_BLEND, GL_SCISSOR_TEST, GL_DEPTH_TEST, GL_STENCIL_TEST,
+        GL_CULL_FACE,
+    };
+    GLboolean caps_enabled[ARRAY_SIZE(caps)];
+    GLint draw_fb, read_fb, program, vao, active_texture;
+    GLint texture_ext = 0;
+    GLint viewport[4];
+    GLuint fb, tmp_vao;
+    bool ok = false;
+    size_t i;
+
+    glGetIntegerv(GL_DRAW_FRAMEBUFFER_BINDING, &draw_fb);
+    glGetIntegerv(GL_READ_FRAMEBUFFER_BINDING, &read_fb);
+    glGetIntegerv(GL_VIEWPORT, viewport);
+    glGetIntegerv(GL_CURRENT_PROGRAM, &program);
+    glGetIntegerv(GL_VERTEX_ARRAY_BINDING, &vao);
+    glGetIntegerv(GL_ACTIVE_TEXTURE, &active_texture);
+    glActiveTexture(GL_TEXTURE0);
+    glGetIntegerv(GL_TEXTURE_BINDING_EXTERNAL_OES, &texture_ext);
+    for (i = 0; i < ARRAY_SIZE(caps); i++) {
+        caps_enabled[i] = glIsEnabled(caps[i]);
+        glDisable(caps[i]);
+    }
+
+    glGenFramebuffers(1, &fb);
+    glBindFramebuffer(GL_FRAMEBUFFER, fb);
+    glFramebufferTexture2D(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0,
+                           GL_TEXTURE_2D, et->texture, 0);
+    if (glCheckFramebufferStatus(GL_FRAMEBUFFER) == GL_FRAMEBUFFER_COMPLETE) {
+        glViewport(0, 0, et->width, et->height);
+        glUseProgram(et->program);
+        /* the program has no inputs, but core profiles need a VAO bound */
+        glGenVertexArrays(1, &tmp_vao);
+        glBindVertexArray(tmp_vao);
+        glBindTexture(GL_TEXTURE_EXTERNAL_OES, et->ext_texture);
+        if (rebind) {
+            /* don't rely on the driver sampling the dma-buf live */
+            glEGLImageTargetTexture2DOES(GL_TEXTURE_EXTERNAL_OES,
+                                         (GLeglImageOES)et->image);
+        }
+        glDrawArrays(GL_TRIANGLE_STRIP, 0, 4);
+        glBindVertexArray(vao);
+        glDeleteVertexArrays(1, &tmp_vao);
+        ok = true;
+    } else {
+        error_report_once("egl: external texture copy: framebuffer "
+                          "incomplete");
+    }
+
+    for (i = 0; i < ARRAY_SIZE(caps); i++) {
+        if (caps_enabled[i]) {
+            glEnable(caps[i]);
+        }
+    }
+    glBindTexture(GL_TEXTURE_EXTERNAL_OES, texture_ext);
+    glActiveTexture(active_texture);
+    glBindVertexArray(vao);
+    glUseProgram(program);
+    glViewport(viewport[0], viewport[1], viewport[2], viewport[3]);
+    glBindFramebuffer(GL_DRAW_FRAMEBUFFER, draw_fb);
+    glBindFramebuffer(GL_READ_FRAMEBUFFER, read_fb);
+    glDeleteFramebuffers(1, &fb);
+
+    return ok;
+}
+
+/*
+ * Update the GL_TEXTURE_2D copy of an external-only dma-buf imported by
+ * egl_dmabuf_import_texture().  Does nothing for any other texture.
+ */
+void egl_texture_refresh_external(GLuint texture)
+{
+    EglExternalTexture *et = egl_external_texture_lookup(texture, NULL);
+
+    if (et) {
+        egl_external_texture_copy(et, true);
+    }
+}
+
 void egl_fb_blit(egl_fb *dst, egl_fb *src, bool flip)
 {
     GLuint x1 = 0;
@@ -146,6 +295,7 @@ void egl_fb_blit(egl_fb *dst, egl_fb *src, bool flip)
     GLuint w = src->width;
     GLuint h = src->height;
 
+    egl_texture_refresh_external(src->texture);
     glBindFramebuffer(GL_READ_FRAMEBUFFER, src->framebuffer);
     glBindFramebuffer(GL_DRAW_FRAMEBUFFER, dst->framebuffer);
     glViewport(0, 0, dst->width, dst->height);
@@ -195,6 +345,7 @@ void egl_fb_read_rect(DisplaySurface *dst, egl_fb *src, int x, int y, int w, int
 
 void egl_texture_blit(QemuGLShader *gls, egl_fb *dst, egl_fb *src, bool flip)
 {
+    egl_texture_refresh_external(src->texture);
     glBindFramebuffer(GL_FRAMEBUFFER_EXT, dst->framebuffer);
     glViewport(0, 0, dst->width, dst->height);
     glEnable(GL_TEXTURE_2D);
@@ -205,6 +356,7 @@ void egl_texture_blit(QemuGLShader *gls, egl_fb *dst, egl_fb *src, bool flip)
 void egl_texture_blend(QemuGLShader *gls, egl_fb *dst, egl_fb *src, bool flip,
                        int x, int y, double scale_x, double scale_y)
 {
+    egl_texture_refresh_external(src->texture);
     glBindFramebuffer(GL_FRAMEBUFFER_EXT, dst->framebuffer);
     int w = scale_x * src->width;
     int h = scale_y * src->height;
@@ -323,12 +475,164 @@ bool egl_dmabuf_export_texture(uint32_t tex_id, int *fd, EGLint *offset,
     return true;
 }
 
+/*
+ * DRM_FORMAT_MOD_INVALID means the driver picks the layout; check the
+ * LINEAR entry in that case, which is what dma-bufs without explicit
+ * modifier are in practice.
+ */
+static bool egl_dmabuf_is_external_only(uint32_t fourcc, uint64_t modifier)
+{
+    g_autofree EGLuint64KHR *modifiers = NULL;
+    g_autofree EGLBoolean *external_only = NULL;
+    EGLint num = 0, i;
+
+    if (!epoxy_has_egl_extension(qemu_egl_display,
+                                 "EGL_EXT_image_dma_buf_import_modifiers")) {
+        return false;
+    }
+    if (modifier == DRM_FORMAT_MOD_INVALID) {
+        modifier = DRM_FORMAT_MOD_LINEAR;
+    }
+
+    if (!eglQueryDmaBufModifiersEXT(qemu_egl_display, (EGLint)fourcc, 0,
+                                    NULL, NULL, &num) || num <= 0) {
+        return false;
+    }
+    modifiers = g_new(EGLuint64KHR, num);
+    external_only = g_new(EGLBoolean, num);
+    if (!eglQueryDmaBufModifiersEXT(qemu_egl_display, (EGLint)fourcc, num,
+                                    modifiers, external_only, &num)) {
+        return false;
+    }
+
+    for (i = 0; i < num; i++) {
+        if (modifiers[i] == modifier) {
+            return external_only[i];
+        }
+    }
+    return false;
+}
+
+static void egl_external_texture_free(EglExternalTexture *et)
+{
+    EglExternalTexture *other;
+    guint i;
+
+    for (i = 0; i < egl_external_textures->len; i++) {
+        other = g_ptr_array_index(egl_external_textures, i);
+        if (other->program == et->program) {
+            break;
+        }
+    }
+    if (i == egl_external_textures->len) {
+        glDeleteProgram(et->program);
+    }
+    glDeleteTextures(1, &et->ext_texture);
+    if (et->image != EGL_NO_IMAGE_KHR) {
+        eglDestroyImageKHR(qemu_egl_display, et->image);
+    }
+    g_free(et);
+}
+
+static void egl_external_texture_release(GLuint texture)
+{
+    guint index;
+
+    if (egl_external_texture_lookup(texture, &index)) {
+        egl_external_texture_free(
+            g_ptr_array_steal_index_fast(egl_external_textures, index));
+    }
+}
+
+/*
+ * Bind image to a new GL_TEXTURE_EXTERNAL_OES texture and copy it into
+ * texture, which is (re)specified as a RGBA8 GL_TEXTURE_2D.  On success the
+ * image is owned by the new entry and destroyed when the texture is
+ * released.
+ */
+static bool egl_external_texture_import(GLuint texture, EGLImageKHR image,
+                                        int width, int height)
+{
+    EGLContext ctx = eglGetCurrentContext();
+    EglExternalTexture *et;
+    GLuint program = 0;
+    guint i;
+    int n;
+
+    if (!egl_external_textures) {
+        egl_external_textures = g_ptr_array_new();
+    }
+
+    /* reuse the program of another texture if possible */
+    for (i = 0; i < egl_external_textures->len; i++) {
+        et = g_ptr_array_index(egl_external_textures, i);
+        if (et->ctx == ctx) {
+            program = et->program;
+            break;
+        }
+    }
+    if (!program) {
+        program = qemu_gl_create_texture_blit_oes_program();
+        if (!program) {
+            error_report_once("egl: cannot import external-only dma-buf: "
+                              "no GL_TEXTURE_EXTERNAL_OES copy program");
+            return false;
+        }
+    }
+
+    et = g_new0(EglExternalTexture, 1);
+    et->ctx = ctx;
+    et->image = image;
+    et->texture = texture;
+    et->program = program;
+    et->width = width;
+    et->height = height;
+
+    /* clear stale errors, bounded as a lost context may report forever */
+    for (n = 0; n < 16 && glGetError() != GL_NO_ERROR; n++) {
+        continue;
+    }
+    glGenTextures(1, &et->ext_texture);
+    glBindTexture(GL_TEXTURE_EXTERNAL_OES, et->ext_texture);
+    glTexParameteri(GL_TEXTURE_EXTERNAL_OES, GL_TEXTURE_MIN_FILTER,
+                    GL_NEAREST);
+    glTexParameteri(GL_TEXTURE_EXTERNAL_OES, GL_TEXTURE_MAG_FILTER,
+                    GL_NEAREST);
+    glEGLImageTargetTexture2DOES(GL_TEXTURE_EXTERNAL_OES,
+                                 (GLeglImageOES)image);
+    glBindTexture(GL_TEXTURE_EXTERNAL_OES, 0);
+    if (glGetError() != GL_NO_ERROR) {
+        error_report_once("egl: binding dma-buf to "
+                          "GL_TEXTURE_EXTERNAL_OES failed");
+        goto err;
+    }
+
+    glBindTexture(GL_TEXTURE_2D, texture);
+    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, width, height, 0,
+                 GL_RGBA, GL_UNSIGNED_BYTE, NULL);
+    if (!egl_external_texture_copy(et, false)) {
+        goto err;
+    }
+
+    g_ptr_array_add(egl_external_textures, et);
+    return true;
+
+err:
+    /* don't destroy the image, the caller still owns it */
+    et->image = EGL_NO_IMAGE_KHR;
+    egl_external_texture_free(et);
+    return false;
+}
+
 void egl_dmabuf_import_texture(QemuDmaBuf *dmabuf)
 {
     EGLImageKHR image = EGL_NO_IMAGE_KHR;
     EGLint attrs[64];
     int i = 0, j;
     uint64_t modifier = qemu_dmabuf_get_modifier(dmabuf);
+    uint32_t fourcc = qemu_dmabuf_get_fourcc(dmabuf);
+    uint32_t width = qemu_dmabuf_get_backing_width(dmabuf);
+    uint32_t height = qemu_dmabuf_get_backing_height(dmabuf);
     uint32_t texture = qemu_dmabuf_get_texture(dmabuf);
     int nfds, noffsets, nstrides;
     const int *fds = qemu_dmabuf_get_fds(dmabuf, &nfds);
@@ -368,6 +672,7 @@ void egl_dmabuf_import_texture(QemuDmaBuf *dmabuf)
     };
 
     if (texture != 0) {
+        egl_texture_refresh_external(texture);
         return;
     }
 
@@ -376,11 +681,11 @@ void egl_dmabuf_import_texture(QemuDmaBuf *dmabuf)
     assert(nstrides >= num_planes);
 
     attrs[i++] = EGL_WIDTH;
-    attrs[i++] = qemu_dmabuf_get_backing_width(dmabuf);
+    attrs[i++] = width;
     attrs[i++] = EGL_HEIGHT;
-    attrs[i++] = qemu_dmabuf_get_backing_height(dmabuf);
+    attrs[i++] = height;
     attrs[i++] = EGL_LINUX_DRM_FOURCC_EXT;
-    attrs[i++] = qemu_dmabuf_get_fourcc(dmabuf);
+    attrs[i++] = fourcc;
 
     for (j = 0; j < num_planes; j++) {
         attrs[i++] = fd_attrs[j];
@@ -415,6 +720,15 @@ void egl_dmabuf_import_texture(QemuDmaBuf *dmabuf)
     glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
     glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
 
+    if (egl_dmabuf_is_external_only(fourcc, modifier)) {
+        trace_egl_dmabuf_import_external(fourcc, modifier, width, height);
+        if (egl_external_texture_import(texture, image, width, height)) {
+            /* the image is owned by the external texture now */
+            return;
+        }
+    }
+
+    glBindTexture(GL_TEXTURE_2D, texture);
     glEGLImageTargetTexture2DOES(GL_TEXTURE_2D, (GLeglImageOES)image);
     eglDestroyImageKHR(qemu_egl_display, image);
 }
@@ -428,6 +742,7 @@ void egl_dmabuf_release_texture(QemuDmaBuf *dmabuf)
         return;
     }
 
+    egl_external_texture_release(texture);
     glDeleteTextures(1, &texture);
     qemu_dmabuf_set_texture(dmabuf, 0);
 }
diff --git a/ui/gtk-gl-area.c b/ui/gtk-gl-area.c
index effd88f..4744347 100644
--- a/ui/gtk-gl-area.c
+++ b/ui/gtk-gl-area.c
@@ -91,6 +91,7 @@ void gd_gl_area_draw(VirtualConsole *vc)
         }
 #endif
 
+        egl_texture_refresh_external(vc->gfx.guest_fb.texture);
         glBindFramebuffer(GL_READ_FRAMEBUFFER, vc->gfx.guest_fb.framebuffer);
         /* GtkGLArea sets GL_DRAW_FRAMEBUFFER for us */
 
diff --git a/ui/trace-events b/ui/trace-events
index f5f82c7..3ccf4cc 100644
--- a/ui/trace-events
+++ b/ui/trace-events
@@ -212,3 +212,4 @@ dbus_can_share_map(bool share) "can_share_map: %d"
 
 # egl-helpers.c
 egl_init_d3d11_device(void *p) "d3d device: %p"
+egl_dmabuf_import_external(uint32_t fourcc, uint64_t modifier, uint32_t width, uint32_t height) "fourcc 0x%x modifier 0x%" PRIx64 " %ux%u"
-- 
2.56.0.windows.1


