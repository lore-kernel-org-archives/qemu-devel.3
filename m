Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11E8606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhuyGgxH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXwm3-0003yy-7z; Mon, 30 Nov 2026 03:30:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXwlp-0003t5-FY
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:30:01 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXwll-0000nI-RW
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:29:55 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so4624014b3a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 00:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796027392; x=1796632192; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J8yVGWZ/OH60gQk8/x4VwA0oE6uRxm7YkndOM4c7nXQ=;
 b=GhuyGgxHMk8kdLcoRjwM2ioyqqDfDcNzrNG4gIwphh3lCkTNHmw2STCMpigYWkxdx0
 Y0+E38tauMbMQlST/xoDsWtbXLs4xvg9bzygD5N15qMJckwDa7kiKpc9Jx6hV32bB84g
 ut/FJNxbk1lTrgx4ypuTs2jy/YzDphHUuWclEOpVChbcqFJzVxNPIL/EUgpn6wnjvskb
 WV6lDj+hFWiD+YWvMxetKb96u6MlGHx1fcKYyqOIGbB89+Nb3FBLnTHBlr7vrEzZchjn
 5jjtVIdSHiSt5itk0YTCBe6FvLuw5Cp9q5e2xPVdgFZSWevribWsKn1lNCrKZohTz98B
 F3bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027392; x=1796632192;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J8yVGWZ/OH60gQk8/x4VwA0oE6uRxm7YkndOM4c7nXQ=;
 b=WlqDNrg1JZhVAAGbxcP4+lbiXnDm9OCq9WylcUpv4RrB+EHlAG8p0EEPW3ahxW+94H
 AW7/ppBgV0PTZxn1gggbz5BXWfHrkWatA+HLOTG/NyB25KWbCkU+At36zu1Hf1hgBSpS
 lLPrbqMMDjZgHtZytUy9vZheattuM9KZrAGK1lK9bPsSwcQampdVc8lEWfkpozVq75Xy
 1tgQCCTjTqQ6XmG+ZS1rf21VL5LrTe3OE9fEvmwzbJlGtHHbQbngSbd8ktScuHAWFTqn
 q3bPOzcEME2c7w9z9HZ1rJJfRGmK6rTltpxGYISpWw+TUs9lrnaRu8KbK37y3taJBnNg
 ayVg==
X-Gm-Message-State: APuU4Z8IvcAczbAR2efmL1jm1EQeM0SswgSVPgMykcpu8PpvusigO+3j
 n0Up+XbDPmcb6fN1DvPKDFkZlkJo1BKXbJACZ4MkG663BiSe1rQldwCv
X-Gm-Gg: AZFdTZe7AEKqyhU8DQYw+TLV1OUGzJ9Q9aYuPE5O+oevhivpJ34cKVl7LjBAIwbnqaQ
 kl0xoldYCl6mce+7CNaTrimBcNkc7yZwOA7TQBGtG05X9/1oRYz5UMPwTjnAl2mGlVTBirsGzmd
 XiaRodB/3qEWl7Jn1jG9dbbzDzRzarkjtHF08FUPuis2gVRj/EvW82I5ZNyOu8iYBhW1uqkMNI7
 dElFhh3KL6FHRnWUgj+ObPyA4xw00aeZmX5YxpphO0M4qpSabtd2Q1XpEiAj8PTTXBSDMktuXZo
 qvNfcksIsag+k2hceZ1h9pUDts8p0k2U2gma7dBOKyx+bh8WZ8ESQFaR4yjXrCmFetOf5xXQCkM
 mTRCKDyZewLv/llvZa676LGfu8PLqsOvpX01/9JzXHFMdJXiJ0M1T+MJ1N3TxDivPqHUisSS/5K
 uCM2+iyt46A9iivrJJjAI3FkrwKgIpG0S020LCilmvXtKhASLu/lGRo839wlyrzFPAswZSWWslF
 14DVm+6MByIs5JoKrpHfwNk4aDxbtnZGNg7yU7e+NBMstH5LeBTK+qnriEiIu3eFgZsAVyChXv7
 2XJ5J/Y6wo0cnSHGuZLtSvrRvbciueuPct+E8tHNIcsuUXdFa+cTJ0Z0X4hB1VP0ntyVr/TqnA6
 NzUkiZzUH+XgUgfFT9LikrhQDU2Eg798G+KgrVb8JoVzVtmtALn3KMw==
X-Received: by 2002:a05:6a00:2e9c:b0:8a0:1bc5:b172 with SMTP id
 d2e1a72fcca58-8c87d022b03mr21686246b3a.20.1796027392210; 
 Mon, 30 Nov 2026 00:29:52 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm11533712b3a.49.2026.11.30.00.29.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:29:51 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 08:29:49 +0000
Subject: [PATCH 2/2] hw/dma/xlnx_csu_dma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-xlnx-csu-dma-cleanups-v1-2-6a56557f5428@gmail.com>
References: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
In-Reply-To: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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

Replace deprecated device_class_set_legacy_reset() with the three-phase
Resettable interface by setting rc->phases.hold.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xlnx_csu_dma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xlnx_csu_dma.c b/hw/dma/xlnx_csu_dma.c
index 9031323..490fa6a 100644
--- a/hw/dma/xlnx_csu_dma.c
+++ b/hw/dma/xlnx_csu_dma.c
@@ -629,9 +629,9 @@ static bool xlnx_csu_dma_stream_can_push(StreamSink *obj,
     }
 }
 
-static void xlnx_csu_dma_reset(DeviceState *dev)
+static void xlnx_csu_dma_reset(Object *obj, ResetType type)
 {
-    XlnxCSUDMA *s = XLNX_CSU_DMA(dev);
+    XlnxCSUDMA *s = XLNX_CSU_DMA(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -715,10 +715,11 @@ static const Property xlnx_csu_dma_properties[] = {
 static void xlnx_csu_dma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     StreamSinkClass *ssc = STREAM_SINK_CLASS(klass);
     XlnxCSUDMAClass *xcdc = XLNX_CSU_DMA_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_csu_dma_reset);
+    rc->phases.hold = xlnx_csu_dma_reset;
     dc->realize = xlnx_csu_dma_realize;
     dc->vmsd = &vmstate_xlnx_csu_dma;
     device_class_set_props(dc, xlnx_csu_dma_properties);

-- 
2.53.0


