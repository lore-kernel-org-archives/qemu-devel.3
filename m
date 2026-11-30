Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D09606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRLBOAqm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXsNO-0002CF-1w; Sun, 29 Nov 2026 22:48:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN8-00029v-14
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:11 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN6-0008VP-Gr
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:09 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3ae6b4c669fso8309271a91.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796010487; x=1796615287; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g4CDcehZQVFJSGuN/VUdcgAtpyM/t8pC9UtpL1Q+XP4=;
 b=nRLBOAqmgQIRPWpBq/lAocI3+kLObF0OAfx7Gn5q7911a2GrPNJSOUOlVVMu3/NGzQ
 yNtM7Okm3Loq995jtufI5Eocqa+zqYztted2P0VSzpU1h9P+rxzqOp3FDN4h5x1nDKRJ
 QyI5qbD0wwUUsP3TuQlTgLdyD6guWR9JuaAuYZrICgwtqmOlD3jDjbLGqbRROJr4Vb2M
 Q8jizhczduO9k22YyN0ZrWCFWpgWeQuPYCRW3TyeQLKxlp/YjDoGlPSilz0tCJHYpx/2
 KQUPTbxD1v1nyT9kxiRRzMmfzaJEAEXKX7b0Q1SgmlJNpx9EFNCyEEs3ajC8fJ+NITkn
 slhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010487; x=1796615287;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g4CDcehZQVFJSGuN/VUdcgAtpyM/t8pC9UtpL1Q+XP4=;
 b=Uk5e0dEOliyIhKrJ4dC0FCx/Ao54jZGRUIyGBQqeMbVwMZ03eqST4Th0LO+yoHA3S0
 uvaMZGvwJnjPZXgMqvXwJLU2962wJFxhuzNVMjORYfFwKe/2mpVqz1PhLAvfrQYRV04e
 8fS6mTOuW5MSuiIV03MQi2DBv5aexM64n1q0SQpNIkujl1NH7V7ybtdMSCCP/2niBEND
 l9FaAL8tglfglFLhWGGX8S6tQ56qiHsyFblVx0SASSTUjICOzK/2lm9TkT1dM2EoPAU6
 MQ/SZ/9p4o2MCDs/LbTcrkwv3hbhjJifB10KB64VDQyf3ey5VO6xW0hE9sDxw8l5UDU9
 md2w==
X-Gm-Message-State: APuU4Z9vHQixtw4IF2KtgokaDsgHiUzZn4JGMay0VHZqPKe2FrZoWfm5
 Tlyy4lR3k1VZRkkpSDEJOtpFFZ3rShmsV7j3odg96KgzHfujIQMYu7nNvlX7t3CC
X-Gm-Gg: AZFdTZfO3UNFEWm7dmD3wQ2R/LdpbRrnpNtatqdF2uB6f8Au6LOs8CNOcmltW7O6CwB
 yx7Lk0CB1yLOD3h18cAqJTJBYxW4AbAWTCyEImBKTWZ95ivB2tSAYOVas2DpfSPgkl++SW+gzOn
 nQ18Tr78d4BirHyz8JiRHMwD8KInM8kWbFl5sicuFhMKNGZVPjg4GmetsmGiRWYxicIm3wqlqrh
 IO4WVSfLDSshS6bMt2VugR/twejhvnowIeftdEBZjwU6zMkrx1RDMJwZmvttKE3BcNoRSQbksHz
 XFm/oKuC5lng7gZL5VIcD7CLNMkasQoqjNlOE/kWL0n7Z2I2CPsWv+R4GStPbn0r7RHL1qATFpw
 wdyQPQ8tcxUTDKy6rIdDdXwN4CqES9+9R5SddNYsXGMy7249v8yySScjPaW7s9M8ID7mTg9UO/q
 Pomi3hZ+zsv4X9HUNj8oI+s9+YuDc28fdjbMBWPjg+l7GUgz68FURXL/KuFx8KSngWq/g6ia6R5
 PegB4grtwcXLrQ3v/XVv8q4V5UzZPqy1X6mGq/wbA1rayWUmg2Klur19VzQQzeTvIjdJPDbvbl7
 ohDN8YoxjRe+IvHj42KPWyUk68NmFC2rLLiOBuO8jsIfokhavrrwWLCtZUdZKfIOVuGEEqH+J0V
 FPq27/GlnelzfnArw9FRwvhptqDd6qCI=
X-Received: by 2002:a17:90a:d607:b0:3b3:bcc2:6f8a with SMTP id
 98e67ed59e1d1-3b41c96129amr19633467a91.35.1796010487037; 
 Sun, 29 Nov 2026 19:48:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm37315894a91.0.2026.11.29.19.48.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:48:06 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:48:03 +0000
Subject: [PATCH 7/8] hw/audio/cs4231a: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-audio-resettable-v1-7-8c05d5953617@gmail.com>
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_ISA_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/audio/cs4231a.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/audio/cs4231a.c b/hw/audio/cs4231a.c
index c589670..ce14b7b 100644
--- a/hw/audio/cs4231a.c
+++ b/hw/audio/cs4231a.c
@@ -28,6 +28,7 @@
 #include "hw/core/irq.h"
 #include "hw/isa/isa.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "migration/vmstate.h"
 #include "qemu/module.h"
 #include "qemu/error-report.h"
@@ -220,9 +221,9 @@ static const int16_t ALawDecompressTable[256] =
       944,   912,  1008,   976,   816,   784,   880,   848
 };
 
-static void cs4231a_reset (DeviceState *dev)
+static void cs4231a_reset_hold(Object *obj, ResetType type)
 {
-    CSState *s = CS4231A (dev);
+    CSState *s = CS4231A(obj);
 
     s->regs[Index_Address] = 0x40;
     s->regs[Index_Data]    = 0x00;
@@ -703,9 +704,10 @@ static const Property cs4231a_properties[] = {
 static void cs4231a_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS (klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = cs4231a_realizefn;
-    device_class_set_legacy_reset(dc, cs4231a_reset);
+    rc->phases.hold = cs4231a_reset_hold;
     set_bit(DEVICE_CATEGORY_SOUND, dc->categories);
     dc->desc = "Crystal Semiconductor CS4231A";
     dc->vmsd = &vmstate_cs4231a;

-- 
2.53.0


