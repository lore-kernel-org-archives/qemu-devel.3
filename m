Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403B7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKloZ+np
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTQ2-0003an-1s; Tue, 01 Dec 2026 14:21:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPx-0003X0-0s
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:21:33 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPt-0003ke-Qq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:21:32 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so3305005a91.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 11:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152888; x=1796757688; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yRJRtQekqXXBKTgyNU2FLz0SQCwXSOkkIrnP/UX47RI=;
 b=bKloZ+nptdYohAUfqY/TEb3HOXMZaf4BwUeGaadmeqdvJl5bM2q9l8+k60fgmdnS+d
 c63mFF3kQh7S8hJb5xjqQHKhWTdKfO0XLT060oKxeH7UpHHsZI3ae0ZVVlzUQ2kbxIRm
 jsVI/18LLEThZPrp2Uu6bHo1zeRaqgrLT4QEbqsuIgtaI/t+prDjnHvLsGiopftUaNCp
 peTK0DxrDTJlxPcu2kyD+AnNqyUjV9L3DCKCatmXfommc7MbJFk3lcIip3/q+TcawaAN
 L/+vt0v4Lxo3FknPm9znbRmcCv/i7gQTsLzNj+jKItuvA8ltt58iJyqvXjs4m9IiX/ja
 dsXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152888; x=1796757688;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yRJRtQekqXXBKTgyNU2FLz0SQCwXSOkkIrnP/UX47RI=;
 b=2BN5sZ8nSWZEFTn7UdmL8uta5dIso4uuQZC6N6cMqJDbqf4xOhyaU+rrBkSQhBFZsv
 HI9KRcUZc9E6ZmxwnglY+Co5a+s55ebvRUqvzK3eTJDbZNYYARabkpEtxAqh9S+gjTLq
 FllkxPiN6VqLWrRUbGlkJ4lraILfmTq1nrwaAQ9L5g4jpiLP2hyZToi25SdjFDv56Tgc
 3nKdLLu8XBO23FmRVcWOr8OGfnvf+MRcJvyX+F7dKQzbp3PLbA73Uhx81EWNAB/KGJC+
 4pvkvOyL5KuF4c6R1Hc5PzoMOKyUOCO1XQyMW/T1YduMmWa8ClrDkr86gusSEPaOAdPK
 jE/A==
X-Gm-Message-State: APuU4Z8aV2Ti1WK9PW+KW/zDzzSHF+eZHOi8YVnPK/p1j9Rb9Y7jDBwz
 6RKUJGnNZyoe2QvnZ0/fhxwil7je5PIU35xgP6uTpyibf2rL4i1niiuu
X-Gm-Gg: AZFdTZfESoOf8ZTJLprXA+eN7vVDXiRwWsjnthjC8MwZ3THBdE3cjo8B0EQnfMNiwaM
 74Y+7mYMtTyfZiLwjU+hjtqpHL10em/Pre+Vw5+9pmzwZJm2UZQ5mNGeio1apXJiMWSie/xt3x8
 LWcXSBOTcn+N/6xEUM6La6y13D58XVib8KPGXdMgPr5t94hcIMqGd664te19it2+Fkdl4HyoYaJ
 3K5w2+SEoC9Vil6tAgSSTXG4Yc8Z1o9r6oPranpA0fMu82cfWxIzayql6Rnefu8+iheNH8QJM37
 Z0Tdl0esJiwppBMNxj+y/amtc/29fopTkTFSi6GRzfRDncU0M6ea08dKVOp4oBB/4lf89ZcRSMU
 3RuhG+KCygypWs4m7r0A9Ng7KDNcpt2WvLvj5rrTFa9tXxdQw/ZjA8l99Er0DAVE/G5JxH6e5Xl
 8ns6y9h1Df/Ud+LSNfLRY/wDcq26tZLjKEyIIdNqOLLzwg8DHTqqa0HO4w25O1XtwMISmLnK0I8
 gSt0lCy6amVR7AhBTSXErNykZ/E5YQfqepSjYFRVjcL9+l+RqlFlUIomhc9jt2Qo6dF5WU2UIsA
 E8N8JH0ZWdI8gA3GZjj2O3upH3gtPvgJegc+1sg58MjLRoYhI7rMcJbUuytu8B6yqOLO5TXkxNO
 xcIx6MWqNcOpkYvyxXPp792kPeKx/vW8=
X-Received: by 2002:a17:90b:2688:b0:3ac:ffb8:183b with SMTP id
 98e67ed59e1d1-3b41c97ab4emr37961730a91.51.1796152888361; 
 Tue, 01 Dec 2026 11:21:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:24 +0000
Subject: [PATCH 2/7] hw/rtc/exynos4210_rtc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-2-a447e795eaf6@gmail.com>
References: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
In-Reply-To: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Song Gao <17746591750@163.com>, Bibo Mao <maobibo@loongson.cn>, 
 Xianglai Li <lixianglai@loongson.cn>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
exynos4210_rtc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/exynos4210_rtc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/rtc/exynos4210_rtc.c b/hw/rtc/exynos4210_rtc.c
index 846839d..720b1c9 100644
--- a/hw/rtc/exynos4210_rtc.c
+++ b/hw/rtc/exynos4210_rtc.c
@@ -518,9 +518,9 @@ static void exynos4210_rtc_write(void *opaque, hwaddr offset,
 /*
  * Set default values to timer fields and registers
  */
-static void exynos4210_rtc_reset(DeviceState *d)
+static void exynos4210_rtc_reset_hold(Object *obj, ResetType type)
 {
-    Exynos4210RTCState *s = EXYNOS4210_RTC(d);
+    Exynos4210RTCState *s = EXYNOS4210_RTC(obj);
 
     qemu_get_timedate(&s->current_tm, 0);
 
@@ -595,8 +595,9 @@ static void exynos4210_rtc_finalize(Object *obj)
 static void exynos4210_rtc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_rtc_reset);
+    rc->phases.hold = exynos4210_rtc_reset_hold;
     dc->vmsd = &vmstate_exynos4210_rtc_state;
 }
 

-- 
2.53.0


