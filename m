Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2338606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrBMZV1l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY35i-0004C0-8K; Mon, 30 Nov 2026 10:14:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35T-00041x-Qv
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:40 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35Q-0004Ai-44
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:39 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cdb2dfcca94so4455041a12.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051675; x=1796656475; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A1HtSTzRf0gklEkyxF5KgQyOgqtIazwFjKVpMQcjqG8=;
 b=FrBMZV1lj06su4tPtAI17h4LMbXayYc68ymhoCcfM/c6flLaFWb0MK3WUJLCkBKe6j
 0nb02R78ESsIQsSjatve7wTbFwjsf7jIu5HiIAgMS83r7nwKsyEF3Ccv+phs9urCF9UF
 SJAhEUq+y9Px8rltQP16nKIWGscyOKKWt1XnNPE0GRQbun6wMKoHJjzO78CVdK4pxM3I
 Uf4lwmIfCXiUZAXo+0+MFH/ksSDB0V3xFWdsoFyBSvZfjRWLtRdXXPtxgDp02Q08ffQd
 0S8MQ/pcWD86gT+UCmViIR9e8Vy6mI6LBd9SiH3/7y2GrCuu8DnLwZR+zcjYiwpbLuZl
 8qEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051675; x=1796656475;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=A1HtSTzRf0gklEkyxF5KgQyOgqtIazwFjKVpMQcjqG8=;
 b=DOvm5ycS5zBxhDf0jEFH7TnFoE8vpDjonffa08QysHzBxE/FQTdtl2LHIXr9nJfmJ1
 1DtQPFbyQ/piEVzexNd6kie92rVrmeC3DEbQwmwKAWphelcxWdNtHTh34QH6rkj8L5ez
 8SsKJs+DeP3UkyhbjQDs3fozzHCJJGA+EXa8YZWid/6UVkPuH73hx5mmtnJQ/SgLcdHV
 OQOFqaN+hl4upPEsMJlboNl+pNKwPW+tDw6jD8c2me/IskdnKwOZbJ3bfb/zVf+F3dSZ
 kP40cNS4Lb14eyrv2rsQFGsbhRpeH3VBKc/NlZ2M7atg8v3czICVxN4s5xHrfTmCtQKn
 nCCA==
X-Gm-Message-State: APuU4Z/hLN9i/xnVkJNSZN4mNefO5rypFBIVRT8ECNjdCYEf+91z4kto
 yUxQIQBFOHxYMd1bf0+O0ksFgaLB3z4WRcEl+yCnkyHamkuWIGLajYDp
X-Gm-Gg: AZFdTZcrIefeL6gqSNkb3G30TyioLBDvZYvm6DUjcbnIw8tW5tvV8EVisfH2j3SW/Mq
 qe1ZbWLaH6qCvgaHZ/sAUhQXzERbY3R/Jf/x0gKobHMhZhtgC78f/0XcoYj/pJjk8V5YpQoRfJM
 6qv+G9fe1wz6VAeJn/xzhitCN9vGLCaRrt83iyRl7D6xn/mWgnnyFYtXfrAj2TOZHQfOdzWJJgX
 TZU5Vn45yDiU8JzCee2vJu8FsZCHgAv/Emvgq7v7lifTRRKveflkW9vuJXw5D5mJo/kfTczWD73
 NUDVwWi8UztBAZ+VuB7RqBfmudVSroPoivk/w7jFd/5+TUAxfqKZDJpeCfgf3xKu35Z3Px12eM1
 4Lcct1J4yniYUZAFyAAS9LhFCvxt1pDt0if/3e3xj1H57A6AkBfgHAXrRmTFjEI0ynQk/9Fvh7Q
 yX40mqneeiXoyL0OOJSeZXac59dwkloPUV4owxuxHiYb5H6++WZ5tS81abqn1xVGysT0tJCGeWB
 GFnpApkOL+dFQMmXznckOvSB4lw38IMirO7Y1/n8newElro5lTmIrs4ItZNHA7QCVxWFt37BobW
 zvurdWJIDnLPKOXD3wfHrB2cxEJwBgdR9wFhb5zRybFi/CXtNBHfZ820q/Ge6a65kRuGSNLpr5y
 JgHY0w9HgTCnU/bqXwV4yJxeip7Mwc8OyheyvsLrlScfkUUxIBCw/
X-Received: by 2002:a17:90b:3f0f:b0:3b3:ba43:54bf with SMTP id
 98e67ed59e1d1-3b41c925a7amr42284001a91.27.1796051674329; 
 Mon, 30 Nov 2026 07:14:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:02 +0000
Subject: [PATCH v2 1/8] hw/sd/allwinner-sdhost: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-1-865a72f1ec6f@gmail.com>
References: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
In-Reply-To: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52e.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
allwinner_sdhost_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/allwinner-sdhost.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/allwinner-sdhost.c b/hw/sd/allwinner-sdhost.c
index 87bb7df..2becd08 100644
--- a/hw/sd/allwinner-sdhost.c
+++ b/hw/sd/allwinner-sdhost.c
@@ -835,9 +835,9 @@ static void allwinner_sdhost_realize(DeviceState *dev, Error **errp)
     address_space_init(&s->dma_as, s->dma_mr, "sdhost-dma");
 }
 
-static void allwinner_sdhost_reset(DeviceState *dev)
+static void allwinner_sdhost_reset_hold(Object *obj, ResetType type)
 {
-    AwSdHostState *s = AW_SDHOST(dev);
+    AwSdHostState *s = AW_SDHOST(obj);
     AwSdHostClass *sc = AW_SDHOST_GET_CLASS(s);
 
     s->global_ctl = REG_SD_GCTL_RST;
@@ -896,8 +896,9 @@ static void allwinner_sdhost_bus_class_init(ObjectClass *klass,
 static void allwinner_sdhost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_sdhost_reset);
+    rc->phases.hold = allwinner_sdhost_reset_hold;
     dc->vmsd = &vmstate_allwinner_sdhost;
     dc->realize = allwinner_sdhost_realize;
     device_class_set_props(dc, allwinner_sdhost_properties);

-- 
2.53.0


