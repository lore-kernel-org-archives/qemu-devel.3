Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11975606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAb+NQHx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4Xo-00055m-8I; Mon, 30 Nov 2026 11:48:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY4Xl-00054V-00
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:47:57 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY4Xj-0000fV-A1
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:47:56 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so5070299b3a.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796057274; x=1796662074; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fW4yPLtglsxKd8nZy5tZBYFvH9xo6HPz7bq9MjTB76k=;
 b=DAb+NQHxlFFn72qfYlGiBf6B95dEmeBdjSpmI/mXEXC6Ovh6l3eIwN7y6WMvRumwVc
 pN8cOYLmxUwNCG3jomj5Zc8lRpmr3IEiUd50StiwmU9rpKfsVKfSNokU6gL52VIBpP57
 gTlJF2XSLUiaCbvYkMoQxqyKUGhIC2Rzywims20dLVaidXGPiFo8j5aqnvSPmMbjm82m
 MEV8jxEMz6sXAINKVlKG9wLbG8uvTAz6JEat/+ucJX4c5l4VAhxty5bledWwGiZcLOal
 Lod+pQrhRIQCGbJG4NzYMObPvN0V4vob45QrUeADMmYYJt6TmR8gYclV7z0hE4ChI0B1
 0unw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057274; x=1796662074;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fW4yPLtglsxKd8nZy5tZBYFvH9xo6HPz7bq9MjTB76k=;
 b=LWqkVT00+HawPsTUZLngUQVdl0jAME918InhqS2mcmOrdVerbIvB1fp/ayg7NoRpb6
 jDTgJGBAIupFl9Pg+oq/uRH0r397Ru598JjmgRlTBViLPpcc7RSdJTmfqFUFm8C4dJSp
 w4Hzs/qFd6hpA/MHh/5z5A4NH3hrcJNJonzHQvwJJSSKD6TLTDE6ZcErOoLvIVZZl+Mc
 knoABNvVwLZ5u69VF1MX18JZ0J+spqFposVZHbhM8sb6ozrRdHkFoNOmPBHrMUbsD1mx
 G8glXubV5oMbcy0oco5YZkglViCq6CQCr5JtDIK7xjHXj90Tm6ostys3OVApYZibno+2
 G95w==
X-Gm-Message-State: APuU4Z9loQoHgPY63V+srB59oYWFYoTsowHOClfebr7xK0nkk9/O3uJK
 Ls5qPIwlJ16vJipbpd+Jt/q4uuustRQZ/iKLGqVBTddQ/ibEre95MPtK
X-Gm-Gg: AZFdTZfYQ78IembfHGaGTih5aVgUjAcOTTa6SZsdowzkUyjtzy9xOdTjQKZk7s21QGi
 +AfRekbdRh+y6UejNyxN8eXmgo07TS79cYuxmPKnAeEBxaQy1+4mnbEbbnnCuqsVEa7W907HHIj
 eDegvEuYLYhuKca9DB/kJLpGozYH1yxgkwKMSbORK1Wzq+aKlveUH1X8pMKOlf+eDYCGhZp/vel
 s6vE2VQ4PDb5JbzcDuN2hYD2HwRfWfZlC0FhWf3MLx2+qVlTFQdsDZfDhIyUTcIKU+TTENiPwSr
 bZAkL0B6K1avgPBpbWPwoGWIPjugqBLZg3VO7+c68wEbBntVQcMWdgHS7umNknavohWhbTUUOY6
 U/azePZEstAZYSIHwwyKQ2vZak8JVppDKbJxfzGqWObsZUUKkHaPsOiybRyanZa5qmgrBUVmeUC
 AIPkWEAUHLdZ/PljhXRQhmzWk3/mF1/cvzHQBZmNW0v6sguKTRnEqo9TRVWNPzwcgvCBK3lk2iM
 8HDKDPuLZOCfwKuYhnV9x7HiX93q5U7cacSrtcn2j/N2iXF3sqBcjimQyi3eEW2VEWRlEmUqrYU
 QOmlOE8RS3MiPYrd+UOML8Z9A9PuBm/wTgBh2hd6z8f2LPMQaq2ye3LSz4cidbpbrak5mg0Ni0m
 pHwy/tQXDw/ophFxdV5Pr3Iyjyg5cfkYPcpeRmmGoHHgXG1qz7GQO
X-Received: by 2002:a05:6300:8095:b0:3f9:f95a:7416 with SMTP id
 adf61e73a8af0-4014c2519a5mr30399486637.57.1796057273748; 
 Mon, 30 Nov 2026 08:47:53 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm18261792a12.30.2026.11.30.08.47.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:47:53 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 16:47:47 +0000
Subject: [PATCH 1/2] hw/acpi/erst: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-acpi-resettable-v1-1-5595bbbfb066@gmail.com>
References: <20261130-acpi-resettable-v1-0-5595bbbfb066@gmail.com>
In-Reply-To: <20261130-acpi-resettable-v1-0-5595bbbfb066@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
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
erst_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/acpi/erst.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/acpi/erst.c b/hw/acpi/erst.c
index 4456000..3003d01 100644
--- a/hw/acpi/erst.c
+++ b/hw/acpi/erst.c
@@ -996,9 +996,9 @@ static void erst_realizefn(PCIDevice *pci_dev, Error **errp)
     trace_acpi_erst_realizefn_out(s->storage_size);
 }
 
-static void erst_reset(DeviceState *dev)
+static void erst_reset_hold(Object *obj, ResetType type)
 {
-    ERSTDeviceState *s = ACPIERST(dev);
+    ERSTDeviceState *s = ACPIERST(obj);
 
     trace_acpi_erst_reset_in(le32_to_cpu(s->header->record_count));
     s->operation = 0;
@@ -1029,7 +1029,7 @@ static void erst_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_REDHAT_ACPI_ERST;
     k->revision = 0x00;
     k->class_id = PCI_CLASS_OTHERS;
-    device_class_set_legacy_reset(dc, erst_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = erst_reset_hold;
     dc->vmsd = &erst_vmstate;
     dc->user_creatable = true;
     dc->hotpluggable = false;

-- 
2.53.0


