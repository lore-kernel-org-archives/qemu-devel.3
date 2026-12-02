Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BB6606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEgbgFYp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgv6-0006kq-3V; Wed, 02 Dec 2026 04:46:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguV-0006YX-6K
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:46:02 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguS-0005Gz-3e
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:58 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso5575014a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204748; x=1796809548; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k32nka2hbos1mWrER7TLfmwCU/IEleOEn8K51k9TfbY=;
 b=ZEgbgFYpVzyTZUgMIxGwxPmD+DlvnpuweoUX2kABVNy9grbxc984M8/m4RvaWo1hCR
 sBzmNEvYFbkiaheTfMrkP07VyBVdOMiuFcQ/k6diUrGXBX77fdJU1z8bXct3o5TMTbbd
 sUx4BbFvknytwHwbV6x/LrntP48fhzbdS2WYyNO3KWeKNoXkjLMzvFb2McVnGUS39Q73
 uY9ppHWVM4beWaGMENQyNMS2sYGXrXJn4WG5Q3YMoIo272/zPzmh4m5afC4Rw2BT/Rog
 p5DHyBTb0UPZKc9NqctKojifS7JH8/PzTXpch2YJ5jZ7MVgByG2vjyqBNrXVa25DibiC
 sL/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204748; x=1796809548;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k32nka2hbos1mWrER7TLfmwCU/IEleOEn8K51k9TfbY=;
 b=zgzL/7vqCdUZfZsjwoITPmjM+iLydQ58drRDZU0B/+ut987qEXt3wSOsn9dteyUKFd
 ObvfpbrWiwkWaxoAv2EcomTgtZZ1kAbCI6RarP+LzF7jawkzg8uWyTAjCjsVXfvBoXK/
 DvpjBGKSz7G78iodNYE401C+vwiRcRqkUmK9771DeHByEt4dixvzAKTZ4x1JeKL9PojW
 8s6LobpIoO0mfords8lOIP2RjBD9Wt4VJ7LPHh/pLNS10FF5UCDWhYumY5QCNt/Z6iOn
 BN1RTc8Fs70HQybZxXTlfGNZWAHgqyP0XV7ZmpT+xKQKhajp61woRjdjr8zoGthXkv8N
 uw8A==
X-Gm-Message-State: APuU4Z+stoqjJ2yCVyNNTQofTl7dV5obqOHJeGe8s/VU1wT3ruOMyxJW
 Ya6yYzUBPX8XlPbtQbjWPZCLe59bti4lmpbWV1xHDLpt/y5OUqCeFXyp
X-Gm-Gg: AZFdTZe/Zyb9bGM44AD4vCnuK0X79Vbdns6DbdgTLADcvf4WtCB9i/0/5C1fe0WacWL
 YQuEIA0SFVhodOYh7Ca9DmLzF0vtVc9OPtSipqW/BB0KjMBDSKaslG7ADSii18DuWgE7jw9qq70
 OP/M522AT2sI98DnRKAm7FHhPAj1BtNy8xHS4zKKOH0PL/IXe1WWxwdze0vAS97uRtgf+AZCdTS
 dSiJaMusDW6gk36igOzfKgR+jvdZmprbTpMtxs0505O8X45PM912t6RbA/nTHctDiuCxpDRBawL
 i8H/VaIKjgwIB7/SXItuzW+xsVSK2Bo2BFuI9lgl63x2/+m7dmwW/NCuqpjMNc0NlrRudtkBHNh
 DoVJbjs3Vsv6A8h0G4rYLf3jTY/nHD+7H7KZ/IyMy9OLfBKxtSAuGwSkTq4BmWvLii881NR+wkP
 stf79wvYZzzPBLgkorgjiDTXrNegAJK8H660tGTRe2/hNVlSbzZigK5gyppr6WVTDCW0XEeDtGw
 NbUsKAB32iMLkhpDE93VJoZFxxGTjAS524pL/eWDuyGehEEP9mM9rL4Uo0q+mx9V4oa4GzzWaTh
 rQQ5vGS8LxYx6z3PQFSzSCbeJcpJKweggHS9zgFuqjlIzuHik5iyqYwoxk/IZ4N/+IsGMPivEWs
 0m5FbyoYd8VYsvtL+dMuym8aIClcALmc=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:691:d073 with SMTP id
 98e67ed59e1d1-3b41c95b0c2mr40414608a91.55.1796204747900; 
 Wed, 02 Dec 2026 01:45:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:27 +0000
Subject: [PATCH 09/10] hw/char/imx_serial: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-9-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
imx_serial_reset_at_boot_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/imx_serial.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/imx_serial.c b/hw/char/imx_serial.c
index 8780678..9a82356 100644
--- a/hw/char/imx_serial.c
+++ b/hw/char/imx_serial.c
@@ -167,9 +167,9 @@ static void imx_serial_reset(IMXSerialState *s)
     timer_del(&s->ageing_timer);
 }
 
-static void imx_serial_reset_at_boot(DeviceState *dev)
+static void imx_serial_reset_at_boot_hold(Object *obj, ResetType type)
 {
-    IMXSerialState *s = IMX_SERIAL(dev);
+    IMXSerialState *s = IMX_SERIAL(obj);
 
     imx_serial_reset(s);
 
@@ -471,10 +471,11 @@ static const Property imx_serial_properties[] = {
 static void imx_serial_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_serial_realize;
     dc->vmsd = &vmstate_imx_serial;
-    device_class_set_legacy_reset(dc, imx_serial_reset_at_boot);
+    rc->phases.hold = imx_serial_reset_at_boot_hold;
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
     dc->desc = "i.MX series UART";
     device_class_set_props(dc, imx_serial_properties);

-- 
2.53.0


