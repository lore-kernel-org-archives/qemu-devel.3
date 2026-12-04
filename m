Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EE8606A332
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zSQ3blTy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWV-0004hc-6q; Fri, 04 Dec 2026 00:07:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWK-0004do-W1
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:45 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWB-0002Du-5w
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:38 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so260317b3a.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360853; x=1796965653; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZfzClSxpW5nTx0sLS1823kLis/Ed+s+ueljRGBeL5lM=;
 b=zSQ3blTyBHJe4kN58WlAVw84XfvIfelOcjfwn1/UbSEpj3VSkrZ1HOMH8NJQUAvhwx
 vCcyDTx1B0gp+aA5zn1b2J8whWNbcaN4icL2EEimhnxrT1HKFoSELQLi03Q+yQafvMT5
 bgzX7TyquWaBI3Qt1gMPC+dm2poeR2l+jOUY0JIN4z+8Ax0nsfm188YmX3pXdw9JoFHg
 eIMoJCswq5yMioZRupp7ZQJft9Qobjg5Mm6jNoL++CA204qWBxH1gkLqV6udDBCIYZdR
 rkmXlTKiy/SWGZ8/wIRhn0Ks5TntBP3t7UpbzWgM6jrCLxkb8lgpp4qVqATvxSOaCfq8
 HuwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360853; x=1796965653;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZfzClSxpW5nTx0sLS1823kLis/Ed+s+ueljRGBeL5lM=;
 b=xMRWtXvVZ4EA/bXkAWfVJ42jslOkb85i6q/mjfse/PZSR2SQWEXWvxttJ3QqQbHTgX
 M8EWCj5LcbxL777hNl8DnrypHqC9EHkk+DUA1gmDhp1qh4BTdL/gXvgXSyBq5FCbtmdo
 ziLVWlbGJPYOt/AWNvHVCE22BlgeMPQFo15tWFd6+vcSU1kDPsXtA79AFbpHrI7+JFir
 ncB96cScKFIJ4MZvcAwk5HtEBM6tZsDdLDg167JDnB+DIgoHsO7K2WR8x+Bw049rLkHa
 3mdOEl1e6eCEMT5CSc6fEdr3NQU365IlBm7j2ZQM4MYXvl2jobz3v2XrXsb62vHfCb4x
 TUbA==
X-Gm-Message-State: APuU4Z/7/xYZgznLGeX6IyosvbRblJsnC075+qoVdDSnicdiBvOYFnuT
 GqssCsO2V7Bxg+jApEBr5JGslDROlRci9uyZ04YWlxDFSOTJ5PlkgSRfmURXmqymd+Y=
X-Gm-Gg: AZFdTZe+ocPUjvzTpZDTLYpqjw92edMV5Q+r6jyB2WKFNlDj7cyjHUdc9/8ejBQFvWc
 YsCyXuDq+oDgFk685+CV9rd9+cQlxQbq1ypgwUxqwxpe6qSGTfKd1SEhH8ZaqiVIedlXH8DkctX
 l0WP9uhNRuNC2fbtYtIpsd7xNHHm5GIdkt8iEQ9nc3JU6Kpypx124B+0YlOSb0k750SUN2dJmCi
 geOqwj67Ad8ccT9I0KOf1yKEo/51LpfxpFgRCTltUiG/YvBrYq8qyezp4CDlOLvpXPlbzGXNsqe
 ctXDxbgWoL4GfQ6XFJGeNDdqLF3/lstmfP3QheVx8TwCYL3cYknQpvG5iepboF6rSswDoxg1WO7
 Z47ZfxrTvlBSl/I2mahjftMPFPcH4GUAasCZfVgwn7pHZu7wsiBm0HxmJSVHTfGIqKlBUTAdd+x
 nk/SF4KuQ9K9f+3epfKks5rEVG0mt0qe51BZd0MSESIY4Jy5VmEpd8DXxH7htzKUdjkBbC9/qQG
 IPHw9xsdMWlkNk6guqCMPMg3HUyVECD674BI+mxkHzYsilsEiTF+54AG1+DzN7/2/0HOldH2UCb
 O5CQhSboJfjybNNXr8vUvr/dQ+dxRKT34Lw+z6MP7eecgahz/kS2hGRjv7bql5zs/KKzZ0RQMNR
 JrWVBZMwPCH4hETOwTmmb2ylFJ1AvWCI=
X-Received: by 2002:a17:90b:224e:b0:3b4:393:452a with SMTP id
 98e67ed59e1d1-3b5e063ebc6mr633735a91.23.1796360853523; 
 Thu, 03 Dec 2026 21:07:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:28 +0000
Subject: [PATCH 03/13] hw/misc/arm_sysctl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-3-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42f.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/arm_sysctl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/arm_sysctl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/arm_sysctl.c b/hw/misc/arm_sysctl.c
index ebc95b9bb5..b70995c13b 100644
--- a/hw/misc/arm_sysctl.c
+++ b/hw/misc/arm_sysctl.c
@@ -93,9 +93,9 @@ static int board_id(arm_sysctl_state *s)
     return (s->sys_id >> 16) & 0xfff;
 }
 
-static void arm_sysctl_reset(DeviceState *d)
+static void arm_sysctl_hold_reset(Object *obj, ResetType type)
 {
-    arm_sysctl_state *s = ARM_SYSCTL(d);
+    arm_sysctl_state *s = ARM_SYSCTL(obj);
     int i;
 
     s->leds = 0;
@@ -635,9 +635,10 @@ static const Property arm_sysctl_properties[] = {
 static void arm_sysctl_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = arm_sysctl_realize;
-    device_class_set_legacy_reset(dc, arm_sysctl_reset);
+    rc->phases.hold = arm_sysctl_hold_reset;
     dc->vmsd = &vmstate_arm_sysctl;
     device_class_set_props(dc, arm_sysctl_properties);
 }

-- 
2.53.0


