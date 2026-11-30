Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ED6606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsdQ7Wsj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXsNF-0002B7-8M; Sun, 29 Nov 2026 22:48:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN6-00029W-K7
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:09 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN4-0008NL-TK
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:08 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cddc597d062so6012351a12.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796010485; x=1796615285; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KU2DSJLq5CsLVTeXnm4J6auC4j8Y3xWJJIOa8Ej4b8c=;
 b=hsdQ7Wsj2cp/BUfQvOnogPVYvj2ERswR9sYv/mKInaPTO3L3gANbEESMeQZdn5So/u
 b9ZKhIHytcm4mu9qmvEN+4/fJ5phdP5OoHPj67ocuP8UcTuPknHxqas2zO4ciHv0dA7Z
 InnVYPcJYNdXvlOhsmvQrY4Uy8s1OlCEqmQEUcVA6R/kv0mchO4e/SgbaMohWOOo+8UL
 GMzvaN93/NHhu+qlDhuGh0aAokSIv9drwQngd/hehZaG6jtmnlmiv0rmobWbbbeTooKi
 zK5vbIK9YuvUi3dsUWtqJ7gcYTJh2JMsNXoWtUTC848kqKUTyFUaa2qcvism7qwNAldb
 cq6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010485; x=1796615285;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KU2DSJLq5CsLVTeXnm4J6auC4j8Y3xWJJIOa8Ej4b8c=;
 b=LAveduGecbGDdElJRjykzVj/yG3afKb+QcMVTR8dymnPGm+KAuFoIIqqkhKP63Wk3j
 2Kf2gQsOVpYsef0jTLyQv12HuoNDHMOzJ9CBEauTEsPkNxjYyW2R4VI5hxXLNf4Ihj8O
 8coH3Hww/ynPc0kJUtXNqtyoCTpkUxejqtm5wBabr32gq7jZQK03YpVJo2BjD9T9haE5
 8y35ftIyhL0CSOIx7lsV7rL9bD/rmF4aZF/o0fGlSN6EsXCMVtt7/NaIXLlKlNyPc9tG
 bSFtQLLm2YmghM1X+ogIIrebXuZ+a3xPcTdnaqYjE3aeEqvXlpExRQdTdwrvO6iKsL/u
 0mJg==
X-Gm-Message-State: APuU4Z85hsFUIJhp1g774JGjmjhFRAUjnxG9h/0ABTiHxkXX1G2XkQ4Y
 gpIMJCM/xDc92MDGu1rm2PuTzq2pEfP+eGSzgDr7H5OkgehKaGqEgC3Z
X-Gm-Gg: AZFdTZdHSZOt7kfE8mKnhvsJg3A3X6vF21j7B/ssVMjcAQTmKYsmO0TuHTnmE4kyvHW
 iCbCU3P+iGxIh7Oyn4tlgLF6lmiqvHD/sErgOfdSQkN+5wTh4esPtnnabCzrzgQL1p/WvGRKnnc
 CxAmfX0B6lkcBOCf+dE6fjafb/ySxQgwfwhd37WYw8rovbw9xewY8HZ8QrZZmetSKtKDrhT93Da
 uZLVU/DVKZXVAQOoczsVznMzvqs2U8SDJmkZE7JZNDHYzP1Mk/QGYVq0aTMSulJD9/EVYRURxpA
 rS5q9hddqX48xKi6FkLmlQ01Uwsqr++kiIK1D2ulm9xZRc2urkhUkdf25ZmUG12XmGrEPO8uaUq
 msmYNaYI3dKS7leW4WX1Flc1MsikrQ/OcuaXwIP9Lz607kL3Ps9hnz15xketbIEBZjLtz2fGKpl
 ez8SG3h3YBsGlu4eiEe/9JFj+EMSSIq7YChmd1Coo4IIp4yZ1SEARWLoUoZPj2+8O0lynPGKMzQ
 m7LgOK6FbPN0QJe2LGylK7DGX2bOpJ/YiAgmHq04Vw/+HzD0fak1uiaLolpbp5J8n6SnCPFbWCU
 kN0MSWfQSnHs2JYcT0e7ftXmbEe6bb433b+2GYJSudSAxfNxcF5ps7BI1MXfESJRlH6C/YzG03p
 I6PEg5kS6A8fSlhvTUqJBurfoCrjNiSA=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:9e2c:9b57 with SMTP id
 98e67ed59e1d1-3b41c7c7a57mr34267098a91.4.1796010485563; 
 Sun, 29 Nov 2026 19:48:05 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm37315894a91.0.2026.11.29.19.48.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:48:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:48:01 +0000
Subject: [PATCH 5/8] hw/audio/es1370: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-audio-resettable-v1-5-8c05d5953617@gmail.com>
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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
as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/audio/es1370.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/audio/es1370.c b/hw/audio/es1370.c
index ca7ad16..2b528a0 100644
--- a/hw/audio/es1370.c
+++ b/hw/audio/es1370.c
@@ -29,6 +29,7 @@
 #include "hw/audio/model.h"
 #include "qemu/audio.h"
 #include "hw/pci/pci_device.h"
+#include "hw/core/resettable.h"
 #include "migration/vmstate.h"
 #include "qemu/cutils.h"
 #include "qemu/module.h"
@@ -821,9 +822,9 @@ static const VMStateDescription vmstate_es1370 = {
     }
 };
 
-static void es1370_on_reset(DeviceState *dev)
+static void es1370_reset_hold(Object *obj, ResetType type)
 {
-    ES1370State *s = ES1370(dev);
+    ES1370State *s = ES1370(obj);
 
     es1370_reset (s);
 }
@@ -875,6 +876,7 @@ static void es1370_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS (klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS (klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = es1370_realize;
     k->exit = es1370_exit;
@@ -886,7 +888,7 @@ static void es1370_class_init(ObjectClass *klass, const void *data)
     set_bit(DEVICE_CATEGORY_SOUND, dc->categories);
     dc->desc = "ENSONIQ AudioPCI ES1370";
     dc->vmsd = &vmstate_es1370;
-    device_class_set_legacy_reset(dc, es1370_on_reset);
+    rc->phases.hold = es1370_reset_hold;
     device_class_set_props(dc, es1370_properties);
 }
 

-- 
2.53.0


