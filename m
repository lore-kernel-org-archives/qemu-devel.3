Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A10B606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhN6cKAS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMT-0003nf-Uu; Wed, 02 Dec 2026 19:07:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMF-0003kt-Tk
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:35 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMD-0005rj-ET
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:31 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso5984330b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256448; x=1796861248; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zYX/82qgC43x+a78PgcoCZkMd/NYEHpt8BZ+D8/KkV4=;
 b=IhN6cKASqKM1VAUqC3EJXw6m8Ug+qnwyujhBoE5hJOkb4jtHjftezTcSYnzRe3PgSi
 1HA4mzZN5b4sugjRpltDbSGFfamEVUmPdIvuiSRstabuT5Q8SvLXdujOsG3VdacMoyb3
 1RoXNW779MB+W6pZtHPbmlu/mehxMNxPkN4V0RXzzUp9iJobPRSFi9FnmM3hIYOa8FL2
 ZUlE7myy2hRHyB2Ysb+ZW0f3BL7lHI8bnfHbHUX0H/H5HXysCEsV/ZTW4f7R5kkUVa3R
 tr61sN8ii3L5oS/QwcgINqAf5bicm0Youp7FxcOqj4LmxVYr6mn/h4HB7Ij4YjRGCLMN
 adjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256448; x=1796861248;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zYX/82qgC43x+a78PgcoCZkMd/NYEHpt8BZ+D8/KkV4=;
 b=rrvJJsFss0LExETayzEt0DjzSvCxu9pXqTPyN6Ry2yOgmA/fJs6v02o558I5c4fWhz
 dXbV9HCtjJJGCVyTban692YNxPfKMUOOtcZ9SYLKEbbH0kKd36VtrHVZWgDCmLBWiqSY
 A1gRR8le9BtQHbTGHO/FzN03Pxu1Bje293ajXfIh5VpbFgn8Qmcrf0JHjXx1ci8g5iDh
 tqLjQLdy9x0HNP8JZuYAwK1U+R+Q3ACeHog1IR7plyznvYjs4/Vpyx6nOYJZzIzZzRGp
 1FY1yIl7fRai2xjUcHMeBlPC6VFPh8XyW8UMWi3FYp7zH+63+bXFqCXG4eVwcR2jOJ98
 +anQ==
X-Gm-Message-State: APuU4Z/CG9Hani7qD4ewW3geI+XYP0Amh/EewbZX9LshIgdqWgRyQCxF
 ZMCIwYVqsXPJjubaoZlibAwEc4d0LtdO92WzQ3AJrQoYeGmvGFOYSnigVDjnna78
X-Gm-Gg: AZFdTZdHZFB/U3c9rSczUQRcD6G0OUUPqu4ydZ0pgwTJEX1wgP3M35Gpl366TYPQd+2
 YGQJzyb1NajreAaGCnVAiK5sZDDz0EJ0fEZ0dJrEoUfNJrm05F8qUdWThzQv/2jQQAQ5B31roCq
 VSkame42ijW1JAm1s9FkVo03aZh3DJW61IXpp6fkzmKLJlZRc72tG8SY84mJgDlrbAlU3p1tMev
 yyOTd5S9avvcH10QAUdB9+UsHTdDbPKmRZGGtvyCiZnyj8R/POOH8gd9D3r4UrxNGNctX/U7cgs
 ZfXwwoUqiUbv+Fw4f9eQUalpaQgE1RK65JDSJ0g0naFMwPdiPkTTWXqM1m3J83gvOa7MBgBt2uA
 LoXXubH9+VlHh3S1lHV/W7UognCsrjC71QVnJfpa1DzR3nqNflsO5LGdcapdWb4KxeCPMtJNZEz
 onJOyw7aZbHpTXRCHQdKw04CSH/cQcUTn21glrcy2k3YzSXBFJOjIG8TOJ/mWurwyPSLXFZC1NY
 9l2dfFHhL7a99SUDDjEaisu2mYN7AepbmKwKvoCqf3iIxBt2FoDiHXIkJljTBfybxJkffNj4vw5
 QCt6ICxKr5s3feAyebPmznRgGEXqnXCFBDyvAB1jq3B4rkFdFHeBoTuzJG5D9a4sbdAeY3/tLoI
 GOc2b1B4MgGTmAW3W7Oj9+6EHPDYeRK9pXbwNCI+oaK5PVH94IZKV
X-Received: by 2002:a05:6a20:6a28:b0:3e1:4424:8f72 with SMTP id
 adf61e73a8af0-4014d35cae7mr48132988637.69.1796256447675; 
 Wed, 02 Dec 2026 16:07:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:19 +0000
Subject: [PATCH 08/17] hw/net/npcm_gmac: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-8-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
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
npcm_gmac_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/npcm_gmac.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/npcm_gmac.c b/hw/net/npcm_gmac.c
index d9902d9ab5..045cfb4548 100644
--- a/hw/net/npcm_gmac.c
+++ b/hw/net/npcm_gmac.c
@@ -853,9 +853,9 @@ static void npcm_gmac_write(void *opaque, hwaddr offset,
     gmac_update_irq(gmac);
 }
 
-static void npcm_gmac_reset(DeviceState *dev)
+static void npcm_gmac_reset_hold(Object *obj, ResetType type)
 {
-    NPCMGMACState *gmac = NPCM_GMAC(dev);
+    NPCMGMACState *gmac = NPCM_GMAC(obj);
 
     npcm_gmac_soft_reset(gmac);
     memcpy(gmac->phy_regs[0], phy_reg_init, sizeof(phy_reg_init));
@@ -931,12 +931,13 @@ static const Property npcm_gmac_properties[] = {
 static void npcm_gmac_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
     dc->desc = "NPCM GMAC Controller";
     dc->realize = npcm_gmac_realize;
     dc->unrealize = npcm_gmac_unrealize;
-    device_class_set_legacy_reset(dc, npcm_gmac_reset);
+    rc->phases.hold = npcm_gmac_reset_hold;
     dc->vmsd = &vmstate_npcm_gmac;
     device_class_set_props(dc, npcm_gmac_properties);
 }

-- 
2.53.0


