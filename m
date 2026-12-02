Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D25606A33A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V32dUO+c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgv1-0006gg-Bz; Wed, 02 Dec 2026 04:46:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguL-0006Ti-Uy
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:53 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguG-0004pA-4J
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:46 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f04fab527eso96067915ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204742; x=1796809542; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kAKbqRLljNvTX8Q/SayCflu4emWYC6MTGKktrBfAMUA=;
 b=V32dUO+cEGawAEUDg3U+bMy0ZWS8Gy+/ZK/BgXJyXARrUBv/RsQvjoBIVLA7tvF8k2
 Eazfnm9mmzQJo5Zgv9njAEk1Idvq1BB9cqHbAh+X9r1dwUhix8FnbsfHwqmbSG/xh6gZ
 ZmLDM0O05JBjOmJLbkRP/w/75VEdC54h/IzqR6kPYGzoyiRtj/lunACwYIQ2GhHELsDc
 BP+eFRgTRIGNexmBC+66aP3Y8rJw+u7AcCncaKn0pjSYPeMwTdIiNJFz97aFRlMBzpoE
 N5x3c0fN0U3b3h0dc9hVeGayeyEsKQzDQJzk6SkRSTwiM7vsvHrylvPE468tNlC/ic+a
 mrsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204742; x=1796809542;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kAKbqRLljNvTX8Q/SayCflu4emWYC6MTGKktrBfAMUA=;
 b=ju3i3YqbjyKCblzilPAAab1x9EY4p8/7J+mO0ybLJ9CnIC8fQ/Sor9AiTKzeaO7vOv
 +8ZBwCrHr+4GxexuuBORO76cctdCisy6hKTLiP2Q/kaQxsr/8ksunklshH6YHWpqR45h
 qKebmIofaPkbX/s2vG2v0+ba1grSmMTMYg8YAwD+mxlgoltpUD/v85ZJRfHUn6/OcS74
 2X/0wArxGKtdvrWulEJTlNTlm84/s/xlDhgoX5p+pRjqK9aNNdPbk59fghRfj1I6hf2M
 BszipEedWBUiw/KVm241H5wyMwCYnGr6PXUmC4zbdJzI9HGh+QdrJmg+S0Y6YNokj3Qa
 XzVA==
X-Gm-Message-State: APuU4Z8RY6xkSJjn2SFbGTJGOfBUd7nD3u3j9dmsC8f2nMKC/DxTH0W4
 kDuCB576Y+3XDeKNXnDHnOAWKMo1cDdijRwxv/5C+lKX2hOYa94dj+E0
X-Gm-Gg: AZFdTZdC6wQg6ZixLN90Y0f+PcWimKQX8FiaylhxDVBWFa6uN0joYwHUcLBtQZxYaaw
 VLYcszCamLW8mj1lbNEjZcJloepulIdiisqAIWVT25bOBpgSOl4tFpPneRQOHETXn5Zoqg5xEfa
 2TD3/8EX6TolMxWbexSlNhQ51pcCJGgJaEp86b3SqAqzKk3XPvegyzRQ4yWocIDPBKJiGnzHOx3
 FNLY1QPi076iDhbElURxeTr8VXCLzgjdJkO1+PrH9/91ub4CUmbzcFS+/EVICwYJ2Ko3dY7Eqfr
 LwHOm0VxFkE5EBlThYL/vLaqedguseJtUbMS/TTf7pY3XvdQCusOB6MuOhh7Cuonz8Kujh10oKP
 HqQqZNLiAT6RNfdwmETD//ARrbAQs2LTH0ENlQbMxI3ex5qq2Hfiv5UKVf5Q5thiBglS4u8mY2u
 F/LXChnPnwT3uFfaNsWEwDiDghuGEcJ03mKGiTD3zftnPjDFkTnNGLQeS0zaVuPfktiyv1QZYAC
 l9C1MjLwsTrO/zlGSdfi9ypGSdd2G19Dlm28naBotYIxofmFAVpI63vSTbetWfqyw3kPe9WWWcP
 Zy0dkYjJ4/a4kdWJmktlI57zPw/Ln++VBQp5fhvkObMrE1Xk3d9TKE2yAz1Pkfzi/aLeL3O3kXF
 SKONp4bLVJ/BNYeKT7xueYJBa6eEvArk=
X-Received: by 2002:a17:90b:1802:b0:3b3:cae0:2b6c with SMTP id
 98e67ed59e1d1-3b41c92c569mr44184474a91.34.1796204742494; 
 Wed, 02 Dec 2026 01:45:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:22 +0000
Subject: [PATCH 04/10] hw/char/escc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-4-4c01e5a91154@gmail.com>
References: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
In-Reply-To: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Antony Pavlov <antonynpavlov@gmail.com>, Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x629.google.com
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
escc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/escc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/escc.c b/hw/char/escc.c
index 7aae627..8e38009 100644
--- a/hw/char/escc.c
+++ b/hw/char/escc.c
@@ -340,9 +340,9 @@ static void escc_hard_reset_chn(ESCCChannelState *s)
     s->wregs[W_MISC2] |= MISC2_LCL_LOOP | MISC2_PLLCMD0;
 }
 
-static void escc_reset(DeviceState *d)
+static void escc_reset_hold(Object *obj, ResetType type)
 {
-    ESCCState *s = ESCC(d);
+    ESCCState *s = ESCC(obj);
     int i, j;
 
     for (i = 0; i < 2; i++) {
@@ -1099,8 +1099,9 @@ static const Property escc_properties[] = {
 static void escc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, escc_reset);
+    rc->phases.hold = escc_reset_hold;
     dc->realize = escc_realize;
     dc->vmsd = &vmstate_escc;
     device_class_set_props(dc, escc_properties);

-- 
2.53.0


