Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD7560A263A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utkzfOCL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY53v-00012A-TI; Mon, 30 Nov 2026 12:21:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53u-00010Y-MX
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:10 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53t-0003g1-1A
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:10 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso4586492b3a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796059268; x=1796664068; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2uA/gCvGOSnIO+RlAmouO/JpUjM4CYHu+mdVE9SEivA=;
 b=utkzfOCL+O9+tZ5Aqs1BsBE8Ua1obUBzdh7XsNKkbBhwAOZeuz2SJxkkxRhPqSO2qz
 td8AWR8+rkpfHrBr7omOx9UPYlSQPWcHoABEbN1wi5cAjKUHBLVf33aXNmWFnWGw2x+o
 4bBZiuLq6Sbw6NiZFXJ36U32w5CYg2yREyvkXbvbYDZzd4bzXODNtLrzgfpW06nEF9zK
 hTV3lO5dYJPdqzuIZc1FFvaLAPD+AM+fvJ5Zi4XwA63w3AQKnQ50JlWKRxlKG3Ldro/0
 gqHq1oCAgiD5dnMh2ptD8OS49ePOpn8B4XWgfL9N5OAOf+RPx7xwXlrQp2Ge6pzGKwtn
 bxnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059268; x=1796664068;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2uA/gCvGOSnIO+RlAmouO/JpUjM4CYHu+mdVE9SEivA=;
 b=VC0N2dy3bheMXViSqDCJQ3An21xG2FR9aryfrR1F8lP+Hz9i/wwOhSjkL/lnpvi+5Y
 OKdv63e3vENGCqCdkSut2qUhC1HkVplFcjmA8+bW7jEFDCvpfopGN9JvOjb8NYp7SeoN
 zNdglH9JiogTDEhVMI8k4E3ugJpS8Ei8o/WFtJHzbNNGDkpjTwMb4tVMqIqNhyFbw5dh
 DPRw8CnvJ36xyPYF7O+NMd4S+z3fCUl88p+UeH1+2g/vsUyT1liIUAh4FWReS0yzZzTk
 wGcynB2mEf1eHS08x3H7uL6+UeYzOKffxbKbH4H6mTgemV01I0XLqVCH8BEbk5R3JydZ
 srpQ==
X-Gm-Message-State: APuU4Z+aIARr04Ff8s57YAuj9EcVHpMULlfNTUDjqTPAc1xji5hmuhcF
 xwaeuf31R0PBa7Br8oGpT1Yv/P9mPNjIuBO+dW3j4uJGpYKAvDEyzNfB
X-Gm-Gg: AZFdTZfTdOKCbRzqHif3VWTAmQVeDHRJNP7hjpQB+euS/9flC8Te2kS5S0298g8hrRb
 W+fUiW4uEBTfEWdQPdWDQvXTz67o9/SpeKc3vXWjXAcAqHH4E+F0VOIPMsapQppycGAlcDgBZRi
 CssMhnPz/mfE8w0NiQPSstiStPT88xvl4TmZDhVvcLE5Gwua3LW/TfDSwp6fxVXwIUmtemciFMx
 vDfnXVLtmX/5G0dmNTJ/A2KkPnYsPZCwGjXTlfv+KBnX1LHWnEwUUhgDJPKifiJT4uMlM/Xb0Wd
 4zis3lJhLKsW9xYJjHzAEvw69Mhn1Pq879PgkgiIjxdN9NkZvEWtRtIFU5/XigspmZMIdM0NYxT
 zx2kk8ZxUsCLR984dFgtceOcco3FaiLLQrpUKdcn96RXzUVEA98LEAR850127ALhrEnZ/X7ILjp
 Gb77aL+CQPxU2lXeSNIupfjqUpvCIZdDjh3ziFuiQJgDKNYnZp3jKBtHpUCPTQWXH31sL5qI0k3
 dIAcwP4dc7aM+YJtfvslxja11VjLXyPx6cDzLLbfkiwMe7QyOE7+ClP1qD6LzFd2bu11QtEp/Iw
 NcXzM3I0XsXad/4e7go+LD7WB8LQRqhEr/ZJ17kLqObu0ko7FfnVNwPHl2OXe9WLcXJebRZ24ms
 YoQGC0tm//DU9DZGICuyW6JbyVuTBStI=
X-Received: by 2002:a05:6300:6d8a:20b0:409:7f7a:2933 with SMTP id
 adf61e73a8af0-4097f7a29aemr12426447637.19.1796059267590; 
 Mon, 30 Nov 2026 09:21:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde7f91c6f5sm15559594a12.27.2026.11.30.09.21.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:21:07 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:20:56 +0000
Subject: [PATCH 2/4] hw/isa/pc87312: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-isa-resettable-v1-2-7ce9b1065b7d@gmail.com>
References: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
In-Reply-To: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
pc87312_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/isa/pc87312.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/isa/pc87312.c b/hw/isa/pc87312.c
index 2a2c3e7..c4f8e33 100644
--- a/hw/isa/pc87312.c
+++ b/hw/isa/pc87312.c
@@ -282,9 +282,9 @@ static int pc87312_post_load(void *opaque, int version_id)
     return 0;
 }
 
-static void pc87312_reset(DeviceState *d)
+static void pc87312_reset_hold(Object *obj, ResetType type)
 {
-    PC87312State *s = PC87312(d);
+    PC87312State *s = PC87312(obj);
 
     pc87312_soft_reset(s);
 }
@@ -336,8 +336,9 @@ static void pc87312_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     ISASuperIOClass *sc = ISA_SUPERIO_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pc87312_reset);
+    rc->phases.hold = pc87312_reset_hold;
     dc->vmsd = &vmstate_pc87312;
     device_class_set_parent_realize(dc, pc87312_realize,
                                     &sc->parent_realize);

-- 
2.53.0


