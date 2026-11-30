Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2CE606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQqnLGKe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5Lt-0003TR-Ha; Mon, 30 Nov 2026 12:39:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lp-0003N9-IO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:41 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lm-0005mF-AN
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:41 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso4222093a12.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060375; x=1796665175; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UYuhTI74KG7qdO0nrxblrEYoMhfIlfjmiXcxMGQXhig=;
 b=sQqnLGKeEUSlfacaQWTdV8Xhf5UO4uONhhBL9ah0y9nonyAwbFy/bx8BfTZHUchKwf
 b0Dr0yc09FckidOzc8IpW7R9e+m/jft3enLRjueHHrNn2bVWt0MtbXAhzV4Wkdbsao7d
 mkWC6uSn5lCDxVLnG1AdqyhP6PzuGvXeakzjE5PPLizAl45bkbskAQnZVh5Cyx5EpitI
 ISlUvLDpI89zcSkdPsmz/q2N/4lReyVgme0JVn+LvyhMK8Tvfblym02xj0TRaimZgD0T
 OyUFv0Oj796jnIz/76I93vBGVxlSIiWzMfZ73DcwP88aEx4kx1m/tyj0jTXaPD1A7yHu
 WGWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060375; x=1796665175;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UYuhTI74KG7qdO0nrxblrEYoMhfIlfjmiXcxMGQXhig=;
 b=WjVYK7lefVtLKkFFKo37xqm4T5OXpOlYrdFUCOnJUtzlv0BNhZI3ZByKYhEM16WPgH
 TFmxBaZXSpnjX1QpUgAzAv4dNYKDX/JTp+cXHUmlDf11OAfjT7S0/CEiKbsE0xGy+YVB
 QaEtfb1PI7znXuxruwqpXeyeHYn20Bn0fVbw/E1pZ1KkC/4Selk1OjoRyez+8rFijf94
 7qDRk9ZhD5AuTucgnNhPk3NbKnOP0LYs5UBL9yQ0lp70zxDU0XpsTPS9HBYUIHlLxgt3
 Vpn5sTmrf8sBZ6+OYPOly6SqGTD558EZ+HwNelHauw2G6Jf9H0PFL3pFaVjYDM1xyXtu
 h4hw==
X-Gm-Message-State: APuU4Z/uiH+xrYCIeGxLLGYLizNZzU7gM1k1S/fe3Pzujvw3GnMCqGlP
 MxH3078Inm1oQLRuMMJiOlAIlf40HJp1EGvxbGiqiS0AqMbnNDe6cvBSS0OmoQ==
X-Gm-Gg: AZFdTZeovwvM0LVlqZJIydw8xjoDxH+3VUotn9xJFHMaYxcMDI80Lc4SgPd0T49z/r0
 17nX2rVG1OFvJe81+vmWwF+S6fKulSmto/pjgfgsbFJ27Cq/LcWBTZHdrallFY4Rd8AzB9Q0o2X
 nR4K0oN6rWXojJDzsDK6T7grAUyp6MJYq13RYeLq0beQd+8idxf7/OiC1MtpvGlwlmD9OrgeQgd
 JDa0pb8qnPWh1NWIqYwUg0nhCwb4/rwQZa44kx+BlWHMYEOtf7k+p8WDogJRWHKhrBLEdBE2xYl
 Y8mD+F4EPMmDJ5kp+Sv6EIpPzCKd7d6OYo0Lj1g34YFrT/dRtD9451ThE0pkfmcqy1SFadU6vc1
 CGlvm+vr2b7lD3JJTDPdTTMR+SAgR7vZ0Mtkk74jqcanTjaG2Wja6wkSgzBHYhRmJ4JwBEok0zh
 L4s2/lWBMLjNof+KAQUA4IS1h26F2UE2/07rXQtTrrZvon90AaECv1BlztmYwiydsRnbxWsByqZ
 8JiaH9LHCyBFQYqUCfoMqI1EDHiP5vbSdGD9SxPByoPb5aofW1qWrQb5ycucKxFkhWOnGRTLLO6
 73awfGenGrqYvqXhHSi1QDLAAN+MUyE7iee6f4RKRxa9GC0Nt+BOA3NGriPKGaEpRFgWaYCtzr0
 56f4kEdzCFmASeRz5ZDO4tgLDqgC6W/U=
X-Received: by 2002:a17:90b:2f8f:b0:3a8:545a:9e87 with SMTP id
 98e67ed59e1d1-3b41c8d47a1mr33977815a91.15.1796060375326; 
 Mon, 30 Nov 2026 09:39:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:38:51 +0000
Subject: [PATCH 4/9] hw/ide/isa: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ide-resettable-v1-4-b4601db78a8d@gmail.com>
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
isa_ide_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ide/isa.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/ide/isa.c b/hw/ide/isa.c
index 30f0286..3b97b39 100644
--- a/hw/ide/isa.c
+++ b/hw/ide/isa.c
@@ -47,9 +47,9 @@ struct ISAIDEState {
     uint32_t  irqnum;
 };
 
-static void isa_ide_reset(DeviceState *d)
+static void isa_ide_reset_hold(Object *obj, ResetType type)
 {
-    ISAIDEState *s = ISA_IDE(d);
+    ISAIDEState *s = ISA_IDE(obj);
 
     ide_bus_reset(&s->bus, IDE_RESET_HARDWARE);
 }
@@ -113,7 +113,7 @@ static void isa_ide_class_initfn(ObjectClass *klass, const void *data)
 
     dc->realize = isa_ide_realizefn;
     dc->fw_name = "ide";
-    device_class_set_legacy_reset(dc, isa_ide_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = isa_ide_reset_hold;
     device_class_set_props(dc, isa_ide_properties);
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
 }

-- 
2.53.0


