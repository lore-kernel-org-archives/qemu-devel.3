Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A851606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 01:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJo9j6po
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYYyv-0004hW-TB; Tue, 01 Dec 2026 20:18:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYYyt-0004h3-Ns
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 20:17:59 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYYyr-0001Zy-WE
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 20:17:59 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b0e0e65adbso5544112a91.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 17:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796174276; x=1796779076; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t8gdyQTJE18u+rc2hBZlJ8wGp+RMhvsj43rr5PGjllw=;
 b=BJo9j6pob9agWGjjgCsT27rrm3oxigT9WP5J2uItzbfb2PPaFImW1GyJF3lC9thOiG
 0LHpvrzJtvFIb6ppUTSYOkpaALNQwCTahRuiisBbC4sRBxJxwWHBUbonMS0e68EFYnvS
 jthCztrtLpK68ABful5sfkTjFkhnEQfJnp/y+aE903vLf2NypNIlTc/SfD4yl09rsr1Y
 DqR3mgXKvCKu8vDev6BBIuERBqZqa+EdKHEN1XyZ1BLxxSwFYDw929k950ieXcBhgZFi
 IPEvpuv45eBLaYROFnbuRiz/IeKQRqJ0QcdhoavDOgjymW80uRD1Ky40LMwr78ZOlPWV
 fjIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796174276; x=1796779076;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=t8gdyQTJE18u+rc2hBZlJ8wGp+RMhvsj43rr5PGjllw=;
 b=a8ZwL9y8tKXmfwaYGOg4y8EZBAUq62YZaB6bDcdMnv7RGlCIL+UPW44+QlRHuUS24G
 lOQTbF+XunfLNwD1ZvuqWqS5QXNkG+u2Q67zXpUGBOoC44bqxKvQIim8k7XrJdiXJrbF
 kVMYErmqzx5NfV6TIcha7e5ajVcYn5CoOqtk52D0y5yVAYIe4iiwocFbL5kNZw4x0vlr
 vKVjpaSRRdgArBFJn6Trnu03qDmfMYHaR6kfl6SJGRMAsh0nBfXtzpK2yMyIQfMnyumg
 gio/0qhELjo6owvx4fZknccZstMSlChNzl2gx/kc9EX8dfbuUa9Zmruqc5Jan6GVwyRz
 GdRA==
X-Gm-Message-State: APuU4Z/rGQqPGYymP/IVPWGF3T1aIffcRS9M1EFMkvtH/QfTwywBlgK0
 4ihWG+IJVn5MbyQC1iV2zDJ0P0ziuAAlKtHOQfvsur/0lTvgmCu86ebJ
X-Gm-Gg: AZFdTZef5sZKcyyKPj4ptx5NwZprsRhtTvnh7TyvKOfS+TRST2/kpIQZuy5RQBKXaDf
 EMcvN+Xft6iCJ7qRP34nnJQxa3bOoHZ4WrkCL0ntBiCOSiCqEk0hCSmnMKc7ogC4aNtsHn582Tf
 ZcDoiJBHPsmAp1YA4nxns6mc+zK8QlY+q/DWN2HnXOp+IA9WQUCDTtESObxNC5FKSkeXDhZQ8y6
 mdpLpJ9+wT0hUxA06tYVrtbfuiDk0+oESX2DLc1hCn5D4BjQzsjT7aU18rYMjtBDaUii3Ji1NNi
 Ibg6uf0qIfTdixg4Kw/qoE8TOkfM60hz+uAfNTBmk/M4d68IUa5MK9rkfBpJ7xQOzw/zPbPY/NP
 Eu8aNOTB8SSA+M53xzH/xJP6mpndfYVeF7xo7sFx3QgUY8YI9DAGKHwI+a+pz3SZclE5/mOPOnI
 AS2sA/K7R9Ipc5qQoRgEM8NmWv7cy8e2v8qdSlvm0Swp/8En4yTvWjA/KPGLawUQYsUvP/HgbmC
 QW0e5kO5/IaYhNbvE6vY6flbgfR9HqgJtGYEbAtpM4fq6j0Pt4oP1sS1rULiQ8LEsok7KJ8zMTt
 /4QoTz5oqoylS0yUT1FIuEo30dIPIWYPXTp7xiZ7J7Gt8GRJl5jNkh2rxavpBJAxUJVVz1uvCwv
 2/LyKEXv3Guliv342d62F+4rnfGlVuUo=
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id
 98e67ed59e1d1-3b41c8d5a52mr36996993a91.17.1796174276412; 
 Tue, 01 Dec 2026 17:17:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm28397262a91.11.2026.12.01.17.17.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 17:17:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 01:17:55 +0000
Subject: [PATCH v2] hw/cxl/switch-mailbox-cci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-cxl-resettable-v2-1-18362e101f79@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2hraFAyu/A/DorQDjOGVTm0wh
 H+34NrlSc49dwNGT8hwzzbwGIlpnhKoSwa2N1OHglxiULkqpVSVsOsgPDKGYJoBhdV5o0utyqp
 ASKPFY0vrGXzWP+Z380Ibjsph9MRh9p/zMcrD+xuPUkhRVLkzVrubas2jGw0NVzuPUO/7/gU7d
 Kw5vgAAAA==
X-Change-ID: 20261129-cxl-resettable-c40b4642695e
To: qemu-devel@nongnu.org
Cc: Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 Bin Meng <bmeng.cn@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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
three-phase ResettableClass interface, chaining the hold phase to the
parent class for consistency with other CXL devices.

Reviewed-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v2:
- Wrap commit message at 80 columns (Anisa Su).
- Chain parent_phases.hold via resettable_class_set_parent_phases() for
  consistency with commit ce8cae (Anisa Su).
- Link to v1: https://lore.kernel.org/qemu-devel/20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com

To: qemu-devel@nongnu.org
Cc: Jonathan Cameron <jic23@kernel.org>
Cc: Junjie Cao <junjie.cao@linux.dev>
Cc: Anisa Su <anisa.su@samsung.com>
Cc: linux-cxl@vger.kernel.org
---
 hw/cxl/switch-mailbox-cci.c | 15 ++++++++++++---
 include/hw/cxl/cxl_device.h |  5 +++++
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/hw/cxl/switch-mailbox-cci.c b/hw/cxl/switch-mailbox-cci.c
index 5ba587b..157f6f6 100644
--- a/hw/cxl/switch-mailbox-cci.c
+++ b/hw/cxl/switch-mailbox-cci.c
@@ -19,9 +19,14 @@
 
 #define CXL_SWCCI_MSIX_MBOX 3
 
-static void cswmbcci_reset(DeviceState *dev)
+static void cswmbcci_reset_hold(Object *obj, ResetType type)
 {
-    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(dev);
+    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(obj);
+    CSWMBCCIClass *ccc = CXL_SWITCH_MAILBOX_CCI_GET_CLASS(obj);
+
+    if (ccc->parent_phases.hold) {
+        ccc->parent_phases.hold(obj, type);
+    }
     cxl_device_register_init_swcci(cswmb, CXL_SWCCI_MSIX_MBOX);
 }
 
@@ -76,6 +81,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+    CSWMBCCIClass *ccc = CXL_SWITCH_MAILBOX_CCI_CLASS(oc);
 
     pc->realize = cswbcci_realize;
     pc->exit = cswmbcci_exit;
@@ -90,7 +97,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
     pc->device_id = 0xa123;
     pc->revision = 0;
     dc->desc = "CXL Switch Mailbox CCI";
-    device_class_set_legacy_reset(dc, cswmbcci_reset);
+    resettable_class_set_parent_phases(rc, NULL, cswmbcci_reset_hold, NULL,
+                                       &ccc->parent_phases);
     device_class_set_props(dc, cxl_switch_cci_props);
 }
 
@@ -98,6 +106,7 @@ static const TypeInfo cswmbcci_info = {
     .name = TYPE_CXL_SWITCH_MAILBOX_CCI,
     .parent = TYPE_PCI_DEVICE,
     .class_init = cswmbcci_class_init,
+    .class_size = sizeof(CSWMBCCIClass),
     .instance_size = sizeof(CSWMBCCIDev),
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_PCIE_DEVICE },
diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
index 608d051..35a2712 100644
--- a/include/hw/cxl/cxl_device.h
+++ b/include/hw/cxl/cxl_device.h
@@ -827,6 +827,11 @@ struct CSWMBCCIDev {
     CXLCCI *cci;
 };
 
+struct CSWMBCCIClass {
+    PCIDeviceClass parent_class;
+    ResettablePhases parent_phases;
+};
+
 #define TYPE_CXL_SWITCH_MAILBOX_CCI "cxl-switch-mailbox-cci"
 OBJECT_DECLARE_TYPE(CSWMBCCIDev, CSWMBCCIClass, CXL_SWITCH_MAILBOX_CCI)
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261129-cxl-resettable-c40b4642695e

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


