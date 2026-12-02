Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C97606A68A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyV/YUqX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYg3b-0003W3-Mx; Wed, 02 Dec 2026 03:51:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3M-0003Uh-7n
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:04 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYg3K-0000ta-Lw
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:51:03 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so31372325ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796201461; x=1796806261; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gx1Nsb1Du/lnOfdf82CyUATLr6D9W2IEvT7j7DX/Tew=;
 b=HyV/YUqX2M4Q5vMngFf1D2uB6OKktgTij59BYhOZzq8nrO4EYBz5p5vcTtTMEpdxtb
 NXfXsVEA+pvxscURqApS5y7xuwi0Nr0LYcMghyiAIRFapg/JxQrVtq2OH43gQOMudRzg
 eaz9S/JPHN3DQxKBHLkayrN1fN+kILfKPBR7u1nQLVAkuV3L/2KUEyuWvYNSS05y93W/
 6ZMXXLIL+dOf0qRMY/G5X9hSF5JNqZUWy7kKXBDAOhxvy+6+Dj1GqliJK8b0orfbuJSt
 hO2YqJ2pl6YxpYBnUt4ufbPW/CWw2jLs4r19nV1F52E1w704cdaa6CECvUNPJK4OBg7b
 9F6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796201461; x=1796806261;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Gx1Nsb1Du/lnOfdf82CyUATLr6D9W2IEvT7j7DX/Tew=;
 b=PrSsX1iChW9Ikdk/qHzGh7HbLATqJYWHBFvVnwWPxMz0I1ewWVqSJr2bOoV+TvXjwS
 eMZ9phttyiguyYRZhy3MiupNWZzj+cb3hOjgGc5t637qTwA3L9jn3U0qBn11wuVRkCDu
 87YMdszshHe+uez81bDpV+X7nGMhrWmr6sR4wcKQpLnRmHvP20vDxTzkGHQV2xpJn+eD
 MB2mwYDs5Tzh5oTW7Y/cG/r5ZCcB0f+wDDHe/yZBiYzJnisMZr2D4ZYwHwhQbOEcdcNd
 P5mcWRRAzw/pUU9MSSlgQcuj/rebbgd2epcfc8n5BLa6NT0uuWAd7ecRAnulj2scoVR9
 wseA==
X-Gm-Message-State: APuU4Z8IS/e46rd9AHURSd7E1RMsFRVKL/kaU+q3kUQRDWQYGbzfBxG/
 nOR/uDyLuHIXaH900zsDgwx0ZhtfAvmP0Zzs+35A+7Dp+UttBjEv/Mc257xWFBFV
X-Gm-Gg: AZFdTZe+SQ8CP8OGdGd4EwsBxBlMIq6D9JJ2nLOn645bZufJTtBuhcWeFJdy/wl+hGj
 LMOvGJJ6bwGax14YRUl9AgcOiitQBLCOinuW3zd7pYp1Wpv04XoFVc9Xv8xQ66oW3T9G46ICv7d
 6Y3w0gj1x6mgrv+WWXVuttRAmtSzRKOExEapJXrNaVjvVnl52LVB/OUASvRe8QoodyaKxnkOKlg
 if73J3O+tBNiqyZw1N1cqPRQHt8LljRoxOTvbT3RegR+wMk4jLpUeW9B487VjdiTjGQwCgU/vgs
 raKSItqkrOW3rYu2zgi4Q6+iqqsn07Ln85opIWHgXphAwCpmPDQnMxsWusjz7K3DmtFQrm/YGOZ
 wkhkvK3suxfkMVE7SQCtKhOYvWTQgcsZCkcLkULOlYDk+VN60cQ46bEZCopUV9dqcGx/gmp0qpu
 NywcymcG/TZW7KNhXOiFjGTuADRMjJkTfR1aexQETMPMJ1yAiq/7pQBh1ogjHLQauiM/7J7N7dK
 VcHRg5JHz5isEA3jIrS5TkwMMKNi5uDEa9S+xjU/F/UaoPP0kkgckAXv/vy30HRUBuOdku4nD2u
 SBk3ayV9+LaJi1uoAFhFTmm4nI+TNyFC3quqdH8lI8YXAyIGN1yEsviQ2eKGYNWd+re4GxN86Ic
 pOMKcJyn8n6txTdiEgxZQBQN0Q2PmEko=
X-Received: by 2002:a17:903:4586:b0:2df:9655:fe24 with SMTP id
 d9443c01a7336-2f03f14540emr368391555ad.30.1796201460972; 
 Wed, 02 Dec 2026 00:51:00 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f06c02a92esm178906645ad.40.2026.12.02.00.51.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:51:00 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:50:54 +0000
Subject: [PATCH v2 4/4] hw/i386/vmmouse: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-i386-resettable-v2-4-b13c9f632711@gmail.com>
References: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
In-Reply-To: <20261202-i386-resettable-v2-0-b13c9f632711@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62b.google.com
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


