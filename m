Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F7C606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SCE8Rkt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr65-00020s-2w; Wed, 02 Dec 2026 15:38:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr5B-0000oq-04
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:42 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr54-0003jW-OA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:38 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so5176097b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243848; x=1796848648; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XMvaNEt6CXr4XizVu45d/gxxC0ApOXWNjyHqntJG8rg=;
 b=0SCE8RktDIbEk6q47v13zHrDUbQIuNZPlm8yrKtW37tJL7hiDnXb3bjZMoPe/ElaLY
 Yby53yE+0DD3RFB40r31/xLaanN1HXxlS7yCFy3gX6brN1FeB0Y97AXFSM1w3RJ2LLQh
 +FD+2ZAlb9Je6dVxqCFMp3KbBfzcOVUwyEpeICrgioTFtcGAw5fyyBwzxLePLcT4Kx7x
 +VPU1vPXkA5Gu5kW/sEAC9spX8EPDbIO6wShWK8erAhuTCSwzrx25TEx/O3KTsvT2m+u
 alqA4NIpbaBYr5ZSCf8ptpu3S4X6Iab/urksvmVDbvVZF/hv06XGr1Hw+SyoImxSWSrS
 jt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243848; x=1796848648;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XMvaNEt6CXr4XizVu45d/gxxC0ApOXWNjyHqntJG8rg=;
 b=mawiGOo7SiNZPcsBvXp0faXj/sQAPwpjdp8rBCD3sFunp8WJYlFP0YGSBb5iCSMHYA
 XTuKOAmpnrN6CSDB+L2gQYhebvNTZ9up/A3pVa+EUtE7hgHzHqOY3AAjgOhrf13SRyHB
 W03bxIBqBou6m4gTvqHl9el2XzOaT8k5gfJDzdy6S7teA7hzEqrhh0NiA868di9hergp
 NcugvM3Szabm+WyLZSvVWCPOOyAJ4OPtalI8idvGRxlSziwA+s2xTRRR4Bbi4iwRxpio
 3Zr80xl6UQH5v7omamkdcamQmmcqHoDFNRmDiQ7KKOzXd0iWXQDcXUFr75y9bW3rgvX9
 EDcg==
X-Gm-Message-State: APuU4Z+ZS9AWeWPt1JOru2e36Qvnxm0QdVg7o2OWWc6s5xSBTKObTtZ4
 d/XE8LGdLS56HR9g8nzL9vm0wwXq0OlOApOOCT3CFFuiz7WwgXypeF96
X-Gm-Gg: AZFdTZd1MbJsXzsEa5hhlAT4dPXClnHEhGCuMtxYskcR6zFxbm5mE5ZgMsKAxiQs5q6
 5KonqpvdCc5FUFGRTtYWRRuGUfXztf3sCf/l62Gp6VcefUQUl0n6lpNkTpZa3zVvSvW+FG1u7Ha
 341xFDfgC1rMwXPJn6REHURBCpz8XeFBzuwIOFtmzns9HilMkO+TWzgg41slRKOyPNSMj9IIMXj
 /vhHAPlrapL8YqpQr1MQEw5cfzG7ogQkdASIpbsdIMit38r2naZmGrt6Oh+9lkOjrM0atXmh1ub
 dG/Dffgi3ls/4NL2RjZZaiR16scACnYs7yxYBH2e7eI2S+DtVIWIWup3v7go5Eu8bQtdpr44L6/
 1Ro4ZW+WWCzTuH82LsvZGe1gZHutkSVQ6h28ccHpGxi0owE68QkHmESbW487eJHIYSlOpK10WUN
 X/P5zzwtPWScvE/VTrA0nVdWdBMHCVyEQ8kKf1zTrfWZu248QqrEGn2duo9Gsl88s2PtFtkaAcQ
 Twwtrv3IvFbYwRux6h2rvYqEqR2hpzE46RjTtIEsTvOAcF5+8hj84CTUk8G3TdgjqTmm/W6cI89
 StmUkFq3WFH7YWJHh4nkNJfB7xsZpXgEPQGgofTmzI+Q2FPwRS5d1oRvIgE6+DoVUUK9PgOjqr3
 1QPbr6XROj/LPg8cCvJwT1Fl0XO7GCBo=
X-Received: by 2002:a05:6a00:aa05:b0:8ac:3a71:38a6 with SMTP id
 d2e1a72fcca58-8c87d51b350mr43892067b3a.52.1796243848480; 
 Wed, 02 Dec 2026 12:37:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:20 +0000
Subject: [PATCH 15/15] hw/display/xlnx_dp: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-15-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
xlnx_dp_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/xlnx_dp.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/xlnx_dp.c b/hw/display/xlnx_dp.c
index ad6c495206..adeb961f72 100644
--- a/hw/display/xlnx_dp.c
+++ b/hw/display/xlnx_dp.c
@@ -1435,9 +1435,9 @@ static void xlnx_dp_realize(DeviceState *dev, Error **errp)
     ptimer_transaction_commit(s->vblank);
 }
 
-static void xlnx_dp_reset(DeviceState *dev)
+static void xlnx_dp_reset_hold(Object *obj, ResetType type)
 {
-    XlnxDPState *s = XLNX_DP(dev);
+    XlnxDPState *s = XLNX_DP(obj);
 
     memset(s->core_registers, 0, sizeof(s->core_registers));
     s->core_registers[DP_VERSION_REGISTER] = 0x04010000;
@@ -1491,10 +1491,11 @@ static const Property xlnx_dp_device_properties[] = {
 static void xlnx_dp_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = xlnx_dp_realize;
     dc->vmsd = &vmstate_dp;
-    device_class_set_legacy_reset(dc, xlnx_dp_reset);
+    rc->phases.hold = xlnx_dp_reset_hold;
     device_class_set_props(dc, xlnx_dp_device_properties);
 }
 

-- 
2.53.0


