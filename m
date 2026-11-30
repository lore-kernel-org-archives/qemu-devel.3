Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EBA606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYIUQkuN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzZQ-0001UW-EY; Mon, 30 Nov 2026 06:29:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzZO-0001Tw-7h
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:29:18 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzZM-00045w-Js
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:29:17 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8c6c06b3321so8179894b3a.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038155; x=1796642955; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xWltQHU3ZmzWEWyRmB7xYVizdTC6ELhY8t3/fKrL3/Y=;
 b=JYIUQkuN4jjexKowkzhNA43DctQ1eFGZDG2UHn377viKlbWPlT5/5Ykjf8kodeUIDq
 xNf/32Nb8xb/hY+2MhmjR081nJyuRwMq8mlzaDU4Cfxid2wfO6nm+/z5kYUwX+GVGjDM
 sUDSwZoD/vvWJOxZoTSM/CY37YQqcShQ82tSi+QLRB07cYnvQm7ltjTqSX/1f7bXgb0X
 WxhxhTidYgXKk5HrXT6bzgbhsEVJtXovg1KfaPe5FgXaSb122zCJfuscWg2ERxYLkRGL
 zBjQE7Bos5GVB5j0GSRE2ECMmfY2+YSFctd9ayLH3yx5//oNZu6VrmvbAu5yJRo8ULC7
 YApQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038155; x=1796642955;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xWltQHU3ZmzWEWyRmB7xYVizdTC6ELhY8t3/fKrL3/Y=;
 b=H72fYQ5xhmjoO3xeOcm772oMV0rOPKrZ26i6tsBeBpx3GJeGj85Ujj3YUrvQD170bo
 2Aev5l+KxhFKSZQIIM4bOq+ZKRSsrJTa4euZDSqY7QDqjlATXslE51nXIEon0ELMuHRj
 f7pVemjT5m533K6zF/g7F+5mOVdAYqN1t3T6hXacI++GINaxiWzbepwcmNW5UMYDJ3R4
 6RMSMW95ccX8tnKCta3R+Cf5SqtokG068JwqFVoVwsrRsqCQHKQD5QoEQbn1YzGR7RxU
 cQpZh2YSIW4HFNi5z4PwsTd2TLvE889BPUgAgS2RFMLjjg4AOYjekxJaMvo9EJx6RpKR
 O8rA==
X-Gm-Message-State: APuU4Z/UFSfkCNCV7GNPhzUfbxODeI8++HGiBbwWNKY98Z5TGTOewh3u
 apHCyjtJpfwG1p92PXcZbY6xVfx+exxe858WndvpQxwXijmaTXn2HO3w
X-Gm-Gg: AZFdTZflZd9gMpiKpovN3aM7NPZcy3a/mCKhTRBngwIT2FJpiCrBR+GUrKF8wuxgltI
 zzdX2XrZClSHiq6gACJ8pPsAkIwtPMf/5ZHp/3lYirJ3+QSNK+PJQXwxrpH77aqRYOVakIMSnGY
 R6b/Ds7T7uNcyYwVwtf8lVy+Rgzaoq3ZiRVyZIC+duXbODx29bRmWQs40ZTciB8fyPA270BY5nG
 dbA7oTC/eW/bYIzBHukRngY4zzutuRdqktRnB8fg6i5ysNwF/q4p66kd7T8q2rYs7TT08Km9oTD
 DKUM4aA4uwrnEmibvozfyfbD0U7KXpAeUgy8ktAll8MTCNAFYg95kbBzRNhnd19uhNWBp0/R5on
 /+OuCmIZyCncnjh5DUx7XX2NujemJklctXxDSliq+Kn03Sck0FKI3ZTPTPOeeofJQIpa+XQjQC2
 f5sXogiDCgTi+eQOZ7uJFT/0PONTY0bNnNpiNp/R7n10De6+qCnwn2CfQqFRojrM6TBelIdUn9M
 stSovyWXpCBANwefV+pkoOZUNqS0wOR9GAAZ90lNg+bfNAL5DrzJYnOBjzIrfjaNYyrsTjmH2Vu
 Eww4Ue2ygzC4rZ24oOGv7y8nu6t5+bQltuWN35JCsaXI6DEYD1DfeX71szofK1X0qmTSyVKFRRF
 xlBmmJZK6VbpkD5va2rQDyYR/eehBwiU=
X-Received: by 2002:a05:6a00:14c3:b0:89e:779b:d0f with SMTP id
 d2e1a72fcca58-8c87ce3165emr33631634b3a.37.1796038155287; 
 Mon, 30 Nov 2026 03:29:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm17628249b3a.52.2026.11.30.03.29.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:29:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 11:29:13 +0000
Subject: [PATCH 3/3] hw/fsi/lbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-fsi-resettable-v1-3-199ff0ffb3d9@gmail.com>
References: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
In-Reply-To: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
To: qemu-devel@nongnu.org
Cc: Ninad Palsule <ninad@linux.ibm.com>, 
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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
fsi_scratchpad_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/fsi/lbus.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/fsi/lbus.c b/hw/fsi/lbus.c
index cae29e0..b73659b 100644
--- a/hw/fsi/lbus.c
+++ b/hw/fsi/lbus.c
@@ -84,9 +84,9 @@ static void fsi_scratchpad_realize(DeviceState *dev, Error **errp)
                           ldev, TYPE_FSI_SCRATCHPAD, 0x400);
 }
 
-static void fsi_scratchpad_reset(DeviceState *dev)
+static void fsi_scratchpad_reset_hold(Object *obj, ResetType type)
 {
-    FSIScratchPad *s = SCRATCHPAD(dev);
+    FSIScratchPad *s = SCRATCHPAD(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
 }
@@ -94,10 +94,11 @@ static void fsi_scratchpad_reset(DeviceState *dev)
 static void fsi_scratchpad_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->bus_type = TYPE_FSI_LBUS;
     dc->realize = fsi_scratchpad_realize;
-    device_class_set_legacy_reset(dc, fsi_scratchpad_reset);
+    rc->phases.hold = fsi_scratchpad_reset_hold;
 }
 
 static const TypeInfo fsi_scratchpad_info = {

-- 
2.53.0


