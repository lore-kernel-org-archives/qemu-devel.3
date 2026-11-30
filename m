Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32676606A32F
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhsfWoRS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzZO-0001Tm-60; Mon, 30 Nov 2026 06:29:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzZM-0001SL-Mg
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:29:16 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzZL-0003yK-1V
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:29:16 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so7487851b3a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038154; x=1796642954; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jgwq7mM9dahxjbIg/XsAYrDFJZsTg5N1E7b4c4hRPb8=;
 b=lhsfWoRSsJCYndLwRFI9sUHxRn9E8KX8WCQpb5rnhQMdd9NFrOuQGnk0OsjJ5R9EOa
 4ZXukWaICVFPW+h4DuWrUD45SlMd5JAbIG20sQoowt4T3qq8milryhdTE8QuZPCSJa/9
 G6b7CaPHUzIsBKM0ewopecZDkg8+yydJ47agO+Ta7uVZlfqAvSXQIpQP3BgBZuazbzwG
 gjQNUVSyFDKL49/HvXchpcfDmLOEVLYuL5PThr3IwA+xb5tqToKpHfsE6G/ZPQoTgPB6
 QSTCc7uqs9BvvlT6lcRtSy15IG3/Y/2ptu3SACLp6+R3nefwYLY+vYkAwel2/bKXvhFU
 BaAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038154; x=1796642954;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jgwq7mM9dahxjbIg/XsAYrDFJZsTg5N1E7b4c4hRPb8=;
 b=I/u7HS9vqO9sxWnTFjH2th0/BNhl54BcnQO2TwQcNspXvCYxQHmGAZ2Wmd/cViRrZd
 2fiAq6iu3ccEkWiSXgMps3m16MjrCvaRitzIraSuhyYeZlnXqFDpOtFVsrLmpKP2z7qM
 zenNu6cyv5tB3j8XqEWmy5fhQYBY83FRTsFg8vwPA17NmoUpj8qc6YnI3Lygp4fbVBbm
 PKVmObtnnDubofIef3+9beTftN+tHpbFHjlPcqsjUq2rTba2xgv44XJXrfThsYACJf9Z
 bZC2a/jNvRPJ2CfEb0TtQMvGdqaDYK9LuV0wi1DsWUekeF6ve+pNLGrw263ERItuTtEe
 ls5g==
X-Gm-Message-State: APuU4Z+ZUfjXqi4BwX1A130e9/tr+Z/vygNb8lVM9Kzo96hXnsdpK9sm
 1ObvjSqgcPN9JjqtZja3IyYpBGwEbjEOcuhAE6O27Adp/sMRguebgd4Sr4KcPBtF
X-Gm-Gg: AZFdTZcNYkWlUPf2yQhgqLY3h0pLDykHOCTGeR032Gz7flL5FExvI/mXahUR/ZTzNLI
 qOGF0a+d3Xf78iMk7IGRh3hSw6/msqx5wLm2RFuvRWuFp1RloQQy5MnK3Rd+LDPBPl0oW8NaAoV
 cWE73FNbLy6qw3NtDaUyDb/5/4NCXC5hwjE+p99yyO282Kg8eobigPeuRZTDhY0tE7PmqtCxl8v
 6PHau38WdKfYnDlsiDE5p2sSE9a0yg9tbNmTdknMxIt0V8VvWdJI4R7dUTqvXEeb60VEFpVE+wV
 67oav0bv9+fwli0MaEdatXnblx/Nv7c6+gAWXQKscQSwlO9bzbCNVfXTWsvoTDU/lQMMKQgmJCn
 qhbVPKMfCfUb8VclUW5lEbusFn+90a2RGlz0p+7ApKK2oo77aVMIfeiIwNY1kkQiv+VvuhDuskV
 PRGoZ5pJbevSfsNWQtP7LNxrb4t1YOqWbGVWT/LA8kekaQ7aireQpifkSPr/YL9KYdv2ymfzAHS
 fsGq5xZlKryEEAHfecLSVM+RWwrN5RDOYtZiqLWmVZE8FyE0UjDyK3KdCmrReCUQOdgJRLZ+yza
 YkDJrKgkt/6K3GKKVOwodBaGMtnGVJ/zlxaN4SG8e5dh9yi9USWL9W9XxDHkkYDkYXz8SWr8qwZ
 gWSaHgDtahBTtAu8RmcAeOmWB065cmNM=
X-Received: by 2002:a05:6a20:748e:b0:3eb:292d:6667 with SMTP id
 adf61e73a8af0-4014c3500edmr34896425637.45.1796038153701; 
 Mon, 30 Nov 2026 03:29:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm17628249b3a.52.2026.11.30.03.29.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:29:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 11:29:11 +0000
Subject: [PATCH 1/3] hw/fsi/fsi-master: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-fsi-resettable-v1-1-199ff0ffb3d9@gmail.com>
References: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
In-Reply-To: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
To: qemu-devel@nongnu.org
Cc: Ninad Palsule <ninad@linux.ibm.com>, 
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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
fsi_master_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/fsi/fsi-master.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/fsi/fsi-master.c b/hw/fsi/fsi-master.c
index 083a550..0aba7b7 100644
--- a/hw/fsi/fsi-master.c
+++ b/hw/fsi/fsi-master.c
@@ -133,9 +133,9 @@ static void fsi_master_realize(DeviceState *dev, Error **errp)
     memory_region_add_subregion(&s->opb2fsi, 0, &s->cfam.mr);
 }
 
-static void fsi_master_reset(DeviceState *dev)
+static void fsi_master_reset_hold(Object *obj, ResetType type)
 {
-    FSIMasterState *s = FSI_MASTER(dev);
+    FSIMasterState *s = FSI_MASTER(obj);
 
     /* Initialize registers */
     memset(s->regs, 0, sizeof(s->regs));
@@ -147,11 +147,12 @@ static void fsi_master_reset(DeviceState *dev)
 static void fsi_master_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->bus_type = TYPE_OP_BUS;
     dc->desc = "FSI Master";
     dc->realize = fsi_master_realize;
-    device_class_set_legacy_reset(dc, fsi_master_reset);
+    rc->phases.hold = fsi_master_reset_hold;
 }
 
 static const TypeInfo fsi_master_info = {

-- 
2.53.0


