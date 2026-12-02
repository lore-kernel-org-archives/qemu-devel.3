Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AB5606A687
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiKnoTsd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYg3O-0003VO-H6; Wed, 02 Dec 2026 03:51:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3M-0003Ug-82
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:04 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3K-0000tQ-Kt
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:04 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f02ee04378so98765325ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796201459; x=1796806259; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VsU/uzh3EddtrZrlF/c0W5ETki+Aw/qJWwZ89vX8lXw=;
 b=wiKnoTsdMGqVtDvGQ0aonBaMczBiMe+VN3x+5GZyaKTXoF5Ro/6sEfwH+kq7lo+rd7
 r3mI+QF+h3xcKmRd5Z0JguhcAfzK4s/rZAfC8LUhHhUhQdCn5OvDRpMrfTG9aAMsjPC5
 7gkooeJ6jdKw7xpSnpVoBQ26poaFZ+9Xmkq1YmHHFoSTUIq27+w7D5OD4+r8gAcgD7r3
 e5MVaAjPTpHfvMH8xzSpECFoButd9DaxP4jDJHpWAaikiXE0knHBrZyuQPlkZabUQ7c0
 HTue/4UfVZvr4ROS+jijqr5oE85zbMZ+26vBv3+oJNGrE+PlyqndIH4X6C6L2FC4uEeW
 zTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796201459; x=1796806259;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VsU/uzh3EddtrZrlF/c0W5ETki+Aw/qJWwZ89vX8lXw=;
 b=RsKlf/hmkE14vfrHUZUlhbTJ5OPjhRyEQnczcmSTjWnmFKeqHAlje9bRiYbzCBTaoI
 PNLLu31oDUHCWi4Lp8yN32Di8EMS+r+cGoh4Or+kXS+TIEYT8ABFd7aZV8Aqdi5GmJaa
 BwXz4EKil2JkI7QYPjENVGZUEUm3M1j6zJhMNcG8iwj5RRI3uplK4GPx7BggUrIiU6v0
 wRd36gjsliPoHH6l4FLAd7SpYkqiLWxK1ASnHRIXk1huXiUC3CKydBwWhXNin5Dnk+FX
 3e1V39Mg7ttr5/pechTVjnwJNI6mH+0Nbxt+71335wMC/z+EGgtl5/fWQoQLk24TkvNR
 phlg==
X-Gm-Message-State: APuU4Z8fkfLrvVeNcXvwuwVJ8oXdjWh4zDdmxHNzgUL89A2Dk7Oc6sca
 aLt3TN45iFVvPHo/zKLHLm+PUjATNdvKUEIruQJXn58Th39zBW9jGByPHRFqwBLr
X-Gm-Gg: AZFdTZe+AlKUDQHXXtxqSZfbNwnDx7Dp1o1gDUQOHk+F3BS/fRBxSyl/iOb8l5E45km
 XSr/ZQyu3Uf52QlenNQVZ+DENL0mOIiUuV9MTL18y1jgEqCHfTdmsFiSwDuc9zzazZH0ObP1HNq
 TL4v8Bdmnd9qMRq5V62zrXH+pGmjErPUEmRVCYaHQDeeN5Poe7qnIGGLInnA1imYF+TizYkuoT3
 nvBHt0QfrL9mKw6249VqH+i4UQ2MoIuI8iuWGSq6SRtt2Kdl5hyKkeaSrTIu6IMprzMjxEmbNKJ
 UC8MPwnJDnmvid8Mqa4ntHbXNsejE1RbAYZSUqiEktSnfO9cuusE1Ul9IP/8TLJMi6tSmYZOyQb
 Wvga0R3TcF1DRBjWBkT8rozm/ylpVoj6G6J6LFYj2BSSdPC5tvsfCkHtWl7vn3TRuHMP+k9Piue
 eEKW9fE82xOZU0yA/BR7gQ+QxOOyFjArPcEj0hfBhYIaBQAteWzI61aYKezQCSgH1YVOXI4RS+j
 FrG1NJCZcIf3hX7MFdUx+Ifb51K6/Gy+y3+HhjqTLJApVbNVzHLx93ooTSYJwYKV5FDrJS41WIt
 izb23CBQf2z/s6JwxwdkIVO1wnVIe5pMRpBAnbWC81mWoeME9rloaleAp9iUf6my+HSZqpJ7Oyc
 0+H5LBIR4xBkQE9ZUJ5w1ptrvU/86/20=
X-Received: by 2002:a17:903:3783:b0:2ed:379:1596 with SMTP id
 d9443c01a7336-2f03f1cf700mr466099605ad.19.1796201459372; 
 Wed, 02 Dec 2026 00:50:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f06c02a92esm178906645ad.40.2026.12.02.00.50.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:50:58 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:50:52 +0000
Subject: [PATCH v2 2/4] hw/i386/port92: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-i386-resettable-v2-2-b13c9f632711@gmail.com>
References: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
In-Reply-To: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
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
port92_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/port92.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/port92.c b/hw/i386/port92.c
index 48a1743..ab9cbba 100644
--- a/hw/i386/port92.c
+++ b/hw/i386/port92.c
@@ -61,9 +61,9 @@ static const VMStateDescription vmstate_port92_isa = {
     }
 };
 
-static void port92_reset(DeviceState *d)
+static void port92_reset_hold(Object *obj, ResetType type)
 {
-    Port92State *s = PORT92(d);
+    Port92State *s = PORT92(obj);
 
     s->outport &= ~1;
 }
@@ -100,9 +100,10 @@ static void port92_realizefn(DeviceState *dev, Error **errp)
 static void port92_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = port92_realizefn;
-    device_class_set_legacy_reset(dc, port92_reset);
+    rc->phases.hold = port92_reset_hold;
     dc->vmsd = &vmstate_port92_isa;
     /*
      * Reason: unlike ordinary ISA devices, this one needs additional

-- 
2.53.0


