Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09079606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXpIaUbc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY35f-0004Ab-T9; Mon, 30 Nov 2026 10:14:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35U-000420-4r
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:40 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35Q-0004Ap-Oc
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:39 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso892715a91.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051675; x=1796656475; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TLn4U96j2rG7cZNJacOXA4yCBzX5yJfdKfh08MUtVWk=;
 b=GXpIaUbc1j/Iq+rx4L2eqkjIL5tYHoSjOOeOLalmg+GZ4it1l4Yj1IYy3bAjPaIAOY
 E6kAYLus4N7FQ1RvCrZOhJpYiSaCkLnKZJUGd/L/R4uCEtdVzo/QDZ8zplWsRfJzki88
 u46b6bAzvNQrJTTLi4gjxALTdRo8MSHWGAj1RDJ6DIB5FErm6r4niUl2thqHY6fc4i4B
 3kBmhfmoplzNx6UNs0325bBvYDSk/Q4SvR1tdiZ1c7lKmm4ei4WjiW6PAU9uMh5Yog96
 1VKBOvEK5hkAdlXVnsxHn/ijrZzP1xdb106j4Q1NZSfSuegorGimaeTGkbh50P3EwRqU
 l7sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051675; x=1796656475;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TLn4U96j2rG7cZNJacOXA4yCBzX5yJfdKfh08MUtVWk=;
 b=jgkOiVzC4XrlpF/0jmVTuoeQHc1vpe6nFz6hPgaosZKn9ZaPxR+/tTr/bnAnI9P3BT
 5jkG9o7CdyvdrG6Bc3ExzPTi/CX2tak2n9WofM9Z8EmkQW/lwW/GtBs1Rh2ruPzCs1Qe
 /cqSt7BDlza/Mg9LRkYx/9f9GNcy4uyebkvSHaXfo7oqKjCA0W4zBy4hoVk7/8kJgQvo
 9NCvZ8/CTqj2qxeMcYKMsGbGa6J49R6KPBWrJSwyOncpyHMW2sl5ELuQ+SXh35FuRcoc
 kjMJwaFUN3mQULMhc4LUS7iJUZKD3qhXx9B0U5h//uQ3+DG6tTapQdrV/3tpVOADamSa
 skRA==
X-Gm-Message-State: APuU4Z+CNBweBMTOW8SRQ1v5KC0gckppjLqc/RDbcnPjwLSiUyBcLTPC
 wvYtKbrLVz7AWvXODAn0xwt/Bzdph9ETpT1juQB4LHOSUiVwXTJ/RnlG
X-Gm-Gg: AZFdTZcr8l85/PkVKDpoajYngCI0cFNuzw4uUWQ29S2M5J5SYshVYl3aS1IVlm1MDYL
 fMIcQZxLy6FGonUmfUtZ3uG+L9SuKz60n9zy3oBUtOJ8K2kHp6n3EwNJBXAmgU7v9lZsPrLc81Q
 zS7THdVqJvAY+8tzsxKuPiQ1z40y8OpDnWgM/bh6DGkie2Yrvjik1zEE5KUNzZztSBnnJCMG60q
 jdTh4q4a7ndykxPgzymUn90iZFwuTsv2LwYy9glhlz4Px8TcCzaxS7PdSpqxTbjt77eH30CbSIL
 RGsYJBFMFYTFg+8AdrnaxQ4suaq60NTfase2G3i7zFSEu0qOumIfbfFGXDu2uClxTF240TR8Av0
 UdSxe5lLCyBtVN73BzQYuH+bPDS+6Y32M/2CZ97loQLlsJZWgaKN8VtxDk2vu35e6CknhUjK6t3
 +NRijpNAmmXBlNTrrMX+QdkiJuO43RXypywBQi0uCudbKjN2V0nMjUv4uKsK92F426YFR0EifFp
 64j80joyw6YO/lzL+hiVnassiiUfES+NtQM/gl0f6mTK5rOa8UNl2QPr2oaLpcKpbGMyPfO30u8
 1L8hRZCMQcA0qQ9JPVMaIq5b+mZBmQD9aZBEOg+7OpFOmQll0QjWwjB0KCGmVwOqqDKe1PLgQjM
 OlWrh3wNw1pDscMakwnzc7ph9evjnaG8C97/oGR2ZyJ61N9kp1xOM
X-Received: by 2002:a17:90b:3d92:b0:3ac:83c1:2c0 with SMTP id
 98e67ed59e1d1-3b41c9b2de6mr30507611a91.64.1796051675324; 
 Mon, 30 Nov 2026 07:14:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:03 +0000
Subject: [PATCH v2 2/8] hw/sd/bcm2835_sdhost: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-2-865a72f1ec6f@gmail.com>
References: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
In-Reply-To: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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
Resettable interface by implementing the hold phase in
bcm2835_sdhost_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/bcm2835_sdhost.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/bcm2835_sdhost.c b/hw/sd/bcm2835_sdhost.c
index 2736aa1..e549b57 100644
--- a/hw/sd/bcm2835_sdhost.c
+++ b/hw/sd/bcm2835_sdhost.c
@@ -409,9 +409,9 @@ static void bcm2835_sdhost_init(Object *obj)
     sysbus_init_irq(SYS_BUS_DEVICE(s), &s->irq);
 }
 
-static void bcm2835_sdhost_reset(DeviceState *dev)
+static void bcm2835_sdhost_reset_hold(Object *obj, ResetType type)
 {
-    BCM2835SDHostState *s = BCM2835_SDHOST(dev);
+    BCM2835SDHostState *s = BCM2835_SDHOST(obj);
 
     s->cmd = 0;
     s->cmdarg = 0;
@@ -428,8 +428,9 @@ static void bcm2835_sdhost_reset(DeviceState *dev)
 static void bcm2835_sdhost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2835_sdhost_reset);
+    rc->phases.hold = bcm2835_sdhost_reset_hold;
     dc->vmsd = &vmstate_bcm2835_sdhost;
 }
 

-- 
2.53.0


