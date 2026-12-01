Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F665606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AU7GXMHb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPie-0001Hs-S9; Tue, 01 Dec 2026 10:24:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYPid-0001Hg-MK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:24:35 -0500
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYPib-0003zj-VZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:24:35 -0500
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1b563e32936so7470831c88.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138672; x=1796743472; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HKsEqwI/yfcl5v/heKwSJGg/BwrKR5zbLvJb2njRnoo=;
 b=AU7GXMHblj9LOF86OTQWta6R10LOK7soOMutaWCfbMu73ghasHlP6kZxTHOc9siz3M
 EqK5nLyFJ1ymW6ld9FbQwCxggACBBkvZQWgTJeNdlO/sMNxUJ5SoaKeEf2AtQ7s8k/Z2
 cXd3EsLin2rSNjfWXw7cFh2sDaGxxqRndybYK7ecdqyMmFT6Iz+nuJhAb2YJu5mmb3nj
 6h4dG6rX456IrMhtea7KyXUbVAPUnqthEttgdTl8rkcSCIMAZ6ec5b7Ca4Std8upTccZ
 44HMB68V9OjPwBdrQBU3HligGC7rrfJV98uNXY4RXYc0jvdRkHqcmKM/NwLmVjqW6IzJ
 dZpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138672; x=1796743472;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HKsEqwI/yfcl5v/heKwSJGg/BwrKR5zbLvJb2njRnoo=;
 b=l9fdKMCDHg6q2Hkg/JuAlfGnNgtNBYXrIVaRQS32OF/rLsju6z3994sossB9e3Ur52
 NooO0e2rmK5PaJgKQAY+kT6roQCxi24B6le5VrJI8nDmkkHQk+z3/W15ug8OLp3V5+JD
 RA9udAaEpPndasMZ+eUKPrj0b1XUO7YCFtkMX3Ps9xgNykchB20T+CV29dFUJCORTLeB
 lScHSj4t+a/VuzLKPKdXOJyG+8qCFjQQKxpMdchWv6NnOEwa+rxnYY/RXbGbEbuS6tA/
 pGs8n5m+ZKgHonNVin9ECftO+D7LpDyOagxli8V/8lUH04MbagSXcxbktPoE95JxcuDY
 yr+A==
X-Gm-Message-State: APuU4Z+e1zpmGgSpcqmQk6EU3hbHov3LkltgEjImJ5CRCNWnxCdxzm+1
 to9V9iRFyMGX71PWAyba/Ls2/8MptrtNK7tYfSFhE3ysKG2W9OpRzoN7zASGz3PFmnk=
X-Gm-Gg: AZFdTZewNKoc6lcjs5dMOX2qPxCRtwPLmcYW1UHPfYEtcBfQ69Co4RCOEJJrCCBWviv
 t7v3DKELly9PgW6yw9LufpeeqieMN4yWvqKCSSKKSIsA9qJWfQ5/Ox8fdaBMkmQ+L5/h9IPYSkQ
 2GcJVE834bizuZjcLbXfkSchaIXVgALEcMlrM5KPU0O9VSpe7CPqt70/yAXB68sAHBbdPARm+Tn
 VL4M5LdDzpNPZni7loRduCZyNEYgvXL9TPIacfCloFT6/i/IBvYMq9rwNUD43+qo+qKbwlvgfU4
 jar2hafjkATPjMM/ybV82oFF7A67ZpLP04dLosbUajbM99TGV/Gym/ONv7VMQKfG6utonZVkYAp
 D84ca2XP38NDd5cTlPCm3l8lksO9KVw5sXKXWT6V/cvAP6lkcePSl/3hdAIDBTmgrAhrFC2kAms
 y/bAA2PI7qaXkpIv3IVwBWijoFUivIF4dPuvvJ1gls7Serr0FUhonoaCTAdgPJVfRP5uxd+FNp+
 x4Ag0jd7hq+0Z7SGZuyl3ZIMAyXjR+oWIA560wTyCZTFQQiSedaabw9syzg+Rld228ljAvOMEHT
 df+Qml/5UkhFAWFAkl2x06eMS8orI5PiiORjf8HtBX3pn+NLgNqJ699B1jccps0yZvxQWFAb6o7
 IOQ==
X-Received: by 2002:a05:7022:170d:b0:1b5:1c22:6fea with SMTP id
 a92af1059eb24-1b5566a60efmr32767896c88.0.1796138672344; 
 Tue, 01 Dec 2026 07:24:32 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm83501587c88.15.2026.12.01.07.24.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:24:31 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com
Subject: [PATCH 2/3] audio/wavcapture,
 ui/vnc: clear capture pointers on destroy
Date: Tue,  1 Dec 2026 10:23:47 -0500
Message-ID: <20261201152348.1108407-3-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201152348.1108407-1-daoen.zeng@gmail.com>
References: <20261201152348.1108407-1-daoen.zeng@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1229;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dl1-x1229.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an audio backend is cleaned up before frontend teardown,
capture destroy callbacks run early. Clear the stored capture and
backend pointers in wav_destroy() and audio_capture_destroy(), and
guard wav_capture_destroy() against a NULL capture handle to avoid
duplicate audio_be_del_capture() calls on exit.

Signed-off-by: Daoen Zeng <daoen.zeng@gmail.com>
---
 audio/wavcapture.c | 9 +++++++--
 ui/vnc.c           | 3 +++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/audio/wavcapture.c b/audio/wavcapture.c
index 67bac380ac..df748997ae 100644
--- a/audio/wavcapture.c
+++ b/audio/wavcapture.c
@@ -67,9 +67,12 @@ static void wav_destroy (void *opaque)
         if (fclose (wav->f)) {
             error_report("wav_destroy: fclose failed: %s", strerror(errno));
         }
+        wav->f = NULL;
     }
 
-    g_free (wav->path);
+    wav->cap = NULL;
+    wav->audio_be = NULL;
+    g_clear_pointer(&wav->path, g_free);
 }
 
 static void wav_capture(void *opaque, const void *buf, int size)
@@ -86,7 +89,9 @@ static void wav_capture_destroy (void *opaque)
 {
     WAVState *wav = opaque;
 
-    audio_be_del_capture(wav->audio_be, wav->cap, wav);
+    if (wav->cap) {
+        audio_be_del_capture(wav->audio_be, wav->cap, wav);
+    }
     g_free (wav);
 }
 
diff --git a/ui/vnc.c b/ui/vnc.c
index 10acb3e1e6..5c1114e66b 100644
--- a/ui/vnc.c
+++ b/ui/vnc.c
@@ -1244,6 +1244,9 @@ static void audio_capture_notify(void *opaque, audcnotification_e cmd)
 
 static void audio_capture_destroy(void *opaque)
 {
+    VncState *vs = opaque;
+
+    vs->audio_cap = NULL;
 }
 
 static void audio_capture(void *opaque, const void *buf, int size)
-- 
2.47.3


