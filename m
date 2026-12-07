Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42D9606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xpdmsq4m;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aQ8u2488
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDV-0001yp-M9; Mon, 07 Dec 2026 14:17:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeDC-0001YA-PX
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD9-0007C4-Tp
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671039;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=g1ZJp6Eh1KuVsxxqa13t+pdVhnWOgkCi79Rl0Xzqv6I=;
 b=Xpdmsq4mmZm+F8GBCcX1lx5kdzE+GHMT1Uv4sS1RmugCdden/BDvkypbPQdttWTcIy/68C
 RUGrPJX+Skrm6TKWCRwWfHu0Geu6LBYZ5fDDPgOHm9ikkb1DhaCzIzahrpWPGzW1I99sKb
 42AngzytGdJH6bGeBNpQETEv8YcJGQs=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-352-5Wo1oK2QOFi1UYsF3YYL8A-1; Mon, 7 Dec 2026 19:17:17 +0000
X-MC-Unique: 5Wo1oK2QOFi1UYsF3YYL8A-1
X-Mimecast-MFC-AGG-ID: 5Wo1oK2QOFi1UYsF3YYL8A_1796671036
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92135a58c91so244956d6.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671036; x=1797275836; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g1ZJp6Eh1KuVsxxqa13t+pdVhnWOgkCi79Rl0Xzqv6I=;
 b=aQ8u2488h/GzR3+6V7EN4nTNEhNCAxFSM8mNytb3gIejY+04ftgjNy3w3ei1V7GnI0
 VOvHkEwrRlkh/c8ssjEbwkf7YJk7I2t5AXWqudCg8kdTNmsalOLMlcw3PJ/T3R2NvgvF
 LcahqVc1xQTLdFgjOrk//6sXAVFl7DDxwV7YMLf6E9NeDTZ/rznU3dSqRocF86+IuOFI
 a9gfcpCsnLPqcLmmOZlTMLi5MUepW19nszBnTJniWGcYQS3JFcPFY4KEJQgwvNltMw/j
 hYb8UUn/ajKoehLDka7MWRA8GSL5OCUygt6ot2OAIoJey5b6H8+Bfbh8WP0rB34i0Tf1
 tMqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671036; x=1797275836;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g1ZJp6Eh1KuVsxxqa13t+pdVhnWOgkCi79Rl0Xzqv6I=;
 b=TChOy4cHXH6BsGyCah+yFmgD9n7o4VsIIrId7X80SuWl2AylXebUs3FnDMyc9YsokA
 JsVQIMFOGK8aLVBwakFxXbILJxd2cxx9+t64agCHdNShxIqr+CKf9zXM2eNT6l41wTLw
 pOMeSxp28OE9GPSIRMHGCBSZMmKY9GppsrJg60pMQWzuK+hIlxNd9H/4p/ZA8nWajTt8
 oVRuTPO2VthoxhgE3wxt3BAUsTTYmrbOxmjbyBwM+tijJF4YYDdD2yPhcBSQTsrSItxR
 FW9DMsI1qAgo0r/tXnRfkZlF9XWqplw5cKK/XkXcQDHBUfgs1YSq9Ci55PL07bLcZQNN
 fo8A==
X-Gm-Message-State: AB4q+uGo4LwhNnBYfYPzDQdQjOVQFybIIiFKdi4QKxE+Z34jFBghBW/u
 DnjCWJrNITjcuIVOcd9J/n7TlnRqrWuT+ZujQ5cUP59P0sw2flFS3BPGnXSiQ3SQmhcPjqDadOI
 FEX7GEFJVE86icU9p8pfJl9o2KrQA+E21PSa+xiHALR+T/EGcMjyiqrgcFI3kr9+NUD9WUAhjQo
 8c6OsNoYk9emK35jSwurjI7FO/P1EFu4mGq8gwJQ==
X-Gm-Gg: AZFdTZc5Nk4g1cPEGCFduArX753BhK8bWxvhm1TGKiub6KbURP0UWSKeF/fsamYBNlu
 a23K3DbNZlXSG5pLlskpfpokmgmmzh+RAUo0nCCok5hP5WWBmikmrwg4x23RaraJV2Fh7e4x/zW
 iu0uitYFBlBnBsirfLqjOBRPxvUyjPoro7Lq10Em/kYvRohhms31rAcgHLn/s6zQGfTyP0/pRHD
 np6mL8NWgyruTipU81a0X4nnMshOoTtFey+9YpX0ULtaZI6c+r7IosHnw9L4wUpZDDLR5Sf+xNV
 q/r67B5kqOWOav3qdYj9UCT90fo1O24lMuMcOAaonB8wUY+Tc8zLjeLH34G747KDh3DiEiR/94n
 1oj/GR53gcHCdygTMmEnuJXAG1XdGe57Zc1hdpOKWLXse
X-Received: by 2002:ad4:5ece:0:b0:921:d5e3:9c29 with SMTP id
 6a1803df08f44-921e245b2b5mr171656976d6.23.1796671036208; 
 Mon, 07 Dec 2026 11:17:16 -0800 (PST)
X-Received: by 2002:ad4:5ece:0:b0:921:d5e3:9c29 with SMTP id
 6a1803df08f44-921e245b2b5mr171656316d6.23.1796671035468; 
 Mon, 07 Dec 2026 11:17:15 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e056386fsm97222496d6.12.2026.12.07.11.17.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:15 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 16/21] migration: Add "handshake" migration parameter
Date: Mon,  7 Dec 2026 14:16:39 -0500
Message-ID: <20261207191644.1521268-17-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new migration parameter "handshake", which will allow source and
destination QEMUs to talk to each other and settle the rest protocols to
be used for the migration afterwards.

Since we have ongoing work to make all capabilities to parameters, I used
a parameter directly for the feature, rather than a new capability that we
used to do.  This should hopefully make the concurrent work slightly
easier.

This patch only adds the parameter and the rule to enable it: the feature
is enabled only when (1) the user selected it (e.g. old machine types
should never enable it), and (2) the migration is socket based.  Nothing
consumes it yet.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 qapi/migration.json            |  8 ++++++++
 migration/handshake.h          | 14 ++++++++++++++
 migration/migration.h          |  8 ++++++++
 migration/options.h            |  1 +
 migration/handshake.c          | 22 ++++++++++++++++++++++
 migration/migration-hmp-cmds.c |  4 ++++
 migration/migration.c          |  2 ++
 migration/options.c            | 10 ++++++++++
 migration/socket.c             |  5 +++++
 migration/meson.build          |  1 +
 10 files changed, 75 insertions(+)
 create mode 100644 migration/handshake.h
 create mode 100644 migration/handshake.c

diff --git a/qapi/migration.json b/qapi/migration.json
index 889a9b89c2..be03161a1b 100644
--- a/qapi/migration.json
+++ b/qapi/migration.json
@@ -820,6 +820,7 @@
            'direct-io',
            { 'name': 'x-rdma-chunk-size', 'features': [ 'unstable' ] },
            'cpr-exec-command',
+           'handshake',
            { 'name': 'local', 'features': [ 'unstable' ] } ] }
 
 ##
@@ -1011,6 +1012,12 @@
 #     local migration optimizations.  This will be documented against
 #     the device backends where it applies.  (Since 11.2)
 #
+# @handshake: Enable the handshake process at setup phase.  Only
+#     used in socket based migrations and ignored otherwise.  During
+#     the handshake phase, both source and destination QEMUs will
+#     communicate and define the protocols to be used in the follow
+#     up migration procedure.  (Since 12.0)
+#
 # Features:
 #
 # @unstable: Members @local, @x-checkpoint-delay, @x-rdma-chunk-size,
@@ -1053,6 +1060,7 @@
             '*x-rdma-chunk-size': { 'type': 'uint64',
                                     'features': [ 'unstable' ] },
             '*cpr-exec-command': [ 'str' ],
+            '*handshake': 'bool',
             '*local': { 'type': 'bool',
                         'features': [ 'unstable' ] } } }
 
diff --git a/migration/handshake.h b/migration/handshake.h
new file mode 100644
index 0000000000..5cfbae71a4
--- /dev/null
+++ b/migration/handshake.h
@@ -0,0 +1,14 @@
+/*
+ * Migration handshake logic.
+ *
+ * Copyright (c) 2026 Red Hat Inc
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#ifndef MIGRATION_HANDSHAKE_H
+#define MIGRATION_HANDSHAKE_H
+
+/* Enable handshake for socket migrations (if machine supports) */
+void migration_handshake_enable(void);
+
+#endif /* MIGRATION_HANDSHAKE_H */
diff --git a/migration/migration.h b/migration/migration.h
index 2cd2d5beae..2693cba077 100644
--- a/migration/migration.h
+++ b/migration/migration.h
@@ -584,6 +584,14 @@ struct MigrationState {
      * anything as input.
      */
     bool has_block_bitmap_mapping;
+
+    /*
+     * NOTE: the @handshake parameter in migration parameters controls
+     * general enablement of the feature.  Here, @handshake_enabled is set
+     * only if finally enabled in this migration (e.g. only set on socket
+     * migrations).
+     */
+    bool handshake_enabled;
 };
 
 void migrate_set_state(MigrationStatus *state, MigrationStatus old_state,
diff --git a/migration/options.h b/migration/options.h
index c7da2d0b5b..8069b844c1 100644
--- a/migration/options.h
+++ b/migration/options.h
@@ -88,6 +88,7 @@ const char *migrate_tls_hostname(void);
 uint64_t migrate_xbzrle_cache_size(void);
 ZeroPageDetection migrate_zero_page_detection(void);
 uint64_t migrate_rdma_chunk_size(void);
+bool migrate_handshake(void);
 
 /* parameters helpers */
 
diff --git a/migration/handshake.c b/migration/handshake.c
new file mode 100644
index 0000000000..eceafe3da4
--- /dev/null
+++ b/migration/handshake.c
@@ -0,0 +1,22 @@
+/*
+ * Migration handshake logic.
+ *
+ * Copyright (c) 2026 Red Hat Inc
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+
+#include "handshake.h"
+#include "migration.h"
+
+void migration_handshake_enable(void)
+{
+    MigrationState *s = migrate_get_current();
+
+    /* Only enable if the user selected */
+    if (s->parameters.handshake) {
+        s->handshake_enabled = true;
+    }
+}
diff --git a/migration/migration-hmp-cmds.c b/migration/migration-hmp-cmds.c
index 27b38d0e5f..fccdff1791 100644
--- a/migration/migration-hmp-cmds.c
+++ b/migration/migration-hmp-cmds.c
@@ -754,6 +754,10 @@ void hmp_migrate_set_parameter(MonitorHMP *hmp, const QDict *qdict)
         p->has_x_rdma_chunk_size = true;
         visit_type_size(v, param, &p->x_rdma_chunk_size, &err);
         break;
+    case MIGRATION_PARAMETER_HANDSHAKE:
+        p->has_handshake = true;
+        visit_type_bool(v, param, &p->handshake, &err);
+        break;
     case MIGRATION_PARAMETER_CPR_EXEC_COMMAND: {
         /*
          * NOTE: g_autofree will only auto g_free() the strv array when
diff --git a/migration/migration.c b/migration/migration.c
index f87d987b86..355fe027b0 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -669,6 +669,7 @@ migration_incoming_state_setup(MigrationIncomingState *mis, Error **errp)
         return false;
     }
 
+    migrate_get_current()->handshake_enabled = false;
     migrate_set_state(&mis->state, current, MIGRATION_STATUS_SETUP);
     return true;
 }
@@ -1784,6 +1785,7 @@ int migrate_init(MigrationState *s, Error **errp)
     migration_reset_vfio_bytes_transferred();
 
     s->postcopy_package_loaded = false;
+    s->handshake_enabled = false;
 
     return 0;
 }
diff --git a/migration/options.c b/migration/options.c
index bd40394aa7..1483e51499 100644
--- a/migration/options.c
+++ b/migration/options.c
@@ -134,6 +134,8 @@ const Property migration_properties[] = {
                       DEFAULT_MIGRATE_CPU_THROTTLE_INCREMENT),
     DEFINE_PROP_BOOL("x-cpu-throttle-tailslow", MigrationState,
                       parameters.cpu_throttle_tailslow, false),
+    DEFINE_PROP_BOOL("handshake", MigrationState,
+                     parameters.handshake, false),
     DEFINE_PROP_SIZE("x-max-bandwidth", MigrationState,
                       parameters.max_bandwidth, MAX_THROTTLE),
     DEFINE_PROP_SIZE("avail-switchover-bandwidth", MigrationState,
@@ -974,6 +976,13 @@ int migrate_multifd_zlib_level(void)
     return s->parameters.multifd_zlib_level;
 }
 
+bool migrate_handshake(void)
+{
+    MigrationState *s = migrate_get_current();
+
+    return s->handshake_enabled;
+}
+
 int migrate_multifd_qatzip_level(void)
 {
     MigrationState *s = migrate_get_current();
@@ -1163,6 +1172,7 @@ static void migrate_mark_all_params_present(MigrationParameters *p)
         &p->has_x_vcpu_dirty_limit_period, &p->has_vcpu_dirty_limit,
         &p->has_mode, &p->has_zero_page_detection, &p->has_direct_io,
         &p->has_x_rdma_chunk_size, &p->has_cpr_exec_command, &p->has_local,
+        &p->has_handshake,
     };
 
     len = ARRAY_SIZE(has_fields);
diff --git a/migration/socket.c b/migration/socket.c
index 31bfa1eeeb..7ccd2edc6b 100644
--- a/migration/socket.c
+++ b/migration/socket.c
@@ -30,6 +30,7 @@
 #include "options.h"
 #include "qapi/clone-visitor.h"
 #include "qapi/qapi-visit-sockets.h"
+#include "handshake.h"
 
 struct SocketOutgoingArgs {
     SocketAddress *saddr;
@@ -87,6 +88,8 @@ void socket_connect_outgoing(MigrationState *s, SocketAddress *saddr,
     struct SocketConnectData *data = g_new0(struct SocketConnectData, 1);
     SocketAddress *addr = QAPI_CLONE(SocketAddress, saddr);
 
+    migration_handshake_enable();
+
     data->s = s;
 
     /* in case previous migration leaked it */
@@ -163,6 +166,8 @@ void socket_connect_incoming(SocketAddress *saddr, Error **errp)
     size_t i;
     int num = socket_get_max_channels();
 
+    migration_handshake_enable();
+
     qio_net_listener_set_name(listener, "migration-socket-listener");
 
     if (qio_net_listener_open_sync(listener, saddr, num, errp) < 0) {
diff --git a/migration/meson.build b/migration/meson.build
index 4ab9d99cea..6c0cc61d29 100644
--- a/migration/meson.build
+++ b/migration/meson.build
@@ -23,6 +23,7 @@ system_ss.add(files(
   'fd.c',
   'file.c',
   'global_state.c',
+  'handshake.c',
   'migration.c',
   'multifd.c',
   'multifd-device-state.c',
-- 
2.56.0


