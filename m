Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E398D606A325
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sieberarens.com header.i=@sieberarens.com header.a=rsa-sha256 header.s=google header.b=Ew9jAF8x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjhZ-0000Wb-Uz; Wed, 02 Dec 2026 07:44:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andre@meyerpflug.com.br>)
 id 1xYc1w-0001pa-Gz
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 23:33:21 -0500
Received: from mail-vk1-xa2b.google.com ([2607:f8b0:4864:20::a2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <andre@meyerpflug.com.br>)
 id 1xYc1u-0004dT-Ha
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 23:33:20 -0500
Received: by mail-vk1-xa2b.google.com with SMTP id
 71dfb90a1353d-5eac6c5f927so5156464e0c.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 20:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sieberarens.com; s=google; t=1796185997; x=1796790797; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LMJJv3HC4+1OA2g6lT0hzqumkOIRdEldYWWQ6XAkzX0=;
 b=Ew9jAF8xhjGgyX9dIYLm2LklVDTNnUf+2m3nSz+gGSrdGlmigWhI0kNekHs0d4Jwiz
 r8FXZaZEIuVZGnm7onlMRQO5HaOGJwREQLMSdEKrSCSDLK3mnzPLnSosNT4zHr0Yy2xc
 NMchzSi9NfINKrSAeQmkKtWuJ8Fya0iEOFY/IpejdUPogszp0tLuzb06US3q9vRBdhGZ
 IbzS+V/+zikZKluMQcL4wupmtLJ6AUDZQ4dlDdIwfRBeoPcVNygkS+SOOrCb+abokuHd
 ZFMcQ5DWN69SitbZSAvpBdOZLuzGfb4gnvj8700vgEDIN/vVh5jp/wG3lMLVqKlE20rm
 tRQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796185997; x=1796790797;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LMJJv3HC4+1OA2g6lT0hzqumkOIRdEldYWWQ6XAkzX0=;
 b=rRuwHZXgEp3nFCZsbj42qtBnBv+zBIzrl5toMXimgBVvu7avnYE2ydOwAuw6gxsqJS
 By9ZeBm/hK6CG9usbUm72iGEHBU710A6W8YVKVmiSOYTLgaLGdRdc2A1yk5wBpxjSDDV
 VGvpgBMM4I1m14a9C4/NMH9Su7ZVIeDWHLJE+dgbtGfH4a7N5dY/yfaf0/i8G45dV5ay
 7X433Nd8Z5B70nXQJobnCI2QEhDASbhCTimngTgBlZUdLzAAEOCbk0cQSnfu1ZbUlW4f
 LfZFAL+GZkrjz+G3hdTzFHqOyMRfwSzQAGcQs5PnW/zvtikSlJKQ6itwSGj0p/Ov/Z0K
 w5HQ==
X-Gm-Message-State: APuU4Z9vXqQ74+ythFTpDrKOIDX60147RegjprPnZjd+aIhseb9SWenX
 8zF3ulG0o7+iBx4axo3SA5dfsgaQlC/MmjgEvnLLYknlDf2ENVBuF2zatiFx0m7RYG6V47ZUsAu
 vKT0kbw==
X-Gm-Gg: AZFdTZeCvJEjvMAbmmQsVEism2JtQjoCTMeotB1xBFfrbTBfgPxVGufHQXuU16dvb9x
 Bjr+xYLxpaG5nj3nNRpyVCe/rvkMusRaL+DrrSIQ1uTYSC7w9xsaokEgDHiNERDhe14YEUfg0Z4
 OgMqJHgFFCCUbpJrSc1/MqEBPwFQsFRb0Jy64NRrdynfBP6Tq42sxqJ1ckjwdguFZxHCigfSzdN
 yu9BXg5XGmF5v+viuc+D4+Umj6i5DVUD2xSibA0tKJokiNrvgjjvkBAJlN4P2Lf/i7eAkHIMJnG
 dusbtihGqVyVUNTFnQIX1s+BlXJZ4D2eIySTevhcUukchPnQ15VK0bP0vle9CH5Gmsg6hz7on3v
 gMjHmNsn1zOuTQfMN57V82DRAVO1mUu7e9jYZr04SAlF7nI12BVizxyU7ZqCUjL0bwWAIFXNRou
 FWDY0L6WAJOHqpOkrkTMDOaYqD+bEo9h201zDzlaEEXA93MtJJUuJH5cDY/urlDfytGeMsr45+z
 Lu4AQ7NmnjfIIu2wc1c3NmvI/NFrvbzvtlSgpaCMtg1u4rt2ss/O0VdFtLbaWW8d08zyxDrOlrO
 Nzt7O5Pt5sOwHANWA4IGNatzqFKh6ZON/0cMs/knACTg3acZqg/K6MEJgeAA4Aa9zY4VdO/Xsju
 BV4oiMvZGxo0XSCk+ZSyBFCXXl3xAL3g9VsiX7PYmayIfWhvzcQ==
X-Received: by 2002:a05:6122:d07:b0:5c9:a60d:3276 with SMTP id
 71dfb90a1353d-5ee8aee5831mr24485662e0c.10.1796185997188; 
 Tue, 01 Dec 2026 20:33:17 -0800 (PST)
Received: from [192.168.0.100] (179097071152.provale.com.br. [179.97.71.152])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee8b59844csm37539753e0c.7.2026.12.01.20.33.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 20:33:16 -0800 (PST)
Message-ID: <3e301330-6b1a-4588-98f6-90d496d4f751@sieberarens.com>
Date: Wed, 2 Dec 2026 01:33:13 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH 1/2] ui/shader: add a program to copy GL_TEXTURE_EXTERNAL_OES
 textures
From: Andre <andre@sieberarens.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Ake Rehnman <ake.rehnman@gmail.com>
References: <a99c1996-0db2-4afa-8956-32d5c92bf001@sieberarens.com>
Content-Language: pt-BR
In-Reply-To: <a99c1996-0db2-4afa-8956-32d5c92bf001@sieberarens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2b;
 envelope-from=andre@meyerpflug.com.br; helo=mail-vk1-xa2b.google.com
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

Some EGL implementations can only bind certain dma-bufs to
GL_TEXTURE_EXTERNAL_OES.  The display code works with GL_TEXTURE_2D
textures, so such a dma-buf has to be copied into a regular texture
first, which needs a shader sampling a samplerExternalOES.

Add texture-blit-oes.{vert,frag} and
qemu_gl_create_texture_blit_oes_program().  The vertex shader derives
the triangle strip from gl_VertexID, so the caller only needs to bind a
vertex array object, not a vertex buffer.  The copy is row for row (no
flip).

GL_OES_EGL_image_external_essl3 is a GLES extension.  The NVIDIA
proprietary driver, which is the implementation that needs this, does
not list it in desktop GL contexts but compiles ESSL shaders using it
(and GL_TEXTURE_EXTERNAL_OES works), so the extension is only checked
for in GLES contexts and the shader compiler decides on desktop GL.

Signed-off-by: Andre Sieber Arens <andre@sieberarens.com>
---
 include/ui/shader.h             |  1 +
 ui/shader.c                     | 24 ++++++++++++++++++++++++
 ui/shader/meson.build           |  2 ++
 ui/shader/texture-blit-oes.frag | 11 +++++++++++
 ui/shader/texture-blit-oes.vert | 11 +++++++++++
 5 files changed, 49 insertions(+)
 create mode 100644 ui/shader/texture-blit-oes.frag
 create mode 100644 ui/shader/texture-blit-oes.vert

diff --git a/include/ui/shader.h b/include/ui/shader.h
index e822132..bff35ea 100644
--- a/include/ui/shader.h
+++ b/include/ui/shader.h
@@ -4,6 +4,7 @@
 typedef struct QemuGLShader QemuGLShader;
 
 void qemu_gl_run_texture_blit(QemuGLShader *gls, bool flip);
+uint32_t qemu_gl_create_texture_blit_oes_program(void);
 
 QemuGLShader *qemu_gl_init_shader(void);
 void qemu_gl_fini_shader(QemuGLShader *gls);
diff --git a/ui/shader.c b/ui/shader.c
index 76ee4c3..842778e 100644
--- a/ui/shader.c
+++ b/ui/shader.c
@@ -31,6 +31,8 @@
 #include "ui/shader/texture-blit-vert.h"
 #include "ui/shader/texture-blit-flip-vert.h"
 #include "ui/shader/texture-blit-frag.h"
+#include "ui/shader/texture-blit-oes-vert.h"
+#include "ui/shader/texture-blit-oes-frag.h"
 
 struct QemuGLShader {
     GLint texture_blit_prog;
@@ -148,6 +150,28 @@ end:
     return program;
 }
 
+/*
+ * Program which copies the GL_TEXTURE_EXTERNAL_OES texture bound to texture
+ * unit 0 row by row (no flip) into the current framebuffer.  It has no
+ * vertex attributes: bind any vertex array object and draw a 4 vertex
+ * GL_TRIANGLE_STRIP.  Returns 0 if the program cannot be built.
+ */
+uint32_t qemu_gl_create_texture_blit_oes_program(void)
+{
+    /*
+     * GL_OES_EGL_image_external_essl3 is a GLES extension.  Desktop GL
+     * implementations which import external-only dma-bufs (NVIDIA) accept
+     * it in ESSL shaders without listing it, so leave the decision to the
+     * shader compiler there.
+     */
+    if (!epoxy_is_desktop_gl() &&
+        !epoxy_has_gl_extension("GL_OES_EGL_image_external_essl3")) {
+        return 0;
+    }
+    return qemu_gl_create_compile_link_program(texture_blit_oes_vert_src,
+                                               texture_blit_oes_frag_src);
+}
+
 /* ---------------------------------------------------------------------- */
 
 QemuGLShader *qemu_gl_init_shader(void)
diff --git a/ui/shader/meson.build b/ui/shader/meson.build
index 3137e65..ca3b425 100644
--- a/ui/shader/meson.build
+++ b/ui/shader/meson.build
@@ -2,6 +2,8 @@ shaders = [
   ['texture-blit', 'frag'],
   ['texture-blit', 'vert'],
   ['texture-blit-flip', 'vert'],
+  ['texture-blit-oes', 'frag'],
+  ['texture-blit-oes', 'vert'],
 ]
 
 foreach e : shaders
diff --git a/ui/shader/texture-blit-oes.frag b/ui/shader/texture-blit-oes.frag
new file mode 100644
index 0000000..5d1287e
--- /dev/null
+++ b/ui/shader/texture-blit-oes.frag
@@ -0,0 +1,11 @@
+#version 300 es
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#extension GL_OES_EGL_image_external_essl3 : require
+
+uniform mediump samplerExternalOES image;
+in  mediump vec2 ex_tex_coord;
+out mediump vec4 out_frag_color;
+
+void main(void) {
+     out_frag_color = texture(image, ex_tex_coord);
+}
diff --git a/ui/shader/texture-blit-oes.vert b/ui/shader/texture-blit-oes.vert
new file mode 100644
index 0000000..41af734
--- /dev/null
+++ b/ui/shader/texture-blit-oes.vert
@@ -0,0 +1,11 @@
+#version 300 es
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+out vec2 ex_tex_coord;
+
+void main(void) {
+    /* triangle strip covering the viewport, no vertex buffer needed */
+    vec2 pos = vec2(float(gl_VertexID & 1), float(gl_VertexID >> 1));
+    gl_Position = vec4(pos * 2.0 - 1.0, 0.0, 1.0);
+    ex_tex_coord = pos;
+}
-- 
2.56.0.windows.1


