Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84FC606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Si4AvQoU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXt2g-00021U-Tv; Sun, 29 Nov 2026 23:31:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt28-0001vl-EV
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:33 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt25-0005Ix-1Y
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:31 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cdb1199bfd8so4578521a12.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 20:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796013027; x=1796617827; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1ibx+WVofoo5WfadwpLQnTr6F/qBWZ8/0iv5+b1nMqQ=;
 b=Si4AvQoUjmgfDFcQ/G7ANeh8zU1qUtqDuTNc3cDgZ4lWcT75v1h3rkWX6frBqNl/+z
 JgTI+kkxwNNtI4PjYw4rHQBa90DhHW7n2xQoXmHDRFs3HtDObd411Kn9mdJui1RuZqKh
 x8I/xSpkSPVmZ6UtCIeHcjwsc6HDe0a60J3E8cOdbChPBvAWPIti9+PsJ0ahsfs8ISVp
 bCeSR5GHV1i858Z8N9sftsyynhEfuYjQ86GBHHl3pYrtJXtU5tCWDp3wSeCDwFOMvkur
 dvWtlO/0yIlIc6qGDBpt68vP49behydKYMlvIFxdJ6nfFW2J2EdV8QsTfmn5Un1WiEKv
 SC+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013027; x=1796617827;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1ibx+WVofoo5WfadwpLQnTr6F/qBWZ8/0iv5+b1nMqQ=;
 b=FQ7UItGK6KBAsMBeyT8rpSFHzvroGwZemYn3Vm2I7hNONzWIUZ1a4BDo2OVVFcB3PA
 zuIjcAHAGtW3PTHMbjjeP6Icb6twLEOcIBGuI4/75JhF8RRjGxlzPq0K9gzrlz7fsiOo
 Wh0HGqMhnej1HjdGaxNNngOfDQP+21mGVYfPtmb9uRrw8/W0zuLX40LwiXI+hurozdAd
 DKfoOZhXXAMDeFMIrMIempxICAUnW9UpUHLpR3Iri0+GpaqC421/tiJLYxX/fYjntzlv
 GBmifAjYCLwE962SpGCDnXnM3Yr5s2Bfb6nXNUqHiTvDqv8X6gEVVvP1ABKFCSH0jLWZ
 hzIg==
X-Gm-Message-State: APuU4Z+NzqRRdJt6SrS5/V0dMOjvEk2+3pdwVFe42lYeXPuMlNkOoeZs
 xF0vZy/kWe0PL7ymmfbNQZ2RUQ9hFo/TMAJm+MCrvtkH+UjlJS/ySexIitSVzb+1
X-Gm-Gg: AZFdTZeOce4KuE1MwDYh3Hq0gArKV5pjgZC++rMS0vROoM3ibmsz+NJECAZ2o/rXpn1
 +i0lBqHS+HNV9h904RSZTD0CVCz8PrpL+plwSRdmtVP0vGVOv2mnRc160nD9N+Z+YmuE15063N6
 3Iijwq+FR77e7eWTMzwdvfhcggv4DdioVMzWR+QSPy/EnlVSt/81wbtr/LhpMjbdgZ35wxWQSpa
 riYWJv9i2kkJA1LOkeUspjKcDBeUThoSFZ16eFawjdJJeT2q4B7Rh3pwQiWpY+qJgl/BCj+JXwa
 xsKYJ8Mq64NnkDFGeQE1N+Jaco5m5xj+5hpezjjxqvOMizlUdyytDanmSxFTZ5zLFzf2GkVp4m5
 R0ZXjj5Oy9njm5Ux7hy8GFLQvCDhBt+4a19R3tpJ7EYaVVn0RkNjN1oF2yFQ8B3ME7LFUV8koI4
 4AX7tX640UTHV9L/+Ign+OzTcmxBzO5Cc8zhoAEryskfL25ehDaH1rwEDe27zHgGdYKJ5y0xKzX
 C2gzUkYO4rdLjR56/duHe4d1EBrbZsr6n3LBs3WcmIpcbNmw2hL7PkyWH8T8K+Ko6n5hVhvw5bE
 4BXNJG0sWSoWiNrnkatwNJZ9PpqR4rkO9H6SMqW6utTHBs/JS82Ko99Bp1PBXLIdWNctkFCSmZ4
 I1TCxUyYKPZrVBanlTe/cmPPOgRXd7D0=
X-Received: by 2002:a17:90b:5806:b0:3b5:35eb:5ea4 with SMTP id
 98e67ed59e1d1-3b535eb6000mr11287639a91.55.1796013027077; 
 Sun, 29 Nov 2026 20:30:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40f4312dfsm52269511a91.3.2026.11.29.20.30.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:30:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 04:30:24 +0000
Subject: [PATCH 3/6] hw/block/m25p80: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-block-resettable-v1-3-4abdcf28df01@gmail.com>
References: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
In-Reply-To: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_SSI_PERIPHERAL does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/block/m25p80.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 92e67fd..53a8b3c 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -27,6 +27,7 @@
 #include "hw/block/block.h"
 #include "hw/block/flash.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/core/qdev-properties-system.h"
 #include "hw/ssi/ssi.h"
 #include "migration/vmstate.h"
@@ -1750,9 +1751,9 @@ static void m25p80_realize(SSIPeripheral *ss, Error **errp)
                             m25p80_write_protect_pin_irq_handler, "WP#", 1);
 }
 
-static void m25p80_reset(DeviceState *d)
+static void m25p80_reset_hold(Object *obj, ResetType type)
 {
-    Flash *s = M25P80(d);
+    Flash *s = M25P80(obj);
 
     s->wp_level = true;
     s->status_register_write_disabled = false;
@@ -1914,6 +1915,7 @@ static void m25p80_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     SSIPeripheralClass *k = SSI_PERIPHERAL_CLASS(klass);
     M25P80Class *mc = M25P80_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = m25p80_realize;
     k->transfer = m25p80_transfer8;
@@ -1921,7 +1923,7 @@ static void m25p80_class_init(ObjectClass *klass, const void *data)
     k->cs_polarity = SSI_CS_LOW;
     dc->vmsd = &vmstate_m25p80;
     device_class_set_props(dc, m25p80_properties);
-    device_class_set_legacy_reset(dc, m25p80_reset);
+    rc->phases.hold = m25p80_reset_hold;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
     mc->pi = data;
     dc->desc = "Serial Flash";

-- 
2.53.0


