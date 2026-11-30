Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4C4606A338
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBrRhKQB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2RN-0005J8-Mx; Mon, 30 Nov 2026 09:33:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2RF-0005C0-CB
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:33:06 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2R6-0006d8-Am
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:33:05 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8c6c06b3321so8360349b3a.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796049175; x=1796653975; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xD9/J+pA/ohIWFVbIJlBgDJ2kLUh3CKjGFh+NqRLT7o=;
 b=EBrRhKQBfLASvCxQYoTCOVFH6CR63CHD0MFLsJnBwhXI0B3BRvkzNJ+93iSPO6RDPm
 Bmh1vx3Qftz0+2WvQKX2qedI5/c2sPa8gTKzOrX7B4GF8xwCcM20XPAnPCGtdm0bIY98
 jBnmfVjW8NNqPx6oH8cRrdh7SAPVfQJayBUCAXgk0tGkuu4u6LD7eRLMdLSVhtJhhTr+
 tEfM6iZc0EC1XFePT9UsW9Ov7rH3TmDiYDvpvUyuV7kgJobz/dTgEy5L58M0uAFCT8/6
 MRFbNTMs2Xq5pe1w+9J978WEvihNba28LaF5M3n3Y20H665Xj4j8x9Ndbi9IJMKlghHf
 aRBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049175; x=1796653975;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xD9/J+pA/ohIWFVbIJlBgDJ2kLUh3CKjGFh+NqRLT7o=;
 b=bZRR4zU1nsHZ+IcuKsBOGW0GjiQll536gxPPzYOGz0ooj3JZYYFXRA6StEYjpsEbUk
 pL+9tegmzuswnrTvNGSnuRjOH2e3vA1X4omiXoF94dCSSrxXbLb/J33BmS+pf9xTnJ14
 SIDQdEn+1CtvXdSzllmpmbGFhfuNpdFmKMosX+ncv0z/rHH7PHtUFebbCCNKcQhm6urG
 /lNG7TLc6gIEGH1LKgrA8p0p+epu627ejdlpXSGzdllWjfCcnTGssAlxg6i5l/GByfuL
 R3e0yQlHyGP0qN5JeiSpkNP5etGPNuYuuQUkyVU3e6rKigt7foD77Bd3CoqbI68ajdxs
 KltA==
X-Gm-Message-State: APuU4Z/IMXIaPJvPUiYjo2iMVQGYUEVx8im/T5jqpFPZpfimHTB+RsEf
 hAxLdcxkU9L5zXQmWqX+MHbEYBjNUw6FWy0JJl4GrZ2xzIdhFyPtjts34ECYY0HS
X-Gm-Gg: AZFdTZcKfm0T78Hp2/a6nrjMx+dtKis5jEae5SDnI8tv/vT61CvRWA9MVuPkS+G2Xds
 rTtUBYhj/fnoycMChyRF4JVuS9xBRAzhdFysdDC3/N9EIhEUCBic97tvmokG3QGOSPs3hrEd92b
 iN2kIvZ/HipcNdsTIDIPwNAI/uMdBBc9ErFUwxQivJAkpN6knrygzu4/gTNcmo03VPvb/znABqp
 2xdwsASeGrZ6RTpqXLHxRzh1LkRrI5cIerDEijO+LXjee2EllHybDnbbM+9wnrqE3sQC4EiHW5q
 Plw/aVAy/6MKXyTgjt7gCQBtygaxKt9s37p6PublKPiaa7N0CP91VghzZ7cUitUP1EOR80krMfw
 Fzf45U68QNF0zuG70hLI9i6kVt0YIEQnY+1q1GIt3Oa3sSweV87XRxOnMa7laeSHKxhJEOzo/1l
 O6GY7fiS8f+BMXLPxzoOQ4G0TJMEl7PSWr6qMeqz2GdPmQdK2/BT0VYS2+qkr90DYdAsrPleV6m
 tPCZ6xvKcH6a6XnLdG/+wPnd0Q0Tw3ZvB3nbYbbbwXSRJ5Iupur4rY4FAvTVrrtnkgSlJOVtYDc
 9SqKzpkz4i3kcV5UI88yCQkP4pcc3JU7YnycPOKfSQtnlkQB2tnbD1sn+ATXLb797CZvadyAXH0
 EyTt0WJSUdHHL10fsd8jcHHngH/vgxc6y0P34WMNKwsEXN54hUZO6
X-Received: by 2002:a05:6a00:1483:b0:89d:7d72:3433 with SMTP id
 d2e1a72fcca58-8c87c388447mr33519944b3a.21.1796049174715; 
 Mon, 30 Nov 2026 06:32:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cfa0sm17685591b3a.48.2026.11.30.06.32.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:32:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:32:52 +0000
Subject: [PATCH 1/3] hw/input/adb-kbd: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-input-resettable-v1-1-e5c5893abf4f@gmail.com>
References: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
In-Reply-To: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
adb_kbd_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/input/adb-kbd.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/input/adb-kbd.c b/hw/input/adb-kbd.c
index ece51d5..ffd5bf8 100644
--- a/hw/input/adb-kbd.c
+++ b/hw/input/adb-kbd.c
@@ -342,10 +342,10 @@ static const VMStateDescription vmstate_adb_kbd = {
     }
 };
 
-static void adb_kbd_reset(DeviceState *dev)
+static void adb_kbd_reset_hold(Object *obj, ResetType type)
 {
-    ADBDevice *d = ADB_DEVICE(dev);
-    KBDState *s = ADB_KEYBOARD(dev);
+    ADBDevice *d = ADB_DEVICE(obj);
+    KBDState *s = ADB_KEYBOARD(obj);
 
     d->handler = 1;
     d->devaddr = ADB_DEVID_KEYBOARD;
@@ -400,7 +400,7 @@ static void adb_kbd_class_init(ObjectClass *oc, const void *data)
 
     adc->devreq = adb_kbd_request;
     adc->devhasdata = adb_kbd_has_data;
-    device_class_set_legacy_reset(dc, adb_kbd_reset);
+    RESETTABLE_CLASS(oc)->phases.hold = adb_kbd_reset_hold;
     dc->vmsd = &vmstate_adb_kbd;
 }
 

-- 
2.53.0


