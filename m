Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47E2606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGcPxWKd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQ12-0006Zs-Nw; Tue, 01 Dec 2026 10:43:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ0p-0006Vu-JW
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:43:24 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQ0m-000567-7c
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:43:22 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8b67f25e6e1so5952353b3a.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796139799; x=1796744599; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jOs8LH5oJ16K80G4CcmlLYtaEF8/jUeBBuOVcaOJ7/o=;
 b=FGcPxWKdj+AyySuhNj2LMZrJL+W7StNH1bEy2LZfWYAls17qQE6/JXZf5BtisA9GO7
 t07lR/Ayd6ox8qy1sQpOWsTqa8MJP3xReqHc+U3r8dd1Qn3XVbAsJ57unM4qEZXrCtsW
 35nu9CIs0eAl1SbfGzoT/ztvZPf6bBJfB/fruX85hBiT+CXO9dQpPVezEluugLdw54KY
 zswISPn46EPcWXR7r/xBVn/m47yu+Z5Ja8gHmyCnbAxzgCwBhGpatBxqHRmYsqC54aQN
 2ZrKmAKqIH0GgUtmocNO4hzPkJHdFg1wcDmAqihVKrXaN+v9N3shQ7E3/lexlqg1P+BV
 y8Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139799; x=1796744599;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jOs8LH5oJ16K80G4CcmlLYtaEF8/jUeBBuOVcaOJ7/o=;
 b=12igu1E5S6cYwLp1Wo1gC/F9KYQlXFQxB9ReirRpwOiTT8Z6Ei8SrxqLXkzdgzphmk
 h/TsdCGCq0eGfvJSLfFdpT5U5+9R8D+2lEm2AFhteBjs7b6ShU5jI4SL2LbIBaSZF8Wm
 x3VxdUFDNdQj9OMWF6y0KUXlWCLLzTBe3k6Zflcy14c048+3dA+vjT24tw4byZI/x73/
 /aj5hVTwelVVaFgkivwDkoPMV5t8qOxzvnbi8JY1JUueCWujnoUzhQDLSclgKly80D2W
 CD+TlmpQeoa2THSXWx/rhsJRXV1cb4U7BmjHREuB4W7HB6LiqTDwOhWxF++/5FukuizJ
 M9gQ==
X-Gm-Message-State: APuU4Z+scu+Gkne6GPOiK6IeZIfqY77pq8lcot89gaa4kwL5sIWhQyiH
 krQuBsPR1PWmrYOeViOKmfe59kvvGl65niJNbwH1/T/pAU5dPm58ARyPBuHEHGNa
X-Gm-Gg: AZFdTZdUtAjpOkT6wiFoT4l/HYhFQhrO7+3Ph3gXnlNl2Vfl9st0AOdXUOxj3ZeCBcU
 g+AqvxmFYX707ahEDbdQO3g5ModDYRcIuYRv/aLcw4WPUGu4xhsoqDlgjGUuDs0XdT9fEM0ohUd
 nIhyYF/4ajUV33iwPsuOQseC3pqMhU7mzZbD5PRcUXbOJeJL2Wp7wwim1no9mb2rrvrdabYWCgG
 6qYvjVOYzZGowc8X15xIHBBGvFay2QAme+cYmSEZERAn3Pnunn/LrHGtRBmPmy78vNlWN2JS3iO
 PCmzhc4F68BAe899e6qVq2gqaEklL3fE6IpZGERTSMDleao1BqkPhskjvVU7PSH9k7q/F+7Ab9B
 j5q1eOMo3cYOKS+31Rn6+5d/YSyBw22BArqaD0Ym4+nA/rZw0haZRdeHlPSY1O3eV2ybW8QHfT7
 JO+hn/I8aq999P27Vtlg7pkUgjuY+egX7oB2oBBPjGjB5nMfTWjX22ihLKO649ZyvwfOcj2azzW
 m0cggwE4nPhtRpebs3sQ7HBU1JzmQEs7IHRW7oHiBjijuaQdbJst0fkQwsCkVMzrm8G7aYhEjiD
 KmBaEoBqBkU9Dc5WRyETSFgfY9ccb/OM3mA+d/tMeZ7+nMQ7pCR+tR7sO3KVWeiIWTxz/OFmpPo
 +BCguMeeXTqOEJwnTVJDPazu1FeFtKQY=
X-Received: by 2002:a05:6a20:c915:b0:3cd:7ba2:e669 with SMTP id
 adf61e73a8af0-4014a276b5bmr39298557637.10.1796139798924; 
 Tue, 01 Dec 2026 07:43:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cea7c29sm20100069a12.1.2026.12.01.07.43.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:43:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:43:14 +0000
Subject: [PATCH 3/3] hw/m68k/next-kbd: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-m68k-resettable-v1-3-53dca9f2a7b8@gmail.com>
References: <20261201-m68k-resettable-v1-0-53dca9f2a7b8@gmail.com>
In-Reply-To: <20261201-m68k-resettable-v1-0-53dca9f2a7b8@gmail.com>
To: qemu-devel@nongnu.org
Cc: Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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
nextkbd_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/m68k/next-kbd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/m68k/next-kbd.c b/hw/m68k/next-kbd.c
index 84a610e..120791e 100644
--- a/hw/m68k/next-kbd.c
+++ b/hw/m68k/next-kbd.c
@@ -290,9 +290,9 @@ static const QemuInputHandler nextkbd_handler = {
     .event = nextkbd_event,
 };
 
-static void nextkbd_reset(DeviceState *dev)
+static void nextkbd_reset_hold(Object *obj, ResetType type)
 {
-    NextKBDState *nks = NEXTKBD(dev);
+    NextKBDState *nks = NEXTKBD(obj);
 
     memset(&nks->queue, 0, sizeof(KBDQueue));
     nks->shift = 0;
@@ -323,12 +323,13 @@ static const VMStateDescription nextkbd_vmstate = {
 static void nextkbd_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
     dc->vmsd = &nextkbd_vmstate;
     dc->realize = nextkbd_realize;
     dc->unrealize = nextkbd_unrealize;
-    device_class_set_legacy_reset(dc, nextkbd_reset);
+    rc->phases.hold = nextkbd_reset_hold;
 }
 
 static const TypeInfo nextkbd_info = {

-- 
2.53.0


