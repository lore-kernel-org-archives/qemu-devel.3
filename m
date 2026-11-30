Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDE6606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDAhEY8t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXt2q-00025E-Cf; Sun, 29 Nov 2026 23:31:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt2E-0001xW-5u
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:40 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt28-0005JV-7F
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:34 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3ae691283ecso4588492a91.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 20:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796013029; x=1796617829; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mazhAcjxYnI38/JXpP2AK6hD2oVRBWAur1C+JW64zN4=;
 b=FDAhEY8tJV80GQQGZQB85/0JXct2Ivg/NXiXVH7mdCkHnh0c15GOEcyZBEpd3sr6Jz
 0dUO8H69Hnwm2cXQaxpqjrFTJ/UtwN6HyoFaCLukjONoAWw1ZgeLhDG9xEpf7LVw5qNb
 2OJOdpofkibvgVjn6qYu+OiXvr0fx/DWv5WCK4mdwlrx+NBDzY4Z12JNzkAs0d6QoJIt
 cb705YeSC8F8YXhgdrTjoO4FFQcofiKKWK9uIGpJDij3aNPRH4kKlDY1yWpGuxI0gpLk
 Sy7XK9SHdnlZ0trlNGrbKldv+fq/tTRbfU1w4b+VJRzBtg/YEcLOQ4Dm9GhSXUsXkzrk
 PxPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013029; x=1796617829;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mazhAcjxYnI38/JXpP2AK6hD2oVRBWAur1C+JW64zN4=;
 b=wC1SDeaPBE+NQ7wxdRWO5imdaLjAM6GDqNq0QKw2WXRg8BrLPQQcLnllTYCg/fVsjw
 RRtyPfIJgkux8G+EJz0SM8TOPLCOVFI/9kElYXPm6iIE5EtF5FFkF7GSa/jT3S/dPy2+
 SDUq8kTXHnlU42paxqMtA4jF4Hmwstr6uYmyLEjVXneRTRTATPqQvucyMoyL45hpMF4I
 ldhLaZCTO9HNC4lWWrvE4quNeNAr82IRzA5U8h7ZjWFK82D2ZUNPlO8QMdrSYbvJKRFx
 gmy8HyM9DF+SHRIHA5QCfy2qxMXRpC0n6B0xYwMmU3OyubiIWpvDZbgMG5bUTtltrn4W
 9j8Q==
X-Gm-Message-State: APuU4Z8YccFUg6jpC1VpgOqAZ47HtEiuyW4I+VfzESZKmZS/jUJRFq9B
 TEjQuYhfnTueRttq8L4NFYW0KmFeA/DBx/vdQMVe3IXx2fqA624Pr/i9xoFS5JhO
X-Gm-Gg: AZFdTZczjhVzkaXQbq74kCqE7xM5GSHbn8c9tEmLzXQDAWgSLDrRTt7+TcWQziSxJI4
 OF84nbL+bYLOByDTW8HBk1Yu4ji74yTQ2NjgEHpsuAQ3wutjo6mhM4PUWkFQX5UCDQ8APivVlpn
 x+mET0BLNED7Qtk2cZJJ1/3TSL3NZKCwwyVIW9Fa7JQeqKH2so/+isouKfw9ExzbaAR7DzbmOo/
 WV9YGv5rw8/vmu57aNiQw0CyX+tBWDfceKrNNvuJa+v1hKeH/h3GP3Hs3X1/vjg4wXAXSgVeaQU
 i1/8ICukIHtkoWb03ysCUsWt7YUgZzxZXbs+4EB4OnAcmcXcK1e+g/MY/KQjfYGWpcNlDBW1HcU
 FeEIaZ87lu4UK5RjgDtJoHkvVF28CX1hEkzG6hYEoQQSeOt40qnaAqWryo6YPtsYh04mukn8JrN
 rNeEyM8AcyGD6VkRZz+8HRmzlCYvlVZkPW/8uqufIjbFaI9D9UjcnNLwzk1mBHT/LmfIPr38P6w
 AwELLeidUPsUhNYNFKbHlENFsDOw1I1rcAjW+VSDgoqb8u00P0eNtqh+LwhPvLSFIpNO4js916M
 +PMAu0NQbIHrnqjYhDdmaTkqtFIxc++R0XMDpyiFAVYC61GZh5ks6CbdUMFMip86huvEgkgCB5U
 mlFQNfKMeKU6AFx/LakMOyP09x3B5cTnVUu646JWyAlbSNNcKCbN0
X-Received: by 2002:a17:90b:56c3:b0:3b5:32db:130 with SMTP id
 98e67ed59e1d1-3b532db0459mr6799530a91.13.1796013029556; 
 Sun, 29 Nov 2026 20:30:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40f4312dfsm52269511a91.3.2026.11.29.20.30.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:30:29 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 04:30:27 +0000
Subject: [PATCH 6/6] hw/block/swim: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-block-resettable-v1-6-4abdcf28df01@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/block/swim.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/block/swim.c b/hw/block/swim.c
index 54b63bf..2a98c75 100644
--- a/hw/block/swim.c
+++ b/hw/block/swim.c
@@ -19,6 +19,7 @@
 #include "hw/block/block.h"
 #include "hw/block/swim.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "trace.h"
 
 
@@ -467,9 +468,9 @@ static const MemoryRegionOps swimctrl_ism_ops = {
     .endianness = DEVICE_BIG_ENDIAN,
 };
 
-static void sysbus_swim_reset(DeviceState *d)
+static void sysbus_swim_reset_hold(Object *obj, ResetType type)
 {
-    Swim *sys = SWIM(d);
+    Swim *sys = SWIM(obj);
     SWIMCtrl *ctrl = &sys->ctrl;
     int i;
 
@@ -553,9 +554,10 @@ static const VMStateDescription vmstate_sysbus_swim = {
 static void sysbus_swim_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = sysbus_swim_realize;
-    device_class_set_legacy_reset(dc, sysbus_swim_reset);
+    rc->phases.hold = sysbus_swim_reset_hold;
     dc->vmsd = &vmstate_sysbus_swim;
 }
 

-- 
2.53.0


