Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80A1606A321
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qg92/iIh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrBH-0001L5-El; Wed, 16 Dec 2026 10:44:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xdrB5-00019o-31
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:44:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xdrB1-0001Y6-H2
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:44:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797435862;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=N/is+iQXU8Gj0ye7nhOj5TuZ5mTRqn0qWmmc6iWZ1cA=;
 b=Qg92/iIh+JS7w+IW36Ys5mH/C2v58E1mW75Se5rhC1NoDs08IQJstdVtXIrbT7uvCwOYjs
 DbQePqWhfhQbt0zBhYA0DqBi9KECrBYMN1XDqNP+g8E+dt6Ou2OeRQzgyL62sRMKsKJT36
 4Bl+yQh4LYAwMvBBL/+abnTGWQ/6Kro=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-516-DDGDvH_INgSHiEKrxnBbQg-1; Wed,
 16 Dec 2026 15:44:21 +0000
X-MC-Unique: DDGDvH_INgSHiEKrxnBbQg-1
X-Mimecast-MFC-AGG-ID: DDGDvH_INgSHiEKrxnBbQg_1797435860
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D401719560BE; Wed, 16 Dec 2026 15:44:19 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5C407195608D; Wed, 16 Dec 2026 15:44:18 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v3 46/49] hw/s390x: define an interface for declaring
 "loadparam" support
Date: Wed, 16 Dec 2026 15:42:46 +0000
Message-ID: <20261216154249.1633998-47-berrange@redhat.com>
In-Reply-To: <20261216154249.1633998-1-berrange@redhat.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

s390x firmware has support for a "loadparm" feature which is a way
to declare which kernel entry a guest should boot, when many are
identified on a bootable device.

This can be set either on the machine type, or on a bootable device.

To enable devices to identify whether a machine supports use of
"loadparm" declare a TYPE_SUPPORTS_LOAD_PARM interface that must
be implemented by a machine type.

Since the interface is essentially just acting as a boolean feature
flag, its implementation has no methods or properties. The machine
merely needs to include the interface when defining its type.

The load-param.c file is added to system_ss, not s390x_ss, since
it is to be referenced from common code that will be built even
if the s390x target is disabled at build time.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/s390x/load-parm.c         | 23 +++++++++++++++++++++++
 hw/s390x/meson.build         |  2 ++
 hw/s390x/s390-virtio-ccw.c   |  2 ++
 include/hw/s390x/load-parm.h | 12 ++++++++++++
 4 files changed, 39 insertions(+)
 create mode 100644 hw/s390x/load-parm.c
 create mode 100644 include/hw/s390x/load-parm.h

diff --git a/hw/s390x/load-parm.c b/hw/s390x/load-parm.c
new file mode 100644
index 00000000000..de11b4e760d
--- /dev/null
+++ b/hw/s390x/load-parm.c
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#include "qemu/osdep.h"
+#include "hw/s390x/load-parm.h"
+#include "hw/core/boards.h"
+
+static const TypeInfo supports_load_parm_info = {
+    .parent = TYPE_INTERFACE,
+    .name = TYPE_SUPPORTS_LOAD_PARM,
+};
+
+static void
+supports_load_parm_register_types(void)
+{
+    type_register_static(&supports_load_parm_info);
+}
+type_init(supports_load_parm_register_types);
+
+bool machine_supports_load_parm(void)
+{
+    return object_dynamic_cast(OBJECT(current_machine),
+                               TYPE_SUPPORTS_LOAD_PARM) != NULL;
+}
diff --git a/hw/s390x/meson.build b/hw/s390x/meson.build
index 6b39ad012f7..72c02dd8014 100644
--- a/hw/s390x/meson.build
+++ b/hw/s390x/meson.build
@@ -68,3 +68,5 @@ virtio_gpu_ccw_ss.add(when: ['CONFIG_VIRTIO_GPU', 'CONFIG_VIRTIO_CCW'],
                       if_true: [files('virtio-ccw-gpu.c'), pixman])
 hw_s390x_modules += {'virtio-gpu-ccw': virtio_gpu_ccw_ss}
 modules += {'hw-s390x': hw_s390x_modules}
+
+system_ss.add(files('load-parm.c'))
diff --git a/hw/s390x/s390-virtio-ccw.c b/hw/s390x/s390-virtio-ccw.c
index 3e14df4800f..42804d5d6cd 100644
--- a/hw/s390x/s390-virtio-ccw.c
+++ b/hw/s390x/s390-virtio-ccw.c
@@ -53,6 +53,7 @@
 #include "hw/s390x/virtio-ccw-md.h"
 #include "system/replay.h"
 #include "qom/object_interfaces.h"
+#include "hw/s390x/load-parm.h"
 #include CONFIG_DEVICES
 
 static Error *pv_mig_blocker;
@@ -958,6 +959,7 @@ static const TypeInfo ccw_machine_info = {
         { TYPE_NMI },
         { TYPE_HOTPLUG_HANDLER},
         { TYPE_DUMP_SKEYS_INTERFACE},
+        { TYPE_SUPPORTS_LOAD_PARM },
         { }
     },
 };
diff --git a/include/hw/s390x/load-parm.h b/include/hw/s390x/load-parm.h
new file mode 100644
index 00000000000..95ad6aa5083
--- /dev/null
+++ b/include/hw/s390x/load-parm.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#ifndef S390X_LOAD_PARM_H
+#define S390X_LOAD_PARM_H
+
+#include "qom/object.h"
+
+#define TYPE_SUPPORTS_LOAD_PARM "supports-load-parm"
+
+bool machine_supports_load_parm(void);
+
+#endif /* S390X_LOAD_PARM_H */
-- 
2.56.1


