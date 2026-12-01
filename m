Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE97606A331
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u020n0bp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPiZ-0001H2-LN; Tue, 01 Dec 2026 10:24:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYPiY-0001Gr-KU
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:24:30 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYPiW-0003h3-I0
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:24:30 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so487693c88.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138667; x=1796743467; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=de+H7r/kXB7I3gRTYDInWfYBo0sXL2Sju0HKrqeq7H0=;
 b=u020n0bpu6Gmk2kIdO5HiaVFxlp4bPIVLLSYWZtm8QdvKd5roaiQN/vvnnxrnZwYxf
 FcEQoYorjFI1CiX48WcPuAwnkhX4P9GDC+M0mjJawv8GtSXdh0aEFtpa6z3iuo9PUDTl
 0M3R2xgAdnwqhFXRV/lb1Gc1ZRZccRPQS0tOspv60x6CAZnt8di2kzcwKCRp14dbmlHf
 3ZVfmVJNXMCjSixlmfT+ouaYTsg3219VZxBN3khQvAPz5fWFPs75chywW4rQXuidttKk
 Dk0MycA+HZeQqExFW8G5kZv4HnoiarhIpQ7SIz63XtGTnorg7fmEU6XjA8DcPxjjR8Ks
 OXRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138667; x=1796743467;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=de+H7r/kXB7I3gRTYDInWfYBo0sXL2Sju0HKrqeq7H0=;
 b=nRx5VbSkb9G7vEyiGRN6g0LC+ggEqtwyXLYo4xAf3iuD+C1rmbXxRX8k33dMgP0+y6
 3YthZzsN5XqUfYm68dS6LCWer9MP7RarlmbMN7IWiOckSiyTYJkhmwrIkzQt6k12vwyP
 EPUVYIiid49M0pSkEXmKZZj7nzv1BD6PaMt9PC94eaDMRn1T54oc/vN5PebLMoJDI480
 tFMPXuiDGMdHv51OOCUWrz0ITXN5f+fAW10c5VOcL2m5jqx03aa0+cyE+IOED7eHj+Ye
 a/k+binux37A1hdDjV9n84AHfYj3WxUjm0Ddewn4A0AzgmIAlPgkxwyz3zhSKAFqh0vx
 a31A==
X-Gm-Message-State: APuU4Z+J7QMSFQ1l/GEQK+h/uCuYqWHa0AqbBiLacl8B7FSRTewGE5+U
 fgZ3FL3g4OX8YAJ4SNzRyUXqOkshRirhObmuD1TdQMGUx7x5UBO7abZf5xL/0dxDQPI=
X-Gm-Gg: AZFdTZfN3AviwK1gAodWbX//uY/vv8vakMGOF+jlKSRAnVGeeBzqYy5OLm5TW0uPxM0
 bO384lcg4pH6V7aPxAR4a//ieK0uRYlzOU75NeT8/fMf62rhiF2kQx9I96vqFbLQsS9NJhrlBCn
 IAPwf5yasP5FoFPEvVbn2SHdSHMJ/NJ9UmGcwPuz75OwUEZgjjCoddTlylnR9Dgd8+Pbz4y76xO
 oXAr+5hkGEt/ijnI0fATTHJCJKsjON+y5aAkhHT6XsUw1SUVfteQCQUpOkylUSWjPqK0WkaNTE1
 R/ROca0E8ZWNdyCtYKRafn42AKmyCr9jiGs8ojgOm+Ft1UfvOv0pK6zqa63b+0dXKMZ9szbDBmx
 KNl7z+UiKoTVwI1ItzDChgg1BzRN5aOm3QaVsx1g4vi/ug9p/6FhWPlBW/hG1MUMS6+84NteGkf
 WfoNgpcYen3SIjnflAkt22duaUajVCc4GQXH4w/XNS5K8OOJpcf/c3mu8abZuxZk5FNhJalryVW
 WKQ8QCI6WZW1M880s7Tol6NI4wC02T72TILg6GC3BzRO5zrY5GzQTUmemxsm+gEkbJIakEFM8VT
 iHPEhvr5rD9eiMVmI+a0DkVR7fAP+IaxgMsI5uf+INpxNB4CrHNo53Jo9JCDlqgeaoc6NhA6v7l
 48w==
X-Received: by 2002:a05:7023:a41:b0:184:5f2e:aa52 with SMTP id
 a92af1059eb24-1b556894f1fmr38024677c88.16.1796138666784; 
 Tue, 01 Dec 2026 07:24:26 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm83501587c88.15.2026.12.01.07.24.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:24:26 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com
Subject: [PATCH 1/3] audio: introduce audio_be_cleanup() before QOM finalize
Date: Tue,  1 Dec 2026 10:23:46 -0500
Message-ID: <20261201152348.1108407-2-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201152348.1108407-1-daoen.zeng@gmail.com>
References: <20261201152348.1108407-1-daoen.zeng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1230;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dl1-x1230.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QOM invokes instance_finalize from subclass to parent. Calling
subclass methods such as fini_out() and fini_in() inside
AudioMixengBackend's finalize callback accesses already-finalized
subclass state.

Introduce AudioBackendClass::cleanup() and audio_be_cleanup(), and
call it on all audio backends in audio_cleanup() before
object_unparent(). This tears down hardware voices and capture
streams while subclass state is still valid, allowing capture
backends such as wavcapture to flush their headers on exit.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5047
Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
---
 audio/audio-be.c        |  16 ++++++
 audio/audio-mixeng-be.c | 105 +++++++++++++++++++++++++---------------
 audio/audio.c           |  19 +++++++-
 audio/audio_template.h  |  21 ++++++++
 include/qemu/audio.h    |   2 +
 5 files changed, 122 insertions(+), 41 deletions(-)

diff --git a/audio/audio-be.c b/audio/audio-be.c
index ee065fa496..635802063d 100644
--- a/audio/audio-be.c
+++ b/audio/audio-be.c
@@ -261,6 +261,22 @@ AudioBackend *audio_be_new(Audiodev *dev, Error **errp)
     return be;
 }
 
+void audio_be_cleanup(AudioBackend *be)
+{
+    AudioBackendClass *klass;
+
+    if (!be) {
+        return;
+    }
+
+    klass = AUDIO_BACKEND_GET_CLASS(be);
+    if (klass->cleanup) {
+        object_ref(OBJECT(be));
+        klass->cleanup(be);
+        object_unref(OBJECT(be));
+    }
+}
+
 static const TypeInfo audio_types[] = {
     {
         .name = TYPE_AUDIO_BACKEND,
diff --git a/audio/audio-mixeng-be.c b/audio/audio-mixeng-be.c
index 815d4fad2f..dd1e3659de 100644
--- a/audio/audio-mixeng-be.c
+++ b/audio/audio-mixeng-be.c
@@ -1425,12 +1425,14 @@ static void audio_mixeng_backend_set_volume_out(AudioBackend *be, SWVoiceOut *sw
                                                 Volume *vol);
 static void audio_mixeng_backend_set_volume_in(AudioBackend *be, SWVoiceIn *sw,
                                                Volume *vol);
+static void audio_mixeng_backend_cleanup(AudioBackend *abe);
 
 static void audio_mixeng_backend_class_init(ObjectClass *klass, const void *data)
 {
     AudioBackendClass *be = AUDIO_BACKEND_CLASS(klass);
 
     be->realize = audio_mixeng_backend_realize;
+    be->cleanup = audio_mixeng_backend_cleanup;
     be->get_id = audio_mixeng_backend_get_id;
     be->open_in = audio_mixeng_backend_open_in;
     be->open_out = audio_mixeng_backend_open_out;
@@ -1465,58 +1467,76 @@ static void audio_mixeng_backend_init(Object *obj)
     vmstate_register_any(NULL, &vmstate_audio, s);
 }
 
-static void audio_mixeng_backend_finalize(Object *obj)
+static void audio_mixeng_backend_free_resources(AudioMixengBackend *s)
 {
-    AudioMixengBackend *s = AUDIO_MIXENG_BACKEND(obj);
-    AudioMixengBackendClass *k = AUDIO_MIXENG_BACKEND_GET_CLASS(s);
-    HWVoiceOut *hwo, *hwon;
-    HWVoiceIn *hwi, *hwin;
+    CaptureVoiceOut *cap;
 
-    QLIST_FOREACH_SAFE(hwo, &s->hw_head_out, entries, hwon) {
-        SWVoiceCap *sc;
+    if (s->vmse) {
+        qemu_del_vm_change_state_handler(s->vmse);
+        s->vmse = NULL;
+    }
 
-        if (hwo->enabled && k->enable_out) {
-            k->enable_out(hwo, false);
-        }
-        k->fini_out(hwo);
+    if (s->ts) {
+        timer_free(s->ts);
+        s->ts = NULL;
+    }
+    s->timer_running = false;
 
-        for (sc = hwo->cap_head.lh_first; sc; sc = sc->entries.le_next) {
-            CaptureVoiceOut *cap = sc->cap;
-            struct capture_callback *cb;
+    g_clear_pointer(&s->run_timer, g_timer_destroy);
 
-            for (cb = cap->cb_head.lh_first; cb; cb = cb->entries.le_next) {
-                cb->ops.destroy (cb->opaque);
-            }
-        }
-        QLIST_REMOVE(hwo, entries);
+    while ((cap = QLIST_FIRST(&s->cap_head))) {
+        struct capture_callback *cb = QLIST_FIRST(&cap->cb_head);
+
+        audio_mixeng_backend_del_capture(AUDIO_BACKEND(s), cap, cb->opaque);
     }
 
-    QLIST_FOREACH_SAFE(hwi, &s->hw_head_in, entries, hwin) {
-        if (hwi->enabled && k->enable_in) {
-            k->enable_in(hwi, false);
+    vmstate_unregister(NULL, &vmstate_audio, s);
+}
+
+static void audio_mixeng_backend_cleanup(AudioBackend *abe)
+{
+    AudioMixengBackend *s = AUDIO_MIXENG_BACKEND(abe);
+    AudioMixengBackendClass *k = AUDIO_MIXENG_BACKEND_GET_CLASS(s);
+    HWVoiceOut *hwo;
+    HWVoiceIn *hwi;
+
+    QLIST_FOREACH(hwo, &s->hw_head_out, entries) {
+        if (hwo->enabled) {
+            hwo->enabled = false;
+            hwo->pending_disable = false;
+            if (k->enable_out) {
+                k->enable_out(hwo, false);
+            }
         }
-        k->fini_in(hwi);
-        QLIST_REMOVE(hwi, entries);
     }
 
-    if (s->dev) {
-        qapi_free_Audiodev(s->dev);
-        s->dev = NULL;
+    QLIST_FOREACH(hwi, &s->hw_head_in, entries) {
+        if (hwi->enabled) {
+            hwi->enabled = false;
+            if (k->enable_in) {
+                k->enable_in(hwi, false);
+            }
+        }
     }
 
-    if (s->ts) {
-        timer_free(s->ts);
-        s->ts = NULL;
-    }
+    audio_mixeng_backend_free_resources(s);
+    audio_mixeng_backend_cleanup_out(s);
+    audio_mixeng_backend_cleanup_in(s);
+}
 
-    g_clear_pointer(&s->run_timer, g_timer_destroy);
+static void audio_mixeng_backend_finalize(Object *obj)
+{
+    AudioMixengBackend *s = AUDIO_MIXENG_BACKEND(obj);
 
-    if (s->vmse) {
-        qemu_del_vm_change_state_handler(s->vmse);
-        s->vmse = NULL;
-    }
+    /*
+     * Subclass finalize already ran before parent finalize; hardware voices
+     * must already be closed via audio_be_cleanup() before unparenting.
+     */
+    g_assert(QLIST_EMPTY(&s->hw_head_out));
+    g_assert(QLIST_EMPTY(&s->hw_head_in));
 
-    vmstate_unregister(NULL, &vmstate_audio, s);
+    audio_mixeng_backend_free_resources(s);
+    g_clear_pointer(&s->dev, qapi_free_Audiodev);
 }
 
 static bool vmstate_audio_needed(void *opaque)
@@ -1553,6 +1573,11 @@ static CaptureVoiceOut *audio_mixeng_backend_add_capture(
         abort();
     }
 
+    /* Reject capture registration after backend cleanup has torn down s->ts. */
+    if (!s->ts) {
+        return NULL;
+    }
+
     if (!audio_get_pdo_out(s->dev)->mixing_engine) {
         error_report("audio: Can't capture with mixeng disabled");
         return NULL;
@@ -1620,9 +1645,9 @@ static void audio_mixeng_backend_del_capture(
 
     for (cb = cap->cb_head.lh_first; cb; cb = cb->entries.le_next) {
         if (cb->opaque == cb_opaque) {
-            cb->ops.destroy (cb_opaque);
-            QLIST_REMOVE (cb, entries);
-            g_free (cb);
+            QLIST_REMOVE(cb, entries);
+            cb->ops.destroy(cb_opaque);
+            g_free(cb);
 
             if (!cap->cb_head.lh_first) {
                 SWVoiceOut *sw = cap->hw.sw_head.lh_first, *sw1;
diff --git a/audio/audio.c b/audio/audio.c
index 6f10ee470e..11ddeaa53d 100644
--- a/audio/audio.c
+++ b/audio/audio.c
@@ -55,11 +55,28 @@ static Object *get_audiodevs_root(void)
     return object_get_container("audiodevs");
 }
 
+static int audio_cleanup_backend(Object *child, void *opaque)
+{
+    AudioBackend *be = (AudioBackend *)object_dynamic_cast(child,
+                                                          TYPE_AUDIO_BACKEND);
+
+    if (be) {
+        audio_be_cleanup(be);
+    }
+    return 0;
+}
+
 void audio_cleanup(void)
 {
+    Object *root;
+
     default_audio_be = NULL;
 
-    object_unparent(get_audiodevs_root());
+    root = object_resolve_path_component(object_get_root(), "audiodevs");
+    if (root) {
+        object_child_foreach(root, audio_cleanup_backend, NULL);
+        object_unparent(root);
+    }
 }
 
 void audio_create_default_audiodevs(void)
diff --git a/audio/audio_template.h b/audio/audio_template.h
index 398a727373..eca5702fa2 100644
--- a/audio/audio_template.h
+++ b/audio/audio_template.h
@@ -498,6 +498,10 @@ static SW *glue(audio_mixeng_backend_open_, TYPE) (
     AudiodevPerDirectionOptions *pdo;
 
     k = AUDIO_MIXENG_BACKEND_GET_CLASS(s);
+    /* Reject opening voices after backend cleanup has torn down s->ts. */
+    if (!s->ts) {
+        return NULL;
+    }
     pdo = glue(audio_get_pdo_, TYPE)(s->dev);
 
 #ifdef DAC
@@ -567,6 +571,23 @@ static bool glue(audio_mixeng_backend_is_active_, TYPE)(AudioBackend *be, SW *sw
     return sw ? sw->active : 0;
 }
 
+static void glue(audio_mixeng_backend_cleanup_, TYPE)(AudioMixengBackend *s)
+{
+    HW *hw, *hwn;
+
+    QLIST_FOREACH_SAFE(hw, &s->glue(hw_head_, TYPE), entries, hwn) {
+        if (QLIST_EMPTY(&hw->sw_head)) {
+            glue(audio_pcm_hw_gc_, TYPE)(&hw);
+        } else {
+            SW *sw, *swn;
+
+            QLIST_FOREACH_SAFE(sw, &hw->sw_head, entries, swn) {
+                glue(audio_close_, TYPE)(sw);
+            }
+        }
+    }
+}
+
 #undef TYPE
 #undef HW
 #undef SW
diff --git a/include/qemu/audio.h b/include/qemu/audio.h
index cff8a334f3..c7fae59305 100644
--- a/include/qemu/audio.h
+++ b/include/qemu/audio.h
@@ -71,6 +71,7 @@ typedef struct AudioBackendClass {
     ObjectClass parent_class;
 
     bool (*realize)(AudioBackend *be, Audiodev *dev, Error **errp);
+    void (*cleanup)(AudioBackend *be);
     const char *(*get_id)(AudioBackend *be);
     SWVoiceOut *(*open_out)(AudioBackend *be,
                             SWVoiceOut *sw,
@@ -112,6 +113,7 @@ typedef struct AudioBackendClass {
 bool audio_be_check(AudioBackend **be, Error **errp);
 
 AudioBackend *audio_be_new(Audiodev *dev, Error **errp);
+void audio_be_cleanup(AudioBackend *be);
 
 SWVoiceOut *audio_be_open_out(
     AudioBackend *be,
-- 
2.47.3


