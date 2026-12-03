Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109F4606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00svNRD1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYukc-0001TC-8H; Wed, 02 Dec 2026 19:32:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukM-0001Q5-4N
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukK-0004C1-7h
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:25 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso81574035ad.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257942; x=1796862742; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e3jnNAzDysjigiJd84iCNgNDI+lgF8/VwvttXs6UpZc=;
 b=00svNRD1cRtqAh7Er/+aquVI0iqI4QcyWlxBb/gp2IZCcuBnJNOWXsTd9yKmq4deoW
 ILAejUvA5lO2PuSmb2X4lj30PL4WitqYHCy+mfXaQqkJcZdzjmtNd84Ty5URl+n8rhGV
 vlMWWtYkRZFyO2iy20Pu85gxZPIq1o3Twl6yN0weGVZkEURBXOM9Z/UWb/VLupK0jE+J
 H7vNSsgymEE73HbK9Rf+ucAfUKlz7moGdTtYnjicxv21IhRN9wBUMkRcbxKXG74ASjOT
 +TZk8gNOIOyOZTOzF9WQZ2x5SyvReSVcQPx3DTdO3clF4lvYa8vmb9oVAlfnkdIUwAB+
 C7Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257942; x=1796862742;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e3jnNAzDysjigiJd84iCNgNDI+lgF8/VwvttXs6UpZc=;
 b=yvDe/9y6g9fcdAgaoh1OqR8AuzipPc3jMPDZafrT5U8hmfrewmFgIHB8/ISdS9NNsP
 4qWekO+dcLtUscOPP5+w/Nnde9gzchuhwnknj7VJCoc2X+N1PN1SXii4RHNbN6j27GvK
 emozXCzhaQMg7PRJnbpG8JMA7aqYW6Y1ZtjqxZEdmWCU44e2Ko7ViBu0hhE9d9HkGnlG
 3saWw7OqVMqPYk60RMlZW3UFphedT4aDyOFCE39aKvfiNEpyDjAgfkfu+EjysLJR1Jes
 96YwsRrK0WPb16BOH0g3+SnUJmXnqbWaR6/CgCb4rHb5aSgBX5eJN8yfBMnRumS5Y6fR
 +ALw==
X-Gm-Message-State: APuU4Z/khrGbK0AdfAh+nayXeh/F5jUlgiVUyZDU/tVjEcTP8e53Wu2T
 YEev8kcmuRzlGJ5nLL1l0N1CeS5O5xk69BdfkhJgi9e6+1cA/U8neOCj
X-Gm-Gg: AZFdTZeb8e1dHtsgseSynG16bzJDT8aSR/1Uunn14WMrHdNDp0p/TQIL0TBbv1Y7KEV
 +1aLL3FQNlruNdQAjXq/fIGmfF2fugRSNgEsAMhMPS/o5xfZOX6p1wsEeC77FJENJfjnPtEuIrc
 BYlLmUqs41qrkOM5cQDCu196aUYI2FMK6uFFU5qNvLizVhRlSnS2sf2t/V0sjf141Yw4y/1aNbf
 vce8w0f+y/SOf3ftDfe3e7WPN9VYwOKZLI40Q7uyqJ/HTjgkHeeyajqa74MgEaiWFOgz3DOJgRk
 ZKB3Lam/wuZo+BsYxfdZ2E1YQor22ES7nlfduTP+OFuaK43rOjo1ScDIVLvPcQVnwLN+wY9R2vC
 hyLUXHVTbCU4Kmfrx6BJ31YIXQETbRYl3Fxcc5yAEcKWqF551yQ4mjB6PgpOTLiNaqBvy/ljTWa
 JbTsMYdetC7eU3pJeTagRXBEB1ZOZgSHsLK4fgnlLv5OMKdK6SMTCIeTD/dsSzKlHIB27IFeetg
 WMCqrMPJvxjiDFkdlrZchtxmeYLRW2eK5T/rS0TG39AhkxUHXCk9JlXq/0a0TZo0XXZR2BusPVu
 xieMG7IyzyKDSF8Jm7v+nq3eVSpTl1BO463yth0dgOkK3mRMMgL6/jpraW3dufsAFkMEnrYM2i0
 NiA1MYKEOaUL3vcS/q8G/dWwTCvPetM4=
X-Received: by 2002:a17:90b:268c:b0:3b5:32db:11c with SMTP id
 98e67ed59e1d1-3b532db0430mr22135350a91.12.1796257941624; 
 Wed, 02 Dec 2026 16:32:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:05 +0000
Subject: [PATCH 1/8] hw/net/allwinner-sun8i-emac: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-1-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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
allwinner_sun8i_emac_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/allwinner-sun8i-emac.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/net/allwinner-sun8i-emac.c b/hw/net/allwinner-sun8i-emac.c
index 8ddaa6101f..6423b3411e 100644
--- a/hw/net/allwinner-sun8i-emac.c
+++ b/hw/net/allwinner-sun8i-emac.c
@@ -555,9 +555,9 @@ static void allwinner_sun8i_emac_transmit(AwSun8iEmacState *s)
     }
 }
 
-static void allwinner_sun8i_emac_reset(DeviceState *dev)
+static void allwinner_sun8i_emac_reset_hold(Object *obj, ResetType type)
 {
-    AwSun8iEmacState *s = AW_SUN8I_EMAC(dev);
+    AwSun8iEmacState *s = AW_SUN8I_EMAC(obj);
     NetClientState *nc = qemu_get_queue(s->nic);
 
     trace_allwinner_sun8i_emac_reset();
@@ -693,7 +693,7 @@ static void allwinner_sun8i_emac_write(void *opaque, hwaddr offset,
         break;
     case REG_BASIC_CTL_1:       /* Basic Control 1 */
         if (value & BASIC_CTL1_SOFTRST) {
-            allwinner_sun8i_emac_reset(DEVICE(s));
+            device_cold_reset(DEVICE(s));
             value &= ~BASIC_CTL1_SOFTRST;
         }
         s->basic_ctl1 = value;
@@ -882,9 +882,10 @@ static void allwinner_sun8i_emac_class_init(ObjectClass *klass,
                                             const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = allwinner_sun8i_emac_realize;
-    device_class_set_legacy_reset(dc, allwinner_sun8i_emac_reset);
+    rc->phases.hold = allwinner_sun8i_emac_reset_hold;
     dc->vmsd = &vmstate_aw_emac;
     device_class_set_props(dc, allwinner_sun8i_emac_properties);
 }

-- 
2.53.0


