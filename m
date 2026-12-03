Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95D3606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlyGWIf6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzJq-0006Bp-6U; Thu, 03 Dec 2026 00:25:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJP-0005wv-Vo
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:56 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJL-0000RL-Qj
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:53 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8a052aff9e9so9962053b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275490; x=1796880290; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fgbi5NIAHJXXMjrsep7ZM01/5p8qLBNIei6RqytjNFc=;
 b=GlyGWIf6LjlPCsnBUAq+ICCLpjrQQ6Q8kc1/TrRM4TxLycT/krODyuf2BGRmv5/qbl
 eKr87ST4/cJfh2cQc6te8T2KxzeUca+NH3ybEiQHE2GGg5YEGbBIeoszuOvujGyaba3R
 wqP7VLyCY8WUSFjKuSMwKbjwuYi8ET3v/Rl4p1625F4458KRALcbqwL6V4ECrKLJMcEc
 RHMdbnS7/GDdi8OJyTRVM63QHNDGjeGOsF+Fu8NyZQM9ZNZahy9anA1+W1vztbW5aUJC
 dcjm/88MmrW1VBsg3iTY+wzaji2WcRjJVh6q56E2gNTMooQM+PtbRDllphxfnVyniA+l
 Pz3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275490; x=1796880290;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fgbi5NIAHJXXMjrsep7ZM01/5p8qLBNIei6RqytjNFc=;
 b=LWudYYVofvfZz8gXGom6//wr1j1HzaT6vojWrJ5hql7Pd4Murh1X33nbaRJ1bYfWkW
 SDQER0Ve8yuSCtGTcDYJExvZeKZuEUtz4JyATPcN9OQkTgVTFfttPOtpi/A2IJ1q2rQ3
 wB2JqkwqXXQnul5tZInMKx8coULnl/gSw0F/bkA0c/+1/jC0/ENpIlhTWXWLJOYDYn4p
 G+vgYyXar0bagJ5iKNZ79/qt5ifiaWf1s/frXp7TlxVt0dM+Un9a7TFIcJLNUnU60Hv/
 y2MljOCqsu9dd3ps5QPFRJzubFZuoa3u9hhswQdMXicAqj+126hC23fy9OXetZZjqOya
 pCYw==
X-Gm-Message-State: APuU4Z8VVNmgVYqLqLZMJzPkn8UCjOUbfSFPSVG5fEenXrAL1etSV6UJ
 DqXBRv5Q986zQDRlNTD4nS4Ed4eyeF68tt6oZ9+damCx3ggHzdmF4GawF80CyZns
X-Gm-Gg: AZFdTZdQO7+jHdoNAA2syXAbmoKwPnU09DW3o4iUAfDgd9iILF3SutvGXhZzPoVRIY4
 FHCJ7tmC6ggzeF6SL/Z6j8FHVCDfjlt8n8NkBf5RjlRqfRYrgwgGZ/APjDujzqEIc6xMpXWLpFB
 QB9voY/ddKf6wfGyhQhSQ9p/UX25TY70vrAGcDXwdcnN2sbeqZirVyn4OPG4w19Y+ecAIDMja3l
 lxHXXwoaqvQQ8samQ4gYNv9IAOUARUmG0ofx0DSDGRBgLkwQ1q+6Kwr4xzwTY6lsDff3PfrIGvK
 aKvz4n1JPHpR/heTtak6/eeeQChY90CglysPOojC+/EK3GEEZmQ6Joh6P0OW3zIX6mNxPfroGYx
 2mcM9/RFH5/s1cV1D38Os0FKUuZ9EWYzSEEAjeuP3d/aQ+tPsFQNBAt25kjWvcaxJLLrcKo6dao
 KE1kiWr7H2qsVaikdLwQTiXvtDVYKFXwTUbZ37wMihOdRu3Ev34kafnqycu/ssu401natggtcAx
 1Jx9wWc5oeotZlDTz8IEKPKORMrFUiqBWijHJEHUSTZA+/O73eLC8ZBlluYaCNKsC8aXOqCFz0P
 o3O/gS5cCZ4bT8Hb0OQDLYYKbamIIyUOHe2UdGBInlxfJad0EU1Cf6nlIQYgvnDWVOo6iNofO7d
 16zcD9+8eZsNvo9/EqaEC4WRxq/XmTDo=
X-Received: by 2002:a05:6a20:5f96:b0:410:142:dde3 with SMTP id
 adf61e73a8af0-4100142e405mr13267512637.65.1796275490266; 
 Wed, 02 Dec 2026 21:24:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:49 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:24:44 +0000
Subject: [PATCH 5/7] hw/intc/imx_avic: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-soc-v1-5-3c31f8b48554@gmail.com>
References: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x434.google.com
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

Convert imx_avic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/imx_avic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/imx_avic.c b/hw/intc/imx_avic.c
index d05c71fb39..c049039ff4 100644
--- a/hw/intc/imx_avic.c
+++ b/hw/intc/imx_avic.c
@@ -313,9 +313,9 @@ static const MemoryRegionOps imx_avic_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void imx_avic_reset(DeviceState *dev)
+static void imx_avic_hold_reset(Object *obj, ResetType type)
 {
-    IMXAVICState *s = IMX_AVIC(dev);
+    IMXAVICState *s = IMX_AVIC(obj);
 
     s->pending = 0;
     s->enabled = 0;
@@ -344,9 +344,10 @@ static void imx_avic_init(Object *obj)
 static void imx_avic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_imx_avic;
-    device_class_set_legacy_reset(dc, imx_avic_reset);
+    rc->phases.hold = imx_avic_hold_reset;
     dc->desc = "i.MX Advanced Vector Interrupt Controller";
 }
 

-- 
2.53.0


