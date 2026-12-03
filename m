Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA0C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhZ5OLbe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyn5-0002fJ-8I; Wed, 02 Dec 2026 23:51:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn3-0002cP-H6
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:29 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyn2-0002M9-04
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:29 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso8445123a91.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273486; x=1796878286; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=49iJz/6W80mnxSlHAnnMO3+MS/qQXwCEdXaPYoGq8lc=;
 b=AhZ5OLbeFaOKbc8FHOqpGzK81GEq3ogpjtgVQERflpwdQxs45LTYFlXfvbtxPG0uTw
 ZN4KHYZjXQ0kQMs7zIFNO+BmGEs0CEMK5uFSP1fVRlqTQNYf+PYAPZqxQc1fx3Kwz/wb
 WC5q1Zecvaii2L1xEA1LYjjuEZvEbHeXQ6cXZZXWP3eml+wLXexTkvNF/ofwWev23qn2
 XnqHjVg/7C6cVn8N9F0ZotI+RZKebZPaEXpMoZNNy0DChR3S2pkRRdZBQsbRXeeGs/ed
 BKwhDLvghd7g+77nj9/AOJCUZKFP9HRMmBXmETISskmz+S2wL8nJYvI4v2jdG4Mf0WsX
 al/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273486; x=1796878286;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=49iJz/6W80mnxSlHAnnMO3+MS/qQXwCEdXaPYoGq8lc=;
 b=k6z3j2I+NGwsH5mlevj9miWz1+5FcLeRLQ1dTzrTV+4VUlidzEUbt+8jbsEKkGKC8X
 vFFw+FFhVChfcepKEACcMe5QxRuSSmj5JYobieOr9o6mrPF5XfTglUfirQnjKPJsBGUw
 YZ8obaTtbUep9ZoMKrxTHh90XE/EnO/SmBSsceHj4mFTX90YkAIdf+OayPKNKNJeSm9N
 4TybqCZqIaYTaTLKU8bGAaMpFNduF9h7IeQBxpjl04hAHxdluCfR6/7juqQTJlO7PoR+
 Oy/ckWri/87jBQFffFP3sKeOM5RBVSShX7udeA8BbIm+Ey8BHzV8cl4lCVxZ4Wr8qzdT
 fjEw==
X-Gm-Message-State: APuU4Z9h/up79ym022cx/usFvKD4FudlKvcCewRoqVSROiCCObsDPKuU
 A4u0aKft0akz0n54r1EZK6DGH+9KN/GB855NRysLaQQej62OyygW12qg
X-Gm-Gg: AZFdTZfMIrK8bwSv00llp4bjYfDZSBDeyvaUfEXraOPUfu1pfcXodgWmH7AjODLoLS2
 X5JolX1LgD021ptTC81xxjY6lHpj1DM+LBiS9up6udMGvgSR59muxC1xSz9TRQ6f1Eapp2r7tnk
 pkcS4PMUiTO2OPUNqJk24ZlK+3vpUiXXC+kkBzS12rYvbw2Je+M+pAq+XYK/jRG0f1TKMKG2sGm
 x7TBO7Ns6OXn3WB8Bmh9mdytdaMc6psJhSZg7A0q+aLJKjo9TOpxBTlt2izkU0PVRMXM7T16eXp
 5/fI5l6XfkzJv0ST2kl8gO43EuugIzf1SMM55TOSH8MnpUIyQS1nYTMIrZQL26uljaQKr/FPVxS
 1Bm9c1OsmaIoU1cjPRGNsMsxNXs8nF/RCQa+F5/B2t9QQEzxTkFPlRf5tSUcD6iH1G51zOsA+w/
 PiO0JT1hJ/1J7UzhVocMRO2A6YbaU5KEd2qIR7K7jNTlwNDoyW2HNjyj0dnZK89YmN0uYdM7WEC
 J36cSX/pKjloioh6otaE7RfoGRyk1nuM1fwn3PwSROH1JSFco8VPOSlG7EtsNQ6lRpYKsr83jhn
 o4P2bp5Wi83ZhRqlq+TDuUu8tIMBh3yQ++iAaqwOWLWhD1IqSPxh2YY7JchhC8nphyINcb4t1fN
 VjvLPXeGSgca3YH2hIXLVHk/ydWZHufs=
X-Received: by 2002:a17:90a:d2c7:b0:3b1:21d9:4c3d with SMTP id
 98e67ed59e1d1-3b41c9324bcmr39384598a91.39.1796273486114; 
 Wed, 02 Dec 2026 20:51:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:25 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:51:17 +0000
Subject: [PATCH 4/7] hw/timer/grlib_gptimer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-nonarm-v1-4-67415f7726c7@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1032.google.com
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

Convert grlib_gptimer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/grlib_gptimer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/grlib_gptimer.c b/hw/timer/grlib_gptimer.c
index 54998981db..7042388954 100644
--- a/hw/timer/grlib_gptimer.c
+++ b/hw/timer/grlib_gptimer.c
@@ -339,9 +339,9 @@ static const MemoryRegionOps grlib_gptimer_ops = {
     },
 };
 
-static void grlib_gptimer_reset(DeviceState *d)
+static void grlib_gptimer_hold_reset(Object *obj, ResetType type)
 {
-    GPTimerUnit *unit = GRLIB_GPTIMER(d);
+    GPTimerUnit *unit = GRLIB_GPTIMER(obj);
     int          i    = 0;
 
     assert(unit != NULL);
@@ -412,9 +412,10 @@ static const Property grlib_gptimer_properties[] = {
 static void grlib_gptimer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = grlib_gptimer_realize;
-    device_class_set_legacy_reset(dc, grlib_gptimer_reset);
+    rc->phases.hold = grlib_gptimer_hold_reset;
     device_class_set_props(dc, grlib_gptimer_properties);
 }
 

-- 
2.53.0


