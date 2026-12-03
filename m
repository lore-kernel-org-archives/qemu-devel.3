Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FC5606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyjfaxrK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyn2-0002bh-P6; Wed, 02 Dec 2026 23:51:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn0-0002aD-Vh
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:27 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYymy-0002F9-Ts
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:26 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so6712326a91.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273483; x=1796878283; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dwTmKepM3VARPrduNePHzYyNSUBaCeqxzR2/0sZVkdQ=;
 b=ZyjfaxrKQKl3DmBQ/JVqegEA1VfG1tg3oVreKkU5cCAso/G4TWYTmBngiblsHZP/mj
 FRHssVUcMo6pqjAFfhPW2KvRIg7pxekYvPd0ZUx4QKxcfYJ+UUc1ItGVnXeqok6wqkz2
 UrG1Hyh0MkE5qq52F9EhD/M2B+y4yEV3zg55WcrXZ9/lf75hwpPC0XXDaZXtBBJFfCeH
 sPiHW2B83LBQqrv4qmp82DZEHDVtvlFsMa/TUxmRd71LK2FdyAn99cWyn37MH//1pfJz
 huqlH+cr+0GQsrXNSuPufSMvrLZmlx1BXtmV6C0o4W9vABzwd0gBochys3kDjGrusDLS
 BWSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273483; x=1796878283;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dwTmKepM3VARPrduNePHzYyNSUBaCeqxzR2/0sZVkdQ=;
 b=pZqogQVGmpy0X+754uFTiccY027OOAtP6X6fzi6mymzt5gqbqkvdR6hPkVqS2FHuiP
 Ee0GbtOYmOyeld+sfzL+1P1lplq+V/KkhxQE0wnp+JLHNPP2kZTPUJrIoukymMXhN27u
 zT3/Sng+nezDHgUz7KK+6q1+TwaNoJuyxgHDT1cM+y0D11EVgArpUC6hv3VdRK34SRIN
 hGru6ZOkdhwomKNW9OnQjZ2mzv4QczxEjcaLA/UjhNNUU3cyOfp2HqEpv7YdF+cD1qBC
 fAg92C8+/ZVSXq2aMj4AaJS+mST0OGzm4ZTMctO+5zWOmN8E46Ft81NRclMTwWNOkYpx
 5snA==
X-Gm-Message-State: APuU4Z8uru5O9rgfTZGrYEU2XYAfj9DmRUC4RcVFdGqYBhx2EdSdIjLF
 RJd3GEPLBI0Ky768EaS2VqCt5Z5FswDfvCdRLIg2SA8AQqqhFwxCC1UF
X-Gm-Gg: AZFdTZeR4Zym298dS7pwtmRAFoYCqAUIvWLHBeY4Iq7j2e8Zs4dIj2YdVSTuiwl/3hH
 q/jQUmU14hAR9rhdNvSzQX2OYP7scHRArfqQrWW5CRmZifm481ipcjHzSkFC5hOc63iAbEdqvyK
 Q0D0A9b2FsUoZSfNAiDzWlB694hYTT3TVGwfX1fSEuROz8PXNs2SXjPYccoBbpmS9BV3Mzgtw6Q
 IyiBz6GSPBDHR/O/ZoPtfym07RkCeKM1TFa9idboGTxfrcK5WWlV0PgUL68QTzf/u2BPpkWfkl5
 OlzdJYqXoP7scX4a0WAXCBatSDGG/bD1lquqK4CC8dAwMrxJt3OjDhdEU0Zhg0mEIy7zSfLB1Az
 mXpxhm08Eyfb5UjoTMAdQCZ+yodaeFt7RYp0sJtrrxMIKKfvYCCmthwo7+/lPahdtAK2Ndl+jsS
 Dn4C4NK+S2z5JlN6Ha9vDFplv16/c36VvijN1WolK2qj8CJ1XC5InbY8dDXoZ6rf6DZKXpXOX7p
 BiqUPVtjCaXqwLHqpMeR16UHUrJd67ZHxB9qWu9MjYDDWtbufP3Vry+DzmoK/8/dZLbiijgjIUg
 tgd7bprFplWlRk5TgWSz9X+j7ltKVvOXuMvg/LxTmI1Vwy26MSO+JO/xt+MSmnKSrhb1n4bfIAe
 sVoZ5VDQ9Hz8cFZ8XC+r5sg4CbjI4JlY=
X-Received: by 2002:a17:90b:39a7:b0:3b3:9ce9:f747 with SMTP id
 98e67ed59e1d1-3b41c9b2d4fmr43001316a91.19.1796273483456; 
 Wed, 02 Dec 2026 20:51:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:14 +0000
Subject: [PATCH 1/7] hw/timer/hpet: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-1-67415f7726c7@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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

Convert HPET from the deprecated device_class_set_legacy_reset() interface
to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/hpet.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/timer/hpet.c b/hw/timer/hpet.c
index 42285cff76..b88c91b2cb 100644
--- a/hw/timer/hpet.c
+++ b/hw/timer/hpet.c
@@ -648,10 +648,10 @@ static const MemoryRegionOps hpet_ram_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void hpet_reset(DeviceState *d)
+static void hpet_hold_reset(Object *obj, ResetType type)
 {
-    HPETState *s = HPET(d);
-    SysBusDevice *sbd = SYS_BUS_DEVICE(d);
+    HPETState *s = HPET(obj);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(obj);
     int i;
 
     for (i = 0; i < s->num_timers; i++) {
@@ -768,9 +768,10 @@ static const Property hpet_device_properties[] = {
 static void hpet_device_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = hpet_realize;
-    device_class_set_legacy_reset(dc, hpet_reset);
+    rc->phases.hold = hpet_hold_reset;
     dc->vmsd = &vmstate_hpet;
     device_class_set_props(dc, hpet_device_properties);
 }

-- 
2.53.0


