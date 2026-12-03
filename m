Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E635606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLSc5ss3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyn8-0002i3-8k; Wed, 02 Dec 2026 23:51:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn5-0002eY-1K
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:31 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn3-0002TO-H0
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:30 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso8303233a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273488; x=1796878288; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wz1CXqkd/HzmTxN0DTuPisQ8iwi2qJINeqwzB7llW8o=;
 b=FLSc5ss3uGPF6W+ENM7gNeWc0DARxETt2WEcjiGlS/91WiwFHxTQFr8rQW/vUNYaPc
 23GQPzSh1r/1GO7DIxNpfF3jk2FSyAXW4reFd2WDN5Kc7EeQtWbLy1RYlNDuiH2ZHYNV
 gF7NEOx+EkFPccAJ/sYNuDXvpN9APRN5HJaOKptWEhQQcbGwGcK4Rifto9K7Uza+zmCw
 1CBgThlrl6wHJP7G2exCWF7ohQLX3XmASfxUQSsuDFZo100l+BMVYqxxVzk4+w7AWCZ5
 GpzHAJW15rMWKem0k3iEz442m7fSS0dfX/gnCOoFqp313ypg9oTtengrx9FKg6YBRZmq
 gq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273488; x=1796878288;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Wz1CXqkd/HzmTxN0DTuPisQ8iwi2qJINeqwzB7llW8o=;
 b=lNFRrvVRcJVxExZI4pjjJ9aNe1XobqcilLMZBPJ/Daj81cgAZwYc067HJaBmyTcyZF
 110GcGwaJdgXoG3OZjmzxePn0dIDBBq292XBKGhYL7et7eYIJe1qfKSn+1K3uu9vJNv+
 koQXgtSu1QuicWRkSar7a5gI7XndGznbn9chgRil/9GS+3k49HglJufq5ee4BYlhbKnb
 M+PR/yGcuY1zEijuI1w9JZEgVRjor6XMfgq3F8heM3olq1IjCGD1NFg9Wu2ffJMavCKX
 mz9lUlrB7Zv2ZPqQmEx/qW3k1JR6hAo1S6hZz6U9672sH73l0pBjugXj2IOSuYB3kNEq
 qcfQ==
X-Gm-Message-State: APuU4Z9YeDXS77K8DNdrIrUTFHw+0WdEvWANeFCE2Bp98CdUSQy2Ulwd
 IkYQq3LKPMqCan1vQNFbheR0tgGmH7Ng16lAcNxMAgOJDAMiQw1nKQbB
X-Gm-Gg: AZFdTZfbkYSKTRzJFcIch8kXtgpXKziOIYka344ITAreew9u2w8PTlQxQg64Pa74Hy2
 9Bo44HHpUgKDe1KAz/9zSao8BGx6IyHk3Kv9tVflqkbOMPjouPlz/taxXhRg+n0dDDzrqlOvCtD
 Q7AmQOT1g7sUuZ77rNfsta0eu8iW17Ym1BlsOKv6oIMUNlG6IBfReRtQav1LTH86ShuOpR94uct
 pV0GOHzQXg4WWFdu9ONHxhdrtx8BW0mx4hFiVtuOwF7FWZv6kJ4bxR01UoTMuaC1/PdFsCv//kS
 BXnimhamzhGMK1qY2VxhdbzTEJNVOBwSeCcdrHpnM+xNs62jxTN479fdPvp9q92YoW45bt/47Sr
 nJ41c6mT1sDpOW3o4o/EVoTm9fHTue2Pz2LBZ+Q95xHs1GQDsqq/V5Cg3fiNscm2i4XR1vyyN0P
 StAJjSPLBu1XhGJoNZKL7metEnx48T/7qY34Rmjuw9NXmPPZtQW9QLMfu7FZ1Zziw380GUkvFy+
 N2IZcCmLOfGZBc5ID0surDEA4+D4k2AiHsd5SeQKSWOCoyz9j8OoddrKpfbhntavpsG+wpl7roE
 HuFIRGK6hJ6QChmghG4/cBwzh/vTrH2yLN2kLoPGJfQaAaCdO7u2+H8i3AD5G24Q4+Ar/jUYyTv
 mfF9ygiX15Td24NVop/m08rxW90kQ9UU=
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id
 98e67ed59e1d1-3b5029e13e8mr20683338a91.8.1796273487951; 
 Wed, 02 Dec 2026 20:51:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:19 +0000
Subject: [PATCH 6/7] hw/timer/renesas_cmt: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-6-67415f7726c7@gmail.com>
References: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
In-Reply-To: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Yoshinori Sato <yoshinori.sato@nifty.com>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert renesas_cmt from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/renesas_cmt.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/renesas_cmt.c b/hw/timer/renesas_cmt.c
index a5cc7ebd27..aeac5e5461 100644
--- a/hw/timer/renesas_cmt.c
+++ b/hw/timer/renesas_cmt.c
@@ -212,9 +212,9 @@ static void timer_event1(void *opaque)
     timer_events(cmt, 1);
 }
 
-static void rcmt_reset(DeviceState *dev)
+static void rcmt_hold_reset(Object *obj, ResetType type)
 {
-    RCMTState *cmt = RCMT(dev);
+    RCMTState *cmt = RCMT(obj);
     cmt->cmstr = 0;
     cmt->cmcr[0] = cmt->cmcr[1] = 0;
     cmt->cmcnt[0] = cmt->cmcnt[1] = 0;
@@ -260,9 +260,10 @@ static const Property rcmt_properties[] = {
 static void rcmt_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_rcmt;
-    device_class_set_legacy_reset(dc, rcmt_reset);
+    rc->phases.hold = rcmt_hold_reset;
     device_class_set_props(dc, rcmt_properties);
 }
 

-- 
2.53.0


