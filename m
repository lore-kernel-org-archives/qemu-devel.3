Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76580606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR3Zp04I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYukv-0001YI-Nn; Wed, 02 Dec 2026 19:33:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukR-0001Rv-6D
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:32 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukP-0004E4-7s
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b41188c8b9so8711154a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257948; x=1796862748; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aXPxoj6eerVY5Q6hjM+9t7BsvGxu3U0fHFFPfurCJFU=;
 b=ZR3Zp04IGuG0+Oq/nmipu/tMHaDTRpXciwvYbou+XI2A2+RTC3JoJlTXeFN05dKoHa
 u+mMKFNYq5N1qobduFApvPiCSHswbBZ/k3xiwSKptSqAAhZ/Kz34KhoXNnrkZEKtCcmJ
 c26+ycNGXWBFq5Mp0v+Pbc0fFnWwXzHikjJJ1ezmcnxugaLqZw9E8vdhSDnYLamiajhV
 5QyE52nx6w/w13V75/C2XkmUq3cF+kmC+EHn7B3YY0t15RYdGuCCQKJlSVpudHOuxdtw
 QWFDoYybXFt0/MythOGy/b0Iu9QKUvSRJpRH6Djq7XYDW4JpGIw92ULZjXt43P+I9kYY
 Pong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257948; x=1796862748;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aXPxoj6eerVY5Q6hjM+9t7BsvGxu3U0fHFFPfurCJFU=;
 b=uF3/3JFzw/9YdfQcy1H3HRMJ56zrYZFxy2PqW+TmFsZZoZ8QfJQ3gQilMs3rxI8EtG
 /9zZZMENF2RZ2ZUtjKuncUloNEjkQ3qKEQk4MBgX3QYruDcUfHFPEEGOBTkFlA5kxh5k
 LQde4SLGOHGDNrrTT+VehZb47rSz02bHKVp3huE/s0O3qvrzxVm6v8t7tspHT+TkqZsg
 VBgYWOxapajxnWrd92ojZROtMr2Ts0EpEBOedobgas/VQ8lh7ssVqYzHKJWFU+u8Vq8X
 vkPKDzK6ZH/55x7qkGtuuLp8QbRwmo3FjP95ap1Y9oVs9mw5ZGU/+9r/dw6SPfOfEg1A
 yDjA==
X-Gm-Message-State: APuU4Z9IdnT45rsGJ3v/3wP64TNCdir9CqFnsFVPDrN8vJcxnxlK9sGS
 8khuNQLZfBc4vbBWZ3N+jR7uGkSdeTySfVynyZykrifoSj700GWAXGa0
X-Gm-Gg: AZFdTZdTRRNTF/LR2ZTWrKeACxcm9LoJ/mcDhRc2nfLxRSmzvUOHnSFD+6aYYLxY223
 UPixSnhUlLUpR472bXvmmH5BY+GtU0jwEP4uN/u9Szch2vyTKZHcqKL+5e7vrj8bzB32QWBj7YL
 0P1BA/F3m545MOfPBO4dE6NP4nEvrILfF8hYqOUvFDrG68S7qYl5SpAiEPEtNNHtQLqIxAkz650
 brOla8nMQxVPC3QN/N3WwuZBbiPs1nVnMiD8o7diuW6VFuqwLMXvqwy4iMG7rYqjh0R4O5VMHFB
 P+tXoi2PkRmGD8awaW0E8/5fYPfAgMQPwRdx2n2uz6T4u/UhrjpSIRJnLbBU/dP6V3PCZClurJk
 foXhf/A4kuuiPZw8xbfQ45tl/EPhT+hUZW5jVFaeC1CfFlo3sq8BmsvyLeTZ5hBy/o5QY7lj548
 IGmy/63/eukUoxhGCDQkhQK6ikx2CqIuXE2We+S44BzFLmUQPFyjEDOsr+9Bzvq/+z9XCPIZvbO
 t2Ux6x3E292qvzVDdlkTHFJ5NnC0XVbmX+aI1Q0iMiXDgC9Cn7TBo9Y/5spcQ5bQHaf5oPWRiLy
 18n2sf9p6EsQWCkZPFlvLA5qZqBjyJ9mcBTKcOHR3rBcXJoiSBluXyqNJfftfWJNxTnvC8O1+CD
 BaX9OkPDAHmfk9YLLTagKGGlvXmNyPJE=
X-Received: by 2002:a17:90b:380e:b0:3a6:e99b:bbdb with SMTP id
 98e67ed59e1d1-3b41c9493ccmr42534204a91.50.1796257947865; 
 Wed, 02 Dec 2026 16:32:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:11 +0000
Subject: [PATCH 7/8] hw/net/rtl8139: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-7-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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
rtl8139_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/rtl8139.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/hw/net/rtl8139.c b/hw/net/rtl8139.c
index f3d1718921..7463d59f10 100644
--- a/hw/net/rtl8139.c
+++ b/hw/net/rtl8139.c
@@ -1217,9 +1217,9 @@ static void rtl8139_reset_phy(RTL8139State *s)
     s->CSCR = CSCR_F_LINK_100 | CSCR_HEART_BIT | CSCR_LD;
 }
 
-static void rtl8139_reset(DeviceState *d)
+static void rtl8139_reset_hold(Object *obj, ResetType type)
 {
-    RTL8139State *s = RTL8139(d);
+    RTL8139State *s = RTL8139(obj);
     int i;
 
     /* restore MAC address */
@@ -1363,7 +1363,7 @@ static void rtl8139_ChipCmd_write(RTL8139State *s, uint32_t val)
     if (val & CmdReset)
     {
         DPRINTF("ChipCmd reset\n");
-        rtl8139_reset(d);
+        device_cold_reset(d);
     }
     if (val & CmdRxEnb)
     {
@@ -1543,7 +1543,7 @@ static void rtl8139_Cfg9346_write(RTL8139State *s, uint32_t val)
     } else if (opmode == 0x40) {
         /* Reset.  */
         val = 0;
-        rtl8139_reset(d);
+        device_cold_reset(d);
     }
 
     s->Cfg9346 = val;
@@ -3451,6 +3451,7 @@ static const Property rtl8139_properties[] = {
 static void rtl8139_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pci_rtl8139_realize;
@@ -3460,7 +3461,7 @@ static void rtl8139_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_REALTEK_8139;
     k->revision = RTL8139_PCI_REVID; /* >=0x20 is for 8139C+ */
     k->class_id = PCI_CLASS_NETWORK_ETHERNET;
-    device_class_set_legacy_reset(dc, rtl8139_reset);
+    rc->phases.hold = rtl8139_reset_hold;
     dc->vmsd = &vmstate_rtl8139;
     device_class_set_props(dc, rtl8139_properties);
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);

-- 
2.53.0


