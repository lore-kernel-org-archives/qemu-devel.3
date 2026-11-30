Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C59606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C178ro3V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtjB-0007Iv-Rc; Mon, 30 Nov 2026 00:15:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiE-0006zq-W1
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:14:05 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiC-00022b-61
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:14:02 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b413997581so6967249a91.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015638; x=1796620438; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NixLBOYVwzeGx2bhx3yOM9VLELCUavZYMEY7kf9lk4g=;
 b=C178ro3VKhNqJPIvAHPnDTyFMKDDKlJn+zzLO7ejixjHngxUn/Ftft1IMYibXl2ZP+
 uzO6gQ4773426uxJd16mmPLbe/90krRtNv8nM3Ch1PhItqwr7br+xBQWw3n1iFJ3vNVE
 L9XluQe+RD5c7fUzb7Q1EczHkmU07fepdMODc4ldfXymhTbWYr4cBPY42lyOclJUtThQ
 EsSy9+B9bh+D8lvg4YJo9i7oHUdGxPmtfiEFH0dERpV2r+I0uaTmiMtXjNZ9zRIsibM7
 +94B4PUTnUcixFhzPRMA1k+4uh1mqg2AxuOBrcBPVKzyQDE8zuSBoAS25vVXFsl31YEg
 vFaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015638; x=1796620438;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NixLBOYVwzeGx2bhx3yOM9VLELCUavZYMEY7kf9lk4g=;
 b=qbLNBleiOdtHe9U38i2WkzfJ+bPHqAQeScrlIPryZR99QdyGjXu+PF8sc3/bfXtR21
 D6O+e2ABLl6zqbnkQReyG6sGYPf75KGJnrpW77AN/d84R6rHGHyYNr+Ie0t6Ph6CqdNA
 k3F/v9kOxhJ1F45sXHIcvyhNaI+9SgFtEqrWm9X/k2qKcQIz19vlhkYRehxZSzEx7D+j
 Kn9S1XuTGdXdvGz5IyV+jYI+5nN2qkm26VQlTIL8VB7VlNUtzJRTC5m+JaBGAPTqoA8k
 NAF0FyFKVs6EptCxq8wPHXRLeuoAHSVQYKByfEYYTweerDKnBtjcekqeYg2s84xXeeH1
 A7hA==
X-Gm-Message-State: APuU4Z8s2d9Wl8V//fuBY47F0PyaVK+giNU+6Wt4bd0Apsd9eSt5cPA1
 4GaZNFqa9zb6Gs/Dt9FT8MVxtPVqSFQl0qvw5J0lIx8z42+Hlvp6JkR0
X-Gm-Gg: AZFdTZcGunOiTcrwYZObdviUQwni/BENBAkbnWAJr2088Ptp5iI5s8KsBuerhJCZz+l
 WdfPCwBPcGP7tMyB0AdCfDfX3bi1Lbi9gFEvFlCCfOZHIqQ6ahD2SVCoCzWYafhml73bkvbA05r
 LOg4jI1SHfwLklfaBz9WwfsUNwPEvPH0+iT5eUPPsUtzeNKuinWnuBuqJXcaPWSRZoCrwYRXMw0
 ovNQWZyUvOheUH6UrvkPSNNU7RCICgHL/EtTyAdINZRwsO0DfkyZMOZVy+nrUr8ZwoEXFjauDIh
 IBl9uJm4f7AOs85NToRSw5siiXmqLYJACXxkZxYM2S3QgDIke7sx5hjad0E6JPXconi8LqKu7wR
 LwNEaktlaN6L9+RUbu5TK5TUjAPtw+ht9S7UzwPjaQD48LUN7sluMTBLzdLWivGSIa2KQQh/Jx8
 vcOYfjKoHvmEjGd/lcCZx8tGe08gXe8kE4QUG1hQqpAXGo+QAbVaSUcYmqpQGNvE3hjbkYOapsU
 73O5C2XR2t7dIiIHGCIieIFgVfONQSf8IyELZHMYRfLmkr3SWVjcaLQ0FllivOdqsx3sYIUOMba
 WTOU7z/sk2GI7B5Bt31G2JrhQ+YrziBkiBR59Vh2A9J8l2+EV1OHMacVPl5s2hmqwyYGbiHQHka
 rcDykfSdof7XA36Eevc7Sb47ZBcxqmsE=
X-Received: by 2002:a17:90b:4b05:b0:3a0:516d:9f88 with SMTP id
 98e67ed59e1d1-3b41c911c9emr29771365a91.26.1796015637684; 
 Sun, 29 Nov 2026 21:13:57 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 05:13:55 +0000
Subject: [PATCH 8/9] hw/scsi/scsi-generic: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-scsi-resettable-v1-8-5ad16e5754e5@gmail.com>
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, qemu-block@nongnu.org, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_SCSI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/scsi/scsi-generic.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/scsi-generic.c b/hw/scsi/scsi-generic.c
index 747a0aa..2ac7573 100644
--- a/hw/scsi/scsi-generic.c
+++ b/hw/scsi/scsi-generic.c
@@ -20,6 +20,7 @@
 #include "hw/scsi/scsi.h"
 #include "migration/qemu-file-types.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/core/qdev-properties-system.h"
 #include "hw/scsi/emulation.h"
 #include "system/block-backend.h"
@@ -1122,9 +1123,9 @@ static int get_stream_blocksize(BlockBackend *blk)
     return (buf[9] << 16) | (buf[10] << 8) | buf[11];
 }
 
-static void scsi_generic_reset(DeviceState *dev)
+static void scsi_generic_reset_hold(Object *obj, ResetType type)
 {
-    SCSIDevice *s = SCSI_DEVICE(dev);
+    SCSIDevice *s = SCSI_DEVICE(obj);
 
     s->scsi_version = s->default_scsi_version;
     scsi_device_purge_requests(s, SENSE_CODE(RESET));
@@ -1243,13 +1244,14 @@ static void scsi_generic_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SCSIDeviceClass *sc = SCSI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     sc->realize      = scsi_generic_realize;
     sc->alloc_req    = scsi_new_request;
     sc->parse_cdb    = scsi_generic_parse_cdb;
     dc->fw_name = "disk";
     dc->desc = "pass through generic scsi device (/dev/sg*)";
-    device_class_set_legacy_reset(dc, scsi_generic_reset);
+    rc->phases.hold = scsi_generic_reset_hold;
     device_class_set_props(dc, scsi_generic_properties);
     dc->vmsd  = &vmstate_scsi_device;
 }

-- 
2.53.0


