Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B91606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 02:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lglLhAWv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrJB-00081i-NC; Sun, 29 Nov 2026 21:40:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrIy-000808-Ro
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 21:39:48 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrIu-0002qT-QK
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 21:39:47 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so4621537b3a.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 18:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796006382; x=1796611182; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zKC960rxlJ52sEaQ/htIffpglXNuW0gX2NE0LoQRhOU=;
 b=lglLhAWvP8CdQMqY7muiZ7haX8UesBaQ8GcnqtBCngPAQW/PxaNB/rNbZXCjZWHLVH
 cOtsTDRFAq9aeyy3pUi1sFdvBWd1IXrAykeMvF/uYViw/DT0yRqye8LusQqsx5KV0S6d
 i9MKV4UPKCRkcm6XI4DVLdFpPxF72s3GmGe320YZyd5uO457FEHkNkNsHNGoRT6VrHQk
 W/TGV5kbFmObofqywSoR6dcJuTOW96le16ArTAVn7g6QE0NTTvag0aFTc3ABKn9FZzPK
 d4yWxzCYpd6qry7XdbJOEyMq1BoBC9PpSR4ho19FDl6qs399Se5VAjfDQKMPVrM0UgWN
 pftw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796006382; x=1796611182;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zKC960rxlJ52sEaQ/htIffpglXNuW0gX2NE0LoQRhOU=;
 b=ajZw1tbaLO+hcEh4kQX2s130Ld0j3HkK6FhLipOMTJKCq86WHXfaK+REf5kLzkfHUu
 M/b4FYEBQheP/X+2Rd6UdRMC6g0gJV/p4MRdidwcq6RA3ty+n3s8DItDPJW8MejCgK4M
 NVfn5UucR2h2BZXsSuqq7kWg2zEB0qbxX611pJddZS69FE1DxbOpE/31orYzo7AahNOw
 Jp2e1hY6RyBFfb/wwvb5zyUyl0FwqZ2xNB4OPH1JjYrr97QmsK3/M4Qo9TtPD9x4IcdV
 heY3yK78ruBBu4ubE7jjQJ2GOpwj8ODYHWky7aIQI9OIWdFNIDV7t6kZbwCAfFNnsK1U
 sxJQ==
X-Gm-Message-State: APuU4Z8vTfeMDMClAESF3rCRmrjNUgeH3qT2NI9EkyWfxwrPK3pqcNO4
 m7XBbEafx1GZ3gqlQxGfH8TWqLuys4gBUuCWvcV62+S55+uhSX0xYPo7
X-Gm-Gg: AZFdTZeRWSn32WfrMP77qmvMzN6StSOvBcUJXKV/vNMJJUXump40KROTlw+yA5UnRqN
 cdUNjkrhZdrX1sYib+RHAWNwLq/iN65a2T6OybpmV+88PXYEKs+4bBR1+bOCAHmQD9i9WtlWLCb
 Bve4bYLGm0Z0PUYFuFeTeDmY00MaS6E/BcjE38hd3DNQe8FWUp5KaAnORAkG1QpzSyWJq4dDYSk
 P9c/EuHgyGmipViXnQcTI15dPtD31ePL8fcSFVN0sTXAunxgkczNo/R3Z5aoHseGVZoFPEEu5VM
 BdyXzZC/DN5+RzLBPAleZhC4SquBmXHYy0KWl4s30VPgFkJ+SzqOQ4iYnbZN7SiYtVGccsE7Ayt
 GNriUUo2ORMlrwPd2piTuG8npXkqFkEbg3bS5R4RbVLhupgQwDZh5fZmPzaeHOzIqyrtR9Sd+Bj
 /euJkFKMO74DNvlG7Moz0W2xEpoOrAn4rON0y8RIQj/Zd5vQLk8z45mnR1csPI4PsXiKuQwoSl/
 QTHiYtDsbUZxxIjq3azJk5HCer7E/EFXhC7Ypt7b79FFdnHCpQenFPJCSSp2C8w929XaRRfTbvr
 v9Af3N1KdRYV5tW3qxf1SOV2igIMJ0n7doPERX321PMLlGEDJFq7XmKdtGMYZk2BXPSncdHt3bI
 XQQ/NEGbV4ypq/D0eHF1nrJDVCMKrVDmW
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b5532aefe8mr6459814a91.59.1796006381659; 
 Sun, 29 Nov 2026 18:39:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm56301786a91.8.2026.11.29.18.39.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 18:39:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 02:39:37 +0000
Subject: [PATCH 1/3] hw/vfio/ap: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-vfio-resettable-v1-1-e98306f1a06a@gmail.com>
References: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
In-Reply-To: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>, 
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, 
 Tony Krowiak <akrowiak@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, Cornelia Huck <cohuck@redhat.com>, 
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>, 
 qemu-s390x@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x431.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_AP_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/vfio/ap.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/vfio/ap.c b/hw/vfio/ap.c
index 45d67b8..dc736c0 100644
--- a/hw/vfio/ap.c
+++ b/hw/vfio/ap.c
@@ -28,6 +28,7 @@
 #include "target/s390x/kvm/kvm_s390x.h"
 #include "migration/vmstate.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/s390x/ap-bridge.h"
 #include "system/address-spaces.h"
 #include "qom/object.h"
@@ -287,10 +288,10 @@ static const Property vfio_ap_properties[] = {
                      TYPE_IOMMUFD_BACKEND, IOMMUFDBackend *),
 };
 
-static void vfio_ap_reset(DeviceState *dev)
+static void vfio_ap_reset_hold(Object *obj, ResetType type)
 {
     int ret;
-    VFIOAPDevice *vapdev = VFIO_AP_DEVICE(dev);
+    VFIOAPDevice *vapdev = VFIO_AP_DEVICE(obj);
 
     ret = ioctl(vapdev->vdev.fd, VFIO_DEVICE_RESET);
     if (ret) {
@@ -330,6 +331,7 @@ static void vfio_ap_set_fd(Object *obj, const char *str, Error **errp)
 static void vfio_ap_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, vfio_ap_properties);
     object_class_property_add_str(klass, "fd", NULL, vfio_ap_set_fd);
@@ -339,7 +341,7 @@ static void vfio_ap_class_init(ObjectClass *klass, const void *data)
     dc->realize = vfio_ap_realize;
     dc->unrealize = vfio_ap_unrealize;
     dc->hotpluggable = true;
-    device_class_set_legacy_reset(dc, vfio_ap_reset);
+    rc->phases.hold = vfio_ap_reset_hold;
     dc->bus_type = TYPE_AP_BUS;
 
     object_class_property_set_description(klass, /* 3.1 */

-- 
2.53.0


