Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4C9606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2hkwfAn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQ4J-0000h0-8U; Tue, 01 Dec 2026 10:46:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ4B-0000d0-0u
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:46:51 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ49-0005OC-4B
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:46:50 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cde5a7d7849so5188121a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796140008; x=1796744808; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=r0Ck8VDUc828mjgLDwy9ZR9Gxr/BJ9HI+xGKIQZlBaY=;
 b=x2hkwfAnJXwZx4YEvll3TJXAhLIbevXsKaBbDMM1F657v/RZDjNyxw/kCWJtiAndjX
 nd37hAufcfZ3s7RDD+39RRHJILHN/4eUR9afMjZm8PtSWeJrXGzXS2Bko6FG1uzg6b9B
 XXn0XPc0/VtwivjYCyAOU6RYslLtyTlh8Q6ioLeIBt248xHamYNqH48dCvFEKz1Da3WZ
 zBn3hXOOF0YSoHa4ETvwfGSYkyBH5OH1TGE6DjEg11Y9FJ9gkWO4z+BjkqJOs3zZ9ACe
 +OtLjKwiVdNxGfHnUU3bIhaTgjuJMqExkgbwdJg6YaghTbxKXoi4Xey/biTEg7fHtnZZ
 gNFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140008; x=1796744808;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=r0Ck8VDUc828mjgLDwy9ZR9Gxr/BJ9HI+xGKIQZlBaY=;
 b=s8/eLK95Po5tzou+aPZ8AiX82UkZZDl+cNlLM1y/Bax9Pe2we+uYIq4n4+UymtGidk
 dzugQsZSw/yVa/FBl34a8QbQbdbeyNNDbB6Tg9IuLso8KZZTIAEYYRGtDeI0wlwwcRsd
 wD7gD/Elxa2plKLDNXFkXAh1JdOcCMzyP1T8kIhii4w1up4XH9b3qjfqiHnDCLF49t3Z
 KZifkm24teeTElr7Gu1FlX/tbnAh1lVGGqRtkxe00L8+7f3zMOhnQtz8k7wfpNKrCLsE
 QInDhVQPPWRyhGK5Ax5Aqk17+GEvwK2P1hwq7IhMpoHwAGy5B/xUxYKjhOmPCc9mj4yN
 LPKQ==
X-Gm-Message-State: APuU4Z/pvWpLpDqh4ClLhF+9xQnqTeQ8wrdiinBsi9qtiiCRFwOrBKB/
 C5jmb8U6qITqmATX0kNYKZXterDIWWTPIK8kD0RXlm/ntTBM0B2uCwTnWBh0lQ==
X-Gm-Gg: AZFdTZeRt+2kbcP1QQGcNEgefNpkLKwtrZHewvFkzQqyqYp0SJ1erG5LjLY71KbaJl9
 SB5H55X0YulNLhuTRKWkP8ZSkMfPXozdG2bxNkmsNuJo6x874CFGS39eh0EYVl8wv/jJCF6JN6p
 307BFbnpTYw5wxrW3rxUTlK46PtKQJSNUai1ao3jtOo3bC396lN3w+Eett4cATqRHfcvOWZI2cF
 ChjHnRRwuaGgutV+JGzqHS67zdCjSUAlddrB5auOA5fvXzihyTPgs9v+ZhTV1tvxsmE45QfmgqL
 PjPkNvZ/mkPsJk7O5uior17BqOND2pTExe01ar0Wz/HX0vVvPWBhaUqjwNzQzakIr8189g4li4C
 HIBGa1xovl85LpjfUlBYh4M1JCdOpqYCleEJgVgBq2cOPIhOAD3gpwpCOWMh5w0Oaw3qPXDJ7mp
 Cz4cQBp8MM6wmKlzRQww3fyVDCm5venVRaed0odv7p5NUEVZV8b25JSYcCVwQGFS2N5jkYMSBl6
 BWaS7WecNaFSrU0YwuYb4kp+LGDahJrGSd3CuLZsC5cQwjoQTbLV2WlZzc3Jv5E6uQbvBV3yvz8
 5ezBtpqsA+dcTO0WuuiK13hoUF45WaLuVO59862DlAjyk1NzA6qtQU4YciPpKoZ0VO62C6w6+Pd
 2GbqEnoVoXn7mopClzg/UEt0i7WLVjnQ=
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id
 98e67ed59e1d1-3b41c8dd197mr36752069a91.11.1796140007534; 
 Tue, 01 Dec 2026 07:46:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad92c07sm59327674a91.13.2026.12.01.07.46.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:46:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:46:37 +0000
Subject: [PATCH] hw/virtio/virtio-mmio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-virtio-mmio-resettable-v1-1-e0e69f498efd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vche7YJXcCgr2I8FBh1iYDZrQ0J4
 d2tepnkO8y/kUEFRudiI0USk2XO8IeC+keY73AyZBOXfPRcepdEoyxumvIoDDGG7gkXuGob5sC
 nuqF8filusv7Cl+vf9u5G9PFbo33/AG+HeEF6AAAA
X-Change-ID: 20261201-virtio-mmio-resettable-a238522a2945
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x534.google.com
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
virtio_mmio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/virtio/virtio-mmio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/virtio/virtio-mmio.c b/hw/virtio/virtio-mmio.c
index f51c8d1..abb0323 100644
--- a/hw/virtio/virtio-mmio.c
+++ b/hw/virtio/virtio-mmio.c
@@ -638,9 +638,9 @@ static bool virtio_mmio_has_extra_state(DeviceState *opaque)
     return !proxy->legacy;
 }
 
-static void virtio_mmio_reset(DeviceState *d)
+static void virtio_mmio_reset_hold(Object *obj, ResetType type)
 {
-    VirtIOMMIOProxy *proxy = VIRTIO_MMIO(d);
+    VirtIOMMIOProxy *proxy = VIRTIO_MMIO(obj);
     int i;
 
     virtio_mmio_soft_reset(proxy);
@@ -767,9 +767,10 @@ static void virtio_mmio_realizefn(DeviceState *d, Error **errp)
 static void virtio_mmio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = virtio_mmio_realizefn;
-    device_class_set_legacy_reset(dc, virtio_mmio_reset);
+    rc->phases.hold = virtio_mmio_reset_hold;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     device_class_set_props(dc, virtio_mmio_properties);
 }

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-virtio-mmio-resettable-a238522a2945

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


