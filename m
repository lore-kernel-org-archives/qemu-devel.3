Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810D5606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHyywe4A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXsN7-00029V-JT; Sun, 29 Nov 2026 22:48:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN4-000297-DL
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:06 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN2-0008Br-Qb
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:06 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so4399222a91.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796010483; x=1796615283; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iwDydRJqQp+SJH6jHD32avpTKBGj8NsjWUi36sFzENU=;
 b=oHyywe4As0vzp/bbf8Iy1Xw1bJn8PT9zyuuYd9OkPKdRKKczk7e72wgyhKaBB/NpGC
 AKWY9iowk95+T2FmM/w/yKtVasCdBJLXD+Gr1vIKoFXiAncrND2zsYNJLZ0vtL5fyv4t
 fgzvsK/PwHl6ARPeGyIINRs98ZYmv4tXKUa5mzJzxKBFnk+R3eNgDoey76UXmenJR33t
 hFbWz1WHVD7Hd64EWSnLGC5YQWQvIKY3GvbackfPAIYwx3big6WjqYh7T0F/PaNGZqFa
 nJdIx6vBbXyg5ulWa7damqWS5UaPKdWUap4PpG+M5lXJq4S6WdasUtplAN3b0je9DcNT
 bgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010483; x=1796615283;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iwDydRJqQp+SJH6jHD32avpTKBGj8NsjWUi36sFzENU=;
 b=QFdFIIZBM8Ej8pCLEQaIoS0RtJ8IWZ9hM0Cbt0Zt23IYTLiFZE6XDDx1Bor7in5rJa
 oBY43hfRqyobwMpMX1OHy1PbhSgdVW7ws7fLortnFIiWnlS/jU+v/Px9xegwWrJapFoT
 6jBzWL5h2CsfirZnfhCXCh6HgOo5VnJCiK6LxUq8Usd8sbjJK7x39GYFDmi8SMYmAj55
 oY/UB2AHYyxRsGga6rW/tEms1nVNMHrwn/LsV/yMiko31QYoDleYEMTieHP8/zb42dS5
 AlN2uu7d1F6by/qiJzIWm9dDWHpDld84tb+/oCwV/8Q5lVDKE5q0HFn17B2q9aWG7zos
 yGAA==
X-Gm-Message-State: APuU4Z8fuu0NZsKQr+BxFQRShif5+HTGQF6fiIN8HfpqHnJSsf8/C63B
 VK33CMAQV/vOjFCoFYRMcTI/gnm8bByeWNFfXjFuVKpWRJuxAPvURhhH7ylYgVnY
X-Gm-Gg: AZFdTZcV8arUG+U2K20168wj7xbiHYqSI/qakI7Fhz/WuXh7s96dKAXF4vgauhlvwuX
 1Pyxdc9h4DSR4NRtOAYP8/JdXNTZpwn5ktLVRtLQRqxu9jePkU8fkW6+JYFFrlWnIv3NUPh6s8R
 TA+/s9tWngCJuxgQwNzWURnsBuFIJCH1r+gj8tPx8ByQX9qT9Y4IK3IVhP8qW6C8E0LOYc/ZbLg
 67C8LJAwLum6aCukyzbr8qyFbmMQIT/PDkCGYKAmH1zaqbDGpwh76EU7gDbmHvupFApeSW0D+fS
 dAvzM7ZnsA09VDyel1T06Tcp/pHw5t9splMGKPOXZASvMpCHlFeHiiopYOxppQ1fTHDHjMlTqPJ
 WwZxqkoc8PC+kdLvGXjdQz9WcZLRgWYIUVhN9A+LV1+sK5fFO69qf9aPlVv+vUqn4REcmOGSn/k
 dBQMSySs4Dp1UsPSgOMDWFJ8T8gN3P+vshG9jH+yoqhAMgmw2r3lGIilLjOO+jPC10j7u/q7NZz
 oF1CiMHUssako2WCeEocfnKqZs72ovfcvKo39YT7eG5j5wzbJW/rXvPz5ci+vcHDlPlA4Ws89d/
 OpR+UoiHUt3Ti0T8UppIcMZt44R2iukko2r3d1Wi3gCkQ6TMrYkTGjNS0LZEEdL9L1QNcX3zDQ+
 TRLKk9O9lxXjbKZa4qOH7rNgCW0GSboCceQ2TWPtwp6rjt7aeZrlF
X-Received: by 2002:a17:90b:5543:b0:3b0:a1af:e4fa with SMTP id
 98e67ed59e1d1-3b41c9e4290mr33041491a91.24.1796010483307; 
 Sun, 29 Nov 2026 19:48:03 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm37315894a91.0.2026.11.29.19.48.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:48:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:47:58 +0000
Subject: [PATCH 2/8] hw/audio/pl041: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-audio-resettable-v1-2-8c05d5953617@gmail.com>
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/audio/pl041.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/audio/pl041.c b/hw/audio/pl041.c
index 4a9b8ad..0ac1359 100644
--- a/hw/audio/pl041.c
+++ b/hw/audio/pl041.c
@@ -23,6 +23,7 @@
 #include "qemu/osdep.h"
 #include "hw/core/irq.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/core/sysbus.h"
 #include "qemu/log.h"
 #include "qemu/module.h"
@@ -513,9 +514,9 @@ static void pl041_write(void *opaque, hwaddr offset,
     pl041_isr1_update(s);
 }
 
-static void pl041_device_reset(DeviceState *d)
+static void pl041_device_reset_hold(Object *obj, ResetType type)
 {
-    PL041State *s = PL041(d);
+    PL041State *s = PL041(obj);
 
     pl041_reset(s);
 }
@@ -635,10 +636,11 @@ static const Property pl041_device_properties[] = {
 static void pl041_device_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = pl041_realize;
     set_bit(DEVICE_CATEGORY_SOUND, dc->categories);
-    device_class_set_legacy_reset(dc, pl041_device_reset);
+    rc->phases.hold = pl041_device_reset_hold;
     dc->vmsd = &vmstate_pl041;
     device_class_set_props(dc, pl041_device_properties);
 }

-- 
2.53.0


