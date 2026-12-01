Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD17A606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5sVPpxk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSZe-0007Rh-Ow; Tue, 01 Dec 2026 13:27:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZZ-0007J7-Us
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:25 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZV-0002bA-Ev
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:25 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cde1479f76fso6466801a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:27:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796149640; x=1796754440; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VsU/uzh3EddtrZrlF/c0W5ETki+Aw/qJWwZ89vX8lXw=;
 b=T5sVPpxkJUxIEMluEYAguMCLrYqv6Eqt0JjM+lj+aFqDdLq4lEtM8NmJF7gN+Z9KzF
 h2BBMVXN+zdHAKSfNyszqoJEN7PEWLM6Kdl2xpVc81J1a2X072BzQsHJcCicYD6Qa0/j
 oSLjGHGOFrxkRQ4juY6Mf35z2E65fxwh8/Fd4q+60zuvwufifxE0NYBfRzFkGXT7kvYd
 YB2xjBih/bjBF8Vk3gnoYz2NPGVMrp8TfyhwEgcgf+/A8GgTivUgO+oiAknWNzaMgDYg
 ishromnpH+SpYv2cfKtGabZppWpswHX5zv06Xj4Qv5dlYSObiLh3rOsW8qrv51gs0XQv
 mm8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796149640; x=1796754440;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VsU/uzh3EddtrZrlF/c0W5ETki+Aw/qJWwZ89vX8lXw=;
 b=Jyv0cTtaPy3HOFVYq30fVn5W+p1iQ7/EoTzMdSkLylLwj0mTLqm3WGxnMSj6xRUx8F
 V0Fpy2pIEwO3dMExkqVzvWJXtYCkL6oCr4LNHymanX1Gaqi82R/2cL5pBr7XB5tB/wT6
 ec4QrabIhhjY/tVlogKJhSh5mig851C+YYBmMi4qy8yhVt8Jiu6v7zUDMXVrLtvJ+GLh
 H1iVaeyDzRUNwbFYBlZ+88pMQvc+v1i1fJNGcjyf5lTwBBZKmxgwOSz4xPI4CMLE3VY8
 HXO1s7YIvslj9t7ibHsjxmdLajXsVQCJpG4ah+QPuOenDwloy9Lbui+U01BL77xBvp05
 gYSw==
X-Gm-Message-State: APuU4Z9z6ax4abyJ17BmTnwslpVkrhEx9kde/tVPoTZj75LttwHtWYTq
 RyX0tS06Jz7o403Z8GC2cVTQS63sGKpOn9SdCt5y+NpUt2abzsGlNl0jKPAxqh8B
X-Gm-Gg: AZFdTZeOh3E1LeUGVwqeVbbaAuSgDnKmjd7Pt/0yDtPGlwhAaRL6VApThSlKBQffMhS
 pvB55aPeVxofdkGsS519YYLGil+17L9McFV42pXm89zaFYFGKT29yX1KswZUscgdcG98MOCXrMa
 F4bVo5Wc/5lbkzi44V9YFa/gmx/D7MFVwGFJrK0yvHOhhp58kaEvi8dWKQGek8WRRRMt2H5aJrX
 hbOxGAdnWsKGQd+qCMDNSH90s12Up0S9lt4vsFjdBQZz/NmSj/muJRT2OqzrFwux/81qfkwuJWO
 sOiIvyXDZuqegXbo+TDpLDAemek97KN2lj+3Vm5O1Vl+suvq9KCiE0nJeCUtXID+iDFg/ja20dZ
 0p8Ln3ZMGdMZB8MT5t/T2FO/665BQ7tzsQpD3ufC+qo8cqRiBznSKmb8mDdJAloDtg5qv8HN0uO
 tdVIGe5UyfjRYI1wenbl6im/74DwrWyi6wzwNufmqmJ7HMTrh7TnTTTqSndqz26eUOTQSVtZ1W6
 ajxl4wZXDZhzfwZ83YhcJJkSYwHWv9FaFlcbnaW0OwfXi8ns19mQv8h5ndAPMjIMSEBVzZKbd0G
 tMJsX/0vyKgtHX4FhZPcwiLHtWdpLuw9+BOR10E40D1KV+LEupPJ1e5Vq6jXDElsOob3cnwC0EV
 cdSdS0rV1iZDfg7vlee5zIK0THm25wDN2/xdpXuqCMbSVxB9pPDV6
X-Received: by 2002:a17:90b:3c06:b0:3b3:c9d1:9b65 with SMTP id
 98e67ed59e1d1-3b41c94d32emr38498153a91.51.1796149639762; 
 Tue, 01 Dec 2026 10:27:19 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b217a5bsm28981101a91.0.2026.12.01.10.27.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:27:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:27:17 +0000
Subject: [PATCH 2/4] hw/i386/port92: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-i386-resettable-v1-2-b814eea0bed1@gmail.com>
References: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
In-Reply-To: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52b.google.com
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
port92_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/port92.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i386/port92.c b/hw/i386/port92.c
index 48a1743..ab9cbba 100644
--- a/hw/i386/port92.c
+++ b/hw/i386/port92.c
@@ -61,9 +61,9 @@ static const VMStateDescription vmstate_port92_isa = {
     }
 };
 
-static void port92_reset(DeviceState *d)
+static void port92_reset_hold(Object *obj, ResetType type)
 {
-    Port92State *s = PORT92(d);
+    Port92State *s = PORT92(obj);
 
     s->outport &= ~1;
 }
@@ -100,9 +100,10 @@ static void port92_realizefn(DeviceState *dev, Error **errp)
 static void port92_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = port92_realizefn;
-    device_class_set_legacy_reset(dc, port92_reset);
+    rc->phases.hold = port92_reset_hold;
     dc->vmsd = &vmstate_port92_isa;
     /*
      * Reason: unlike ordinary ISA devices, this one needs additional

-- 
2.53.0


