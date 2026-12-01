Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AC1606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUeQL9zp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSZf-0007Tr-IZ; Tue, 01 Dec 2026 13:27:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZb-0007MK-74
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:27 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZX-0002lK-A8
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:25 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cd61cef87f1so6014204a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796149641; x=1796754441; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gx1Nsb1Du/lnOfdf82CyUATLr6D9W2IEvT7j7DX/Tew=;
 b=vUeQL9zpEKBtHewu/gI1KyeSp9NUMjeI70rybheCdlSnkjNxh5UkSt9zPk8Gm7/0xl
 3lGT/Df2rU43flzVOFTLyv/1qdmvgcP5Jgre3RXSW/Q7r+nN55RrJvsF0WUFdLnoHUg6
 qGZrXJaEVYVnO/kPSFKLejW2gyHz9/QUsaGzp4dN7ty2Za8WRD9BHH6dcytR4TD7YbN/
 nP7G4yJXVUifc3uclgRcQSy1/DQDp3rGGIn1Rrwe295uu5Cy3/qLqd5i/+5A/KgZXoc8
 O7unEZRUeGsdhgrSU1qfK9eabv0doyIU1ds2zGrLluV34lOIl5ai6JDdEEwNVTJlmxQ3
 T3Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796149641; x=1796754441;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Gx1Nsb1Du/lnOfdf82CyUATLr6D9W2IEvT7j7DX/Tew=;
 b=okNJgI7HDy3fnBrkzbc0g9rFcYZXhb3EGiaRnrTxAH6kZonanW1YyPl51J501yAUXg
 3E757BZsrGTNiEd5tfEqPIZ3c4uQ+/L3E2JoXuoTZX1k04Aav+l4KeRuYAjNRNh0RWab
 AfnwKgH2nNoQAiq8qNb1qxx1YLeHKXJzjDBNkYzS+Yhrkn/qGSo6k/93XJI5srsMK8qS
 /jdhqG6xOaG60vE3W9O/E2kkr+90d+PHj9HAEC7h67UI/KtZddy8nI6SUFDDZ3vdJtzZ
 sfLWp2g/3YKQnqhIsGXGWEj4srTeiaqapQUdMe7n237zU9wMzfJaO50yP2HebA/sTWNt
 uzFg==
X-Gm-Message-State: APuU4Z/bJ4odeScTcAcc7h3Cuaf3XtG5SI63JJKzOSP+PNGTF30PeFkI
 GNj4pBY33QWvd/SDT2jj8aPeQEUiWf72+dm8JslAjbn5l/Zt/d5+laZ6beE1mHt1
X-Gm-Gg: AZFdTZdBayuRbSdkLB0N+Q6TLafBQIC6bMvJ3fQWquET1Rfm5RcL2PfwvLdwZGuPE9v
 lg+okpePshTr3bcOuV4HSEQtmU4cm2PHjtm4v8u/mxjJBWbUDqo7JrgzusvPxqvlsEsilaWPTDK
 nE2wtmRTBIpZHWAgUhGeSW9f+XYxpAbkfQDyfO6vNwfZXV+x5p3Zq15+vNQIArXSWi5+3AU2a6l
 41Fq7JC1jAkCTefiRfJYj0O1MZ6jhqSqZPZBxsIeHHY0xy8+8ApifRA/ePXqtxkFjkbWVuSKqUh
 XuFWEDndia65bYu1qLW9mdnfEPIjvLJW6jpdTZ63QJ+IUnfjh0V3VpK1Jn9KJbZyWwFb35VAerM
 HAiVRmIBjSC+TapPD8I3iXHdo7iR3ha6Ff6j1D2hidP649Lrl1g+JI/UhVk5s+t4ApgeRNObHDm
 l5pg1edCgKRIFTmtiQ2oiV/b5ehPswEzfGbVjrYdFydxmj9rjakMkC2uFiir2P9uGLe/Xffi2Er
 OrX+ERHcs7OCRWHz4tmD3kClvrRldsJFJSGjbYYQGZMbxMmSfj9azkiKCs7nKfa6+IqcYr+yT0G
 AZ+As1FdNAeQ54I9ja+Q38AFVyYeQT4dUXAmNSjMQMMWY3HXP86an9aR4Ml3jKl/fLPYY621a3+
 yhhIlN+XTdt2zDnI3y8jG536xomnI9og=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id
 98e67ed59e1d1-3b41cb3e4b9mr30691392a91.58.1796149641448; 
 Tue, 01 Dec 2026 10:27:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b217a5bsm28981101a91.0.2026.12.01.10.27.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:27:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:27:19 +0000
Subject: [PATCH 4/4] hw/i386/vmmouse: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-i386-resettable-v1-4-b814eea0bed1@gmail.com>
References: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
In-Reply-To: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52e.google.com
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
vmmouse_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/vmmouse.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/vmmouse.c b/hw/i386/vmmouse.c
index 612e7f7..a39dbba 100644
--- a/hw/i386/vmmouse.c
+++ b/hw/i386/vmmouse.c
@@ -340,9 +340,9 @@ static const VMStateDescription vmstate_vmmouse = {
     }
 };
 
-static void vmmouse_reset(DeviceState *d)
+static void vmmouse_reset_hold(Object *obj, ResetType type)
 {
-    VMMouseState *s = VMMOUSE(d);
+    VMMouseState *s = VMMOUSE(obj);
 
     s->queue_size = VMMOUSE_QUEUE_SIZE;
     s->nb_queue = 0;
@@ -377,9 +377,10 @@ static const Property vmmouse_properties[] = {
 static void vmmouse_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = vmmouse_realizefn;
-    device_class_set_legacy_reset(dc, vmmouse_reset);
+    rc->phases.hold = vmmouse_reset_hold;
     dc->vmsd = &vmstate_vmmouse;
     device_class_set_props(dc, vmmouse_properties);
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);

-- 
2.53.0


