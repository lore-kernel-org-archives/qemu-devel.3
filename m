Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302E2606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ji8QIFGJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr53-0000lW-OK; Wed, 02 Dec 2026 15:37:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4r-0000eP-BF
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:23 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4l-0003ef-AJ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:19 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so8016878b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243832; x=1796848632; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AFjTGCCrV/WssNrVQQKlR0xb1ZtJVgk0o6Y9oFvOiW4=;
 b=Ji8QIFGJNgaajyoIbJUWZgVQgLdp27PZ4i90qhff+tPDlPlJvi+Gx8xH9gN+YvqPTV
 Xi8Jo6El6Zw/DAYFTg9vCrHfV0EoAWJeuJxn6+qXlBFp4kEhXLnMMI/PBA3p1VYM46l+
 vAg78vMiLvw58Vy2QToPBe3yTpw9a9qKiWf80+uTqExVPbx8ZhrJP+7i3mCe9rhsZyqQ
 WyTySKvAQhhn7zcr+Bs/dRUBlB16U1WXnskHI5ODFa1dmc21lIQWcCjmLRCbxRvRNceQ
 TmmRsViExdfJeyRkNO+eegk5X/M8hupbBDW+zrBSNY2gGK8IEBRWiEZ4lkLy2EBrs4O0
 hIcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243832; x=1796848632;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AFjTGCCrV/WssNrVQQKlR0xb1ZtJVgk0o6Y9oFvOiW4=;
 b=g5AN+nRLPXnpKfHz8FDzH1Y6EbP5VFnnUPg8VspViZlLySYJRQQXoRF/bC+HSTXPsD
 0lSzA8tOyuCsiyN7DwX35f/YC42+ApB4wN9cPSg5sch/v0gVlmRDLxwXftTHvTz+w0x/
 X+sYC7hsYzl6/HbwG6+5B4VndzFxW52yjdxPwMU9tMythfreOFX+fG476DqHao1uY07f
 l8+CtYw/aFnNLIFJnZeiXaTw7IvlN9KVmMBiWD7uGWgr1SGZrzuqNUYxLCIty07oFhzW
 hDJ9CgW3RSsSJYq+k1GaRH5icMe0DIP0MNLdOJLyeM7KxsIWX+UT+RlxbCkI0AW6R+Q+
 QE1g==
X-Gm-Message-State: APuU4Z+xMr2rvAH8TbVWFLooGYemd6yHe+IPKJIdNw/3yAfXa52yDhCl
 HcKLha7lj9vPaaHgHAZH5FlfuhCEx9qQJ5Z2mWujgkVreRxuBz0nmI2+
X-Gm-Gg: AZFdTZeb5LE04DgX9Jo9uNOxoEHAMaR/eSbmW2a5Kodw+wr5GtSYUU81D/AcMBdA168
 x+qKWL8gBFYFnYBRQivXgRSbPb+2SI2Izhwgh+lMxKjeWbOf4lDHL1xvJZInOF6vNSON1xE47J/
 QBeEZQWhE5DhFuS5aWpYGuq7LhJqfX7hdSGs8YqzzAS28zyZBNal9q1arAoOfJlDjL8uAQVEKYU
 +i/qEF5pgDbvdGH+wx2AVhkh1ymSQSS6VyLtMXC+qOPtY5Ye+Y/Spqd4pR/x8R+ykbP8ZhGSjq9
 1ftCn2k/UIVzRIT4tWW1ThhKtuqYPt4P+6LqCcR9G2EqhGMwaKTp58qBPT5uCuDKeHUhJp/yNVX
 QhUZ/WyziR50enY0b8sfgQJlZ80cLOnvEiGwRhBJ8h5LS6tyMi+aVf4V9NMMU+pxJtCbgrCu6EM
 7EhYOTEoUP8gI2ILUhpSGBPzC2HG1DoWPponVfLS0chTH4usfV+Xzx2ryIb9rYC+ksgOHRTpvRc
 1wYTIcyMwTYdnlSH4CqtBFZ2QnTx2BihEdtKN5QuDTJb1Ro7ZZU24Rd6InPtUq22xT2H402zgMM
 K6uokRdTM9CVtcuKyc6GzOA8vpi6YWC5Zw+2G9kls4y6dnQAEPVKIGf/rjm9BH+EAUy0IF1NgXR
 BNpKumbRVyO88/TNU+3gHSrQ9XCGBg3Q=
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id
 d2e1a72fcca58-8c87c8602cemr41356287b3a.42.1796243832399; 
 Wed, 02 Dec 2026 12:37:12 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:11 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:06 +0000
Subject: [PATCH 01/15] hw/display/ati: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-1-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
ati_vga_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/ati.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/ati.c b/hw/display/ati.c
index db7e08a462..a365d0280d 100644
--- a/hw/display/ati.c
+++ b/hw/display/ati.c
@@ -1147,9 +1147,9 @@ static void ati_vga_realize(PCIDevice *dev, Error **errp)
     timer_init_ns(&s->vblank_timer, QEMU_CLOCK_VIRTUAL, ati_vga_vblank_irq, s);
 }
 
-static void ati_vga_reset(DeviceState *dev)
+static void ati_vga_reset_hold(Object *obj, ResetType type)
 {
-    ATIVGAState *s = ATI_VGA(dev);
+    ATIVGAState *s = ATI_VGA(obj);
 
     timer_del(&s->vblank_timer);
     ati_vga_update_irq(s);
@@ -1187,9 +1187,10 @@ static const Property ati_vga_properties[] = {
 static void ati_vga_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, ati_vga_reset);
+    rc->phases.hold = ati_vga_reset_hold;
     device_class_set_props(dc, ati_vga_properties);
     dc->hotpluggable = false;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);

-- 
2.53.0


