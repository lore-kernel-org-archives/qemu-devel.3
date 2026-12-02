Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E305606A339
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So0qtzep
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgvB-0006n9-KM; Wed, 02 Dec 2026 04:46:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguY-0006Z0-SR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:46:06 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguS-0005Ur-2D
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:59 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so6096772a91.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204750; x=1796809550; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1vRU7rhAAthXW449x9GqvJ5xJbBPDdkMKn8JiuuJ7Tc=;
 b=So0qtzepaziA49jmO5r0XWSffVC0D/1t1DekpiHQCPVZXIwSUuul9jv2zwOVRnAsm/
 tZ7WreUbfxqtSScSD8i6ZRNlnwaq9SZeZ1wRVPZc3y8FgsM3gU9ndJZsB32P/zMbeyug
 tY2+EitK+IJDbixR+LhKqwDvAZov4pGf+W+XJajBHK73/H9fEH/giERhrHpbTsV0cQf/
 y19stUOLWqEZ/bDwl/4dIFxDcORhjmBwTvgv4xvxlz5LUfbZZ9np3F+2AMrZO1822IrY
 rkSL60ESk8T3eWCbuA7hRqxOOcvF4Mc+oUwOJz5QXOf++GG95fPig/bZLxcY7qLX7bk2
 L+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204750; x=1796809550;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1vRU7rhAAthXW449x9GqvJ5xJbBPDdkMKn8JiuuJ7Tc=;
 b=Ja1awxLaUXqiiqi3VcU+6h3apWH7tmjTomvPVD8TpVa6BdnbBsAbIzAznngPbT4JHO
 GqYI6VgzvffcBZmu38tC2rtl5/vRjuyauDXhl9wbSP3D3Ge35Tq+JR6SmOckhG2FAD4b
 imr/+ZLTQ29ulphiz5tnGYCOMvSOncN9ffZdMfx9qETn+ebijRjt2/18azHCXli5O4uv
 mHv+ap4cqwtqRM9Wxd1KpR94zWEQGi/pgDvNhCjp6vlOE0jX98pGX/n+pRx5m3Y681EC
 sjYtSXQzQUL441zESfKGf8htxrN/H82cU223hAuxPitG4iL6S9356NpgsUo7cqOrH0KR
 49Eg==
X-Gm-Message-State: APuU4Z9YqITOjrqRgTSam1dhlcNuFUTwgIFOUAcJW8zdYuMPLV+CDSjT
 eP64kjpKFqc7u7PyIHlQa/HCfV44a298r9bOuxPwgFJNMsysFUSD7e5c
X-Gm-Gg: AZFdTZfrNfU3ZKlhpmoQmmL/T+v8gMiRTilk5pgtVoKnuM59pDvvR+PBoT7n02YV+5Z
 dkp/nXb/SBvai9T0HTWn3kex2fXjxs8KFoKxM0YJxxM6r9wfMDaGuUOpf/jhm7XF6Q01vsLdlui
 QCYgbt2gTnfIzPgV4M+fu3Bforzbkivt7tLF0n+eZm4lJqgYkP2b41NfogGPHFmDyTl4HXmEzxw
 oOswD8nyKFDctD5EonyJR1tRZxYe0+w1CXeG/p1scoiyWtkqj56zDh/CUwVX6cL7IQwJr1Sjmx+
 bFkRMrb9VVvKr5YaCniRf1AOdXh4fm7KbFWDIQEg4nAIXLWfLEI6datNIf95qu3iGuJ2Z2qgc7P
 t6iumUy0H1r2jlnMtmmhIzYkWhuodl1uQ+/vvWo/zIDFTVjufqDgGCnr7xxJyj+zyIrk4P9R8j4
 MVyOge0fxiarsbrxrCJtwv5tsUJmTQhJRbVOX0H5lM2Y2VmwnnPbozL8VULDvgy0sTNeYNpbhx2
 rT3/Wknyk50kDVbLQKlsG7+9KaaOZuoXvzpqRDB/vDmLx3VM94CXbDxFpKcZEy6AH2aGz41PAax
 y07XWH8ku/4H+jBq+MT6kpeXf5uQSIoEC3RL/jmxAnUk9k6LGRpTtMZTPBluwr7xXShFaoNMzP9
 PzXiXMPuLaS2t1RXC3mwo6s1aodtpUtw=
X-Received: by 2002:a17:90b:5287:b0:3b4:1ada:3c89 with SMTP id
 98e67ed59e1d1-3b41cafd797mr40437081a91.43.1796204750434; 
 Wed, 02 Dec 2026 01:45:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:48 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:28 +0000
Subject: [PATCH 10/10] hw/char/mcf_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-10-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
mcf_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/mcf_uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/mcf_uart.c b/hw/char/mcf_uart.c
index 24fd42d..404200c 100644
--- a/hw/char/mcf_uart.c
+++ b/hw/char/mcf_uart.c
@@ -232,9 +232,9 @@ void mcf_uart_write(void *opaque, hwaddr addr,
     mcf_uart_update(s);
 }
 
-static void mcf_uart_reset(DeviceState *dev)
+static void mcf_uart_reset_hold(Object *obj, ResetType type)
 {
-    mcf_uart_state *s = MCF_UART(dev);
+    mcf_uart_state *s = MCF_UART(obj);
 
     s->fifo_len = 0;
     s->mr[0] = 0;
@@ -325,9 +325,10 @@ static const Property mcf_uart_properties[] = {
 static void mcf_uart_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = mcf_uart_realize;
-    device_class_set_legacy_reset(dc, mcf_uart_reset);
+    rc->phases.hold = mcf_uart_reset_hold;
     device_class_set_props(dc, mcf_uart_properties);
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
 }

-- 
2.53.0


