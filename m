Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA58606A33C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7CtPj5z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2RL-0005Hy-Vh; Mon, 30 Nov 2026 09:33:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2RE-0005Ba-Ef
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:33:04 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2R8-0006m8-SZ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:33:04 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8c5ebbc5150so7140988b3a.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796049176; x=1796653976; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uM3oPkSknZj5n02Q/i4motKmMNn3DENEvYYd9QWWDrk=;
 b=b7CtPj5zAz1F+5gxUgaPsgdaoEe8nks9/ulVwdyMKD+GFEYSSiEBe1QexEbnvevPmY
 XeJC6LrQ4f6USBlXNbUqmP7QTbWK+WKv/2FHy5lxcWJzBWVVNiQpG3TKMaIIHa62oYee
 xs8ZYRXJSEAR+kB+n90Ed9waFE36a5nwL6XHZpOWEpoFPr4wFNA4/AaXV+GqkvHHHc20
 fN0ZedgAsLnEPV7x/jLIZjqugNCTh5yW31HnpYf4d3JLlgdO203+xPwXQI9bdkTSISKl
 Cvfb4rh4bA2AcjOUp47e/zl8SWjSfhhEyjooO2DhmdOgLBRX3qTrfuMn9+Cskqcsv6PV
 hTzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049176; x=1796653976;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uM3oPkSknZj5n02Q/i4motKmMNn3DENEvYYd9QWWDrk=;
 b=L8IK0a0DveaV4GreGa24Mmsk3d0IJPS7B2QDt77mdkCCTm1l9yX7+wG2vZGw2v5iw/
 YXjpeL/b4tFjW06/zs9LrbkbKUvNdGD17MnJji0YHI6vL5U5Vx1LS+Dum3UlPSA/AHtW
 FbVefndaG1BUCtVIR7cfV2WC7qfSlbq5kQ+wYM9izVlzZC0rKk9EnQyLH+NT05fFd1i+
 IJZJBs6q9jFBlH3sdWZufIlo1IELF1VymKuOZtf4AwW0LUGbmP9TXwzbF3AyxROyxoD4
 pgvkgLkH62Of5wKs2tAeSFFpyeTb+dUvM2QWwwPSL8NzvRdRKyKpEwPB/bEtWZbsVJ+Q
 lXzA==
X-Gm-Message-State: APuU4Z9vteGc84q6PIrgIpr5Kxt6Y/h8EWxnkcYEws2xevD21w/+RKqi
 7XWUgFpZW2YqsAqUsr+FzyJ11fMPSolDsyFW70RKx9agUyL0dhPwN4rW
X-Gm-Gg: AZFdTZe4Sl/4SDKDzyVugPEVJ946iYxv69OJ8pIc8lcfIg0gR03ntLuKaz/T8783ArV
 qu437n4wvQ49GKD5wtWYLzf91ca+MWbITDp4aDzWvJDQlXugqJ4YTm1x9ZCd/R42X8XUSbQEIru
 qQvIJPiY8yl2TmGDAsNIbOSLM3o2b57pSXGNb+Yp2C99HozYDMVWZPa0F+ZQwMVl8uEjrXi7Lcm
 rn+Nuf7yFh68yJHPNbKxgjp+qikggk2S4oX0n0knidi+EKJ8luYXawZlN14OipS5nh0aGmAyAl5
 Hdyg2Lp9k4GkbpY6K8uY3e2Xf6SXh5N+OGlZlFV46BhC3/uYgGAS7c/ur1/pyc8UOfopIv+8X+M
 UU37mYN1Z9VK/NhN4BJRRT8LDmChwY2Mu11dACzWQqgLdT9xPGYyLcp+sgjlm4+fs8RR6IxarYa
 VyBbJDwG4ZV1soZRRzEfaLwRD/LZ1DdTNoAK1gTQ6EFAYE0331IUncjiy3uBYJLO7npXdARzeW+
 GD64kXPITpPC6PatFZfzUeCQ8I+MIusQGuGu6MNjl8B3f/dzK66MCCW5E3QujQmG7oxxPVW3Cnp
 u6JfEok+2VEgoGEamIXzW5bdzbuUhKTGlQlqfv01ZAfBk9dLYrLlJCRmZFba0zOg/+lLlhIYmIX
 2IHgCZsnN8ntuTmL+uTNOnjZmp4kpS3/YKCf5TQ56xVEo8VG7GUnZ
X-Received: by 2002:a05:6a00:450c:b0:869:84b4:4b36 with SMTP id
 d2e1a72fcca58-8c87b4f3436mr33438016b3a.16.1796049176392; 
 Mon, 30 Nov 2026 06:32:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cfa0sm17685591b3a.48.2026.11.30.06.32.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:32:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:32:54 +0000
Subject: [PATCH 3/3] hw/input/pckbd: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-input-resettable-v1-3-e5c5893abf4f@gmail.com>
References: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
In-Reply-To: <20261130-input-resettable-v1-0-e5c5893abf4f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42b.google.com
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
i8042_mmio_reset_hold() and i8042_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/input/pckbd.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/hw/input/pckbd.c b/hw/input/pckbd.c
index 0250252..b75845a 100644
--- a/hw/input/pckbd.c
+++ b/hw/input/pckbd.c
@@ -682,9 +682,9 @@ static void i8042_mmio_set_mouse_irq(void *opaque, int n, int level)
     kbd_update_aux_irq(ks, level);
 }
 
-static void i8042_mmio_reset(DeviceState *dev)
+static void i8042_mmio_reset_hold(Object *obj, ResetType type)
 {
-    MMIOKBDState *s = I8042_MMIO(dev);
+    MMIOKBDState *s = I8042_MMIO(obj);
     KBDState *ks = &s->kbd;
 
     kbd_reset(ks);
@@ -753,9 +753,10 @@ static const VMStateDescription vmstate_kbd_mmio = {
 static void i8042_mmio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = i8042_mmio_realize;
-    device_class_set_legacy_reset(dc, i8042_mmio_reset);
+    rc->phases.hold = i8042_mmio_reset_hold;
     dc->vmsd = &vmstate_kbd_mmio;
     device_class_set_props(dc, i8042_mmio_properties);
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
@@ -824,9 +825,9 @@ static void i8042_set_mouse_irq(void *opaque, int n, int level)
 }
 
 
-static void i8042_reset(DeviceState *dev)
+static void i8042_reset_hold(Object *obj, ResetType type)
 {
-    ISAKBDState *s = I8042(dev);
+    ISAKBDState *s = I8042(obj);
     KBDState *ks = &s->kbd;
 
     kbd_reset(ks);
@@ -944,9 +945,10 @@ static void i8042_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     AcpiDevAmlIfClass *adevc = ACPI_DEV_AML_IF_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, i8042_properties);
-    device_class_set_legacy_reset(dc, i8042_reset);
+    rc->phases.hold = i8042_reset_hold;
     dc->realize = i8042_realizefn;
     dc->vmsd = &vmstate_kbd_isa;
     adevc->build_dev_aml = i8042_build_aml;

-- 
2.53.0


