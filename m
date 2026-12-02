Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFB8606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rTHjpzc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYh3j-0005qu-Cf; Wed, 02 Dec 2026 04:55:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3f-0005iu-1o
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:27 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3b-0005ah-7I
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:55:26 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so7798844b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205322; x=1796810122; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vw86ikr7B60k9xkJAgmr2HPUVwn08Ndm5iJ0sLczJxY=;
 b=0rTHjpzc3ml/cwhBgK4/yDMdApkY56+kotpTE/0hCK+ukvYXTdIzKm8TvnDZvxoawq
 GZgN/Vge3lMRn4ppiCL8MHrJlT+Jc6dVdrE9sCjCNyrpSKB/zGoXRP0+3PoJyWxAUn+C
 3d7mB7YvLeb6Db+ZtRWGDYXn4XIjwLwQ8YuVyRrJSHnBj5DdcE/gjEkm7vt6hJnMLKhl
 TqS7Gc499liZ0RXvc9+blhQUR00PNj6k+UWGi0yPkhB7GkULFbpyyergTkHmxGBO0b00
 SCxIjQ2pWwe+eLsWS+PLutAvVxfmNR/N9YivP7WonUJKflsdIrOFDm9s/xjTeiMzuDvb
 vflw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205322; x=1796810122;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vw86ikr7B60k9xkJAgmr2HPUVwn08Ndm5iJ0sLczJxY=;
 b=E1qU6S4HHLZ/wqJEKpqV4NR1JYl+j6OQtL5avvCtApeHSqzpaLV7wQExC5A1RIj0kw
 Iu2pUQ7G0iRDdbzIUM6LjqtEomtP0OKACnb5oSf+czdh47KqVqcfNqGotP5+w4n0pLgP
 Ak7O7gYC09Wxde66wT3NBzTfoGokXjwYjgzk7J2ReVub6UpjmukzdR/kqFarvK1NkxYh
 WWthbLAoO9jb4m8m1pgndTtUnpdEyXtFgEqiPWGkZDMwOJyx6o3J/ch8gdqQl86y6Bft
 aVfC8gxcc9wPDWUzCyJuclI5TrY/lsdtzRvEJ5fIa6uxNTO/u+Q3jwqzsOpWpz/Qpp/W
 BkEw==
X-Gm-Message-State: APuU4Z/IKnqxAQ63MAntAyM76HdHHM/kUeLWcXQpb0sK4x2NhnfMm3a+
 H/MjjULOb9n7S/WMQFaHc5tuUyiVYNrgEtoouPI+DdQ6C3UENv/VU8HG
X-Gm-Gg: AZFdTZcTRd7Fv2DQGtjJKySSJGMf9T5jqRJxmSKO99I/XMS3m/kIQCHYlwr0IJ3wHT7
 FScev3YHRQiXmUA6aO0CtI6ki1qDkSIsZPO+64gX+Hj9s1lYgCFDCie3kF7xMplf7SIg1wAL47l
 aYUW3uVwSxJB0jf/+3+eGUnEDPi0ZHIlbSzgY7DimBSoGCC+nflJkb2PYDsUR/cPrLaKmBKczg1
 HjHaQgeqxpxjK1Mp37S2o5lgQMSWLjs5ZjigIri0BQ6D2CEhXHPwm0rzsnq5A2cMTYVRUcxU4b1
 CBY/U78AR7on4n3WIjL2jTSBlQyzAj9NdeGw9i1wxZiPE6p5ruVOFqlI1usyfj3TpPlrT+9JiaW
 NortoIuF9YoTGplPwebFFjqoKgWpAuXXWbuNasSo97zoGkcLBK8/EhitCmaDMXZkBPQT2f9r0eM
 nc9mZ9QgrFJVRQGNd6JTSpjb/exlavAR7/khNn5dXxnVz3EaQ//46ljVugPMQbR02ks2G31reO2
 8kgvfNGHFqrkP/Vw1AW5AOe1q+pUhqziThv8R/Q+Y9ZLLYfm/f3z80GIChZaAFZ2T+eBgT9eTu6
 aGx49hVpxGAtoAtg+pXg/uAhJReIN8dWRS7wSFd4fKU8DT4Rjeq1hydNPA6t0IVT6AqFAd+i0lz
 sOE7rYiDFXvmE5EOUQbxzAzDGxC47Pc0=
X-Received: by 2002:a05:6a00:10d0:b0:8a0:1c79:b442 with SMTP id
 d2e1a72fcca58-8c876736f60mr42592370b3a.0.1796205321616; 
 Wed, 02 Dec 2026 01:55:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:17 +0000
Subject: [PATCH 05/10] hw/char/sclpconsole-lm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-5-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
console_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/sclpconsole-lm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/sclpconsole-lm.c b/hw/char/sclpconsole-lm.c
index 4261652..956d1b3 100644
--- a/hw/char/sclpconsole-lm.c
+++ b/hw/char/sclpconsole-lm.c
@@ -324,9 +324,9 @@ static int console_init(SCLPEvent *event)
     return 0;
 }
 
-static void console_reset(DeviceState *dev)
+static void console_reset_hold(Object *obj, ResetType type)
 {
-   SCLPEvent *event = SCLP_EVENT(dev);
+   SCLPEvent *event = SCLP_EVENT(obj);
    SCLPConsoleLM *scon = SCLPLM_CONSOLE(event);
 
    event->event_pending = false;
@@ -344,9 +344,10 @@ static void console_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SCLPEventClass *ec = SCLP_EVENT_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, console_properties);
-    device_class_set_legacy_reset(dc, console_reset);
+    rc->phases.hold = console_reset_hold;
     dc->vmsd = &vmstate_sclplmconsole;
     ec->init = console_init;
     ec->get_send_mask = send_mask;

-- 
2.53.0


