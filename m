Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AA4606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpyBOQzV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYulC-0001iQ-Ck; Wed, 02 Dec 2026 19:33:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukR-0001Rx-MA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:32 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukQ-0004EJ-22
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:31 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso7871230a12.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257949; x=1796862749; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XBF93ZHGpUy4cCb7wMH2sXM6tnhHtD+NYY78M6Gre3k=;
 b=MpyBOQzVoXMGstb004GZzioCRkSVDBc1iJT4ifJh39TwIxtSDL3n6+2Z+iGvSK6QtU
 vs+Qv5SVcoTahJZ99xdatG+S2ly40EqzE751Q9uDvrs+BRueMnXQjBSQManNh20OVMTg
 5XwakmdFn612zjm2ITjfDAtRlkcbSm6BLL7A/FQ+lTpPbT7PzXduIN6h6Af7xhFalj5y
 OuUwAfrBf/wUDUJ81RXb1Iksn303evQ9LtPrtkq/V/d248J9oK6SSEsKGbwmRjl7/q34
 sdA5TeWJUVG1zJ/SMhhdInH4EZa5m0Rx4rUlRDl4VpbDaSSuTiDdGqD4WoH5wRx2xiax
 5ckQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257949; x=1796862749;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XBF93ZHGpUy4cCb7wMH2sXM6tnhHtD+NYY78M6Gre3k=;
 b=PIfsbxGPNORjz+lzVX2GWSZgjsAONun97NxvTAk/nvDv1DQVRQGQvw+iTgXan6y+wV
 Wa1+FZExort79mBfIVs2NcgW5szUz8eAm7jCKWfgj8bjvLy+iB683d3iGLN9jPoGW+fk
 +yj57u3yETnKhJSeMS0FwOyRw+TN3Vrd7GlBDApUZ4V6CRT7xMja+dFWVzl/E3MkbwQ8
 k1CwuXoeD8gtxVI/anQLRFQQb7wsDFkG3hANP5cWVUDl5+Sbd+BJ8FydX/s9kD6xeC6P
 Hw6Uw5rw3tBsHnGzkJPGJVXiyZrDCfAzNb/A484a3ngWx+ySxaJK/Gi1OR1Crk8lYkMh
 yEuQ==
X-Gm-Message-State: APuU4Z85K6ZCdKDe8e8/+H3OqHJPlKiu8TJx64OoJPdUbLAl4qD3GBq6
 kwXlTyr333axBk/aV2UuE/oc88G2BKmnHwtwuz9gqMGU53N5OHhwZxiC
X-Gm-Gg: AZFdTZcCh3cHi/RMhfWJEFtuiNhK4tsxaTnaKRH7QOUV5FpGOxwJvlB+sCIwxUMtFF8
 pjhzgo0rEbTV0RBrd+1RpRjyf5wTWy/S3P6hEMyY9KGVihdUpG/2pzjJCqO/JqGXKJmC6YjwY3O
 eohR1ZtK8iDeRQGrq3k7RM1nxKxHggjpPmwoWr5BZAT4CGJ7AVOw84Jn2J87Su2pF2abhLdl198
 7lxGHIyLUqeRdAzmrQ9yTNdlO2G1vIXfIL8AuybJlhgFMj7p3ZzwgoWOj9gB9t82uzGWDUXCEKT
 kTn7h+42DhrNN/9WroCFXOxGTyL1TVXCbhaPwcbQ39q8i/HKv9FQcoXVLP6CD4rKcnmTV7NWvq1
 0K4TY30maaaVKpq2YyPGc/bBKzA54FzVxH3NUUH7c3Peuntx5y+LodBb7V21vL2aUsvjdeCtY4N
 f3apYOo1Lr4CBel+tUQD4Dth01Oe2yLFx7e9RBdb/0F0Dwd5uETR7EeYhFipRHD7KPiFHpQZY1t
 c6DM7Wc/lJi+/POdhwjDXaSEtcS+YV91qgx1NcGPd+ByJppPflHkKnoGDFRMOby6AmmDLKpKNc4
 fsIQdoDThr4SZyyGhNIFjLg0PrYuioqbQctYUc6zOHycocfEQTVkoA9vJJEvEQ/x0kesFNH/Upw
 ulvRoiNUY4N8E3PeIKMCcE3ubSKy72y0=
X-Received: by 2002:a17:90b:3912:b0:3b3:b632:7f1b with SMTP id
 98e67ed59e1d1-3b41c9b2be0mr45843490a91.12.1796257948712; 
 Wed, 02 Dec 2026 16:32:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:12 +0000
Subject: [PATCH 8/8] hw/net/smc91c111: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-8-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x534.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
smc91c111_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/smc91c111.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/net/smc91c111.c b/hw/net/smc91c111.c
index 3b526524fb..d4628479cf 100644
--- a/hw/net/smc91c111.c
+++ b/hw/net/smc91c111.c
@@ -367,9 +367,9 @@ static void smc91c111_queue_tx(smc91c111_state *s, int packet)
     smc91c111_do_tx(s);
 }
 
-static void smc91c111_reset(DeviceState *dev)
+static void smc91c111_reset_hold(Object *obj, ResetType type)
 {
-    smc91c111_state *s = SMC91C111(dev);
+    smc91c111_state *s = SMC91C111(obj);
 
     s->bank = 0;
     s->tx_fifo_len = 0;
@@ -462,7 +462,7 @@ static void smc91c111_writeb(void *opaque, hwaddr offset,
         case 5:
             SET_HIGH(rcr, value);
             if (s->rcr & RCR_SOFT_RST) {
-                smc91c111_reset(DEVICE(s));
+                device_cold_reset(DEVICE(s));
             }
             smc91c111_flush_queued_packets(s);
             return;
@@ -928,9 +928,10 @@ static const Property smc91c111_properties[] = {
 static void smc91c111_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = smc91c111_realize;
-    device_class_set_legacy_reset(dc, smc91c111_reset);
+    rc->phases.hold = smc91c111_reset_hold;
     dc->vmsd = &vmstate_smc91c111;
     device_class_set_props(dc, smc91c111_properties);
 }

-- 
2.53.0


