Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D2B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zaB5EKKz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQ1C-0006aY-2y; Tue, 01 Dec 2026 10:43:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ0p-0006Vx-Jg
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:43:25 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ0l-0004wl-Om
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:43:21 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so4526023b3a.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796139797; x=1796744597; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dYKwhWHIpbXIO0xImPe/WQtbhb0AXhh3nzNHcBy3h0A=;
 b=zaB5EKKzxhPdRlEvbFpkQyVk029/grX1CZlpLQjtkQ8xlgN/W82SDTgAuEK3n0w9d1
 ANI4cJpCv/rFyQT7521fbBpB7rZtWJDRg4p1T2DJ+jbzMVZdXFn76b2npq6zDhLe99in
 DTZq/mxUQHw8rX9rh7rFFjqj6DEXsWfmNJTiYwOt2iqLg9xfA6rNVABKrbfc3vextOK2
 7mDhPFv7C3ENHyXMRKKEH2e4i8lnjTgSkTkQ3mRsMa9sN/KkcRlg615sCRGNpLkop96u
 E4pHjGc0nnqqPnDVdly400d/FrZ3epvot4R2P8Q8iQTpgIr7MMJv/hI4TXDzWyJI1wPQ
 MEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139797; x=1796744597;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dYKwhWHIpbXIO0xImPe/WQtbhb0AXhh3nzNHcBy3h0A=;
 b=UE9Q86FwWMdmnNl82J7t7YsqhQ2AL3W86HCqcekBCKKhIXoFa/INqTsjzoQhfJ1S1B
 PZCdCSYmIoEx5easHx9cQMx0JGc7FyvBkMtJGrABW+9caIN2CsG+19oCevNQlDGiFvWh
 k+OHUJ9KL3IWlOaRywI6fVlkWAfeUDFmtKHXTVW08gM+s9VtmAc3+EDMUgu+cRs/TPbP
 SFzO5wO1XmI77bGG2zd+TXRXVaGfRF0xraqMyxEB6UJB5sD/bwpyv84k6V23u0/AkktX
 DitA45UEHHZpgm9MwQnOKQqZGbxrpsPgEtAM4DnRIU1kEZ7RjPUYo5MS3AHvH0NCoiSe
 nm+w==
X-Gm-Message-State: APuU4Z8tLQ5Rnxc7mlRFO1TXsMHe5lTJmkT2t0WXITWU4qfRTIxFNv8w
 9CNHizRexcVE8Fhmdl6QfTjgT5znxFF8cClEbW/yxnanvePnatjxtck0wmrCZWMv
X-Gm-Gg: AZFdTZf/XMKOO1owDX+Mc358v/pWIzw4C1rGZt3uwUtzXu3mtc4I6q3io6k1sgAw4EO
 GRIBll38L062gg2nxFnt1LQNQMJVJFWAbMypPBl2lhHnGr0PA8DXGPts1dHzCZpJZiHTdA+INsU
 J1thQm/lPa1VVkkWChIk40Wv5EIxsNtMnCFsYRD4vX2mPoABk73DQ5C73tmn+JVIGiFJBoGAMVy
 grzBvR2ltCLovu33M+QtjQTTGAOsPRgBNXXfh84FUQHJTCNnvEap0xa/bIyB7SlUztjTgN+34KL
 VKgxMJgHfV3sWRZ4R+5d1EJwfvWu1z8cJ6W9muLiHv8bUwLTow1YW0P+QGr/Tdc3GKP7xU2w5l5
 waAxeFOHy0tDSbqtOO52036UpBz6sMS0xV/gvoMvUqFM5NqyR5Bg4zSo6GZwqqqXuP8cMIItf/m
 ClVlP35N9LWC9y59fJPbNTAZCY9iYAA72VcG/vUH7VIwph9iiw0YcBCbZY8wZbzAFD0k74HGZkQ
 0HK9japQFPsNl2aFpXdwaZCOq8ZAyKc71FHqMgJDI0wWkyJbuqahdIxt4yhDGy20P+obQemt/mN
 0Byh3i264KLF8Gvbu3iLzRnSXcsRNZbPB7GFx2+d6CwOHRr9sCpWHP++hnixsNmWuyydTzY88Ro
 DZokm5hu8n2FKu+auVwEv2F5ua0H44IQr/FsYXHrj/LFP7nwzn0FC
X-Received: by 2002:a05:6a20:2589:b0:3eb:b2fc:bfe6 with SMTP id
 adf61e73a8af0-4014da59fc4mr43457608637.40.1796139797352; 
 Tue, 01 Dec 2026 07:43:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cea7c29sm20100069a12.1.2026.12.01.07.43.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:43:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:43:12 +0000
Subject: [PATCH 1/3] hw/m68k/mcf5206: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-m68k-resettable-v1-1-53dca9f2a7b8@gmail.com>
References: <20261201-m68k-resettable-v1-0-53dca9f2a7b8@gmail.com>
In-Reply-To: <20261201-m68k-resettable-v1-0-53dca9f2a7b8@gmail.com>
To: qemu-devel@nongnu.org
Cc: Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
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
m5206_mbar_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/m68k/mcf5206.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/m68k/mcf5206.c b/hw/m68k/mcf5206.c
index 9f373b9..b1f1c75 100644
--- a/hw/m68k/mcf5206.c
+++ b/hw/m68k/mcf5206.c
@@ -261,9 +261,9 @@ static void m5206_mbar_set_irq(void *opaque, int irq, int level)
 
 /* System Integration Module.  */
 
-static void m5206_mbar_reset(DeviceState *dev)
+static void m5206_mbar_reset_hold(Object *obj, ResetType type)
 {
-    m5206_mbar_state *s = MCF5206_MBAR(dev);
+    m5206_mbar_state *s = MCF5206_MBAR(obj);
 
     s->scr = 0xc0;
     s->icr[1] = 0x04;
@@ -608,12 +608,13 @@ static const Property mcf5206_mbar_properties[] = {
 static void mcf5206_mbar_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     device_class_set_props(dc, mcf5206_mbar_properties);
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     dc->desc = "MCF5206 system integration module";
     dc->realize = mcf5206_mbar_realize;
-    device_class_set_legacy_reset(dc, m5206_mbar_reset);
+    rc->phases.hold = m5206_mbar_reset_hold;
 }
 
 static const TypeInfo mcf5206_mbar_info = {

-- 
2.53.0


