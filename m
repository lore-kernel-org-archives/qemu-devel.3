Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DA8606A333
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsroQxYn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyrv-0006c2-7n; Wed, 02 Dec 2026 23:56:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006Jw-7P
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyr2-0006mF-RI
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:55:43 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b904d10882so5800979b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273729; x=1796878529; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jokeMxIDaI3X+PU8zKuA5i/1+notsAZtr2lWSrZ5Vhs=;
 b=OsroQxYnSaHcEiby2xDAdm59dNF+xFiVUm3YYEPL5AMJp2j4zORWzhSFRWTEjstm+l
 qKTkdtj2fC1z6M5ltl6lPs8BSCIz336awPlwgkvQcNoBsis+mnPti8Ak5e3K5fSUUZd+
 NBC6mmNGIgibzP1HzKQ7pynK227omzl1qWDaxUi9wGrEbdyvJWpHEYM9f1/+piUjaktT
 Gn7BX0FAydav1Wh+IHKMzuTqQrgvqHWQA5m3Z7XiHbJ/KVTxfrWSVPBW/Xfoeop/dYQD
 LjyWHuedo2aB4olk+PBLLU+Mi0VmPCcPy1qenaTAbT1DhGj4OmUDQtjV+8tEPXFHwmm2
 kKfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273729; x=1796878529;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jokeMxIDaI3X+PU8zKuA5i/1+notsAZtr2lWSrZ5Vhs=;
 b=QtHpEkXA5VXgLtyBF/UkKyWfd9g0fViC0S7CPSvl7IQCGBqM9OUSpAo8L3az7Kb4Oq
 YToGHznz42rmcZmaMZ84es1NK2Vt42z6odtO9VQ5Is0Sb+C9i00UOKBHdZYNUhpT4QAi
 OPjeUzHW3qqNlzTD0KNz7nweg5tMbqrYNfLCS0JIQbTusIZfi1/nQA9hCc81vhyJzgze
 R1VzgSoGFfM16G9zIGBDTazNOs2s5+/Meu3icG4GjdQlt9vSV+UFh/pbPRkjC8whfEmD
 wbHuCGk6+fMoAEsUjDv4E/8wGR8jRu077YBlgxmfFvOJt5BgECvEUfMC8Iw6XBqHCzWo
 Jn6A==
X-Gm-Message-State: APuU4Z9FbDJLKPh+KN+WNxhwa3YjKyey9fJuPS0ZgBwkxTxlq4ZmVsgR
 IW3JMtEneG3y65PSdq5ITRt5Pwe6emk+0KOFY2n4bie56dgTpdmJjMFA
X-Gm-Gg: AZFdTZdAAxIM4aGj/spN1p9syTsmmaZm+Hc3RncvOPoFicd99m2HKdXUfx/x/tILOlf
 XyE1ZlQclfGXgaFy3Od148GLF0z0mjfob3G/24kwh6ILDOXazIjGlXzag+KZ2lKnZTNL1nuFK42
 xNwHQcjaL2DcPe7mshzInl3Fnuw6vwpg2GyUnlpyG5aEUAmNIoNifU1pSnd5O0TabbRNezEnxKM
 K0TMFJMAiu3gEl8dflLe0rSqTOKqLxmN90bQOrksIhgISlMtSj8GHaDvvritpl8fHLJZD7skbQz
 cZXcH4piAvuTe6tprQWp/GJ0DCkXI80WMjKGopTUH1K+9pvO9eyToL3FFEsyJFhaAldFyK/V33r
 PJl0icLejWN5m4KJydioskVW4l7o6cnI66z7wEcIUN9sb2Fm5rIgiG9gqQG8yAFu0G+Sx0t2GV+
 JRvNDSSFblEwID8hiuECjiEhh/SbS0iykafGH/BqwzgpvTXrnVZsoYcCC7Heo1LcbMjAjULgVJR
 QKkXUwyARhVkdmGvNZQ+aw4uM0C1Zb1IR0nAOVVsBQCkW+k3qu1wzunznTvt7Pgj9/RL4eAnsHa
 Ei505emGJsvekcMhzCzfsj16XNqisqSZV08yI+Ae6d5TG/6jOyB9MjkJ5GTlCPQLjfVgRqIvlEO
 Iy2S2Ql1ZnIsHXsh1v1bFKD65gfP8Bb4IWbuvDG0o82lFeM5Jnjk2
X-Received: by 2002:a05:6a21:6e4a:b0:3f9:da7f:317a with SMTP id
 adf61e73a8af0-4014ee4f4cbmr44201305637.70.1796273728748; 
 Wed, 02 Dec 2026 20:55:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:24 +0000
Subject: [PATCH 03/13] hw/timer/armv7m_systick: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-3-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42f.google.com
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

Convert armv7m_systick from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/armv7m_systick.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/armv7m_systick.c b/hw/timer/armv7m_systick.c
index 65cfaf4914..eb4e03f4ca 100644
--- a/hw/timer/armv7m_systick.c
+++ b/hw/timer/armv7m_systick.c
@@ -197,9 +197,9 @@ static const MemoryRegionOps systick_ops = {
     .valid.max_access_size = 4,
 };
 
-static void systick_reset(DeviceState *dev)
+static void systick_hold_reset(Object *obj, ResetType type)
 {
-    SysTickState *s = SYSTICK(dev);
+    SysTickState *s = SYSTICK(obj);
 
     ptimer_transaction_begin(s->ptimer);
     s->control = 0;
@@ -288,9 +288,10 @@ static const VMStateDescription vmstate_systick = {
 static void systick_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_systick;
-    device_class_set_legacy_reset(dc, systick_reset);
+    rc->phases.hold = systick_hold_reset;
     dc->realize = systick_realize;
 }
 

-- 
2.53.0


