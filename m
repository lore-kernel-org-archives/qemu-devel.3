Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760F4606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZwyfFnd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfOj-00062W-TO; Wed, 02 Dec 2026 03:09:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOg-0005zo-GC
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:02 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOe-0007jm-Os
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:02 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cdab938dc83so5015824a12.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796198939; x=1796803739; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GeWwtaeneTeVvnvTKZmtMSTEgQiGzc/JNNMlkGq4LvM=;
 b=IZwyfFndjRlmYvjZkVSTewj5QUWcKlwf9DzWin4GBMmFiQqIPtcgW6YdheELRGw7Qy
 78bmGduUPXsGUhtWaoE6vlHArY7jV7xspFbehM9CCgHE80z07VVu0ikc6QADDuXosgUm
 05xjfRVipLGvvYj8xlIztl9fGHaRstfKMx5skSj4GdV4V5272z6RdD999QnbU5vVaIaC
 YhG6kkGLVy9W/MVVgcy+shOlnOmXNfkn7cS/KkW2IgiMQVZyYb7qyqaVffK5TuV9tX8d
 aoAUbz76Qz1WTRQ8WU2MsYEG5VezVTpqeK4pI0gXxJQtSqkxteIG5U61rUH8O8v0zcnS
 8muw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198939; x=1796803739;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GeWwtaeneTeVvnvTKZmtMSTEgQiGzc/JNNMlkGq4LvM=;
 b=Zt7jGaZaClQkxqrtLkSTEDp/FTNsR4gQay6CzP90R1c26MnlcZS+sS4BV8Jyd6rzoY
 teRPaGS3jZyZyuI7ZpkmHfMQjP2yAyT8kRH/td4JOlQKB2hLscKDl2BCzlv2kRdrlrmB
 Ohf8evXU7pkJNhuYYZTYMeIbni7++vv2hzdEiWUZb+eUK4Hsg6YNdA8kyXEU+4eW5oia
 4KKIn9/eyDixdgDyY1nCtm1zTk7+lEcyaFLUvvrWpIo05dY74vpZd1E3oBaLBA71IDbb
 6Tq+wJfXPIQOhIJEL5ULXcGqAjnsE14x7UWLgWMQeRKURzy4BtbmmqrhjuRXMsAZmNAS
 nUrQ==
X-Gm-Message-State: APuU4Z8Zn3yNVlaxdgW+H/aeg4Q9gOeIw3PHokTiKC+t8mgM6NExdKdo
 37Vi7gY+7F7tQ9XkUBMwRMUkf9tJGewBoxDmNpIn/xN4tVUcZ6L14rm3FRe7WISM
X-Gm-Gg: AZFdTZf/i6yB4oCjEWjVt/Q1fhljsmHqiKG13NExZQ3oYJ3XM72Q9yYMDNynQc4+JC5
 WPWhqZrTRu9rnNi2sUetIzfu4B2C6yI8AO+lyAaPt14nWmot2IrlHgBLeO1BOFz0Ia53np+X3wN
 Fy6R0rcLM6POlY3m6hIG9ACaHbv1rs4EnKYGikr9l1stip8YEx1YlNMSpT83kuZwN4U1SoQEPoc
 1eaEyPVTZkAWdxNV6Mon8JcMwZgMdCMIEp3GEY8Im9bosyzPmOPD4MeVfkCw0dzbgolUbMBr03T
 rf5r2WAPrp+m3GhGNZ27GTRfZYgfVpipgvLnmYyhIP9aYwne0RfnEG9ACY1H5aNLTRzu1CSTz4c
 i+GdwKWgL59zmBZbPBmJQajPNVMmA25KKPInw66PoQxSWln2uNVxcJYUb7SVuFMg2Unkch0JBYg
 VPHJLJGPm53OfwzhqereOT959GJ3i8ywza6Xmc4Z7cPC3Rujece5Sf5drXUalxD4YhLUpXziPmm
 pKkFHOksT89xnMAMe2u3W7/576WcvIvX5cALNZM4a1UK7aU6+5U673NZPUqOaSoQrMbjJMNPHNt
 Ebl6LJS4l2vBa2TplS/Og/Z/6wSCeOqpYmALKXi6Ln9fMTqkbxYVJuuWUAwVPTNIOlYBuOae3LO
 T+HYZ+3a6fFfVVB5iKXYnpnSDIPRVCVIY+lgeFa4+INVBOqNz0kn3bA==
X-Received: by 2002:a17:90b:5287:b0:3b4:402:b3fa with SMTP id
 98e67ed59e1d1-3b41c8fe1edmr38583128a91.18.1796198939115; 
 Wed, 02 Dec 2026 00:08:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b53479b149sm27891374a91.6.2026.12.02.00.08.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:08:58 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:08:56 +0000
Subject: [PATCH 1/4] hw/misc/macio/cuda: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-macio-resettable-v1-1-29edd4e17400@gmail.com>
References: <20261202-macio-resettable-v1-0-29edd4e17400@gmail.com>
In-Reply-To: <20261202-macio-resettable-v1-0-29edd4e17400@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x534.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
cuda_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/macio/cuda.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/macio/cuda.c b/hw/misc/macio/cuda.c
index f065833..db9f7f7 100644
--- a/hw/misc/macio/cuda.c
+++ b/hw/misc/macio/cuda.c
@@ -504,9 +504,9 @@ static const VMStateDescription vmstate_cuda = {
     }
 };
 
-static void cuda_reset(DeviceState *dev)
+static void cuda_reset_hold(Object *obj, ResetType type)
 {
-    CUDAState *s = CUDA(dev);
+    CUDAState *s = CUDA(obj);
     ADBBusState *adb_bus = &s->adb_bus;
 
     s->data_in_size = 0;
@@ -563,9 +563,10 @@ static const Property cuda_properties[] = {
 static void cuda_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = cuda_realize;
-    device_class_set_legacy_reset(dc, cuda_reset);
+    rc->phases.hold = cuda_reset_hold;
     dc->vmsd = &vmstate_cuda;
     device_class_set_props(dc, cuda_properties);
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);

-- 
2.53.0


