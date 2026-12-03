Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D168606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9ho5zfD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYukt-0001Y4-Q6; Wed, 02 Dec 2026 19:33:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukO-0001QR-BE
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukM-0004CY-Op
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:28 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so8698938a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257944; x=1796862744; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bEXyfbJyLs4tLX2rOtJgJA2WHhFT/2rSTv5BCGVYhBE=;
 b=n9ho5zfDsMVCpdFhoFmFCgN71SB36pcqSUkdqYsk3+3/DmxBC8NEHFqiV5EZEQD1Mt
 vAHoNbrQem986nxoSXT2fDMl06kesy3uGQlb8er3XvipOOyUeNDHPVNbBJafMjEzi/xR
 fbo/rd32mWAq2luC6QWv/sLGIAEWsbY1Vw6DMyPxlq7M5MoIEhdXKwB1qA70UMyN7Yid
 w3gG/cMVyYgap3+F7V0TPI2srcvwRrnUWvGTwIZull/2kyNXr7w8WTJp48TzCQliBbJ4
 pSYFlIP3hKAYtI0497Zd/jJMU2PyMd9VtWqRQuquAHzfr+LuB0RU74+YJOkQr81QJ+tk
 iyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257944; x=1796862744;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bEXyfbJyLs4tLX2rOtJgJA2WHhFT/2rSTv5BCGVYhBE=;
 b=uPtEBpAjgNMaODWiebfzY/GMQXCrkR9jJLSJsCmPt5YxdGHCclL3o1eABm9ecJEG+u
 Bqfqlgd5kiGva6VXrPqJwZMki9t4RstsY6YI213mjWQKsLwMnw1PoUCu+yzwGmARIgDd
 ny0NFqIaYXhDGFEXkwcV3Im364waBr+2FxZ+OFbmFHFrFHaQA8XM3chWOKjSSIw8Dirb
 C7brfv3Q3VTfrM/tkf8c4qNjKaRoazKSgVrkK5+EFw/Crq+bqL0FHQPc7xX0DkAAr+TV
 GtlOMBHac+CVF9e+imi76hrm8FahFFfM85ThdM5Q6Z0NBIbdOqo92EcxLc29k2Pabx11
 LmpQ==
X-Gm-Message-State: APuU4Z//zt7fAeQw36FSWJHrnowELzfj5h9GkGZ295A5IogV4Z+BFEzy
 Gnd8AVBpjuezHoo9dxp3jmP3n9qkrJikuucVFWwYGPp9yEFjRsCkuc9u
X-Gm-Gg: AZFdTZfBIA2Nwg5xDBPx4b+CXbrE55iQZL4OpQcuvdg/xlI72bck/7fZEnAfu9tte1O
 hH5oftBsNhFJQDI6ape/Z4/fWweg5seHi+AyT3pDit2fduzmMQitZqJ5lPS70d2cwmrD0aExIlL
 cxUqi0zX0dNC032kwXqPu3X+ICBc8cl6XCMTdh1rriDI5Fg/Kef6ESTHopMmGmefbjuMVzE2QTD
 yCt9HfxSrzYmYOYxuXC7lzMzB9FGfjNC17WC60in18TxB9fnv6dbMydkIDmzR75fuytyeQBZHoX
 NCfcYc0SQzrmK76ue2gOTsAcIqWMdGXRFxBZzoySiPLU7rlpbMVWv49sApPexiVM9J2gprqQyL0
 vmziz/nLEnTeiK577TIEPldDXYkdJvSLF+YrjEwKS7hbtA4FsaqiGMNhQ4g9FiYnU0d2MHXSGrn
 MVzztxZ0wQ4p8nmEAJD8sGaUCIpCv+0r04wqlc8sDPZdGTgiqfr1gUg1g/yI339674CoeArFUug
 nLsbmagboGukrQa8yYzWiS7wocJ+Q2fxfBCZkKDhhvXrAmDtjhBCv7+CtdBoAo6JZV+OJGWrTe1
 hWPdSwkRDVMtwktFQtJQi7dXRnzW7xCld7Jckcn82ry+aWumPeMra9I2Yh5ElE5I4vdeP/87ZLI
 RyuQcPzuHbwWu423oUp91Lt9yPU6nTalGLt4RFlAO5GIz/jEsEWb6Rw==
X-Received: by 2002:a17:90b:2701:b0:3aa:fdad:7d6e with SMTP id
 98e67ed59e1d1-3b41c8d9224mr40994147a91.10.1796257944358; 
 Wed, 02 Dec 2026 16:32:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:08 +0000
Subject: [PATCH 4/8] hw/net/lan9118: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-4-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
lan9118_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/lan9118.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/net/lan9118.c b/hw/net/lan9118.c
index 072a741d81..d713054fe0 100644
--- a/hw/net/lan9118.c
+++ b/hw/net/lan9118.c
@@ -389,9 +389,9 @@ static void lan9118_set_link(NetClientState *nc)
                             nc->link_down);
 }
 
-static void lan9118_reset(DeviceState *d)
+static void lan9118_reset_hold(Object *obj, ResetType type)
 {
-    lan9118_state *s = LAN9118(d);
+    lan9118_state *s = LAN9118(obj);
 
     s->irq_cfg &= (IRQ_TYPE | IRQ_POL);
     s->int_sts = 0;
@@ -1003,7 +1003,7 @@ static void lan9118_writel(void *opaque, hwaddr offset,
     case CSR_HW_CFG:
         if (val & 1) {
             /* SRST */
-            lan9118_reset(DEVICE(s));
+            device_cold_reset(DEVICE(s));
         } else {
             s->hw_cfg = (val & 0x003f300) | (s->hw_cfg & 0x4);
         }
@@ -1313,8 +1313,9 @@ static const Property lan9118_properties[] = {
 static void lan9118_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, lan9118_reset);
+    rc->phases.hold = lan9118_reset_hold;
     device_class_set_props(dc, lan9118_properties);
     dc->vmsd = &vmstate_lan9118;
     dc->realize = lan9118_realize;

-- 
2.53.0


