Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8926606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ra1UHJf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgUp-0001gz-Vq; Wed, 02 Dec 2026 04:19:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYgUj-0001gR-Cz
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:19:22 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYgUh-0003uL-FF
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:19:21 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-385c497bf94so1490007eec.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203157; x=1796807957; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RluLmUSXbwqtykUzvAP7d0DElkI50cV8Dt38rCSFcz4=;
 b=0ra1UHJfqNMibVPRnJep3X+8Lchmj9/tSabMS3074twRY6NGMacIN60n+g70Qe45a7
 3k+Z8ItAAgRXGIVwqwlUcKELgFSNEOwiaKZ/mxh1HOnjqLG8RKdK/EQ/dUZgR4vlqBDV
 b563jv84h6tWh+bLGlGbG7Ki0zTZXNoazouSOUjcjSR1Sf9vcYPrPPKCQogI1q0zbazA
 a8A3U+b1GNeMSKYRWBYoRDFOI2S6RCyRR7ePiBXXqOdyhJVQbEjlfVSGcuju9fuHoV/Q
 g/Q8TxQ82WmSXpK6Duw+mbY4savVeNM4WxNkpqts4TG3VcnxsgUzOay7C+1XXt2fWJjK
 CDsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203157; x=1796807957;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RluLmUSXbwqtykUzvAP7d0DElkI50cV8Dt38rCSFcz4=;
 b=U9hZdVzP6gT5gcaeUqmvi1TkFbBPJnwmuhcbdkujxTT7EMBgm87N3bntp0p0j8FuKZ
 4RNPGCUa7vWs46gJG8fTEwb4huX49E2DkxP9HvOk3JpBHb6Irj0QFeIFzXwWIB3uBbEI
 N3bvtZ2D5G0qMb9ymDEU+/RnVl+i3zGFQGqPScirbbyl3zz/lk8p5ozq3JqDi6Nmi2mu
 i6Cg2cdfjmDbDEmHTj8eg1LIvGP6P6ApD+FwrLlXCVXMowARLtCos90Fazx+Y1kqPYKD
 GR/puY1zKs8l8R68kBNKNjD6FxCNslTG4pYix7a+MpHBKHqGcbry1wtDXyLXQdP0ghQl
 hz9A==
X-Gm-Message-State: APuU4Z8ouKAYrl06gLnVL+D3O0Pl/RfX4/lvreSzlE/cty2wwID0Ofe8
 GebrsWrSw2wODJiJDFepffG9r3MiaLASrDK5bsMx6NaO/tqBMk7mgaWQJWVk29IwkSHvOA==
X-Gm-Gg: AZFdTZfEjvEVyOhkWI8waUSyO5ayKwHJ7L9PyYcG3VguysZ5PaP7OLCU40eB7tQxnwK
 koZV1P7Goep9tOFwpzTDQxvKw9+WAzFFYu7pVExOqDKTrAGptLF6WwM72XR1j6ybXIsRsVmF6YF
 s3/FA4jp4T8Ng4ZHKEeRrfKZglpCZkTb0cDgy2TZiAIIWSnc+TIxe/+J3fbKPQA8GQj14beW66+
 2hx2nlPf8JaZJUwQBn9WETUNUoGlEUofRVGYP1KNS5dsYH5zUEFuV9SZ12+m7jJ3Z+ErgtgrxGz
 YUkRq+5tzanwzmXKv3ua4vOhj6Wsx10ePWKN8FWLuixYrxbydyqZW+Ncs6fYKeWsDxInaJPfTF2
 WMiBMq2PzsEcy9IoGJg8hYzTc0rHYFc4/TzLOVqkV6RYiWtt2TKy90AcSxei7OZb3a7Gw4T+MNy
 BoqnLjNdj7r35+g1neBzrbwPzzcwmxaiTwJGA1cio76SnK22bvB2oyx2Y3sRJy60cx6IuPEamgb
 iUjpcvFMjdC68ca7Mqy5G0dhOL6crUlb7xC+jhpaPjTlrqGTiLb1M7sBD+7n0LaQwyS7AxGA1yQ
 tB14Jvo3wM40ZpzTAKWG9RGoGeeI/Hz4dJK0VMvYYPMjCUdhRDly4Gn9uksd8o4h3wkmaHdX58v
 lMQcE5QnM4uP7BTRTkEiu51I=
X-Received: by 2002:a05:7300:8188:b0:382:61d0:f375 with SMTP id
 5a478bee46e88-3856e63b050mr56626177eec.7.1796203156979; 
 Wed, 02 Dec 2026 01:19:16 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386aa203267sm78055110eec.0.2026.12.02.01.19.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:16 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com, daoen.zeng@gmail.com
Subject: [PATCH v2 1/2] audio: flush audio backends on exit
Date: Wed,  2 Dec 2026 04:18:41 -0500
Message-ID: <20261202091842.1469600-2-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202091842.1469600-1-daoen.zeng@gmail.com>
References: <20261202091842.1469600-1-daoen.zeng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dy1-x132c.google.com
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

Add an optional AudioBackendClass::flush() method and
audio_be_flush() to dispatch it.  In audio_cleanup(), walk the direct
children of /audiodevs and flush each backend before calling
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
 audio/audio.c        | 16 +++++++++++++-
 audio/wavaudio.c     | 51 ++++++++++++++++++++++++++++++++++++++------
 include/qemu/audio.h |  2 ++
 4 files changed, 70 insertions(+), 8 deletions(-)

diff --git a/audio/audio-be.c b/audio/audio-be.c
index ee065fa496..f0315e5c8e 100644
--- a/audio/audio-be.c
+++ b/audio/audio-be.c
@@ -261,6 +261,15 @@ AudioBackend *audio_be_new(Audiodev *dev, Error **errp)
     return be;
 }
 
+void audio_be_flush(AudioBackend *be)
+{
+    AudioBackendClass *klass = AUDIO_BACKEND_GET_CLASS(be);
+
+    if (klass->flush) {
+        klass->flush(be);
+    }
+}
+
 static const TypeInfo audio_types[] = {
     {
         .name = TYPE_AUDIO_BACKEND,
diff --git a/audio/audio.c b/audio/audio.c
index 6f10ee470e..32e73360e9 100644
--- a/audio/audio.c
+++ b/audio/audio.c
@@ -55,11 +55,25 @@ static Object *get_audiodevs_root(void)
     return object_get_container("audiodevs");
 }
 
+static int audio_flush_backend(Object *child, void *opaque)
+{
+    AudioBackend *be = (AudioBackend *)object_dynamic_cast(child,
+                                                          TYPE_AUDIO_BACKEND);
+
+    if (be) {
+        audio_be_flush(be);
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
+    object_child_foreach(root, audio_flush_backend, NULL);
+    object_unparent(root);
 }
 
 void audio_create_default_audiodevs(void)
diff --git a/audio/wavaudio.c b/audio/wavaudio.c
index d247dd3ffe..697244ca52 100644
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
 
+static void wav_flush(AudioBackend *be)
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
 
+    be->flush = wav_flush;
     k->max_voices_out = 1;
     k->max_voices_in = 0;
     k->voice_size_out = sizeof(WAVVoiceOut);
diff --git a/include/qemu/audio.h b/include/qemu/audio.h
index cff8a334f3..4e7e4e9fd8 100644
--- a/include/qemu/audio.h
+++ b/include/qemu/audio.h
@@ -71,6 +71,7 @@ typedef struct AudioBackendClass {
     ObjectClass parent_class;
 
     bool (*realize)(AudioBackend *be, Audiodev *dev, Error **errp);
+    void (*flush)(AudioBackend *be);
     const char *(*get_id)(AudioBackend *be);
     SWVoiceOut *(*open_out)(AudioBackend *be,
                             SWVoiceOut *sw,
@@ -112,6 +113,7 @@ typedef struct AudioBackendClass {
 bool audio_be_check(AudioBackend **be, Error **errp);
 
 AudioBackend *audio_be_new(Audiodev *dev, Error **errp);
+void audio_be_flush(AudioBackend *be);
 
 SWVoiceOut *audio_be_open_out(
     AudioBackend *be,
-- 
2.47.3


