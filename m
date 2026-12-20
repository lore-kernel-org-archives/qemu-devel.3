Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C242A606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+yt1amG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfI4R-0002Kc-Ab; Sun, 20 Dec 2026 09:39:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julietweesner@gmail.com>)
 id 1xfF29-0005CV-Fk
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 06:24:57 -0500
Received: from mail-pi2-x04.google.com ([2607:f8b0:4864:3a::4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <julietweesner@gmail.com>)
 id 1xfF27-0003bq-TJ
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 06:24:57 -0500
Received: by mail-pi2-x04.google.com with SMTP id
 41be03b00d2f7-ce3344567d6so1713822a12.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 03:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797765893; x=1798370693; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bJ/vxnt+gNzUaypo4F4gSpr5jSTKzKEGPUege8em14I=;
 b=p+yt1amGQZ9Bq5jt6pgMR7Qpu2UkD6i2gpdNtkPLGBVysRCIa5aY8LbKE5fgiNJ4Z6
 4TBdondbDEATM9e4gcnMb4rv21G4Qu0lxKD+HPMPbObok/rcQpucnyHaRKJWNGUd4a2W
 /vhechXxVfyFV98UvxeysE/g4UOz0vq+3wZMQdMEylScIYfu09Q6TzHeEsmlL5wdXn8g
 r5WD7TnQKRXblLkAw3yzXhjdqvFvNmqN75LEsZgtHmxVobLSlyAOTDMbgm5aHIZ2Bx2m
 44kexZe+M2VMZcKf0932bcvflyZS63wC1/YmVCjjSszVsp03cRv0Ip5PNY44uRX3/8Mh
 V9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797765893; x=1798370693;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bJ/vxnt+gNzUaypo4F4gSpr5jSTKzKEGPUege8em14I=;
 b=zckwMPctnzETaRutq5DOyyo6I9IeUmDHC2YJpETguFDeHQmqkHIcSZmJHi9Hquiio8
 PoraC1CNBX5UNosNs20urx75zpovYqmwSkQoMVzkzbJIq8rvKGGJRBO5P2kJ298xm+oG
 rAex1ycA6WSDpd5NXOuIxhz/915lgsUNcsDbM9DWG2yBiBcEH2Q9cSFxJ+45N8yRQnuW
 vDAhbv0OZqUiDNmMgUHyhsQyhIctt2Y1tmfpFYQ1KVqV7/LyfNCWNVH2kLGi1CNTbs2O
 RACSvZjzAcKsIkqQ5MOX9WdZ5xQOf5qUHZlH4ZTs/UJZclQk8xVMexHCu+j46gHrLZC4
 b9gQ==
X-Gm-Message-State: AB4q+uFQRCWOxGIm7P6uJ1UMSaeQ1Pf1FIZqNV8ve7S/gCWLZEIlwbiL
 eSo5ZQRDgL2P0ZLZ2M1rEtDKB9XnoozrSA0gn9zxBdO4NyBHbe3aV3vU4qOhXWvdZQ3x+WZ/
X-Gm-Gg: AZFdTZdr9Uqq8mmuh12813B2uJG2FLWouW8lJQDwQeqeAGAoLhKfUn8LRYSQ67dyhnx
 GPbSVdTnslBL9ncIjLeBoXUjeZFman0DqILfAJwKRacP/E+mhvy8maAxLeg7F+SyZdLqUU32Hde
 lU4+wBWFmuVYhOrkFoqwwU2p4fZrQ9X/x5dbHn+AvtjUaW9+6sFnIezdaPH0ZC/X0+z1FYGx3NE
 qxnHmwxSEoL33TQVDKmjY+ajdpzqgTj8Xrm9qYrx1RWhfUGWoO7ei56T51ZUldpL/AxtTi7lM4Y
 bRSErd5matv5mTlO55QlxZ9xp9sRP2g8SD4OMIGCr8obDQZQGXebwA7JEj6pepVbDHNtqIbqjXj
 RFGmHt0EfGtuo/8W/l23ApRWcHiNrxGgztl1CFLhX2Ha7t1utwYqvrFIdwVj7VZ3M85PXU8Uzuu
 lPKAlIQnoPAPeI7o40/XzwipiUlgSsfEIyfMZ2/bcCrSsWgefxhGUI4sRUTgxkzWOItB/2GX9YJ
 W9LqPFtuNVqycZEkRX8jNkRjeyPKfKFND4Dz4M+aJ/xqdla5xY+gOk0n7S1/ug/oHd5dvWE6x/w
 rkgJp4k2sLooAV+ei469mQmxjdwO1J+189KwRU/A8eTAksc+aRSUlyKANlPlMQB1dgUAAT75L6k
 yPoxtjOZ7O3VLgEKuiYW+wf4ZYs0lTg==
X-Received: by 2002:a05:6a00:f0e:b0:8c7:eda4:ba4f with SMTP id
 d2e1a72fcca58-8f245da9036mr3179417b3a.2.1797765893385; 
 Sun, 20 Dec 2026 03:24:53 -0800 (PST)
Received: from corku26.jacob-rudd.ts.net
 ([2409:8a1e:9463:16f0:58fb:2f27:ff50:849])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm2995688b3a.35.2026.12.20.03.24.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 03:24:53 -0800 (PST)
From: hollykbuck <julietweesner@gmail.com>
X-Google-Original-From: hollykbuck
 <101749900+hollykbuck@users.noreply.github.com>
To: qemu-devel@nongnu.org
Cc: marcandre.lureau@redhat.com,
	Deleon Karen <julietweesner@gmail.com>
Subject: [PATCH] ui/sdl2: use drawable physical pixels for HiDPI OpenGL
 displays
Date: Sun, 20 Dec 2026 19:24:42 +0800
Message-ID: <20261220112442.566477-1-101749900+hollykbuck@users.noreply.github.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:3a::4;
 envelope-from=julietweesner@gmail.com; helo=mail-pi2-x04.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 20 Dec 2026 09:39:26 -0500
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

From: Deleon Karen <julietweesner@gmail.com>

Pass SDL_WINDOW_ALLOW_HIGHDPI when creating OpenGL SDL windows and use
SDL_GL_GetDrawableSize() instead of SDL_GetWindowSize() for the GL
viewport, scanout framebuffer, and resize/QemuUIInfo updates.

In sdl2_window_resize(), avoid resizing when the physical drawable size
already matches the guest surface, and convert physical surface sizes
back to logical window coordinates when the drawable/window scale differs.

This enables 1:1 physical pixel rendering on HiDPI displays (such as
Wayland with SDL_VIDEODRIVER=wayland) without upscaling blur.

Signed-off-by: Deleon Karen <julietweesner@gmail.com>
---
 ui/sdl2-gl.c |  4 ++--
 ui/sdl2.c    | 29 +++++++++++++++++++++++++----
 2 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/ui/sdl2-gl.c b/ui/sdl2-gl.c
index f41fc8bb96..e337d24af3 100644
--- a/ui/sdl2-gl.c
+++ b/ui/sdl2-gl.c
@@ -54,7 +54,7 @@ static void sdl2_gl_render_surface(struct sdl2_console *scon)
 
     SDL_GL_MakeCurrent(scon->real_window, scon->winctx);
 
-    SDL_GetWindowSize(scon->real_window, &ww, &wh);
+    SDL_GL_GetDrawableSize(scon->real_window, &ww, &wh);
     surface_gl_setup_viewport(scon->gls, scon->surface, ww, wh);
 
     surface_gl_render_texture(scon->gls, scon->surface);
@@ -247,7 +247,7 @@ void sdl2_gl_scanout_flush(DisplayChangeListener *dcl,
 
     SDL_GL_MakeCurrent(scon->real_window, scon->winctx);
 
-    SDL_GetWindowSize(scon->real_window, &ww, &wh);
+    SDL_GL_GetDrawableSize(scon->real_window, &ww, &wh);
     egl_fb_setup_default(&scon->win_fb, ww, wh, 0, 0);
     egl_fb_blit(&scon->win_fb, &scon->guest_fb, !scon->y0_top);
 
diff --git a/ui/sdl2.c b/ui/sdl2.c
index 1c97d23a47..116970da5b 100644
--- a/ui/sdl2.c
+++ b/ui/sdl2.c
@@ -99,7 +99,7 @@ void sdl2_window_create(struct sdl2_console *scon)
     }
 #ifdef CONFIG_OPENGL
     if (scon->opengl) {
-        flags |= SDL_WINDOW_OPENGL;
+        flags |= SDL_WINDOW_OPENGL | SDL_WINDOW_ALLOW_HIGHDPI;
     }
 #endif
 
@@ -154,13 +154,28 @@ void sdl2_window_destroy(struct sdl2_console *scon)
 
 void sdl2_window_resize(struct sdl2_console *scon)
 {
+    int sw = surface_width(scon->surface);
+    int sh = surface_height(scon->surface);
+
     if (!scon->real_window) {
         return;
     }
 
-    SDL_SetWindowSize(scon->real_window,
-                      surface_width(scon->surface),
-                      surface_height(scon->surface));
+    if (scon->opengl) {
+        int win_w, win_h, draw_w, draw_h;
+
+        SDL_GetWindowSize(scon->real_window, &win_w, &win_h);
+        SDL_GL_GetDrawableSize(scon->real_window, &draw_w, &draw_h);
+        if (draw_w == sw && draw_h == sh) {
+            return;
+        }
+        if (draw_w > 0 && win_w > 0 && draw_w != win_w) {
+            sw = (sw * win_w) / draw_w;
+            sh = (sh * win_h) / draw_h;
+        }
+    }
+
+    SDL_SetWindowSize(scon->real_window, sw, sh);
 }
 
 static void sdl2_redraw(struct sdl2_console *scon)
@@ -606,6 +621,12 @@ static void handle_windowevent(SDL_Event *ev)
                 .width = ev->window.data1,
                 .height = ev->window.data2,
             };
+            if (scon->opengl) {
+                int dw, dh;
+                SDL_GL_GetDrawableSize(scon->real_window, &dw, &dh);
+                info.width = dw;
+                info.height = dh;
+            }
             qemu_console_set_ui_info(scon->dcl.con, &info, true);
         }
         sdl2_redraw(scon);
-- 
2.53.0


