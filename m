Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F933606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnE6mVkm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLmf-0002Mu-U5; Fri, 04 Dec 2026 00:24:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmZ-0002I0-Oj
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:32 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmV-0004Oi-J9
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:29 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2efe591a1f6so2416035ad.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361865; x=1796966665; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JR8Tx/X1ey7P8MVjpt6fGcRnWMnt7U9PbXONXMHXDCQ=;
 b=rnE6mVkmeR7Qsm9bUPcBwbHNn+YQm8w9uuOMXUo/0z9pTuJDBrfSBsgjnT0H1HjFsC
 GqXkkvnUJHQIYeY7XgqK3aLQu+sOSDf/H4pzIfLh8Ggs/2RvZP9aczIS/8jeTHMjl3B9
 E2bvypTHMxsJllhNuYVWb/Mn7eiLtRtXW42JJ8kzfXd5Yeaw4gfHjPHxqPzHuh+BlEBJ
 xHxslSQdSwyzKDK3uGU/n0BFTTS0dpL2ZWG5B4yDERrT+s+aSyoDmNqDx693b5Y/LDsc
 V/H5BmjoxTPh3Hfiu4vYgfkperXodY88HbH9Bztynj6Z5HzDrUvPOPX3H2Ezk7jsiNyW
 anwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361865; x=1796966665;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JR8Tx/X1ey7P8MVjpt6fGcRnWMnt7U9PbXONXMHXDCQ=;
 b=kSBAazgqyBjMsb0GLf9mGQYtyN5+Uvc0illPhnqjH3LHEtc9Fbmi5EjApxFqThlYho
 gRyVqsW9zWGn08LqTf7viBgg1XxZAKgIMB0yi93jivyvO1Z5iCXtLxZPIjQbPb//nHZ9
 +UaOUnoVYY0jQcq0CeetQlKDbx4O+IEzDagBRkg2E3tvW1udsQw2bSVSpopf1jOI0GLS
 QfP6vtcbLlGN+zYi0pDHyUO9zsjBQhw0G+l6IoA0jtBep0HvDJ6XbB+Ey6r4LN/YObAB
 GozSH6Qsnw7/lXJGrDqbSfWdv+oMpJ19gaCqaSPyeW/pO7ZNR4QyeSk2LMkh8h3Q0HYm
 vJIA==
X-Gm-Message-State: APuU4Z9xfjko9o6QF65T5nYCE7TNV2ye+qnzUtCVXb/dMUVNt7qsKblR
 rxusjkvt+zHdPD6iqGCchk1FaZ9oFtma6s8o46zVeddVBh4dgmJnllc6
X-Gm-Gg: AZFdTZfG4Mo6aKuP1EPYpi05nsldLsdfANKE0qAkGfafUveJGCDVmoMKsybpwFf1PMq
 TQiw0p4f1pVOhJPVjEPk5WXXWOjM/Onqoh5512DS0fOhYVG3GYcBvoXe2rE48lgXvn6HNBB1I3z
 2cuNPW84s3cnVsbn32AgWeA2SLvkOhED89eYTznib59PQh5N0VmQpuUfSBrXPvc4nmwhfc5m52g
 /1+mMzF9FYISnKScHx5EyCdcjb2oo+cLp7lzPf5D7hHVWJjHQoEIO1iD/uYj9xX5EcvIxNRM2v/
 hJNe02Xk8oJYqzuDp0Cg0yxLYjbRk9e0uMP1PAvS8Anm8S9Kl0suIthY52jUgHTPUri/z77jZh1
 eizXzNFIWPmddHAgZnNt//6P38I7thGsf+cz0DFzGcA6U8gFM9gnmF80Kf51/Z3i0XFYmbH6o9x
 VT+aELo1TcaU2nwl9ISaIQivrGMR35KXLU1cK4Db7NQHccHpz75n3E6QzoofrcRpzygdZ9MxyaX
 DTE4Y9d96RGfnMpiPxDTegZmPEsPkajNUtu+ailWhQfWJN5cK/xpTKJ/U+7VOdF7Y4knNpcPgO1
 YlSg4ojTD5ImfP4FhurulD4Ac1oH0dPNJgq/GrysBQVE99wDaAYerBtn17R2w8pk/BoI76YsV6q
 WXRR6xy/JRV7lCajmLRIfSRUb3j7LGgE=
X-Received: by 2002:a17:902:c402:b0:2f1:9012:79fb with SMTP id
 d9443c01a7336-2f1b9e6564dmr8645925ad.7.1796361865104; 
 Thu, 03 Dec 2026 21:24:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm4817805ad.26.2026.12.03.21.24.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:24:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:24:17 +0000
Subject: [PATCH 6/6] hw/misc/bcm2835_thermal: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-bcm2835-v1-6-daa700c7ce0e@gmail.com>
References: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
In-Reply-To: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x630.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/bcm2835_thermal.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/bcm2835_thermal.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/bcm2835_thermal.c b/hw/misc/bcm2835_thermal.c
index 413c4179fe..8d170c4690 100644
--- a/hw/misc/bcm2835_thermal.c
+++ b/hw/misc/bcm2835_thermal.c
@@ -87,9 +87,9 @@ static const MemoryRegionOps bcm2835_thermal_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void bcm2835_thermal_reset(DeviceState *dev)
+static void bcm2835_thermal_hold_reset(Object *obj, ResetType type)
 {
-    Bcm2835ThermalState *s = BCM2835_THERMAL(dev);
+    Bcm2835ThermalState *s = BCM2835_THERMAL(obj);
 
     s->ctl = 0;
 }
@@ -116,9 +116,10 @@ static const VMStateDescription bcm2835_thermal_vmstate = {
 static void bcm2835_thermal_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = bcm2835_thermal_realize;
-    device_class_set_legacy_reset(dc, bcm2835_thermal_reset);
+    rc->phases.hold = bcm2835_thermal_hold_reset;
     dc->vmsd = &bcm2835_thermal_vmstate;
 }
 

-- 
2.53.0


