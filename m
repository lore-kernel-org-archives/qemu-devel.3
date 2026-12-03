Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D55606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5QgjE8X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMW-0003o5-EL; Wed, 02 Dec 2026 19:07:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMG-0003ku-2K
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:35 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuME-0005rt-38
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:31 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so2477459a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256449; x=1796861249; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=itTRsn1Y3Zy+5kWbwgchu4Zr6C/cl2398trKQkOHlUw=;
 b=t5QgjE8XdtVCWX5gbEheUOvwOylzC+Z3c6eeiVhGAOY2W+USsaYE+ktxY+Bh6jreCQ
 idDljcSE98RWYCaM++/mfnRbs6LAxZpBdYyksYmCqwPCZHyg+hvocebgUrwGSBi5SfKv
 2lSI/IsvNAbvaSoQbeMH25brjl+QNZ+BBm1PC7T8NSm3pSiOtDNiSYKNrV1b3bT45v75
 prC9VD2OTHxIrpdkqM32NfjD4Sp+7iLCxNo5ysPqzE546o8N4iVj8xcUUmJgSPqbPT5x
 Ye4BDLOsztSij7CyGi4tGMlYHWCMBhJYrSRbrTVwIhelUQJ5jqDkllItv+QvtqunkjPx
 EI9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256449; x=1796861249;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=itTRsn1Y3Zy+5kWbwgchu4Zr6C/cl2398trKQkOHlUw=;
 b=obd9v5hiw3mLPTztxrDnHXqMgG0IhBK0Ger1Zj4zIq14a7iAb80jcIuX8EEv+P0vha
 1qFAKhyDvHIV7T1V2umx/vLP+jNz+zzdDqVIyT5NooHg9z7Ux4K6uRg3Pw//q7Ya6YPH
 dr6G/g0hiMihDTP/FlMUkaGR2Z73CD0crXOrwLnP7JPXgeVlNkXV3aDX2qqvBs7HvK7D
 YeCN1NaXPYRuWCjAm+aCRBHyEqaoEtj7uBKJI//UCZOK7Y0dHk+2U+4Ri0KTqE+Iioc2
 jZK7pFBwkGDFw0IDQWQprKcjXvj5SIkQi8v0CaA+TH1Rp5zJMHuKv89StqrLE8XnVBC6
 TN5Q==
X-Gm-Message-State: APuU4Z8/CcCUYw7hmMNESs+NMOdErVhqvn5527OEwUs/xgbvf3bKLllf
 mtmmmkV1bYxlHLGFsoM8GtzFCy2Sh/iJKByKiUCfwVD8cfT/ug/fkWEzX0wqNDvL
X-Gm-Gg: AZFdTZecc7Rjt14e1DqhBY1N7rk3b3+25drInrYz/BYkVeNJS09PnxWBKu4HZh/DVg3
 3QrMqHnk8BX3BXJPFQmJzybGx+Fzd5QP7Atp8DG61LlHDKZX6nR+V8D7+UUHnw1jjsvXwqXGH86
 qhxsbLrQLu20hqYkyOmYRSGiuXkxJgv0ugkPdjhEMpmMP8a6cfJh+elitpfAxOKUTBGke+0d3sS
 h+jDOIhmhj+b7+Nh579ZSZmptcxm45MoKF9nzNM8atVD7Sn8gyi3ZLot8LaFJlpS+ZViZHSCE5i
 In1s94ndZn4TX0wrs4d+kJvz/14QgSlv3JFs0y8poZT8wKGepczrK+LNL6e7LEtBzDUB9n4l4Yn
 nnH/2c1JR89WBR0RvTGYZ5yNZ78zIcrlgDEC721NXIyDfTcs3sgoDn1nm6O3icjSEoKP2pnA7r3
 Ky/bL3IHv+JScjXD6L5jz5/UJEVcPxRen7cSBoaR90u5kYFSodfxXAcXori7l8pfz59oeyYTYTQ
 uPxyu8K29DfyOVsk3btoO6RBKSxHKv19YDyTVqfNHFPgp6FcDNzKDv8WfGxo2c6BZ0iLiQyLsxp
 bZYmE1jKam0NvlWsmT4i2VhrRWVqRRY1K8dvrADo1vkHzETU9MhKlG4Ql8LnX255hU4+/dpdxT0
 beedWx7dfJT/ptAFfLOLV4E0ER3wFGbQ=
X-Received: by 2002:a17:90b:2701:b0:3a4:acde:1e3b with SMTP id
 98e67ed59e1d1-3b41c8dd232mr41762847a91.13.1796256448469; 
 Wed, 02 Dec 2026 16:07:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:20 +0000
Subject: [PATCH 09/17] hw/net/opencores_eth: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-9-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
qdev_open_eth_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/opencores_eth.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/opencores_eth.c b/hw/net/opencores_eth.c
index 5a07bcde09..fc304640bb 100644
--- a/hw/net/opencores_eth.c
+++ b/hw/net/opencores_eth.c
@@ -741,9 +741,9 @@ static void sysbus_open_eth_realize(DeviceState *dev, Error **errp)
                           &dev->mem_reentrancy_guard, s);
 }
 
-static void qdev_open_eth_reset(DeviceState *dev)
+static void qdev_open_eth_reset_hold(Object *obj, ResetType type)
 {
-    OpenEthState *d = OPEN_ETH(dev);
+    OpenEthState *d = OPEN_ETH(obj);
 
     open_eth_reset(d);
 }
@@ -755,11 +755,12 @@ static const Property open_eth_properties[] = {
 static void open_eth_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sysbus_open_eth_realize;
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
     dc->desc = "Opencores 10/100 Mbit Ethernet";
-    device_class_set_legacy_reset(dc, qdev_open_eth_reset);
+    rc->phases.hold = qdev_open_eth_reset_hold;
     device_class_set_props(dc, open_eth_properties);
 }
 

-- 
2.53.0


