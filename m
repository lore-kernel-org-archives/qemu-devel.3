Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A8C606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N865ISNB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzZP-0001UO-LT; Mon, 30 Nov 2026 06:29:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzZN-0001TD-U8
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:29:17 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzZM-00042j-7i
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:29:17 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8a06cc097c7so6125335b3a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038154; x=1796642954; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1FpNW85Te1RLJhHbxEDVaiG9l1jmTi/RxQ6Vg3upFW4=;
 b=N865ISNBDK0dC4iGZna4n7MWWRZ1wYnUkBeX4/9NoxQTH5Q5P92JITOmbp//yUj7Jo
 YEU6ug9+kBav1qn5LY6tPgcv6ExJ0dqCE44ThcYRjHb+wZdlHh86GYmys51hWA8dn0w0
 d/MW37RqVk9JVTH/JlHB81LMoPLjZ44YKVwfLlKY3mDp22gkLVs7B+f+T4VGFmIhEDpK
 zszCLo2fxQ6VgtuurceYWsPqwwuEAT6tc/nutK9+bCusz6wYqbvqKfJbRuUuCkWebt6R
 xqEfgK6E0Fz7iOkEsfSutAwCLvmYyBvwKUrIKmwLnnBv9IXBafuyDQ97YvT4W87CmHwG
 i+sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038154; x=1796642954;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1FpNW85Te1RLJhHbxEDVaiG9l1jmTi/RxQ6Vg3upFW4=;
 b=BTKqyXrL3f8CkJC1IfwTkSmk35xOYKrk3KRYyD01vb7T3lDqrRZXrjL3bkBRyXNqLV
 uhPd20wNbbKtpTSHxYt7Z3XjLwvDoCbjk+AdUyk5G9X+FdPqEOPkp+IKtwePaQ633KcI
 1MEVfYtZFuNaAKIReN8etuyW56KjFkIi5GkFg2Io10uDXaQKE4hvtsSq6oyv6P2MdFFU
 3tEn7T/BM/tTnxmbGQXc0nHwN6POlslwy8MwSQ6I/EVHEFOiY21Nb7nnstj1bd0f+FyU
 opX55j2DpH4DuB63xA2CvIAuJJRww9mnKkpZGoCqketFoH9U/d9ziR86/aPQ7a6zt1X9
 e2TQ==
X-Gm-Message-State: APuU4Z/M/k+3uBgfYUeLyGxx4DXtpttRd2zbfOca/ZDk8E3pPnUA2AUD
 ElPlODMK995P3yTxvyXSwRq3iF/Q4my9DeqgwAsA9ifspiKloozy5Wxn
X-Gm-Gg: AZFdTZdCkK9MCqV7cMozclC5CN5XsM0kuuDpEc7uKmSRe+GkzUj+Yj2LzTxk/L8Q94W
 QpnyRLulcbC1eeqQVbn/voIto4t0e5fFw7a/xvG/2p4KAsgkJ7ycORCTFDA5HbkzhDLpupvkVV3
 83d2sKBl4f1xIy5u13pfORP5pI3ObVaP7d15OaQpcfWQJOoXW+1yIXZ+JiV3zv6XdsKQrlmXXWK
 V1X2jP6AS5W1CgkzuyzmNd8Qeosb2OF1zAiYOwZ71LaZ082rIBoHI9Hybvd/xKy7mpnfbqo7yEt
 vXAlgeWZDYr8SPgY4kZRR6VhH+26m/mqaOv1qBnB7oMIlvH/Hap58hdiwItxUXr55aGxmIC+jtC
 uUTzQukMpc6xg3tC4HSdSLincOgqbiaqBub51Aa7n9oSxZvBh8gSECYgK6KWA1Rpmhz7DNMjt5O
 4+rUTCqDRYOR1jKzwrN/ga0FoVLpKCKU68lXgDYQnYXxFaZwgCiR/V/dmniniaLFVezH+y2A24w
 l+rYck+7R29eYMAMD2lYDlp2c638Y4VjL39sWUF/PTovLeC7FwAFNwvqBOOEq0jXSN2tVb3Iv71
 T+7krKeeG3qtraYnjHgXOupMrIjkMQr+AefGlwcV/RVn9YnB59h537VFDbO7BDwKHdXAAVVKICo
 4oTadBL3iY+WeX2g3yc3oqFOJTNGXfiSs
X-Received: by 2002:a05:6a00:4391:b0:899:5183:acdb with SMTP id
 d2e1a72fcca58-8c8796a7efemr29367052b3a.1.1796038154507; 
 Mon, 30 Nov 2026 03:29:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm17628249b3a.52.2026.11.30.03.29.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:29:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 11:29:12 +0000
Subject: [PATCH 2/3] hw/fsi/fsi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-fsi-resettable-v1-2-199ff0ffb3d9@gmail.com>
References: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
In-Reply-To: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
To: qemu-devel@nongnu.org
Cc: Ninad Palsule <ninad@linux.ibm.com>, 
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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
fsi_slave_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/fsi/fsi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/fsi/fsi.c b/hw/fsi/fsi.c
index 6c52d5e..3e9ae27 100644
--- a/hw/fsi/fsi.c
+++ b/hw/fsi/fsi.c
@@ -60,9 +60,9 @@ static const struct MemoryRegionOps fsi_slave_ops = {
     .endianness = DEVICE_BIG_ENDIAN,
 };
 
-static void fsi_slave_reset(DeviceState *dev)
+static void fsi_slave_reset_hold(Object *obj, ResetType type)
 {
-    FSISlaveState *s = FSI_SLAVE(dev);
+    FSISlaveState *s = FSI_SLAVE(obj);
 
     /* Initialize registers */
     memset(s->regs, 0, sizeof(s->regs));
@@ -79,10 +79,11 @@ static void fsi_slave_init(Object *o)
 static void fsi_slave_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->bus_type = TYPE_FSI_BUS;
     dc->desc = "FSI Slave";
-    device_class_set_legacy_reset(dc, fsi_slave_reset);
+    rc->phases.hold = fsi_slave_reset_hold;
 }
 
 static const TypeInfo fsi_slave_info = {

-- 
2.53.0


