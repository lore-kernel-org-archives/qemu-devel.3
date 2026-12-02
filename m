Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8D8606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSOconuQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr61-0001qn-5a; Wed, 02 Dec 2026 15:38:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr55-0000mK-6h
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:36 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4z-0003hl-0f
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:33 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so9829933b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243843; x=1796848643; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hLLW1YT9DIxDX5g+KlVfkkYN6W3G6Kp4VSNEGVdB/Rg=;
 b=WSOconuQZB5v3cjWhTrA9kU94K07BVuemoHfQGd7QT0BXOqSuUqQ+Q1XvJU6OLowj7
 C8ROtwK3A22j7YKp3U4TJl4x6EuOaHKqLK2hBQQ3J6N4SnO5mZRWLPDVPbptDCeC/4wx
 HRTlQEgO8s+VB8ZVOfvyOS+xomj5BcfGWFmz15hwbTA6mbdipt5cYyA2Udc5euKWQBI7
 NKM4fsGwpxHhrj9Cbi3Nxsx1BZNTQ90+zTyIDC3kk8i4TR6vfM9YcOPFHdLtQPwfmYA+
 /WnnOcGlRMxjBYbGAOM1T47WGYsFO8E3Eb/uKs9GonKeSA7QvVk/C2ASLDIYo9MYyI5F
 9beg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243843; x=1796848643;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hLLW1YT9DIxDX5g+KlVfkkYN6W3G6Kp4VSNEGVdB/Rg=;
 b=pddXpQsc+1U81FojXfcNQsR+8XUKipmej3VI8tB8PKt7D+sVihgadForIxbfVWPRrb
 P22x+boQCzvVxnwqvgXyPBSAtgH1MjeOx7nqSHbpasEDbpDE7KlYR+ORQ0rQixOE/jaZ
 GbIupEWQryRbtFgWqqGnD2MmKMNyG2YXZjy1E22/ra7LBy3dGhVJKdqub8HEM/p7yZUM
 hywTJw+4X4k6H/kClM6YucGMGXG34sGJ2KQLX8hLQLZ/NmIOylDNf9fR0iY3N9r0kf3t
 kVhXtOg3rx3qxOOQIW8c8DAdPwe8Qgjg9dgrMyCpaBu/I8x5wy/uvq+u4ME3/LOlvdjt
 v0cA==
X-Gm-Message-State: APuU4Z/mTOleVy/AG8ydos3gJFkaCdqFh3j/f+0PmRaS70yfeAsYUBBF
 Cp6PSOkmb2/RL+sN6sIw4OGFDKwWuAeIZn+HIOvo6BeVCakVFOlUCUn3
X-Gm-Gg: AZFdTZfsh0X6PGJHKfau8y19LbXpCmV6/6TXCVqYur+rtqgpiIBQjruAR1DCZrMsGyR
 KP9Jo8ylJ0FrTI0S133JfysP0XpDJX+d0/7XghM9XJJvMRB0VPpVCFN3oC4XD0CkFnb3nephlx+
 hEmAKjMJVjC4XT7rMEo0fJpZj+nyLtoo4LR+xKkJnsipcgIr07sYDwfJP4JYCQNAEWpMeJG8NyS
 LBbb7qAbbqYahcT7HLjBtmBpSp7R3Kr+VRP41kVRzwAvlGzd2/vIdaGjsPQW4mdachAYd3eKdOJ
 1zlORcVfdCPLs2kTnJxqFMRRL5OGVX2fKTxlNqd9KkfGf2yrtxYzQMUdVwhe1tS6VjUzF98TORh
 27U7rd1dkl8X7PjMs+8HDVTYu5sN/IyRcnvVmZVyoZHT0d1baMt77oU3rIn4oYfN9LJHEhfDTOS
 rkXhhogGGGRvg/ZT77nIl1vjk4AcU0ia/zC9e+ZKbTmaV5YJqUsta2zygq3q/FRNryOVD5jaeSW
 BrJi8KbVxODUdjFcOOp/fjkAuPBYanI/rxAufTb2LMGpGrx9JIGxlW6ELrNWL+5UVFU80Iz2j8G
 d8qgpyxBkvT40ril+xqkPwREEWSMFOK7hLuHgiSxxVgymgzFo5zwckT0WPEKnFD1C929a870OY7
 Cmx17XaZiE6YQxzuNH3v2yyivPB0VUXJiX7L7ayUgyFOiissWcn8nSg==
X-Received: by 2002:a05:6a00:838b:b0:8dc:926f:26df with SMTP id
 d2e1a72fcca58-8dc926f2915mr345339b3a.14.1796243843048; 
 Wed, 02 Dec 2026 12:37:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:16 +0000
Subject: [PATCH 11/15] hw/display/vga-isa: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-11-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x436.google.com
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
vga_isa_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/vga-isa.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/vga-isa.c b/hw/display/vga-isa.c
index 2cccb0ef12..b1c1590bf2 100644
--- a/hw/display/vga-isa.c
+++ b/hw/display/vga-isa.c
@@ -47,9 +47,9 @@ struct ISAVGAState {
     PortioList portio_vbe;
 };
 
-static void vga_isa_reset(DeviceState *dev)
+static void vga_isa_reset_hold(Object *obj, ResetType type)
 {
-    ISAVGAState *d = ISA_VGA(dev);
+    ISAVGAState *d = ISA_VGA(obj);
     VGACommonState *s = &d->state;
 
     vga_common_reset(s);
@@ -104,9 +104,10 @@ static const Property vga_isa_properties[] = {
 static void vga_isa_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = vga_isa_realizefn;
-    device_class_set_legacy_reset(dc, vga_isa_reset);
+    rc->phases.hold = vga_isa_reset_hold;
     dc->vmsd = &vmstate_vga_isa;
     device_class_set_props(dc, vga_isa_properties);
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);

-- 
2.53.0


