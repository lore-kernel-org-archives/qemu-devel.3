Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223C5606A336
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yDPz5P/u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2ES-0004WK-26; Mon, 30 Nov 2026 09:19:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EN-0004R2-Mj
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:48 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EK-0002On-HT
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:47 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f11330e550so16886845ad.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048383; x=1796653183; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t6NMO8Hh7/I8KNkR53IK4aHqdw4fYbczIldp/pxI0X8=;
 b=yDPz5P/uk2cWuQSAVhOmdZzoWtf8uLfNRa2QmK7z2sXyKhe059jlZr29+Ku/8ah2jT
 CQw1mwhVZLi1/YJ7ESabqEXXoRgARy4pRfoVhfWuY+V4V+mIA2ZrfKVgTMJdbNK9aYzU
 44odSXKkbloE5QnS/ICZ1yBf2DKJ9aDFxpiFDDofmR7Cy4Tp2DAoMD97uSbZBAh2MTIP
 zc0PLtvn2VWhg6nxgQUOOoWyn/VPJslJGIePSHC+/m0cd0B8ERDrs7WSEk8p09Trwm+t
 ZgNy5nKNhGrZUnYBX1pTSoNt81CAw+TWM8dpXZS6nAT4o75m8FSHRECio2kVz8cnRk3Y
 UDfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048383; x=1796653183;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t6NMO8Hh7/I8KNkR53IK4aHqdw4fYbczIldp/pxI0X8=;
 b=Gno1iT4ke0vf2DJD/CxpNAwaPldl4FuS5MlxBjTQDKLW475uQhDeWoJINzP434u0Tq
 gZDgSVVIpSHejrzmEZUSoYFMrv3q2WdQejTXAkkIibEH7yBRRQPBn088CGdYDqYYvWBa
 EcHTDeHqFmj6rnjDL2spzpdtz79UnmWftd2hia8uC7H5XXYhcgXrjg7paZTearmOvfFK
 BKstSf7zzGQPM4YHNvWxTSnLvPEKlV6lfhmjRlA3IfPVuehtbTEKBgE6Fa07TOWyS/7l
 +k7R2kucoJ97LDLJdZ0i7lZmKJgPHBsJI6pJrHgOaAI283exEyzZcmxIuxIIfF9vY+M3
 xvkQ==
X-Gm-Message-State: APuU4Z968T/XsqtYtVnQ/TrtCZvYaTGeNMgOR778p2oCLsVqimj1Ggie
 pY1S+DyZ7OTUWrRY3aGHfVqYcZ/dFcRAdEomUAMNMV/N9X2+LZsj5ym3
X-Gm-Gg: AZFdTZexUGEkh2FcWwcHzce9LVIgoaxzl0wf5LqHq9v5fONsaitNqxOW4xktnNXk5bB
 SgxPkG2CWe6ik1eMC0J23cXskHewxYgiDbSlM8KRQl8Iwq71Pqa262OdQVKedQNogTrJWEJhKgg
 VZOhdbqxmD0Fbu4jN4R3o98BPhxSpcz1OYx9YEn/2DxZcdKKoo9oQDvB7e9lvMfVfnJ6ncWHu3Q
 cOwDJbpy1vH2Ylr/k23kidYp5Ebrf/uAKpABdKaqVrPjio5L4KJ2fYVhqT2CFZhwGwAowqJXKuE
 jasxGVeBEXA55YVcRjMyYueZiWmdelhCOdzz6Btghn1c0UE4KzFCcj/TAaYQ75gN9RbseKiQ5iN
 dXlmL/GfOcSrfNXDUdCMwvoYvR3weXFHTl1o/3nkNSnwqYBiTH00E+S4D7IUqc9vgC26w6gyHsq
 ytu4RwXK8cVptfNj+XKZSs9h4LzBkwi7cHYfmWlsYDZpE7YQR0433/g/vqXSWKd2Y3Vv8D1Zlpr
 xCKiCkDv9yS90JJ2SWley1pxEBNAjwKoWjKsiIotKtyJs8fxtwWRXw7SL8ulqXN1SuRcuDb1eKM
 v1ZMQgcLtqQLvCix3Y6jTrFKkpT59nnlP1vHEPH6t/c6ZSsRdH0Idi34uJ5hWdR0em/uM8ZZPBE
 86LdRZI++M3cKq672ucK5E6lqe6h43us=
X-Received: by 2002:a17:903:19cb:b0:2ef:e864:e102 with SMTP id
 d9443c01a7336-2f03ef5a35amr355975935ad.6.1796048382745; 
 Mon, 30 Nov 2026 06:19:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:42 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:37 +0000
Subject: [PATCH 7/8] hw/sd/sdhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-7-363b45b4769d@gmail.com>
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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
sdhci_poweron_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/sdhci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
index 1e70e1e..277bd16 100644
--- a/hw/sd/sdhci.c
+++ b/hw/sd/sdhci.c
@@ -332,14 +332,14 @@ static void sdhci_reset(SDHCIState *s)
     }
 }
 
-static void sdhci_poweron_reset(DeviceState *dev)
+static void sdhci_poweron_reset_hold(Object *obj, ResetType type)
 {
     /*
      * QOM (ie power-on) reset. This is identical to reset
      * commanded via device register apart from handling of the
      * 'pending insert on powerup' quirk.
      */
-    SDHCIState *s = (SDHCIState *)dev;
+    SDHCIState *s = SYSBUS_SDHCI(obj);
 
     sdhci_reset(s);
 
@@ -1696,10 +1696,11 @@ const VMStateDescription sdhci_vmstate = {
 void sdhci_common_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
     dc->vmsd = &sdhci_vmstate;
-    device_class_set_legacy_reset(dc, sdhci_poweron_reset);
+    rc->phases.hold = sdhci_poweron_reset_hold;
 }
 
 /* --- qdev SysBus --- */

-- 
2.53.0


