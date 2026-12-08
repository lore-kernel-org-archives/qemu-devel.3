Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD09606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mi1F5z29
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xavAz-0004KO-9d; Tue, 08 Dec 2026 08:24:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xavAx-0004JR-BD
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:24:11 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xavAu-0003mR-6a
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:24:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796736248;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9PdK4WuJhptZt3wbIpxec4lHK9jTAY/+E7SStWMkOo4=;
 b=Mi1F5z29rBJfZy0gDms8UDGwg4Ou6C9eCevc1BW6qGRG8G46yLi+I4OIIuMtyFoeG0PUXV
 KsTv8lH1KQRGqf+mtcHfQNLfriDASvcb6arrXaBoRQUD6slhg7ZcbckLfIOSjOmVKR+HQa
 nsyIjFbqTNEdkr3fP/KAkRO9BF9YJaM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-331-MyBICMQ5M2OSSKVbX-6Tpw-1; Tue,
 8 Dec 2026 13:24:03 +0000
X-MC-Unique: MyBICMQ5M2OSSKVbX-6Tpw-1
X-Mimecast-MFC-AGG-ID: MyBICMQ5M2OSSKVbX-6Tpw_1796736242
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 289F5189D557; Tue,  8 Dec 2026 13:24:02 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.3])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B4CA42F5; Tue,  8 Dec 2026 13:24:01 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 4E3F021E6882; Tue, 08 Dec 2026 14:23:59 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: michael.roth@amd.com, berrange@redhat.com, vsementsov@virtuozzo.com,
 philmd@oss.qualcomm.com, pbonzini@redhat.com
Subject: [PATCH 3/4] qapi/meson: Be truthful to Meson about generated QAPI
 files
Date: Tue,  8 Dec 2026 14:23:58 +0100
Message-ID: <20261208132359.2886495-4-armbru@redhat.com>
In-Reply-To: <20261208132359.2886495-1-armbru@redhat.com>
References: <20261208132359.2886495-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"make clean" leaves behind generated files in qapi/ when building
system or tools is disabled.  How come?  To avoid compiling these
files needlessly, we made their addition to qapi_outputs depend on
have_system or have_tools.  That's wrong; the QAPI generator emits
them unconditionally.  Revert the conditions.

Adding such files conditionally to util_ss would work.  Left for
another day.

Fixes: 9b45a025edbb ("qapi/meson: Restrict qdev code to system-mode emulation")
Fixes: 7fdb383d04de ("qapi/meson: Restrict system-mode specific modules")
Fixes: c2651c0eaa19 ("qapi/meson: Restrict UI module to system emulation and tools")
Fixes: a0e61807a349 ("qapi: Remove QMP events and commands from user-mode builds")
Signed-off-by: Markus Armbruster <armbru@redhat.com>
---
 qapi/meson.build | 50 ++++++++++++++++++------------------------------
 1 file changed, 19 insertions(+), 31 deletions(-)

diff --git a/qapi/meson.build b/qapi/meson.build
index fbaa39ad32e..342f2155652 100644
--- a/qapi/meson.build
+++ b/qapi/meson.build
@@ -22,6 +22,10 @@ if have_system or have_tools or have_ga
 endif
 
 qapi_all_modules = [
+  'accelerator',
+  'acpi',
+  'acpi-hest',
+  'audio',
   'authz',
   'block',
   'block-core',
@@ -31,51 +35,39 @@ qapi_all_modules = [
   'compat',
   'control',
   'crypto',
+  'cryptodev',
   'cxl',
   'dump',
   'ebpf',
   'error',
   'introspect',
   'job',
-  'machine-common',
   'machine',
+  'machine-common',
   'machine-s390x',
   'migration',
   'misc',
+  'misc-arm',
+  'misc-i386',
   'net',
+  'pci',
   'pragma',
+  'qdev',
   'qom',
   'replay',
+  'rocker',
   'run-state',
   'sockets',
   'stats',
+  'tpm',
   'trace',
   'transaction',
+  'uefi',
+  'ui',
   'vfio',
   'virtio',
   'yank',
 ]
-if have_system
-  qapi_all_modules += [
-    'accelerator',
-    'acpi',
-    'acpi-hest',
-    'audio',
-    'cryptodev',
-    'qdev',
-    'pci',
-    'rocker',
-    'misc-arm',
-    'misc-i386',
-    'tpm',
-    'uefi',
-  ]
-endif
-if have_system or have_tools
-  qapi_all_modules += [
-    'ui',
-  ]
-endif
 
 qapi_nonmodule_outputs = [
   'qapi-features.c', 'qapi-features.h',
@@ -106,16 +98,12 @@ foreach module : qapi_all_modules
     'qapi-types-@0@.h'.format(module),
     'qapi-visit-@0@.c'.format(module),
     'qapi-visit-@0@.h'.format(module),
+    'qapi-events-@0@.c'.format(module),
+    'qapi-events-@0@.h'.format(module),
+    'qapi-commands-@0@.c'.format(module),
+    'qapi-commands-@0@.h'.format(module),
+    'qapi-commands-@0@.trace-events'.format(module),
   ]
-  if have_system or have_tools
-    qapi_module_outputs += [
-      'qapi-events-@0@.c'.format(module),
-      'qapi-events-@0@.h'.format(module),
-      'qapi-commands-@0@.c'.format(module),
-      'qapi-commands-@0@.h'.format(module),
-      'qapi-commands-@0@.trace-events'.format(module),
-    ]
-  endif
   qapi_outputs += qapi_module_outputs
 endforeach
 
-- 
2.55.0


