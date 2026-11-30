Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6550606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6XfJrzI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzRj-0005OJ-Ku; Mon, 30 Nov 2026 06:21:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRE-0005Gb-Qy
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:52 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRB-00022J-Ok
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:52 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso5376618b3a.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037648; x=1796642448; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0QFfvm93GqLvaQBszsM7EuWWKXXeTLBWKRpXLrmrj/k=;
 b=I6XfJrzIYU/o6dea8T4vL8dBcdFaOLfaAdeaihXwcKo4BOQpp6GnMc/0UIIOZrduVh
 KNjpn/pcFqsjUI2LuZZdK6anZHRjRXB14UdP5XNgO61s/IpZKXvHeOC/M1U0Z2HPFtEE
 Qu5b432bsHukdSYCbohT+kRciSJvaxVfmUXKpfRAFCVlcWlG7/pDqDCTMoOR/Qb6ygkP
 nC3rnmFvO4RiGsTKF2rvynmqhoyHkXaX+X6UNySdeso3uH+n/jfvbFx9uw7ceqHTjEHI
 7Vve0I1ZqA0wjyXPTtzJM1y1JswlMPGIKtgzU2gUHctufD89PZjCviDuCQNrPK6PjYDr
 ewYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037648; x=1796642448;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0QFfvm93GqLvaQBszsM7EuWWKXXeTLBWKRpXLrmrj/k=;
 b=1gmPgB1g7SNKXP5WhTNJBTecR/N8zNjKlsjfQyXyynkGXSQ+4vbW3HI4n0x5Pml6SF
 nW1LMyY1wW8BiC2xiHZvKuTSZfjl7Ozkc4iqzU8T1BQOaEvJbc3JpdJkX3F+Gr/oK6Ti
 5OyxYYUEnXMaRfgWpdI9A34sCyb8FLDSE3LpJyptBQamggO0KZ0STSByotgoRRCxmMkk
 CYcR8qe2cuMvXxVGp5TA5BpkPizOCvSQDVK58sqdyyT/B8W0/rP7n4/2HNPJfqfD/IaY
 7uySIQC+Qtk2+ht46sLQI0JCO1oJfCE577jRR8G+diyVtgWba+z21C2S3/fHUw97QdCP
 1acg==
X-Gm-Message-State: APuU4Z8vmJWSnTNU+lGOsZClfy1RMlyTKynQyfhf0ugsN7ObRlMO6HIT
 PdexYfMS0OWQrEcjVBEY0gYQO61Js/t/46OTBjyLVjQB97Je0jFwjVoHo+JDUPEd
X-Gm-Gg: AZFdTZdoG6fsIb0HgOXIp3FzXvmHU+LQ/e3F1ZoWMkQ5JNak/yRxjCyHVhaMZPiTiW2
 Ht07Xk90Kbwb3FwpSPKqQcWelszQEXGRVW8RpftUbQn3Uq7eb6dComgOKq2aDXG7T25+hsZn1E7
 J55bzlL7HqRxKkzOEWtDdlFRL2FGQr+YXvHhjqRXPPjjB/RgZ4evc6x6Hu4b0+vdYyKzn420PHO
 gBgIbZhGEGyGnfFYPp5es6Km7MDuZSfmSGrSA3GNmHM0v2WbFYSK7drSvyySCHclx495dNKgmG9
 FtItGJ0f53gc7fSMGDSwYxrNXBMEsF2GJDnaHd3Or6TrVDlcu5GDAw9bkv2NPNYzhAi4VawJ7af
 1uGUbAzuuYKFEhWYwqtJ0zKn9cG6sHhU332kGgfom8/kxYHR2RE4YDj+9bqUDB0SZRXbkjA57q8
 hy/IKqGtJLJjM8jh+hJldbUQVOkQKta1JxHO3+S4M3h8/o9qZuLHgNh2wcNbQYmfa9EwQWDcCEn
 bpAmUEbsuCxz9rGl1cmzz8uHTLhMMze5UY0lpUF8D2EXzRIzCfT/9njD+/4giChiFeevn/1peGv
 qRoWCZwcPvDu1DmmsqSiG7sbmw7aW4U+WFJVO+6c5kfO3fIcrTx4nZk6WYtgr3Wfk7iSizO+Hnf
 lN3J/Q/B1hVyCQbWvLbtmx4k893Tsa+w=
X-Received: by 2002:a05:6372:458f:b0:40a:4e99:c664 with SMTP id
 adf61e73a8af0-40a4ea90cc8mr10539296637.0.1796037648260; 
 Mon, 30 Nov 2026 03:20:48 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfc8829sm17847014a12.8.2026.11.30.03.20.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:20:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 11:20:43 +0000
Subject: [PATCH 5/5] hw/watchdog/wdt_imx2: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-watchdog-resettable-v1-5-e6616b35ad64@gmail.com>
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x429.google.com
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
imx2_wdt_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/watchdog/wdt_imx2.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/watchdog/wdt_imx2.c b/hw/watchdog/wdt_imx2.c
index b4196de..e526c34 100644
--- a/hw/watchdog/wdt_imx2.c
+++ b/hw/watchdog/wdt_imx2.c
@@ -43,9 +43,9 @@ static void imx2_wdt_expired(void *opaque)
     }
 }
 
-static void imx2_wdt_reset(DeviceState *dev)
+static void imx2_wdt_reset_hold(Object *obj, ResetType type)
 {
-    IMX2WdtState *s = IMX2_WDT(dev);
+    IMX2WdtState *s = IMX2_WDT(obj);
 
     ptimer_transaction_begin(s->timer);
     ptimer_stop(s->timer);
@@ -301,10 +301,11 @@ static const Property imx2_wdt_properties[] = {
 static void imx2_wdt_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, imx2_wdt_properties);
     dc->realize = imx2_wdt_realize;
-    device_class_set_legacy_reset(dc, imx2_wdt_reset);
+    rc->phases.hold = imx2_wdt_reset_hold;
     dc->vmsd = &vmstate_imx2_wdt;
     dc->desc = "i.MX2 watchdog timer";
     set_bit(DEVICE_CATEGORY_WATCHDOG, dc->categories);

-- 
2.53.0


