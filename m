Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E33606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3GMY4la
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkf6-0001Wg-Kn; Wed, 02 Dec 2026 08:46:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYkeL-0001LN-W5
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:45:40 -0500
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYkeJ-0005jm-SQ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:45:33 -0500
Received: by mail-dl1-x1233.google.com with SMTP id
 a92af1059eb24-1b5adf7eacdso2384254c88.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 05:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796219130; x=1796823930; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ozOCFPJIOO14z10LdP2kwAlf9Q5XWJldg3aDuEdz9T8=;
 b=j3GMY4laNYcjyae6SKy+HQ9rTs95EUR4kjj4aMTvd1sVPrJ21gbXhVqX4Xz/1nHJIY
 0M64al8kX7G5jcC5Ty2mDgwW+41/9dt2nCWvzVwk6gg0mqye2WVG+9cDGarRzX1VLcBm
 PxPOFJ97SoMnF3ancI/R1UTLKuOYpVKuyGDDB3EMP7BIREWFgC+wSBJh7jx4/ilck7tw
 0/f+y2fFCZ6H1leNR+mFhztLRADZIC7MJTc5RwZL2uhPRzyDujfXgVwcbb30mJCSJDwe
 HeYnvdOjIaRuAPoMeqqBXZ5XDILZMtKbZc/C4qUpqh3FSu2Qywjxh/U+EgmRxr22hFXk
 +lGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219130; x=1796823930;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ozOCFPJIOO14z10LdP2kwAlf9Q5XWJldg3aDuEdz9T8=;
 b=o0FKCaG8yNX1S6eUpF4K8Yqhj/ItnQ+Z1OIYvRfUC/4gCvswNkSuS9RHBLGY+8KkEy
 HvaJcHokoqUVljEVX+48wAnWgiXbXTPw28LhS+TbbWaSVyFk9I1RyFFt66Mx9p3iM4Ip
 /s23i3Vm2d297H1J6z1YnecrUespkY+4s9R8ms/YRAyT+7FBxF2MAcQvRPCIca1tRiBe
 OXAKCDCIyBLz6SILjUeJ9w66T0VJVJae8drkq6Q62l+WBaRxcaplwvuk6gbdkM07DeEg
 +Qyb5egm/phskHek6XvQkQQNJ4xiNPKF0moGSxt4M235Vyrc/QZ5X1C1BK6XnDTotdpt
 mimw==
X-Gm-Message-State: APuU4Z+3sUP5sUDZw56qDphCCRuiDc1didYlcTexU5Wh0w2ea8vIfOsb
 MregoXKZEixG9J3qnklng8QoKK0MHuHL0EcmgcUWUUPAAqAqMqepCcVO+EiA3BC5Czd6zg==
X-Gm-Gg: AZFdTZc0t1wd6qYh8WFy72Bkp6gJpxZnBtNQR4eDiwFIzeIKVU8RGgm6FkbzdOcqJM2
 WJlzVUirf72lCeP1enRDx6yam4toD8jdEgHsgSJyh/vlxWxV89ncF3Eo+hI22A+swcEFtuQdxdJ
 f4ln7pRmidnbLBWso0aYkimzso/JqqExzEnPeQqdIjPcwXPHL1Ant984acx51+sEpanQTBpNVgh
 xammlp4V1AUwrv0CKFns2gH2ciTwIgd+cnD6Cf45/Yf07SxpUeuqKosXugica2sZnUGJZ3tVrLo
 A+KPcz9JvHkizXTkddtjt7+HTI70wXYleFFGpKosvCfK9my5CRAFBsg4hnKB6za2AG2zByNz0X5
 eR+qV5QoiOVT+Fgdpv93lx2FsltQnHDcbsGZ9jywc0CTPJoU1UBGXfGHn3p9icLuyAEId61wFhf
 PyiPGDZM6jX550GvU6MRnLN7WF1yguBevrY998/Q4+DjspHjr9Wzuw6nA5qszOqDMcLuRB5qS8K
 vA/35q8yeYVBv8M36PNuiwmJPzPeSKdU5sfINkY6Ar4n73+fuu4PPeLGuCYBkWZRqnKGo8yjNp+
 vgnD3HBZCve4iozuEJw7U/J12XmXQ+dh6enPZYxigPewlMQWRjh0AJrf+M1uMWwGheHPr+SrRb4
 lDw==
X-Received: by 2002:a05:7022:4398:b0:1b2:610b:878 with SMTP id
 a92af1059eb24-1b556877921mr53915005c88.6.1796219129744; 
 Wed, 02 Dec 2026 05:45:29 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5566c3052sm92145389c88.1.2026.12.02.05.45.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:45:29 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com, daoen.zeng@gmail.com
Subject: [PATCH v3 1/2] audio: clean up audio backends on exit
Date: Wed,  2 Dec 2026 08:44:45 -0500
Message-ID: <20261202134446.2060496-2-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202134446.2060496-1-daoen.zeng@gmail.com>
References: <20261202134446.2060496-1-daoen.zeng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1233;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dl1-x1233.google.com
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

A device can keep a reference to its audio backend (e.g. through its
audiodev property), and an open voice keeps a reference to the backend
too.  For that reason audio_cleanup() cannot rely on object_unparent()
to run the backend's instance_finalize() before the process exits: the
backend may outlive the audio subsystem and never finalize.  This is
what leaves a WAV output file with an unfinalized header on a normal
QEMU exit.

Add an optional AudioBackendClass::cleanup() method and
audio_be_cleanup() to dispatch it.  In audio_cleanup(), walk the direct
children of /audiodevs and clean up each backend before calling
object_unparent(), so backends can finalize buffered data while their
subclass state is still valid.

Implement the method for the WAV backend: wav_flush_out() rewrites the
RIFF and data chunk sizes from the bytes written so far, then restores
the file position so later writes keep appending.  wav_fini_out()
reuses it before closing the file.  The flush only updates the file
header; it does not close the stream or tear down voices.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5047
Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
---
 audio/audio-be.c     |  9 ++++++++
 audio/audio.c        | 17 ++++++++++++++-
 audio/wavaudio.c     | 51 ++++++++++++++++++++++++++++++++++++++------
 include/qemu/audio.h |  3 +++
 4 files changed, 72 insertions(+), 8 deletions(-)

diff --git a/audio/audio-be.c b/audio/audio-be.c
index ee065fa496..3f43f5c094 100644
--- a/audio/audio-be.c
+++ b/audio/audio-be.c
@@ -261,6 +261,15 @@ AudioBackend *audio_be_new(Audiodev *dev, Error **errp)
     return be;
 }
 
+void audio_be_cleanup(AudioBackend *be)
+{
+    AudioBackendClass *klass = AUDIO_BACKEND_GET_CLASS(be);
+
+    if (klass->cleanup) {
+        klass->cleanup(be);
+    }
+}
+
 static const TypeInfo audio_types[] = {
     {
         .name = TYPE_AUDIO_BACKEND,
diff --git a/audio/audio.c b/audio/audio.c
index 6f10ee470e..56f9e1c513 100644
--- a/audio/audio.c
+++ b/audio/audio.c
@@ -55,11 +55,26 @@ static Object *get_audiodevs_root(void)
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
+    Object *root = get_audiodevs_root();
+
     default_audio_be = NULL;
 
-    object_unparent(get_audiodevs_root());
+    /* FIXME: Workaround for devices not being unrealized properly on exit. */
+    object_child_foreach(root, audio_cleanup_backend, NULL);
+    object_unparent(root);
 }
 
 void audio_create_default_audiodevs(void)
diff --git a/audio/wavaudio.c b/audio/wavaudio.c
index d247dd3ffe..0dd3801c1b 100644
--- a/audio/wavaudio.c
+++ b/audio/wavaudio.c
@@ -136,39 +136,64 @@ static int wav_init_out(HWVoiceOut *hw, struct audsettings *as)
     return 0;
 }
 
-static void wav_fini_out (HWVoiceOut *hw)
+static void wav_flush_out(HWVoiceOut *hw)
 {
     WAVVoiceOut *wav = (WAVVoiceOut *) hw;
     uint8_t rlen[4];
     uint8_t dlen[4];
     uint32_t datalen = wav->total_samples * hw->info.bytes_per_frame;
     uint32_t rifflen = datalen + 36;
+    fpos_t pos;
 
     if (!wav->f) {
         return;
     }
 
+    if (fgetpos(wav->f, &pos)) {
+        error_report("wav: fgetpos failed: %s", strerror(errno));
+        return;
+    }
+
     le_store (rlen, rifflen, 4);
     le_store (dlen, datalen, 4);
 
     if (fseek (wav->f, 4, SEEK_SET)) {
         error_report("wav: fseek to rlen failed: %s", strerror(errno));
-        goto doclose;
+        goto restore;
     }
     if (fwrite (rlen, 4, 1, wav->f) != 1) {
         error_report("wav: failed to write rlen: %s", strerror(errno));
-        goto doclose;
+        goto restore;
     }
-    if (fseek (wav->f, 32, SEEK_CUR)) {
+    if (fseek(wav->f, 40, SEEK_SET)) {
         error_report("wav: fseek to dlen failed: %s", strerror(errno));
-        goto doclose;
+        goto restore;
     }
     if (fwrite (dlen, 4, 1, wav->f) != 1) {
         error_report("wav: failed to write dlen: %s", strerror(errno));
-        goto doclose;
+        goto restore;
+    }
+    if (fflush(wav->f)) {
+        error_report("wav: failed to flush header: %s", strerror(errno));
+    }
+
+ restore:
+    if (fsetpos(wav->f, &pos)) {
+        error_report("wav: failed to restore file position: %s",
+                     strerror(errno));
+    }
+}
+
+static void wav_fini_out(HWVoiceOut *hw)
+{
+    WAVVoiceOut *wav = (WAVVoiceOut *) hw;
+
+    if (!wav->f) {
+        return;
     }
 
- doclose:
+    wav_flush_out(hw);
+
     if (fclose (wav->f))  {
         error_report("wav: fclose failed: %s", strerror(errno));
     }
@@ -184,10 +209,22 @@ static void wav_enable_out(HWVoiceOut *hw, bool enable)
     }
 }
 
+static void wav_cleanup(AudioBackend *be)
+{
+    AudioMixengBackend *s = AUDIO_MIXENG_BACKEND(be);
+    HWVoiceOut *hw;
+
+    QLIST_FOREACH(hw, &s->hw_head_out, entries) {
+        wav_flush_out(hw);
+    }
+}
+
 static void audio_wav_class_init(ObjectClass *klass, const void *data)
 {
+    AudioBackendClass *be = AUDIO_BACKEND_CLASS(klass);
     AudioMixengBackendClass *k = AUDIO_MIXENG_BACKEND_CLASS(klass);
 
+    be->cleanup = wav_cleanup;
     k->max_voices_out = 1;
     k->max_voices_in = 0;
     k->voice_size_out = sizeof(WAVVoiceOut);
diff --git a/include/qemu/audio.h b/include/qemu/audio.h
index cff8a334f3..15670c1c40 100644
--- a/include/qemu/audio.h
+++ b/include/qemu/audio.h
@@ -71,6 +71,8 @@ typedef struct AudioBackendClass {
     ObjectClass parent_class;
 
     bool (*realize)(AudioBackend *be, Audiodev *dev, Error **errp);
+    /* Called before object_unparent() and must not close voices or streams. */
+    void (*cleanup)(AudioBackend *be);
     const char *(*get_id)(AudioBackend *be);
     SWVoiceOut *(*open_out)(AudioBackend *be,
                             SWVoiceOut *sw,
@@ -112,6 +114,7 @@ typedef struct AudioBackendClass {
 bool audio_be_check(AudioBackend **be, Error **errp);
 
 AudioBackend *audio_be_new(Audiodev *dev, Error **errp);
+void audio_be_cleanup(AudioBackend *be);
 
 SWVoiceOut *audio_be_open_out(
     AudioBackend *be,
-- 
2.47.3


