Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89832606A33C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBU2a9IQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuN2-00045x-Mg; Wed, 02 Dec 2026 19:08:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuML-0003lt-Ed
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:42 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMH-0006IX-Nt
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:36 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so2879718b3a.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256452; x=1796861252; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lCvZAJVXlAj+nxy6CPbRd01dhbLbjuD8z/Ay/YqRWVo=;
 b=BBU2a9IQM7eRN3g6ypVD4JgEqckvv88h7hMLR1aBYynAFDHWuJTGK+rUkByvpAycW6
 /D9D6QyVFOCxKgihGjerO0ckemkBKgsU6Aakn4vtKatjxDGW5dGZjwknM7bYlnEDYOEy
 mC9P0zwz6YGAJVfVI0eon3RPmPS9ZrleNWVSMNrTBY22c7q7nlPpAHKtoTOTJ41zOP54
 Gazkx+uJsUY6PqvhWOijvtag2y5F49dux0Lt9gkXD+fKG75V4wwzx9fXGqzBSd7zRTUV
 Dvl71iavz0MLM5Phwi5GwKcxRcx59SxezI8ml3R3ARzDAu0sX0xbsZ2JDV6qp3L6UoRV
 c62g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256452; x=1796861252;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lCvZAJVXlAj+nxy6CPbRd01dhbLbjuD8z/Ay/YqRWVo=;
 b=duR3EWLPzz2yLh4r49AG3COJ2UeXIw5gNNAxqNdMco3I1Agp/Tr/slTEuypiitQ59b
 4tG1XzX1S0zyfsDXArtg24P40Q53VFidWdQfZWGt7riWaQ72YeRm0DanRUTsjNi0Y+9v
 2+/z60ApPr8A9v/5xGYXqS5bi3p+vae0NiO1Lm/SE2YRuJmT1Xg/YK6k7AdA/WZ4lPm3
 p5NC085CLpyYB/pHhRXreUBC1k0YvkaH3brpG7kJl5HrQuz0vhNoSzwx66cl1D0oVpYO
 WNZjFW7Gjl6RmhWnt3rzOcv9VC6/QHB9ouz3HAAVoqhKyZbQ9GH8RRAoVAe9g1PurWTV
 SE5w==
X-Gm-Message-State: APuU4Z8ye3WeLzNTdFhPe1XcN3010RlnBdGPn8FluzB2jEpYu71QJXZv
 bHEAXO6qxwTL/3Rf4SmhG88X3tWXb9zBXQHN41r/vftmSEUPDvbOTFCGzN/rI1S5
X-Gm-Gg: AZFdTZetPb6qD+yvCwC3+V3eZXO2xwK1NZAmw3soBQo5duavwHT76khapwfnTtVNg52
 B9GZNr0uFoac1haGBcnuz04gT38Vxfx1nkz9cuH60VBSqMy1orT/0cPlrmzoWfyYK0iDr7BL40Z
 eSd/Ns9/E5WJVkatAOc6gvA/LdGV8JgjKloyMO8NvRxTUzSz3GihsSZ34OTNtxDdYnOzzuNPVOe
 WLNGRs0IhdQlqxlf1C8+ejiQUp7gf1gY2jrcjGMTsZHCfhnr0XL+GrdOabbnAMM8iW99/AB+JCm
 jJOdO7JkH9YvM51P18EeD2bEBt7vmcB0qtbC6jn96LoT3PiuIAwrgWx1F3TgnsG5pg5swiKUa4u
 c7zGXAl3+SNJITxIhjOx5lK2nMr9LupHZ9a3jhEBBlUUPsjsYqIx4iV9yMDGSV1YYbd8CubarhG
 vutveKEBKHs7dOw5Tkw5CvegBAxMK7GH8872mcPVQvADIGjzWsi4LwXk9wdJik0MD94PuI62ID/
 wYukZrp8gHayJ/+S5BDm6yX8OeFn9C07OftMsLGzvzZWXK1TPbXL17eV0h/fuUn4UFGra/ICXH+
 0ahfn5i145tVPhc4kcH4nGNn0e9c4FIsJ1QKG0R0fEs3LNkq5pA4nlWjh0e8blx/2o0ji8UTPfS
 CANx+AzG3965IQ/A3lrP6jGUYK+zk3WguwRAguSj1A+yfy6z09xww
X-Received: by 2002:a05:6a21:2c18:b0:3de:5abb:ac8e with SMTP id
 adf61e73a8af0-4014c754e18mr41774177637.69.1796256451808; 
 Wed, 02 Dec 2026 16:07:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:23 +0000
Subject: [PATCH 12/17] hw/net/sungem: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-12-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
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
sungem_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/sungem.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/sungem.c b/hw/net/sungem.c
index 308c2d0dbd..d7383facdd 100644
--- a/hw/net/sungem.c
+++ b/hw/net/sungem.c
@@ -1404,9 +1404,9 @@ static void sungem_realize(PCIDevice *pci_dev, Error **errp)
                              s->conf.macaddr.a);
 }
 
-static void sungem_reset(DeviceState *dev)
+static void sungem_reset_hold(Object *obj, ResetType type)
 {
-    SunGEMState *s = SUNGEM(dev);
+    SunGEMState *s = SUNGEM(obj);
 
     sungem_reset_all(s, true);
 }
@@ -1457,6 +1457,7 @@ static const VMStateDescription vmstate_sungem = {
 static void sungem_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = sungem_realize;
@@ -1466,7 +1467,7 @@ static void sungem_class_init(ObjectClass *klass, const void *data)
     k->revision = 0x01;
     k->class_id = PCI_CLASS_NETWORK_ETHERNET;
     dc->vmsd = &vmstate_sungem;
-    device_class_set_legacy_reset(dc, sungem_reset);
+    rc->phases.hold = sungem_reset_hold;
     device_class_set_props(dc, sungem_properties);
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
 }

-- 
2.53.0


