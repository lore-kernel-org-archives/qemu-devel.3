Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBA2606A333
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ns65l2K5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYukX-0001Sn-S0; Wed, 02 Dec 2026 19:32:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukQ-0001QY-9S
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukO-0004Da-CZ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cde827b7b95so5047904a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257947; x=1796862747; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8UMldD3CX7lebymeMXQgIVWLwHZ5LADmYiNLsFLlCrU=;
 b=ns65l2K5b6D2KgcXLkVx7vXL6/1Rcp6/207zwMaMASgkTQGpaWxoaaSCQNah2hLaJO
 obe8lNEcT4HtrhJkX89pzMhq2FqlyeQfpB/h6vsgKSpP9blrlShr3zf5v7gaZZK/nERs
 baeuHI+DBg/I/NG88rv7wczaHYPA7GZ6YAyvDrjuDoz+xu7xYuS/VKvD5YbwEDt7oQTs
 bR39S1KdcebjFwTbvT7onCblN3GD62b7C9wroAtot9SVR6qIv+NEiQvKxWey9wuPTXNx
 20YalCvPrgJrHuszECRb69BW9CsSSuGxvHZN4WmG4jucuVcBi18nblT+rCkVOA6VBlnd
 gYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257947; x=1796862747;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8UMldD3CX7lebymeMXQgIVWLwHZ5LADmYiNLsFLlCrU=;
 b=ou5R+x67H1H/UxSVf31LDkt/ne9rz7+bWaHa0sRrYdmb02BX0rG3kREbVNY7SiBLK2
 LmXIvdrKEZCTOtvjOm+aPe23za7m/DKIF6Wms1/uKBanKLVJFPOumBNtrQjXZgV2GdZc
 +MMgJywADS9vt563b+8/7ayd+Ctsekw3nJOisQoQTenhqC2mWq2yOAVAcbA8D8ClQOES
 1x7JBsz7J4ao0snLB5vGhPrka31B0IBwC4zDPANbKniVMo9y2ytgSp7u4nVu2Lyq6e3g
 XALBeIUaOuvWJeL60sLqyOvNAxV+QxPrL1PQklpHWAz5kz+pkYMOE1Z+b+VCLAUxFjGu
 Ijlw==
X-Gm-Message-State: APuU4Z9R7vZPx3DwcLOo24oYjQgMq9OWGhMF0L5/dILuZVCTILKmh5UJ
 tgMF5PRoQBG0xk/KJnPkk0tfkU6AKIQQiVduhqLdYdBolqcpl1wdtMa+9a0bwa9C
X-Gm-Gg: AZFdTZcfp+axNCiKbesGVLLLrtjoBOMZdj3+pPbmYkKij3YIlm23vTFUGxcqqPeDgKs
 7UKkW/fHRxz9Gp3kJQ40fzv2FbE6JF+IlUfYVrHp2tREKiIPy0YXoFzERxHyNNPgG+xcB/xzaez
 dk4VSYBLthzvGkdnowb1rGROK8pyK31UXT9XTwoK2YFktDafAvfNIaTf6Bz0FdwqKtQFA40WOPN
 cLz4ChxC2/R1vwlJeQ5sO6CedXU3TiM+TylYhG3KfF02Yx4I5aIZK8ip8fa/5lZM7TFt6CRYen6
 Ej9oab8fi1X8380bitzrgJBroh2JphT1tf0nTLTrOQnAdVfb3YX1PJnZeTFCjMGp7OZun4YqOw0
 iJIyot8AjMdIOw5uY/sA22cHOeJCsxWuKBLTXOwR0YK8dvfn8vhyDv0NbLY1rUI6CvFBv0+dH3y
 j/rzrx/jw9YV2Aw9gDCJ5ebge1cjjPjB7eWV/GYHR6yhW7m2N6Ddqbz2PQh212q2w+5e0cw6+/M
 UimH6nrtFBM3QbRXWbsYxxJ4H8bgxF8KEkFjSO3s3x9K0xuWRYlU8nf0opfcUdLaxjfoEhplrDY
 aeaqzfE9fz+WtYw5ok3G6Fd2yRBBo7HEGW4/WN2FLhQuWRRvE+B3DTml6Hqr8ehuh5iY9Powehm
 7o7kfCnCkBU7pvLQfPU2cSedSqpuwiDM=
X-Received: by 2002:a17:90b:2f8f:b0:3b3:ba43:54c3 with SMTP id
 98e67ed59e1d1-3b41c942998mr37871010a91.33.1796257946979; 
 Wed, 02 Dec 2026 16:32:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:10 +0000
Subject: [PATCH 6/8] hw/net/rocker/rocker: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-6-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52b.google.com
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
rocker_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/rocker/rocker.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/hw/net/rocker/rocker.c b/hw/net/rocker/rocker.c
index 910dce901b..49f8d8b4c2 100644
--- a/hw/net/rocker/rocker.c
+++ b/hw/net/rocker/rocker.c
@@ -727,12 +727,10 @@ err_out:
     g_free(buf);
 }
 
-static void rocker_reset(DeviceState *dev);
-
 static void rocker_control(Rocker *r, uint32_t val)
 {
     if (val & ROCKER_CONTROL_RESET) {
-        rocker_reset(DEVICE(r));
+        device_cold_reset(DEVICE(r));
     }
 }
 
@@ -1431,9 +1429,9 @@ static void pci_rocker_uninit(PCIDevice *dev)
     }
 }
 
-static void rocker_reset(DeviceState *dev)
+static void rocker_reset_hold(Object *obj, ResetType type)
 {
-    Rocker *r = ROCKER(dev);
+    Rocker *r = ROCKER(obj);
     int i;
 
     for (i = 0; i < ROCKER_WORLD_TYPE_MAX; i++) {
@@ -1477,6 +1475,7 @@ static const VMStateDescription rocker_vmsd = {
 static void rocker_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pci_rocker_realize;
@@ -1487,7 +1486,7 @@ static void rocker_class_init(ObjectClass *klass, const void *data)
     k->class_id = PCI_CLASS_NETWORK_OTHER;
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
     dc->desc = "Rocker Switch";
-    device_class_set_legacy_reset(dc, rocker_reset);
+    rc->phases.hold = rocker_reset_hold;
     device_class_set_props(dc, rocker_properties);
     dc->vmsd = &rocker_vmsd;
 }

-- 
2.53.0


