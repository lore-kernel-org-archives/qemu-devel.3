Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5EF606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fq50zXfC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLxJ-00018v-1u; Fri, 04 Dec 2026 00:35:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwu-0000yc-Ie
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:35:13 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwr-00021K-MT
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:35:12 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so306270b3a.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362508; x=1796967308; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HiDm2oeiKfZCPgqdAjzTSKaM2+NN6MKuecPeuT55G5Y=;
 b=fq50zXfC62LArn//K1Mj0HiEd75qMQoh6dVpYXz6VNJbaGB27pBufM6HDKg2LRBsvb
 ejQ6Y4Q94gmlQhIkFX7l/l1CKvrnboXtbLPSv3J3qMRw/cDkkII2MXqb+Jeu6r4lS1Ki
 aLFjL6G+uBaoRgftr4lumyOXGIg3d4Dk9y3VDgnQIQ1KpMdXlTqS//+2zEOnuIa4VKqQ
 qvGlRO5rneu4v1ipfkySlkKTyLGqYZz+6hKpMpWTOkFq7XS8IR+EnMiVHEa9F/LeyRWF
 ncjABKcMyQTTCDUKfUEladdPZA8sxRtBCttwKxy75NAdK60QP896Ct7terwv1X3obh8I
 zTIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362508; x=1796967308;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HiDm2oeiKfZCPgqdAjzTSKaM2+NN6MKuecPeuT55G5Y=;
 b=gLmOnVfk89iT+rBojfkL4WPnEX+Hbu4HGFGE7Gncu6kN7tMHoOHUuYbw6sS8T9y/7m
 mzUDjmGHWjD2cu0cbf9+1hU+EuLlNLFnmN1PuNITHOm77sW0KDPaZwYoMh68iqralGTZ
 iJWDTfRcwyWLWUdzqpmyQDhnrIcLM+W1LoFNxJ88yXELimjkpJVgI8rIfDtZdYK0OsbX
 lvZm2jIFetnZI5LMtB0cYmbBkpF+4tB4JYMSYZ6Ia4kffssRY2e2RCu6deemz1ifxMIH
 0JOUentnP3giYyEiTDL54vsspSYrM15vu+c8mUFsyrhP/NoM6WYDy5AdU/yPSq5YAgUF
 0zAA==
X-Gm-Message-State: APuU4Z9h6p3vsorc9cWXbZKCqSKCzTBtTLKDLIWJCFoIKsuRlX8ysqQ9
 oANuToSC6sEMlMA9QLsSGUta+ADpn4Ct7hI4jPj/RxD2RFYuxwDOM6Mr
X-Gm-Gg: AZFdTZdFvgTu/kuKrS8aumZjQKL4uE09eMu3CiPga2LzU+otyfMLlQDFtyGnUEU9/5t
 agG/LFu89vg1xgcQGdWMNWS2fDuGJbZUvH0w9QlXmQnKnzbeSNp+D0TMP9uudEwEVjTS47kkwRe
 /gpipr1ZF0vnHmE7yBwpnO6Ggl8ibami5qODA6x4oj54bab8fzxL9ITdyqo1gIQDZDb0FzKVGVg
 b7OXylFH6+NlgAJPLNcegSuVabHcUZXjqJ4dW/q/6R0OmKfAI+2oTYKPiY/ihhfBU4Bdr6wN+eg
 GghiUOrUCvOHgmIJso3LIs4EL/S/zSHNJDydwHZ81ft7Ixyq868dI3hnVxFVtkR6wSWBJI3y9ec
 yElgNhbdhF/YzZ5oBYS1VRRG05/tCv71npXFrYk69eu8cbdxtp9u7Ivgb/td1Vb8nEMGJUR6Jmm
 /zbALs/qLUQT2NaT2iyD+V2XkyPynXA7ayeLIw99NWia9dfuCk+bnjoI4Ksf+mr7dh1yRSSAkqD
 GcuuzYLQtXb1CptNZUAxn+1a0Bg2mqHYivHF8g/A0hHHAB0Uowa//COTookWDWXl95+q68PsNzr
 luMYBPPcZOUO/xFaUVt0iWUfq37ZqzA8xuB9OuL7TKwetGDHu+h0xldmgN2zeuatuI0UYzWRzr3
 ohGuKZhUsgfk6iO81iBAFfD2hozEL/7s=
X-Received: by 2002:a05:6a00:4c19:b0:87a:3144:8c4c with SMTP id
 d2e1a72fcca58-8de2eda9beemr1017744b3a.59.1796362508212; 
 Thu, 03 Dec 2026 21:35:08 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:07 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:35:01 +0000
Subject: [PATCH 6/7] hw/misc/mips_itu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-6-76f33ab672c5@gmail.com>
References: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
In-Reply-To: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/mips_itu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/mips_itu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/mips_itu.c b/hw/misc/mips_itu.c
index c20eca28a1..0fc478a4c6 100644
--- a/hw/misc/mips_itu.c
+++ b/hw/misc/mips_itu.c
@@ -521,9 +521,9 @@ static void mips_itu_realize(DeviceState *dev, Error **errp)
     s->cell = g_new(ITCStorageCell, get_num_cells(s));
 }
 
-static void mips_itu_reset(DeviceState *dev)
+static void mips_itu_hold_reset(Object *obj, ResetType type)
 {
-    MIPSITUState *s = MIPS_ITU(dev);
+    MIPSITUState *s = MIPS_ITU(obj);
 
     s->ITCAddressMap[0] = 0;
     s->ITCAddressMap[1] =
@@ -544,10 +544,11 @@ static const Property mips_itu_properties[] = {
 static void mips_itu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, mips_itu_properties);
     dc->realize = mips_itu_realize;
-    device_class_set_legacy_reset(dc, mips_itu_reset);
+    rc->phases.hold = mips_itu_hold_reset;
 }
 
 static const TypeInfo mips_itu_info = {

-- 
2.53.0


