Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA8C606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRMoc+5c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXsNO-0002CE-1m; Sun, 29 Nov 2026 22:48:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN7-00029X-HY
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:09 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN5-0008Rl-TN
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:09 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso500138a91.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796010486; x=1796615286; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UR334UbQKcRA7l7g2y2QwtaqlKKwm0rWyY9GpdrfkIs=;
 b=HRMoc+5cr7q1XKbPsNVAxcU7C1e4iiLOBLpyF4wQqaE6Fj5g0cxzaH+qYNaI+Ua8KU
 dwBkK1777t0AZRxbn0Y1nDPOtpQw43g70Ae34U8exeGucahdQXWhFF7SWwmBdvDTxrxI
 sACSeO3JCH28Wpda0BehNfIFq+M0QVHfaPRui+CFUigYhl3jGnYxAvh3pcBUhKmSNt8I
 OxOs7y7c3+N/ecDpnq/v6W2DJ8abShY1hj7VmwUxHs3uFb8n+4+BSEpX8RVXuFsEz9hS
 Vu1vy8zAqJhqShQHdGbkJ3J5FRTK5aduzJF+iPxIiNOPHnbt1EAl27ehoE1D9DFoqAiG
 gBCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010486; x=1796615286;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UR334UbQKcRA7l7g2y2QwtaqlKKwm0rWyY9GpdrfkIs=;
 b=m9LleJliyXpzfSo3WMIINS1G48opOFhS/f2eY8Pxo3ImKerduj+VDpKo1NZB5O2T+q
 ShSakDMflGko1Dbs5BkpbvBm7E9C+i9cXK0Bu4avf7gSH//5dv6gqBo7gLZk6hCAsNdR
 crrc79rXwSg7TLrFPnJCHjMoujxBIpHT54R3Hlp183D5YpxqKJQ9ZTKPnTkkVjzUOUMw
 FaN4MJEoFdjpAzKJumg0afhfcKY6oDI5XRPmQC93jdCMtFNkB+8voRRv/qBSmXRejk10
 V7zCX+Z6xaOng1lNnnCAG3lRGSgip4BL42qFZ9BTuVCwjfMMsu9HuuAKbZZDu1pp+dwN
 Q+fg==
X-Gm-Message-State: APuU4Z92sXohpcBBaJyxG5iEYgFyhbFK2RwYufq6j/xpx/uP88Lb94ig
 VuZCw+ITxSy9WBdT/afMqHeBwRpEY8s3y/Cj8KbiwGBT0I5cZkvW8sj1
X-Gm-Gg: AZFdTZfIJDV3dd5QfBWU5f0eoGq7BAUoLxv1CgMeFm+avfilIrc9Bt05RgegoTZCFgw
 Mp27uvPpaQ6WFsztn5Eo4g3bxNXIGqyYnIxCsuDtSx5Yzx82x8Alkt2IvJbcFKArilCh636iSYu
 wiTNky2hckSLxDe3g94liQfeW16A6znUoFEV+uOrAT8NW0c4t9HSF6fLHm/7s6jhvkcEmyWhykG
 8NYq+hMbTn5VP37fBzQm5JEtGFW0PRafd5E2ngTzDIQ9waA9nqsV9NIwKjjOk5Bo9XA4SShspH0
 C/xLc0M5s0EML7+7hwmTnoPHtptUaeQlcTR/WkTv9XepjDkTgcZoZXV3wm/5rqW3I1TE6RDERXH
 V873y66CYYUx41JRVAQv/eFMi1IZ9+bvUFKj9Ylfc3KOwyt77/05dKIcBy3C/hh3fg6CsfMs2O/
 e3XCs8JpXrE/nC9hK88sX/iQuDKevloenTDrmkh4f6x/sFkXLcIXDw6SjSl3+9cdVE7YWvnU5Rk
 je+SOECbsTzD99Ndenc/3lIxulbt+kPPEDnbt48PRPsob5+LfBVvW7Wdmpj0AwgjN58WoJHjYZV
 dNQ9W8QAQS0kTbvIVh1uNMt/eFebdN/YwxA6wAu53xLfJ2JXSutZ84FeZ8vV6PXYgChxlsRLK7B
 WV204SuUhrDShqEbG02ZPHpsHAYo4gjw=
X-Received: by 2002:a17:90b:578f:b0:3b5:175:5aa8 with SMTP id
 98e67ed59e1d1-3b501755ac9mr16756843a91.11.1796010486320; 
 Sun, 29 Nov 2026 19:48:06 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm37315894a91.0.2026.11.29.19.48.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:48:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:48:02 +0000
Subject: [PATCH 6/8] hw/audio/cs4231: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-audio-resettable-v1-6-8c05d5953617@gmail.com>
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/audio/cs4231.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/hw/audio/cs4231.c b/hw/audio/cs4231.c
index 7844b5b..fbf7fff 100644
--- a/hw/audio/cs4231.c
+++ b/hw/audio/cs4231.c
@@ -23,6 +23,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "hw/core/resettable.h"
 #include "hw/core/sysbus.h"
 #include "migration/vmstate.h"
 #include "qemu/module.h"
@@ -55,9 +56,9 @@ struct CSState {
 #define CS_VER 0xa0
 #define CS_CDC_VER 0x8a
 
-static void cs_reset(DeviceState *d)
+static void cs_reset_hold(Object *obj, ResetType type)
 {
-    CSState *s = CS4231(d);
+    CSState *s = CS4231(obj);
 
     memset(s->regs, 0, CS_REGS * 4);
     memset(s->dregs, 0, CS_DREGS);
@@ -121,7 +122,7 @@ static void cs_mem_write(void *opaque, hwaddr addr,
         break;
     case 4:
         if (val & 1) {
-            cs_reset(DEVICE(s));
+            cs_reset_hold(OBJECT(s), RESET_TYPE_COLD);
         }
         val &= 0x7f;
         s->regs[saddr] = val;
@@ -163,8 +164,9 @@ static void cs4231_init(Object *obj)
 static void cs4231_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, cs_reset);
+    rc->phases.hold = cs_reset_hold;
     dc->vmsd = &vmstate_cs4231;
 }
 

-- 
2.53.0


