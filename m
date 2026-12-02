Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED5D606A688
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZcY+fyu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYg3Q-0003Vi-MT; Wed, 02 Dec 2026 03:51:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3N-0003VH-D7
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:05 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3K-0000tU-PC
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:05 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f04b676219so69188685ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796201460; x=1796806260; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W1Gt2qKqGgmWLy8cEoTkf42FEfJXNXPyY3v6XFgDacc=;
 b=FZcY+fyuelLookPuzEbwmFc4b9fI++Ax56u7d4fDsMuAdqsfRxhsfh43rfu8/918Y5
 awXFMaz1hZKl9O2aRcXQtE9R7ClSHWrZ7M612Qq6UP98uAfFQ0/JzTo7ZA0Z8XvbILAy
 Q7m7PJkuchDBHtTMsKgWLnatsf78CExbW8j9XoLAwp7RAKRbjFXoaWNhkbwXBdRagDD+
 ZAKUUvv2DrMcZcsS2saIE2ohlYGh+9bUdDuRlQbD+whJ86gHJeYeo/xjH+xChe5xI27h
 /XosY70GJ+5ujpUI8kRUeva2+f+Uh3sIsB2KU+rtiyQMcs7PQnvh3IteuzMS4KGo1ELO
 qLuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796201460; x=1796806260;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W1Gt2qKqGgmWLy8cEoTkf42FEfJXNXPyY3v6XFgDacc=;
 b=jv7fXXIXO6n3m3oE6QikMaNY7clhUipGJMUQNhzRNFUoL5kct+HwWONEHXCR9m5jnb
 oMYJS/X5J3aFpFwRUiOJdIUf3g0wO34VJok/IgQBRRAqEGCEH76+5CAsioiS2VT1zW0P
 O8DiCS7uPt82Dcgqs8UYm3PqzzgL7t5WLvOEAfmohhI7C0wzvqtQYN3RwDfQvh5WxtXq
 41Qppc72nDQlPo4JRVaciVSzJvQ0nBfcEiQ3tHHMY+R78LxU3P5xEqLHSPo8lds+0eRE
 VcueUmiQFdlvLjdq+0vc+0/KQW17NGaKMPxZo30t6K9kZQp3cClu0eYvWevl5ff2RCvj
 jXHg==
X-Gm-Message-State: APuU4Z+jGbUQ1knTSF0G1Z+wdRryAjBMMhnfVDKHYFsMojEeRVqg+vbZ
 8K6/g9HOuog7oLY8mGYEwSBwJc4KOR6vGHETcVqT1CDmhDPBRzcHB/Zut0QtFUt5
X-Gm-Gg: AZFdTZc9Shz6chjQSze5ermYSI4uZcMtUllwTDa23wVmW/Tp99fR26jbfZCtNI/eziU
 KoqtByeaBoDKIKZQ/0tTHT31r7vYbwSkpK0E+LuuS3NJ06SrkGQj8O7wx1d3Q+t4LQV9D/7fcQy
 7F6T7CVs4Rxn3wvSeJ4aWgjlPbvlwQjOIDIJR+y61OE7aVNtQbpfLpKhqzzE5WyGK1uMYNYa1V/
 wg55cAMTLbNipUxZH720wkTzZxz3DkhXNySfB9eGgrhWbuIrF8/S9WlOVRxVgYJM1XoJUSL567Q
 iGRRFqpy59g7yHFhJv98c//tk6unG5nnGvUaW5lDK570OmXt+0k63kRPlOG7KH1yd6y/y+2WJK3
 +L07IC23qINuLhonrxa/1hL5c8KJG6O7HIGdLZc2uZxk43dEge7J2R7VVj6u2vy5z8yGqeMwE+r
 oxZpZ6YT0Mo0eFyceqQT8nGiRf84xClgkPwQsSqzgTsMh8OhF01KrRDQRtJ9bFHxHeDoEgmXRI7
 +t7Q43h5X9Hf69wS7pYy1nTjp3Ukc1nSxY9mRVJcqJ1t4MQz9/sC6W2jrHdMinUeL5sCSwAe1zx
 d/Sv/4RISgQm3mAjmrjwEISfonb60M6v96gPF2X+j+yZHGHfvm5r0UGVVxeJUnG+CUQy6LdDHJy
 z1XLV97JpS5hu46RbxTOq4KC6SJmyKHo=
X-Received: by 2002:a17:903:3888:b0:2e9:5714:608e with SMTP id
 d9443c01a7336-2f03f1beee0mr430737085ad.49.1796201460176; 
 Wed, 02 Dec 2026 00:51:00 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f06c02a92esm178906645ad.40.2026.12.02.00.50.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:50:59 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:50:53 +0000
Subject: [PATCH v2 3/4] hw/i386/vapic: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-i386-resettable-v2-3-b13c9f632711@gmail.com>
References: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
In-Reply-To: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62f.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
vapic_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/vapic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/vapic.c b/hw/i386/vapic.c
index 5c3911c..2a031fd 100644
--- a/hw/i386/vapic.c
+++ b/hw/i386/vapic.c
@@ -524,9 +524,9 @@ static void vapic_enable_tpr_reporting(bool enable)
     }
 }
 
-static void vapic_reset(DeviceState *dev)
+static void vapic_reset_hold(Object *obj, ResetType type)
 {
-    VAPICROMState *s = VAPIC(dev);
+    VAPICROMState *s = VAPIC(obj);
 
     s->state = VAPIC_INACTIVE;
     s->rom_state_paddr = 0;
@@ -880,8 +880,9 @@ static const VMStateDescription vmstate_vapic = {
 static void vapic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, vapic_reset);
+    rc->phases.hold = vapic_reset_hold;
     dc->vmsd    = &vmstate_vapic;
     dc->realize = vapic_realize;
 }

-- 
2.53.0


