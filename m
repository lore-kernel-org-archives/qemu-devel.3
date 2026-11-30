Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F23606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbsZphEP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4Xn-00055g-Mk; Mon, 30 Nov 2026 11:47:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY4Xl-00054u-Nd
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:47:57 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY4Xk-0000fZ-7t
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:47:57 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso962692a91.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796057275; x=1796662075; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UEuLQG2FQimNrOZXb7t2vI/OvJhAaoblKgfq1PszBGA=;
 b=ZbsZphEPNRea/AL+fXqCKv+CkXfZlOdyJsCj2knUPJhUtAjMlvlN3/QukSAEeX1PEL
 5ESTvgPFF91kQHVoTg6o7Kg7pZcCdTm3RkAZGixHoC7PWzIFeq+Kfkzgh7qvFUJcfkG1
 HKLwD07OhZp2qfo8kNfnGH4TLt1B30H2FdB7Xa1GdwH9x5A8Sniq+Je92rSnaPlPvXLp
 Z+dMZL3rbiDu/Dm+T1TlwPvofQPXNf31sZFqomO+wqRM+uOykAcrSDppjPyoc0dDlWH9
 LJgHAqIIcl8THu3SyahD5akyaz6aZGUX5mwReihTF/tZ1uc/utkfkONj6rnZfRvq/kHS
 A9SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057275; x=1796662075;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UEuLQG2FQimNrOZXb7t2vI/OvJhAaoblKgfq1PszBGA=;
 b=PiznsYbvr2l2vsN/DTxLksuWC+AKnRmoavH/hiEunYv2UrdChQ32em0cwJfYM+IIXB
 7UU0ppXZsr7cpbVjaCvD/HH87bus7J+gDK9rlS+RZBHxS03NCDz1hlVdZQZGOs9jL8Sf
 Cy/4nOAGvyEOIRzV8FhRO+odttSBj/H8mKSpWtSf+JNt/hNwpIdfoRcFG7JUR8INZ8Zv
 cNq3AP6M8zClYuPHin5mRJ2SiUmLtAMjozlsfA94lUWBReps+8xffAdBtwYDYAcSs8Ks
 /b9UAHa604HdQhLhrtc9MXt9JYLi9yRT+W8BK5Sczbkb+wwfgfH8Z6gd0r7KckkW/fRq
 ZFGg==
X-Gm-Message-State: APuU4Z8uOB6QQGQR6b+0Ud+GmS2wlWPqjZKcK/vk1Xs7Qk6Fy+T+UxbT
 mUB13zgLo9F7eohzRZIMzlxoPhbK3fbaRNUfa+e81+4DqQcBuz6WSxs5
X-Gm-Gg: AZFdTZc2wNDzmu/D3JNHVnUPWxdfcYcRQT/QVmFGp06h/8IpXvnxbZM6Ir/kpwqnDhy
 aFgLBEvGlrqDHiGBqbTE+WOIZkH3bMviQWESjc04mk4V2GhvdGsD5sEfVp1mcE4CY2o+P7TqRxG
 3CVmxoSlEbNe/2zg+wONUczUymvgeHTbraUGKU1xdxs6Ph3CAG8crACBm8f9su2vGGbyQpmFa0g
 6tGj7eJaZKvIxzsgZT3r82Kubqm17BSX792OKVH+SvhsM8q81pBwFHgaU3+vXQvLmY5CcjL+j7c
 f09zBfP7jzbKqDS0B9e/p4E6LxqyPSi3UjWg16RZpnj5fxmodPOoNa14sprFzvUgg2S8dSChYEr
 ldVhjmlGkXy5NXclMDD7XW1B8pBGisZli3WAF6ampSR9GvzUiUtVRPb5P1Kti1j3ZP0qrWlDSPM
 J60F1V/lGogTwF378vXe+SxsqZLf3E6I6q0WI6gGljWfDcpUXvoVg649DSeVJJe1DQGZChojHve
 2F7S+h4tnA112z7yi9fx2xLz+HmxeLrifGWy6gZ88D/n8nwUv0Mhd6zs/NqFQn1qL6yNp/u7zXN
 gElkHiWzQH0yDyQw1UUP8mZKbb4gOlC0q3dobemh/mh+y8y5e1CXuJoNSFPG1DiSQQ3VOwCk8fZ
 kGSWMCf38HuxZhkNSg8Vws8355ro4d4k=
X-Received: by 2002:a17:90b:3810:b0:3b3:cb3b:1965 with SMTP id
 98e67ed59e1d1-3b41c8fe1f8mr34200431a91.16.1796057274548; 
 Mon, 30 Nov 2026 08:47:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm18261792a12.30.2026.11.30.08.47.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:47:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 16:47:48 +0000
Subject: [PATCH 2/2] hw/acpi/piix4: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-acpi-resettable-v1-2-5595bbbfb066@gmail.com>
References: <20261130-acpi-resettable-v1-0-5595bbbfb066@gmail.com>
In-Reply-To: <20261130-acpi-resettable-v1-0-5595bbbfb066@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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
piix4_pm_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/acpi/piix4.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/acpi/piix4.c b/hw/acpi/piix4.c
index a7d5356..0769c7e 100644
--- a/hw/acpi/piix4.c
+++ b/hw/acpi/piix4.c
@@ -263,9 +263,9 @@ static const VMStateDescription vmstate_acpi = {
     }
 };
 
-static void piix4_pm_reset(DeviceState *dev)
+static void piix4_pm_reset_hold(Object *obj, ResetType type)
 {
-    PIIX4PMState *s = PIIX4_PM(dev);
+    PIIX4PMState *s = PIIX4_PM(obj);
     PCIDevice *d = PCI_DEVICE(s);
     uint8_t *pci_conf = d->config;
 
@@ -600,7 +600,7 @@ static void piix4_pm_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_INTEL_82371AB_3;
     k->revision = 0x03;
     k->class_id = PCI_CLASS_BRIDGE_OTHER;
-    device_class_set_legacy_reset(dc, piix4_pm_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = piix4_pm_reset_hold;
     dc->desc = "PM";
     dc->vmsd = &vmstate_acpi;
     device_class_set_props(dc, piix4_pm_properties);

-- 
2.53.0


