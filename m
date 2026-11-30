Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10168606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzPTY09K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtjH-0007ht-9R; Mon, 30 Nov 2026 00:15:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiD-0006zl-Lb
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:14:01 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXtiA-00022S-SY
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:14:01 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so3184140a91.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015637; x=1796620437; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bEGtUItDpXuehq4i4A7rgYoRkL0Ozynb1ypL9lH779k=;
 b=SzPTY09K7abGQngK9ek5IJio39bQVip72e1Mdj9r53J6YrMJulM554DjyfDbA3HjyL
 gMOwOjBqEvsfFOJJ0pX+fB7e8E38ic35c41GfJTXYHLwHU4PvcYPiDIjYc8gd3DxQxO5
 KZIJp3r4xQb02TR2bTUPCwcrSeqGJszL7w8TUOPcLkIRuR39lvRon/LQJeNzwlCTzMpk
 EusK7S/f/bn3MCr0igjI0vyNNtaJ08crhOe5BLfgirBYHbc33RZBaDxhKkvrKJzIPCSE
 Mnnj2I0MRR7ouet9EyIKbdBG62xHGGsFCC88GJJq6E/AuOUBLWegukiFBSusiOu/eEbn
 Ub+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015637; x=1796620437;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bEGtUItDpXuehq4i4A7rgYoRkL0Ozynb1ypL9lH779k=;
 b=HQgUsGfALv6MglTkjqqwjC2M5cLkS65mhgDpLfJ+f25NOWN11Ujqy3PDQF9fxkvjjr
 Cc95kS3OhsIUL+N9SWmKoHxs2gMKoXG5iW+rLevdepetO4eZ1f7hcIdPIu2EGhhITSxl
 e8SICgHc46cV0/2qxckIEid0ho9pFu88WU8fLZKFTCcyyOiKITjUIc9KL7biOx4etpSj
 v+B1d3/9TaVQvx4LaJRSftvBCsm01YeXqcYymX6YHVQjO1zr/yGKEl/NOWXqdGL/OupO
 NwaCu+P2/H46+DeL/c5SSt5bT2cal2mS3jHb4X2TDbHPh9TPZ9uMusXHLiOsvAgKsVPT
 BNiA==
X-Gm-Message-State: APuU4Z++7m25+cc1DtxU+5iokf6tlCeXbjj7XamTUjIaY2FYscVXewrP
 v40BZR9mztQvGdVwfeF9eK3SuCRvwfVCxJxSwNhu1XCh/jF6VKcsI/J2
X-Gm-Gg: AZFdTZcMvgPUB/OmCKnISfYlpwn5DS6SXCF6bFJM9zj201kgoA0gbBtKkgLm+B5PHSh
 /m5X+0QF/deWGcz+BYwD5Z3ypfOqG9A3F9AkRYjRawEjWy578YsvJWlyqpdLt3+13MTagBt1pSB
 PMMJ95nswz3jCBPFe5NkcUhS6S9ji5TOUkB8loYEtsp2ehB+h61XcxJcg9TlTZFZt00HSQQn1ct
 QGpJjNA7j7/ShXuTiPsQwv4n18QtFIsu8eG7YoTh1La7LLy23bVHQ9wAgvN2yjo0iulSDCl9PI5
 gxpf+9HGLyz7g+X04AWFM+xl/I04Tjp2XDP5SxeS9u8ongfz7JnOcl5zR089Oh305zHzbbvi6B7
 jrA4jSApRbZkUVed8EBPo6hhfZSE8aDq1fbzUmjC//p04hZRZ1ZZMwb0XIx5QBMm2TP7zrQY9FE
 Y0LgEXy9VD2sM1Fa6DScOQFIEuOT2o+C8iniLKP1SqHv3r7huIQgsubeb7/u6vNtrtoEwW4/fko
 HuOHzwCw98OBHGvQALK4VxLHfsP/cqE6LWOT9J9KIhSjif3Isb5V65Y4eHb/8qrjWXOteVZakhf
 V6KVGVfnlmnz8Bg9aQQlHTNra8iVq0zuGh0IkPdXedIpNk0M90J++iKXDOC16afrz4DfgLIoxa0
 GNkaFDmRWiEDntLS0lKPCjQwapyk3h2pF8YjjBZABcLa78ZRGFLD/
X-Received: by 2002:a17:90b:1b0e:b0:3b5:3606:f7a with SMTP id
 98e67ed59e1d1-3b536060fa4mr10716722a91.1.1796015636823; 
 Sun, 29 Nov 2026 21:13:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 05:13:54 +0000
Subject: [PATCH 7/9] hw/scsi/scsi-disk: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-scsi-resettable-v1-7-5ad16e5754e5@gmail.com>
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, qemu-block@nongnu.org, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
as TYPE_SCSI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/scsi/scsi-disk.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/scsi-disk.c b/hw/scsi/scsi-disk.c
index ce43ddf..1f3a53a 100644
--- a/hw/scsi/scsi-disk.c
+++ b/hw/scsi/scsi-disk.c
@@ -38,6 +38,7 @@
 #include "system/blockdev.h"
 #include "hw/block/block.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/core/qdev-properties-system.h"
 #include "system/dma.h"
 #include "system/system.h"
@@ -2420,9 +2421,9 @@ static void scsi_disk_refresh_max_lba(SCSIDiskState *s)
     s->qdev.max_lba = nb_sectors;
 }
 
-static void scsi_disk_reset(DeviceState *dev)
+static void scsi_disk_reset_hold(Object *obj, ResetType type)
 {
-    SCSIDiskState *s = DO_UPCAST(SCSIDiskState, qdev.qdev, dev);
+    SCSIDiskState *s = DO_UPCAST(SCSIDiskState, qdev.qdev, DEVICE(obj));
 
     scsi_device_purge_requests(&s->qdev, SENSE_CODE(RESET));
 
@@ -3252,9 +3253,10 @@ static void scsi_disk_base_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SCSIDiskClass *sdc = SCSI_DISK_BASE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->fw_name = "disk";
-    device_class_set_legacy_reset(dc, scsi_disk_reset);
+    rc->phases.hold = scsi_disk_reset_hold;
     sdc->dma_readv = scsi_dma_readv;
     sdc->dma_writev = scsi_dma_writev;
     sdc->need_fua  = scsi_is_cmd_fua;

-- 
2.53.0


