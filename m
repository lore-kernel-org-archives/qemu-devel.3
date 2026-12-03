Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8819606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oje5orKp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzZZ-0007ZX-Ue; Thu, 03 Dec 2026 00:41:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzZQ-0007YK-UQ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:41:29 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzZP-0002zW-8p
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:41:28 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f041f88577so75933655ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796276486; x=1796881286; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sUF/T+YYArwvDtVC16M+KiHfp3HYZEOUrM2iXgaJLcY=;
 b=oje5orKpnX3fBBDfipUC/AaxWLoaEZoOm1AihO5BqHmqZpzIPfFWJ/E2c0iGR6fxF7
 cOCgqM0KKc6wEogPkAMLqTYgDM/gosqn/PqnZjMuBRFifLntjiYXhfXcihEAE9P8w5SA
 vwmA0QEORT05CcyJ7gQS/KI2BFnUoa+hYzMnanu/l5uOZLGdOWhRVqgdLLTUQlW7aWjc
 hemiUq1MEVrCfeqORcL/BpyrI6tnHR+iuzZGbQjOC96kHsUAT4zxWUo+EcDaLjvneufJ
 Nw1pESkemXpo+BgWn5e8T1hnWzkEZgXeGlJJEVFwPgnsiG1HMEwCSFkfSW6SlWoTI6Fl
 iNoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796276486; x=1796881286;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sUF/T+YYArwvDtVC16M+KiHfp3HYZEOUrM2iXgaJLcY=;
 b=EtO2spwamERIJRTugUTKUknypTh0DvCFSq+/n2Y1U5czPKgFcVSLZ4FEX9Kcl7Irid
 CSMOT1ZrM7iGVZ5hUO828XSPmdar4QD4pC7eKESq84RQWfSh8AiyrSYnDek3zBBDOJQb
 34L2NAm3k3tsPAIdAXeuwZKbXnLN1twCbbsIL4YP4l/8rhCKaINS7NzA0LzHEyHG2qJ2
 zBL8RuGJ58P3IAuDkom7Z6XMnZgzif2fTWFr40yH0zmkuyseOhbEZb/H9R5VqP8og9QN
 eIZiGmEwKA5EigjkdpNsIsBxVhdfU1ausSuIVJEqNFcskEUUEDOQvZe3zDgiUgG2kkIw
 3u7w==
X-Gm-Message-State: APuU4Z9ASBJJe0BmL7Rr0226ikGZMm95fXxgQEmpbf3x8u60l2a4mdBj
 hRUM98PuJWkn2uqetF7x6qjVCkdgFBlgp8RVDByFSAdU6z+aE2pB/Yyx
X-Gm-Gg: AZFdTZcbfzMA5SXS2V9uRH/djeJHMUcjKvoiSNk6CqKZwoHOcfXXTfaFSSFDdbkae6V
 hLtZM1Mf/QLWjD03rtZamTRfdQ/LlI+PDN4b+NW908WY47P5mbg5nn5fJRbGHuouBsmqIViJuOC
 ULHpLqx9LX/IFB2U79j3ZpIpLzHzAJufWxb/tvbBGgCJCCA8O8H2kLOlxNxhZYQc89hlBg6fA8H
 CIoSVGJ4OWaRbzXlEDmTDJZn4E8DBINt3lNdOqVM0EXnd0xS5rBG83O+q/3WKYF2iN/AMntAyGw
 Osc8Baywf5YoFP/5oEDzPeg4HnmGMxw5AHEnoNZd9aaD4+Md5GbGML+ByQZmt7XD2oA8nN+whZb
 rVCglnNYZ9RDenarbNT0SpxybTaTMmH6y689ffb9C13sDVVoX1dhEBjNTSkyCUdAvb5yXlnOb4Z
 bNMRI7/8drKMDOFSU56OabiQckgsh8GSUuhJIqQvgzJoiHa6tY8gPznt0mSYdFly8onAE8NiAFI
 XKlfnB6dgfKsTx8nJ7GWWP1/97dRcQXWjdTdRydJrQMGJFiCqz+SmNCIYQfE9EeAC71Y95MbS+H
 dx64vYmh9ertDnex9OyXkwMCTP02Mdnqr58MJv/OZE4vN8Rjzv5Bun0t24jzbRz/uMqyOeOgeRE
 QC5A6Abp8A8hfBBicXGeHRDLY8I4NSkg=
X-Received: by 2002:a17:902:db08:b0:2ed:790:b8f8 with SMTP id
 d9443c01a7336-2f03ef5a24fmr471024145ad.2.1796276485587; 
 Wed, 02 Dec 2026 21:41:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84294sm210659785ad.9.2026.12.02.21.41.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:41:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:41:20 +0000
Subject: [PATCH 2/3] hw/intc/i8259: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-x86-v1-2-96c6f6b3e4a3@gmail.com>
References: <20261203-reset-intc-x86-v1-0-96c6f6b3e4a3@gmail.com>
In-Reply-To: <20261203-reset-intc-x86-v1-0-96c6f6b3e4a3@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62a.google.com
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

Convert i8259 from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/i8259.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/i8259.c b/hw/intc/i8259.c
index 6c784ef2a4..7fa98f23f0 100644
--- a/hw/intc/i8259.c
+++ b/hw/intc/i8259.c
@@ -231,9 +231,9 @@ static void i8259_init_reset(I8259CommonState *cs)
     i8259_update_irq(cs);
 }
 
-static void i8259_reset(DeviceState *dev)
+static void i8259_hold_reset(Object *obj, ResetType type)
 {
-    I8259CommonState *cs = I8259_COMMON(dev);
+    I8259CommonState *cs = I8259_COMMON(obj);
 
     cs->elcr = 0;
     cs->ltim = 0;
@@ -444,9 +444,10 @@ static void i8259_class_init(ObjectClass *klass, const void *data)
 {
     I8259Class *k = I8259_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_parent_realize(dc, i8259_realize, &k->parent_realize);
-    device_class_set_legacy_reset(dc, i8259_reset);
+    rc->phases.hold = i8259_hold_reset;
 }
 
 

-- 
2.53.0


