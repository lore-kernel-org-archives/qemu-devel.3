Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD26A606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDzNrzes
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzRY-0005IZ-3I; Mon, 30 Nov 2026 06:21:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRD-0005GX-Sk
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:52 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRB-0001ux-2b
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:51 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so623221a91.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037647; x=1796642447; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fl3vnHRpbG+Op8qmW8O8OGYuTV3/Eg1vah7p1WqCn2Y=;
 b=EDzNrzes6BKEYbO/Kcp+5b7y/ruJxgzMNMplS2LUByIQSryBeVd7Bmp29kCNTCCCV+
 QOvUQUnAPBCl0msO/q8WhikE03HA5gr/gBEwLDb+k3/JZkG3WE2JJCOM28iY5K+mCOpn
 tOjuHg5g53RGxdbq/FOswPlogmEh8grpFq56xSsvTf4ii8xPYpbRjoJ5KluEmnzqEmjk
 vCUycnC8bt2rbArw6H5FsL7AtqTfdQB1NDwW3tUlk16XjYto7KiTvFvPXuxPWj3+Esml
 KoQmuxVEsjqEh86pVmqyjavH0snjIVDqlFb/3ifs8Vrnbbi3kMieUXPFNAnrqh3mL2gX
 7FoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037647; x=1796642447;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fl3vnHRpbG+Op8qmW8O8OGYuTV3/Eg1vah7p1WqCn2Y=;
 b=bQldhLT8enVAI+CiSBA6b/M/VXeQOdhZThWM9nFT/xM4C5ef8jq71qebdr6HnK+Efk
 0SEjb4mnLwgU9JLe5EXzZcxrPp6tIZTDGdO5Av8HKPVOd70hjbogbQ+e7R6MpthOiwGa
 8jQWiVDcEeIi7+ZPSNbMcRkAVXiYdQDrKRjukHLASQvYEluLWeGTRf8rRajxnUBzC8aQ
 ekvVR0Lh9jqKNYOiYHcAuA3huGgNtlHCvytcb8FqgmVm0Z0lvkuoMOvEWjblwbiEjkAk
 Z3i2Zuz3gf0Y2GY5DMXx/f56J6vT7X6KN3X/lPmtR0Qeh8yDiHhY/z3OL78BxEWbT7qH
 CwkA==
X-Gm-Message-State: APuU4Z/+/2S5iEdDYyLOTkb3wG6YPI+s/jsTMxLWD9MZcIO3AQHBT/5F
 Y4mUYAabAUrHcFi5p7739zkjnJvz+ossg6UwIRh9FaF1oWhyackXPUhceky2fA==
X-Gm-Gg: AZFdTZcSRzpbq47TKblzSLD6fWCkMPW22SVL/xtZ5FOGsl7jZXxwajO3qwi6G8nZaWc
 S7o1qRcvdWoxI+B2iNaHg+0uNrRvQraAY670LWCkSJMiFTqsviHWQbHJgaBJWEtC6gD+dX79S40
 wuxOP2ueJE2DkRa2jkCBLs9bFnFk33618duFvb0LthwShL9KCbN/cxp4WW9I9D+URBAXtt4G/zc
 y9MwMruwSY52Lx5VlCJvgdc/EBhKyec5Etr9ZAfvUc2VoAAPX2tbD5sGgXURzE5W6SgSbBvszXZ
 4FzOAH0Oo36RfHmloUISTICPmA0+ZfSQHRpPzKRswok13fhLVzhjrhT07sndRo98daMw+WjL0Mb
 ebI2GpkFO5P0NgC44ZI4/IRknDCWkb/8elbI6F248BKURbLg43U8z/CqUg4+SNu/sNd6VtVhKBY
 4F7dVIFurid+ifqlprZGz6N0X+LHEai69Vf1/JuEO2+bLk8fr44H+dFg1F4A9bk8V8n617WcBRL
 HQdd9x45wPTvpdxCpffSBKR1AhfwGKVkeVDYbE23QN/3fveA5peTWwn53wfpKkcl8sj32ygGp6z
 MltivFHh5Y/qI4U+/DfKpjwyrdPKg0TYj22A59sq06n0LZ6y3gtt5yfsnSyAuR5qX3hJ3EvPirM
 x9TYF5RjAeKLIX3OOyZ2UrQbvdTVw8+I=
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id
 98e67ed59e1d1-3b41c8dd197mr32278765a91.11.1796037646400; 
 Mon, 30 Nov 2026 03:20:46 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfc8829sm17847014a12.8.2026.11.30.03.20.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:20:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 11:20:41 +0000
Subject: [PATCH 3/5] hw/watchdog/sbsa_gwdt: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-watchdog-resettable-v1-3-e6616b35ad64@gmail.com>
References: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
In-Reply-To: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
wdt_sbsa_gwdt_reset_hold().

Extract the internal reset logic into sbsa_gwdt_do_reset() so that
sbsa_gwdt_timer_sysinterrupt() can reset the device without invoking the
Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/watchdog/sbsa_gwdt.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/watchdog/sbsa_gwdt.c b/hw/watchdog/sbsa_gwdt.c
index 671eb26..4ccedeb 100644
--- a/hw/watchdog/sbsa_gwdt.c
+++ b/hw/watchdog/sbsa_gwdt.c
@@ -214,10 +214,8 @@ static void sbsa_gwdt_write(void *opaque, hwaddr offset, uint64_t data,
     }
 }
 
-static void wdt_sbsa_gwdt_reset(DeviceState *dev)
+static void sbsa_gwdt_do_reset(SBSA_GWDTState *s)
 {
-    SBSA_GWDTState *s = SBSA_GWDT(dev);
-
     trace_sbsa_gwdt_reset();
     timer_del(s->timer);
 
@@ -229,6 +227,11 @@ static void wdt_sbsa_gwdt_reset(DeviceState *dev)
     s->id = SBSA_GWDT_ID;
 }
 
+static void wdt_sbsa_gwdt_reset_hold(Object *obj, ResetType type)
+{
+    sbsa_gwdt_do_reset(SBSA_GWDT(obj));
+}
+
 static void sbsa_gwdt_timer_sysinterrupt(void *opaque)
 {
     SBSA_GWDTState *s = SBSA_GWDT(opaque);
@@ -254,7 +257,7 @@ static void sbsa_gwdt_timer_sysinterrupt(void *opaque)
         case WATCHDOG_ACTION_PAUSE:
             break;
         default:
-            wdt_sbsa_gwdt_reset(DEVICE(s));
+            sbsa_gwdt_do_reset(s);
         }
         watchdog_perform_action();
     }
@@ -323,9 +326,10 @@ static const Property wdt_sbsa_gwdt_props[] = {
 static void wdt_sbsa_gwdt_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = wdt_sbsa_gwdt_realize;
-    device_class_set_legacy_reset(dc, wdt_sbsa_gwdt_reset);
+    rc->phases.hold = wdt_sbsa_gwdt_reset_hold;
     dc->hotpluggable = false;
     /* requires machine-specific wiring (MMIO/IRQ/FDT) at plug time */
     dc->user_creatable = true;

-- 
2.53.0


