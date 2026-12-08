Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA13606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7Uoxb0k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xasgo-0003DB-M0; Tue, 08 Dec 2026 05:44:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xasgk-0003Cg-12
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:44:50 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xasgi-0006m2-1k
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:44:49 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f04b676219so27648415ad.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 02:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796726685; x=1797331485; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5BUdb89ClvPnC7hQcGLmK9HDpwd6ez+hRRLH9ZEwDPA=;
 b=r7Uoxb0kaNWYpiHdP3tjED3LDSWugE+/BgFbnMAywHx/iV4lBgtIMua7j+X1OWjX5L
 hOvJGDcsaTiSe8ES0j0iwBCerYDyT7SHryK6Nl+rqlTtwwkK1TjfPGwSUsbsNeGxfqe9
 eKc9QTQXtsd16oUrW0DMEdiH87rvax1sW1zZqb95W5vy5V8z6U9A5NzjiP26/U5wJQ2U
 A2fNDbAnng/JfvVh4CAsGFWykuUtydfDWlLMuwIl8HwR4oxMwoMUbNDq6yqnNfZt8gYQ
 Ajb/cdRRVE+vKo9HWh0lfdS9KHDfAy3Axv7nDw2A7wqFuH/8ky3AMrcssyHagxCxcrUf
 f78Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796726685; x=1797331485;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5BUdb89ClvPnC7hQcGLmK9HDpwd6ez+hRRLH9ZEwDPA=;
 b=u4K+01n+SJlYoZ8kzoT06n3r8shR2I080TS4U/udTYg1PZZsc6ncohETL9cAnj4sVv
 166+CgNrscHxovOULepKHyczgjX/+lqqp9GZCHvYIjOTjWUT0hWE+qs/3B3CnJNPMqhl
 464UJD9DUCy64LMhHaK6bVYd4GaTuoPlzWnpOPwPAezpgJkvyzC4rl/P41LKP/VvUhYj
 OCbXCgLYa/AYS5aeZQWfCngQqXvqFoHU8M/TCgpftYXBfGneYdaXWJgtxV3sJwjO1Ox9
 046ejj+GSeFKRih+4zGfSDA0FAEiWb9ZWGApAnZfMxFAwgtU/5LHK51dyuj2E3FoBcC/
 kzIw==
X-Gm-Message-State: AB4q+uHkov8zDaNyM7X6F7NPECyxUBRHXUHCZ6fvjPz7VazqJUqBoFwg
 dFJR/eclsLB0HublMRqtHQVXl/gzulPTkmmZNYyb7yl1+hwoDV3Yd1Sr
X-Gm-Gg: AZFdTZfDH7/ow3rYdhCK1UOFw2aKFKFxsiawGU0Ha0B8gGHg1cqq4yGByAgy/zofIFH
 L6TXe80bfV5NsSV3zUZejLAjmk0WSf28koHRdqFEhy9IcAIZGE6c960hK/KgT0uRYfd8ONTEF5D
 s1d0dy1IIb4t4mkmGF71VVvwVohF+kcL6qqmi/Iki42DdHQeaqNyu0ck7zZM0HNN5MdwLwGlE7g
 EY8dbwfw3cfPCLUxZYZVVSJEU0jSzJIY1YfsOdslH335Xp+bPm7WgJjzpNE+3RNqAuTtom/bwSG
 ss/CiU9gMW06b2gNRzXLpB7fnKLKN3uSs73WXoOn44DBJcg4KLfIlapkbC1+NMhl4+miHOcos2M
 B2Pmg1ResQtTjrELzDUq+kSGamfgyLeK6A/nvWE0Q2jj8gWLrQYWww7IPoK0uzeNWo4GWv0WCMd
 /Zql/bQyHpCb0zDagu6vmX33y4z9Py3W76qU2SzCrd/TLgz0ERlB3qYmKxhQ+5mBhAhRpg5r4gS
 brjlWSGBjdBMVIjEfcYEM3s3/8iR1wvR8JybPelmZqi1bV9gJ2Xa8FU1uRZuzahOGRLHgK153gA
 7ZXsVdQ3PigiGxJNBQ0Pi976xJ3NQ3W0ZwHS7aXYl9pHfO1brTmdeYtWpIkg4fI/R+JcU5XHqG5
 3XDNWn4sKr1AQHU9AQMf9FL54xXQla4/d
X-Received: by 2002:a17:903:11c3:b0:2ed:697:884b with SMTP id
 d9443c01a7336-2f1ba12d025mr130226265ad.12.1796726685533; 
 Tue, 08 Dec 2026 02:44:45 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791a21asm66132575ad.32.2026.12.08.02.44.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:44:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 08 Dec 2026 10:44:43 +0000
Subject: [PATCH v2] system/memory: Convert MemoryRegion properties to class
 properties
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-memory-class-props-v2-1-f12d558dc98d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0K6dkzbYAOuvIdhMQ4j1FBLOkg0h
 LtbcO/yJe+/vyjh5FnUuVhU4tmLj88M9lAo6vHZMfg2s7LaOmN1CYFDTB+gAUVgTHEUcKWryaK
 rNBmVh2Piu3/v0WvzY3ndHkzTVtqM3suUK/vrbDbv78FswACeqqrUiDW17tIF9MORYlDNuq5f5
 fTd8cYAAAA=
X-Change-ID: 20261204-memory-class-props-6469c2a680c1
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Mark Cave-Ayland <mark.caveayland@nutanix.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62b.google.com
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

Instance-level property registration via object_property_add*() is
deprecated in favor of class-level registration in class_init (see
include/qom/object.h).

MemoryRegion objects are instantiated heavily across all target machines
(for example, 75 regions even on a minimal arm 'virt' board). Move the
"container", "addr", "priority", and "size" properties from
memory_region_initfn() to a new memory_region_class_init() callback so
they are registered once per class rather than per instance, avoiding
redundant per-instance ObjectProperty allocations and hash table
insertions while allowing class-level QOM introspection.

Verified with the unit test suite (111/111 including check-qom-proplist),
qtest-arm (44/44), recursive QMP qom-list across all 75 MemoryRegion
instances on arm 'virt', and live QMP qom-get queries on both root and
mapped MMIO regions.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v2:
- Drop unnecessary QEMU_BUILD_BUG_ON() on hwaddr size (Philippe Mathieu-Daudé,
  Mark Cave-Ayland)
- Link to v1: https://lore.kernel.org/qemu-devel/20261204-memory-class-props-v1-1-a58840aa9cd6@gmail.com

To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>
---
 system/memory.c | 39 ++++++++++++++++++++++-----------------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/system/memory.c b/system/memory.c
index 56c5dd6c8a..4c2c03e10c 100644
--- a/system/memory.c
+++ b/system/memory.c
@@ -1285,23 +1285,6 @@ static void memory_region_initfn(Object *obj)
     mr->destructor = memory_region_destructor_none;
     QTAILQ_INIT(&mr->subregions);
     QTAILQ_INIT(&mr->coalesced);
-
-    object_property_add_link(obj, "container",
-                             TYPE_MEMORY_REGION,
-                             (Object **)&mr->container,
-                             NULL, /* read-only: no check means no setter */
-                             0);
-
-    object_property_add_uint64_ptr(OBJECT(mr), "addr",
-                                   &mr->addr, OBJ_PROP_FLAG_READ);
-    object_property_add(OBJECT(mr), "priority", "int32", &int32_type_info,
-                        memory_region_get_priority,
-                        NULL, /* memory_region_set_priority */
-                        NULL, NULL);
-    object_property_add(OBJECT(mr), "size", "uint64", &uint64_type_info,
-                        memory_region_get_size,
-                        NULL, /* memory_region_set_size, */
-                        NULL, NULL);
 }
 
 static void iommu_memory_region_initfn(Object *obj)
@@ -3650,11 +3633,33 @@ void __attribute__((weak)) fuzz_dma_read_cb(size_t addr,
 }
 #endif
 
+static void memory_region_class_init(ObjectClass *oc, const void *data)
+{
+    object_class_property_add_link(oc, "container",
+                                   TYPE_MEMORY_REGION,
+                                   offsetof(MemoryRegion, container),
+                                   NULL, /* read-only: no setter */
+                                   0);
+
+    object_class_property_add_uint64_ptr(oc, "addr",
+                                         offsetof(MemoryRegion, addr),
+                                         OBJ_PROP_FLAG_READ);
+    object_class_property_add(oc, "priority", "int32", &int32_type_info,
+                              memory_region_get_priority,
+                              NULL, /* memory_region_set_priority */
+                              NULL, NULL);
+    object_class_property_add(oc, "size", "uint64", &uint64_type_info,
+                              memory_region_get_size,
+                              NULL, /* memory_region_set_size, */
+                              NULL, NULL);
+}
+
 static const TypeInfo memory_region_info = {
     .parent             = TYPE_OBJECT,
     .name               = TYPE_MEMORY_REGION,
     .class_size         = sizeof(MemoryRegionClass),
     .instance_size      = sizeof(MemoryRegion),
+    .class_init         = memory_region_class_init,
     .instance_init      = memory_region_initfn,
     .instance_finalize  = memory_region_finalize,
 };

---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-memory-class-props-6469c2a680c1

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


