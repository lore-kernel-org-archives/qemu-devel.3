Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334EA606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHrhHmFs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuko-0001WF-EM; Wed, 02 Dec 2026 19:32:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukP-0001QU-AS
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukN-0004DE-J3
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:29 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b43d30822fso7405983a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257946; x=1796862746; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OeiKoIT4ZaHBhmx0nf3zGy3CZ1cZqWAoH+/s9BOhWv8=;
 b=DHrhHmFsQ1J8zAwyzO23FY34hpirFKQ5/2tXNqxmyASJ2qmhLjfVecResvsKOnrM+Q
 FjNkv9R0eNKt93UB1onP/c2s0wLYBNwQ+sfsupObMpl/zFTtyIdB2jarhV/UC3PUXtqe
 NiXuAQAiUvzbSJlN48N2pEMeZjO+vUSdFIKXAQervvxnH2cCOPHfgWAJotJ3q66WEMTH
 744PN1hcVzjA9EqDwWPeNJBUYywPDEK2+8xJfIWqCdXOjWI99broRD2aBux/jgsE9LR7
 UCqwuGBTbUp7idYGslC8yxpjpbHUhHU1Xa+xh6ugsncfeqOtT5vp+oyHcuJQaXbE3UiT
 CJvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257946; x=1796862746;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OeiKoIT4ZaHBhmx0nf3zGy3CZ1cZqWAoH+/s9BOhWv8=;
 b=D6FUXdTz8gkaCVUM0ROG011T+TA125/8WAacmzOqxwT9LQjOc/jRYVlj/igbkyYWv3
 0riC7G/yFDwwkFPVBb+m5rXotZsyDTlnQLMrCMzgAt+YdOl2B7EYvX3hiN5l7WxMI+wV
 OHOIwgY2+xxaVG9zXmRJFl+ZPrmDjBnRxwDDaiWwwqLF/ET6vtm5TtwsUcBuMfqSLBYu
 d/OJ50xqvuDjbxo0F8tF/5XeYwgJgbSNqvmcfQOAAFxfI4gPmhyjyG8EUCBmg+YMJ63q
 MD1H3uaqUl0o6oB9QD5JPvIKCTQZl87bE1lsHm8rHAsuW7rPmaUiYCjMrzIse5fdgxG+
 ySZg==
X-Gm-Message-State: APuU4Z+8fOCX6ckj61PMAGRTZrv3AbKl0R5XOBckxYIdB41Zx7k0ikKM
 SIUoput3rKhASVuLmouJciTngGfPCVvRQp+nNZivBdiUup/HqsJELeea
X-Gm-Gg: AZFdTZfr/WU2B2SLj5N7fMniSjzQN1drISVAOcrlNLppEf02xBcCxZC2O7dka8vqhiz
 JBqoFDO3NJ2O7TZd7Iedcv75YlJDycd3O4bAMFCV666rioPczfPRZEcoy/s0Mk7PV7nvmDpQP6L
 TwDN0eqsTHSfA2AbjuqHtkZ+knZDm8RQS77+EyOD5P8aRSxwdmPGMdXamftu8k5E2loMdqltCmz
 xD5Uhu6NLipKMmSnEb/Z7pSAkU+S9hgISaqG2Qfo42P0uJAUk3RxnqYrkm1BxQrv3gf4vAlla+Y
 swB7+rJVy8hJcydDPzidL6r2Mb4DvDNx1lMadNdF+LmZWxBofIXJSAcyyNRprvxKSk4ZhD2m5bV
 wZNDiWhLiUN+aW8uJUv0qKBGxsJhKES+xJamY5MewiihZ3XN2m8OWeo6Uipoh4ftQZazWMqPwb6
 hevVLE931WKhaG32yLfa1epcwWGpVxAsC9yW/tWL1ZX3sWUSjeOyHogwtAzyUlJdG/HYbkQ37rk
 bcJKufNhECssAGXj7FAFetaFcseCyU6bDDAJH8epWELLvMT4oPEKH46aMNk9ViR8XfKQQ9XcKcs
 RYCyBi0u1RRwY2bHyH74PRIZ7JMZ50yyVXV2idKVTXd1uDWsS/EfUyS5qGzxgvtbP9PxthzYwgp
 SJxRFTIvd8ZHEG1HLUNkVR4BZZ1B2F8g=
X-Received: by 2002:a17:90b:4c0b:b0:3b4:12a9:2e1 with SMTP id
 98e67ed59e1d1-3b41c931d36mr43733442a91.33.1796257946126; 
 Wed, 02 Dec 2026 16:32:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:25 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:09 +0000
Subject: [PATCH 5/8] hw/net/mcf_fec: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-5-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102d.google.com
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
mcf_fec_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/mcf_fec.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/net/mcf_fec.c b/hw/net/mcf_fec.c
index 9df359eae8..30865317bf 100644
--- a/hw/net/mcf_fec.c
+++ b/hw/net/mcf_fec.c
@@ -299,9 +299,9 @@ static void mcf_fec_enable_rx(mcf_fec_state *s)
     }
 }
 
-static void mcf_fec_reset(DeviceState *dev)
+static void mcf_fec_reset_hold(Object *obj, ResetType type)
 {
-    mcf_fec_state *s = MCF_FEC_NET(dev);
+    mcf_fec_state *s = MCF_FEC_NET(obj);
 
     s->eir = 0;
     s->eimr = 0;
@@ -425,7 +425,7 @@ static void mcf_fec_write(void *opaque, hwaddr addr,
         s->ecr = value;
         if (value & FEC_RESET) {
             DPRINTF("Reset\n");
-            mcf_fec_reset(opaque);
+            device_cold_reset(DEVICE(opaque));
         }
         if ((s->ecr & FEC_EN) == 0) {
             s->rx_enabled = 0;
@@ -669,11 +669,12 @@ static const Property mcf_fec_properties[] = {
 static void mcf_fec_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
     dc->realize = mcf_fec_realize;
     dc->desc = "MCF Fast Ethernet Controller network device";
-    device_class_set_legacy_reset(dc, mcf_fec_reset);
+    rc->phases.hold = mcf_fec_reset_hold;
     device_class_set_props(dc, mcf_fec_properties);
 }
 

-- 
2.53.0


