Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354C1606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgHTRV92
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7ee-0003aA-AE; Thu, 03 Dec 2026 09:19:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4hy-0003LP-Sq
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:10:39 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4hv-000508-N9
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:10:37 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-386cf1041cdso15959603eec.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796296233; x=1796901033; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9tbqh8RSkxnGXp62MOzvsgqrAK+chff8VdRk3+KdX5U=;
 b=QgHTRV92hz6Prxj3GktU+CVdmfkBBMwwjwkDJODdidgROM4Zs3vB/IbJSP+S4CXLdR
 m6FoPhW15LrlPoosd2YLvWzg/kzCYSLCrf2zbOVbqEJqRow2G1PWKpeTkHg12KVH15pG
 92HDgExTwBJ94NF27bAGR9U0H192Dx2IZTTCH/0mfKfBb+2l8I8v7y4VN0H/X3sWsKRj
 nvjkkqy/QkqD/4rN6icbuXYmhzsFiOVfu5X6LtrZBzB4MkFZ7ejKO7Q5wZvc4afYlq4R
 uJgroaGYz7WvKHy0qmjOhbUlOOhl6lxfzdug3uIk903O0DOjqiCmqyDNf8rxTNNfln1o
 pMtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296233; x=1796901033;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9tbqh8RSkxnGXp62MOzvsgqrAK+chff8VdRk3+KdX5U=;
 b=hJM3QMjPp7wS5Mxc3vOJ/qEFgbL7fmE4/xfNspFDv7ldNnGleX4kNyc6GwX/oJxREf
 q2SjUrx7ZReyGz84NXRcARRuNQdN4d0ZMiHPIx81oGb0KFQCWQK/gdWhCnaPiWpUF4QB
 JRAjzxeXkF3ZBjE965hLWWA30qH+Fj3QgGufZe0NpZ3xJ71XJqKpBIaw8vSXNLP1UpQg
 zQnZDWS9DeA7WwCckcuXByVEHyrMpr8P1TkxCRB/U5UPMhLQHPpE2oCfAzDmzA58AVGV
 y/sme2UcY0jQlLxYeZZxelGbvj4YFAXPbblkhLfubKAqNp6XVyu2FoHldGgFCGObCuCK
 BtRg==
X-Gm-Message-State: APuU4Z/buSPifwz1K7PpnfFHyVNBpz938Eb4svyoM3cItYwnzb7YF8h6
 gsNZFA68MU9HV3vFWTGb72Y5Xm9/uREi/IWT8rYwGIX5X9MBAJKvIgl/oQ8m6VKKVlJiZQSl
X-Gm-Gg: AZFdTZdpanzPQFdsilGs3UzKpa76L210EOHM1GILgKMBuhoQaP+h+RskJBZBbSIQsWo
 o6MtcQ7LLdv9Nx+pGCQ/laAzDwnk5eDvTW3x66HqKY0hZO7h4/wFYsYwoodntxX0e8bedEfxn92
 PIwKAuWUBuhENWb7EODwIAtuh30oD1YpUuIgdIY8k2Sd46MM7RkELrkdFra+qLMZwo5PA5ImFXU
 mdKNcv2Iu4oueOzYpYK2MwBVDMUMrMmwlBXDO4S93dAjhHgTkfdyaRUerbgtyYC729JCO81d143
 KoQ3/E5MQfs2U+AJBg6gE3av13XRPu6XRmrmsP2wPy6RAQsigTEGFYRRcsJn9G8cd///lgOWKNe
 1/CQFmSVkTVvRr8S45CRUfKSqzNYE72r8ktjOpqVY0x4E2+cGLSsu3tffI7TbMt/7r7rsFxxOdT
 VeFI+1aNN15il7jn6raqKUfSB77nurcXArM3dm1SAxoOH7xiBCmet7RQ89xXnZ+z81Pd/p3Lcs4
 VYoJTBJbWIDe1MymxMARQwnaUc3fubTfL1Y463XOrSK3mZNYDfEo4ADMxAquKmlHr3Q6dtK0wf5
 OS/gSDNlwDWfyYUVLg2zHU+gj0WzK9PXTWGLQI9pDoSSTh3Onul7Bbt6rg==
X-Received: by 2002:a05:7301:fc04:b0:386:ea31:7123 with SMTP id
 5a478bee46e88-386ea318008mr21942787eec.25.1796296233054; 
 Thu, 03 Dec 2026 03:10:33 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd40c5sm158542406eec.10.2026.12.03.03.10.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:10:32 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] hw/arm/armv7m: register CPU reset handler in armv7m_realize
Date: Thu,  3 Dec 2026 19:10:28 +0800
Message-ID: <20261203111028.3402031-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:19:14 -0500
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

armv7m_reset() was only registered inside armv7m_load_kernel(), which dual-core
SSE-200 / Musca boards invoke solely on CPU0. Register armv7m_reset() in
armv7m_realize() so SWRESET.SWRESETREQ resets secondary M-profile CPUs per
Arm CoreLink SSE-200 TRM (101104_0200) §2.3.3 and §3.6.4.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5090
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 hw/arm/armv7m.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/hw/arm/armv7m.c b/hw/arm/armv7m.c
index 68a1cbd..1287a7e 100644
--- a/hw/arm/armv7m.c
+++ b/hw/arm/armv7m.c
@@ -277,6 +277,13 @@ static void armv7m_instance_init(Object *obj)
     s->cpuclk = qdev_init_clock_in(DEVICE(obj), "cpuclk", NULL, NULL, 0);
 }
 
+static void armv7m_reset(void *opaque)
+{
+    ARMCPU *cpu = opaque;
+
+    cpu_reset(CPU(cpu));
+}
+
 static void armv7m_realize(DeviceState *dev, Error **errp)
 {
     ARMv7MState *s = ARMV7M(dev);
@@ -548,6 +555,16 @@ static void armv7m_realize(DeviceState *dev, Error **errp)
             object_unparent(OBJECT(&s->bitband[i]));
         }
     }
+
+    /*
+     * CPU objects (unlike devices) are not automatically reset on system
+     * reset, so register a per-ARMv7MState reset handler for this CPU here.
+     * Doing this per ARMv7MState ensures secondary M-profile cores (e.g.
+     * SSE-200) and boards that instantiate TYPE_ARMV7M without calling
+     * armv7m_load_kernel() are all reset without touching unrelated CPUs
+     * on heterogeneous machines.
+     */
+    qemu_register_reset(armv7m_reset, s->cpu);
 }
 
 static const Property armv7m_properties[] = {
@@ -594,13 +611,6 @@ static const TypeInfo armv7m_info = {
     .class_init = armv7m_class_init,
 };
 
-static void armv7m_reset(void *opaque)
-{
-    ARMCPU *cpu = opaque;
-
-    cpu_reset(CPU(cpu));
-}
-
 void armv7m_load_kernel(ARMCPU *cpu, const char *kernel_filename,
                         hwaddr mem_base, int mem_size)
 {
@@ -630,16 +640,6 @@ void armv7m_load_kernel(ARMCPU *cpu, const char *kernel_filename,
             exit(1);
         }
     }
-
-    /* CPU objects (unlike devices) are not automatically reset on system
-     * reset, so we must always register a handler to do so. Unlike
-     * A-profile CPUs, we don't need to do anything special in the
-     * handler to arrange that it starts correctly.
-     * This is arguably the wrong place to do this, but it matches the
-     * way A-profile does it. Note that this means that every M profile
-     * board must call this function!
-     */
-    qemu_register_reset(armv7m_reset, cpu);
 }
 
 static const Property bitband_properties[] = {
-- 
2.43.0


