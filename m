Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A20606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUcK3A0C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzRb-0005MF-Uy; Mon, 30 Nov 2026 06:21:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRD-0005GV-Oj
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:52 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRB-0001yT-2e
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:51 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so4889804b3a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037648; x=1796642448; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PwvZV0tUO0bMyEZy7hqttYz7i0etOCYIVAM8Kp6mPc4=;
 b=WUcK3A0C7pr2KTDwDrGKj+hSI9cec9kE+SzKgOkHowHNQqlAOVYMO1oBqbe5q7bfaf
 iXop3Z/51MhY2FnyJlqlF+JpNnmtaiuPuF6mb4XWxhRQU4pHYalbGWLRxQWAYouwrjhf
 7HSjysm9BKiEbqUqdGniFTyTz6zNbDIDIK7m3vqbekG1eT9ANPMG6RxIJJgyZ1+160P/
 Ucm5phVV9x1cIYUDKVBWnXxJQ8WttdCsRwhohhpkRL4HJXfn6C9wJOQdIQ0Y5WG8YdkB
 kwPQPRhB8ZCtc0f7FduNjcbqXgpKxw4EIIhjluDNu1yYbQHD1pJCeHfrcZcrVQskFMs/
 KmkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037648; x=1796642448;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PwvZV0tUO0bMyEZy7hqttYz7i0etOCYIVAM8Kp6mPc4=;
 b=N+x7JQ0jeKZsGwvcCrnXOOxGcFIySAHtShp+9bhHEu14CSqC9Q2jvmV9ANTfj4XR+p
 9vyiMLPNCC7Yf+bXuySIgue/MKo1OJ3JmU12PMKAQrRWSr0CZ91kf+d4MMhEYM939mcI
 kzDSBJC3J9qmi1N1kaleslC1jqtUp5VPIqNvhQeehVvNpsLtctwmqgaYHNzGqtiPGxyB
 /Wj5HcakbqA5nDIkwtLhgKjSKqDZnN1ZAJvuiYohU/pTZq34nlrSPoifJR25sa5AVIsO
 Yfh0nPWzUN3CbUWQapMV68wsuoCJDldgtSnj0NZQ02FAR7T6d2ida8OR0oLMU9xzV519
 O1Cw==
X-Gm-Message-State: APuU4Z++Af1DjDyZXm0g7nQtXWJqqMXva4kAUjDYxLXeobZ7R5MJ1GYD
 QkC9xQeoIfYjkJYIn4dZZ09AdDYJNBFgvNm23zGjp79tLOTVg2jmDJKsbNukkXyt
X-Gm-Gg: AZFdTZdBTIeZilNCd16lFsDo25qZkiE2prCrah7zbcp4HPyGyY5l2nFc3onp9axXq77
 HpCen52C/GMqjfp/yw8IyCrsvLUerIybEbY/6HDoYovxt25u3B3Y4+BddpCuHkgCnG30JyL4MCH
 SBm9mJdYYtbY32hXTbw84mur/yk0zlbCUoEPbSFND43gfOOfV1PFDQToml1FK1BO3H3T5/KGHhz
 g0XtKJzVigO1bJHyRiuR2rj1ugZckeX18D849rrFFWDF/X4rptoHDJ1IQZORpeNPaHUdWoUq2oT
 CKaAxZBQDDArJPerkgVWx4HchCa9BZTQ9VyLCz73akuRc/9f8Wl8ndHBfPxMYZiMidnd3s/XXBY
 uFS7E2HE1Uf3sNz3F0RMnx08bRqs0v4aLBG6VNz5b+4Mj0sz9krf0vecOT5zWzpLbhGyrQbPFkk
 3yjSXFXNxlEnpkooIZ/9VhQ4mSEkGRjOfiO4ApKoezF2d2AstPdyHN0UMEA0j/0fCwsJmlkYw6u
 Wc4X+PBRCgZ5LZw3BfpAei79vyf3MXH+qM+EaxykZokfdtU3DUe0nbmvyZQzoQd97hHls+Bh5AM
 ve55RSP0iB8PVNcLpv6Rz1d79HnHLWBTfXtqRngn45c3loJS5GVEBMXp7OtI/Wb4pj7Xw6gEdPx
 7Z5odGK5NNQcKIffArHzyvrgX0gGLmPhc
X-Received: by 2002:a05:6300:393:b0:3e1:e53b:5005 with SMTP id
 adf61e73a8af0-4014c25739cmr28708566637.65.1796037647509; 
 Mon, 30 Nov 2026 03:20:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfc8829sm17847014a12.8.2026.11.30.03.20.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:20:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 11:20:42 +0000
Subject: [PATCH 4/5] hw/watchdog/wdt_ib700: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-watchdog-resettable-v1-4-e6616b35ad64@gmail.com>
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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
wdt_ib700_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/watchdog/wdt_ib700.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/watchdog/wdt_ib700.c b/hw/watchdog/wdt_ib700.c
index 8bf2b2f..1702b95 100644
--- a/hw/watchdog/wdt_ib700.c
+++ b/hw/watchdog/wdt_ib700.c
@@ -119,9 +119,9 @@ static void wdt_ib700_realize(DeviceState *dev, Error **errp)
     portio_list_add(&s->port_list, isa_address_space_io(&s->parent_obj), 0);
 }
 
-static void wdt_ib700_reset(DeviceState *dev)
+static void wdt_ib700_reset_hold(Object *obj, ResetType type)
 {
-    IB700State *s = IB700(dev);
+    IB700State *s = IB700(obj);
 
     ib700_debug("watchdog reset\n");
 
@@ -131,9 +131,10 @@ static void wdt_ib700_reset(DeviceState *dev)
 static void wdt_ib700_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = wdt_ib700_realize;
-    device_class_set_legacy_reset(dc, wdt_ib700_reset);
+    rc->phases.hold = wdt_ib700_reset_hold;
     dc->vmsd = &vmstate_ib700;
     set_bit(DEVICE_CATEGORY_WATCHDOG, dc->categories);
     dc->desc = "iBASE 700";

-- 
2.53.0


