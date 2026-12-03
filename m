Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FF2606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fStRFAmD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyn3-0002cK-Ah; Wed, 02 Dec 2026 23:51:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn1-0002ag-FF
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:27 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYymz-0002Kb-Sb
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:27 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b51a9606e8so5083990a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273484; x=1796878284; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aCJGu2fOo8ffqh7JzTjkNQpywIvA4/1gjqyM3pWyDbE=;
 b=fStRFAmDDEP+Dy+w9GvdltPzGkxCjPUEMKhtlyGwa4WtJewKzGNMXHyFB9MOpjJTEs
 oZbZqDtyYF9U5DP+1QBhCG1YNUv+05lhe9XSopwSFFLr15SeE960hZkzP9m7M/LHP8Sa
 qDkiUxxjGslJQTNqUo/5m28AA2/OJ9OczUz1G5SsvnDr5AcTXMqsR+0y0gr9lFGxRjhx
 8YPq+zGeDMHDPPwizvC5wwW6MZHLdQ2UlR/lJidDnTU10C2P5bkC4poB1W+9v7Wa7r8r
 twX/Brd0er1B7TlLDUSkDJmXGdf6iFsJj8jpHlR1WcKStZrwNcWMF6Sc/8JWpwJtioi/
 DEkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273484; x=1796878284;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aCJGu2fOo8ffqh7JzTjkNQpywIvA4/1gjqyM3pWyDbE=;
 b=BHqkmO6QtdULhLjvBv5vNftOk86dKIYEbWjgsrgh8XNHqF2gg+cAHcfna/57d3/7fy
 SdrIwlQDh5H2LIuFEfuVd78L4KQ1yyIBqk26+/v9j0IpqHj/ej4ysnHUZQLbbBm7ov2f
 NJED7TUXRDYiGz27G2AhiseKUl3DaX8k0cSdIoy5JR9TR0m0r6RgYgAJg06lfEQs7E2Y
 +16xxcVUQx7aYOuLYCqt1GSLQcTEXqSfJP5spN1uiVv3DON+pv32pd4GxToLsgY0NzOh
 lAW+GY6jll98EApe4uiTXInHN2dYuyj1Cv+r31cQluvSCzCxxlJI4iQOl9RWOkm8rV5t
 a/wA==
X-Gm-Message-State: APuU4Z/kBl/3jKmPiLdVfOYgJ1FuDcOzrJzBhsVxSNaIR/pFodo6JgW3
 IRtifDQKJhi+v3UfQai5D9KT6u+l1XeZiDVmFCwGnSETnLqzjd3iaQ99
X-Gm-Gg: AZFdTZc5SzexXr46wH2e92+9EysDTHz569jQ7ewtwoxjfo0NSIZPZ0EyXXsuTaATj/t
 GLXqhXXwvBGvagjWbh0trA4k2LtHRqtxJgQHCcgtzawGrRAlV7wAB2WF1MB5jTz1boPbw0fBkzP
 NK7DmN70ZboOjqu6wI4SL4NdKah4roB6bX60tOoCkmlCgJ34zKW3NdbAcQAjZPKJ7Xl70SJLly4
 +74reMH8VEMuTXUndCXfaqemq911fbrJl3nBr/6CK2dOm9ZCLMeezO5exPbwSm5OKQtSrPgW5cF
 I8qSGHlLGPJPFpOLGHyAlvG5QrWvAT6ntp0n3c1V17Jc9LNHS0MW9GLDqv+y37CKJqLkjoGDlvN
 HpFVJIKsQFyuB1ZevCUTLRosMT36yq0gCAWFD/NFlGmjqAdXh7p3RkJkhNNgFvUp8h9Pt0lw+Xr
 6FhHybcEiKB2Q2a8I8YW4MS/6fzpsVGXsR8DZ72nk7bf/qgFuErrNQ00HDTd1A4OtD6+ZfpxJJg
 Z2UbrHAkzE7BG/fUobcWd51CKCt2yMAGC0Ww+9bBX017+h1qKqBc5pTUCAF4wpdopOLc6dNAgYJ
 iLKJfIT45DNbLr4ZXnbEsl6dljsCY6bj7cETiZgb8aqTZeXHOWvF9jYH6BWMPriyxC+KG2D/d0K
 BNDa5uzapJZFdRS70i/HpPyNrlk/sLSk=
X-Received: by 2002:a17:90a:d2c7:b0:3b4:a90:7f3a with SMTP id
 98e67ed59e1d1-3b41c95da5bmr40760528a91.55.1796273484400; 
 Wed, 02 Dec 2026 20:51:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:15 +0000
Subject: [PATCH 2/7] hw/timer/ibex_timer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-2-67415f7726c7@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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

Convert ibex_timer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/ibex_timer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/ibex_timer.c b/hw/timer/ibex_timer.c
index 571633803d..fe5b31923d 100644
--- a/hw/timer/ibex_timer.c
+++ b/hw/timer/ibex_timer.c
@@ -114,9 +114,9 @@ static void ibex_timer_cb(void *opaque)
     }
 }
 
-static void ibex_timer_reset(DeviceState *dev)
+static void ibex_timer_hold_reset(Object *obj, ResetType type)
 {
-    IbexTimerState *s = IBEX_TIMER(dev);
+    IbexTimerState *s = IBEX_TIMER(obj);
 
     s->mtimer = timer_new_ns(QEMU_CLOCK_VIRTUAL,
                               &ibex_timer_cb, s);
@@ -290,8 +290,9 @@ static void ibex_timer_realize(DeviceState *dev, Error **errp)
 static void ibex_timer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, ibex_timer_reset);
+    rc->phases.hold = ibex_timer_hold_reset;
     dc->vmsd = &vmstate_ibex_timer;
     dc->realize = ibex_timer_realize;
     device_class_set_props(dc, ibex_timer_properties);

-- 
2.53.0


