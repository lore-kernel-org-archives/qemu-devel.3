Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BF5606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 07:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1ZeIkS/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZkBV-0000go-K6; Sat, 05 Dec 2026 02:27:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBU-0000fo-4t
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:52 -0500
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBR-0004SG-S7
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:51 -0500
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6b8815693e2so1876915a12.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 23:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796455668; x=1797060468; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mUebhMO2TtkvW9u1sjs9jM7x+iZ672+aPn40+YLQKcg=;
 b=A1ZeIkS/AGdTJ+fMelexMoLo3S3yoJ94QWmh/Uhn0kcrSooPukLiwvVbT0fi/v0L1I
 Ujbi5yBVc8fjx+o/to0ZBONOosFwCCIn6TjRP4B3PT6UWpd6UaujR5ah/ZRJEd82uRdV
 pK3EdO0gVKxfRoQePE1a4EqcqIt0QXmrif8p7w9/KDJGyTNbri9hoFi1NNtMSKqtLheS
 jw4wLATcMiR1kSw9cfMzc+Pou5mBundguOVL12WNweH2lgdV2Nntxa91fvpFxdia7ytD
 CqLtJQSavK1rojtjSC+7VgFtKM99jZUI2mdUZdYnzg2yiy9B/Yd+1OozWutmfNDkH66N
 bA6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796455668; x=1797060468;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mUebhMO2TtkvW9u1sjs9jM7x+iZ672+aPn40+YLQKcg=;
 b=I2hxzplOHjhC1HCDlkVVkVGE3juLUChN7wxvHyRN0fOjaFLYpnFZVvWHS6WW6a5ale
 WaSjTXpOT3J8Ke9Oe10JP5WQYXuWOb/gNfISQIjoPt6SbvxwejHHaq2VLSjk06o5Ye/o
 JpMsJoNUj4hNk4f5Mi+ejdvFYWhGuorjYbedGZx4TZXUXzNYeP5bsgxgXHyyA0ipjkM7
 x+SXRsbtxp9+/1+6xoKLgJ3ZohAQpj6+8olm07QQ515TQUA3imrhe2fqjddPnaqWck6T
 nZOq3LMP4HPGCHrtTuskMqlSytHRgWcYHvzLyHnARJ4VeiCwq7JoUs9r0jnPyEMD+tNR
 sl9w==
X-Gm-Message-State: AB4q+uGZo1CcmwDvgMHaOUbmFJnHEtM2OTQwLplbdtRfqfePw6//4wRs
 vjeEMF5Tm7v/4J3fYabIeEeW6b9/xNzDuVZxC7L9yf1MIeG4WOg9VdOYDFv21tvb10A=
X-Gm-Gg: AZFdTZcNLQRUeIRIawlbG35MEItpK6rpUkox+9Metsuglz00oj0Tez1InwsziY4EFzU
 bilRnT/SQ2QRyb1az1ZRtiZ3J6U5eQWWs0fdtZT+5OiKy8GVuka45bA5G84HHHXdRnJAaH2N7/1
 R9w1ZPkxwwZFHVSUsoA5AXZJH1OXYe5yjSvcwnknYPQdawTzgNEunZI8+gyjKXki/n1taPww189
 vN8UHOV3GkqIbpvwsr992MAc2a4gNtSRLsrUgVvpjg2hPxMiwuLUGvpK1Y3CfqeUhRcjWbH8Bjl
 b09MIFLXpTi90xlKw8gE3HOeuGYolwgqHSiwdLGSAIzjdhR+XQvwDtxw9xwookEQ7vsRHzCHxxF
 zq6IeHwLjdCf46y8FTZX9W3Jfv3zrSBbqZdOgjZUzHJYR2Vka9r0NJ8Ldyqocg5YH4dfmxkC40w
 MQ7NJfFUO+IOR/FO6O0uMUZPo3FruSL+oTqx9M4lR91GLgfESpLy9Ms6QCzUb2a4VeNXDlbKu1X
 11dKVWM2MPvxz+uOTyw5ieFa2dwQ5ogt32w58kxL+VJmkonldIY2a9pwcwxELUYSv3vnjyGkuer
 kGk+SQY4AnWGBhlP78tAZasx3NEjwKqOZqjDy04m+xLN08MghL/gTtp5lVwGt2HDuwVLI/XUX5o
 gaELt0q5yDMZJ/8vttbju3LR+xETQJZc1jvQrQ2g=
X-Received: by 2002:a05:6402:249e:b0:6b8:791e:5d4d with SMTP id
 4fb4d7f45d1cf-6bcc0c6220bmr2537484a12.27.1796455668206; 
 Fri, 04 Dec 2026 23:27:48 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbfe0f76sm1590857a12.18.2026.12.04.23.27.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 23:27:47 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 Markus Armbruster <armbru@redhat.com>, Michael Roth <michael.roth@amd.com>,
 Kostiantyn Kostiuk <kkostiuk@redhat.com>, Eric Blake <eblake@redhat.com>
Subject: [PATCH v2 3/5] qga: implement 'guest-get-disks' for FreeBSD
Date: Sat,  5 Dec 2026 08:26:34 +0100
Message-ID: <20261205072637.90459-4-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261205072637.90459-1-bogorodskiy@gmail.com>
References: <20261205072637.90459-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ed1-x535.google.com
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

The implementation uses the "kern.geom.conftxt" sysctl.
It resides under the "#ifdef __FreeBSD__" block as
other BSDs do not have GEOM.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 qga/commands-bsd.c   | 77 ++++++++++++++++++++++++++++++++++++++++++++
 qga/qapi-schema.json | 15 +++++----
 2 files changed, 85 insertions(+), 7 deletions(-)

diff --git a/qga/commands-bsd.c b/qga/commands-bsd.c
index 0f97427d8b..f8b4ffd175 100644
--- a/qga/commands-bsd.c
+++ b/qga/commands-bsd.c
@@ -13,6 +13,7 @@
 #include "qemu/osdep.h"
 #include "qga-qapi-commands.h"
 #include "qapi/error.h"
+#include "qemu/cutils.h"
 #include "qemu/queue.h"
 #include "block/block-common.h"
 #include "commands-common.h"
@@ -620,4 +621,80 @@ GuestCpuStatsList *qmp_guest_get_cpustats(Error **errp)
     }
     return head;
 }
+
+GuestDiskInfoList *qmp_guest_get_disks(Error **errp)
+{
+    GuestDiskInfoList *ret = NULL;
+    GuestDiskInfo *disk;
+    g_autofree char *buf = NULL;
+    g_auto(GStrv) lines = NULL;
+    g_autoptr(GHashTable) providers = NULL;
+    size_t len;
+    int i;
+
+    if (sysctlbyname("kern.geom.conftxt", NULL, &len, NULL, 0) == -1) {
+        error_setg_errno(errp, errno, "sysctlbyname(kern.geom.conftxt)");
+        return NULL;
+    }
+
+    buf = g_malloc0(len);
+
+    if (sysctlbyname("kern.geom.conftxt", buf, &len, NULL, 0) == -1) {
+        error_setg_errno(errp, errno, "sysctlbyname(kern.geom.conftxt)");
+        return NULL;
+    }
+
+    providers = g_hash_table_new_full(g_str_hash, g_str_equal, g_free, NULL);
+    lines = g_strsplit(buf, "\n", -1);
+    for (i = 0; lines[i] != NULL; ++i) {
+        g_auto(GStrv) tokens = NULL;
+        bool is_part = false;
+        uint64_t mediasize;
+
+        if (strlen(lines[i]) == 0) {
+            continue;
+        }
+
+        tokens = g_strsplit(lines[i], " ", -1);
+
+        /*
+         * kern.geom.conftxt format:
+         *
+         * 0 DISK ada0 8001563222016 512 hd 16 sc 63
+         * 1 PART ada0p1 8001563181056 512 i 1 o 20480 ty freebsd-ufs xs GPT xt <uuid>
+         */
+        if (g_strv_length(tokens) < 5) {
+            continue;
+        }
+
+        if (g_str_equal(tokens[1], "DISK")) {
+            /* nada */
+        } else if (g_str_equal(tokens[1], "PART")) {
+            is_part = true;
+        } else {
+            continue;
+        }
+
+        if (qemu_strtou64(tokens[3], NULL, 10, &mediasize) < 0 ||
+            mediasize == 0) {
+            continue;
+        }
+
+        /* Filter out duplicate providers, for example for mirrors */
+        if (g_hash_table_contains(providers, tokens[2])) {
+            continue;
+        } else {
+            g_hash_table_add(providers, g_strdup(tokens[2]));
+        }
+
+        disk = g_new0(GuestDiskInfo, 1);
+        disk->name = g_strdup_printf("/dev/%s", tokens[2]);
+        disk->partition = is_part;
+
+        QAPI_LIST_PREPEND(ret, disk);
+    }
+
+    return ret;
+}
+
 #endif /* __FreeBSD__ */
diff --git a/qga/qapi-schema.json b/qga/qapi-schema.json
index 7c243d26df..fe5b0ddc1d 100644
--- a/qga/qapi-schema.json
+++ b/qga/qapi-schema.json
@@ -947,7 +947,7 @@
            'media-errors-hi': 'uint64',
            'number-of-error-log-entries-lo': 'uint64',
            'number-of-error-log-entries-hi': 'uint64' },
-  'if': { 'any': [ 'CONFIG_WIN32', 'CONFIG_LIBUDEV' ] } }
+  'if': { 'any': [ 'CONFIG_WIN32', 'CONFIG_LIBUDEV', 'CONFIG_FREEBSD' ] } }
 
 ##
 # @GuestDiskSmart:
@@ -961,12 +961,12 @@
   'base': { 'type': 'GuestDiskBusType' },
   'discriminator': 'type',
   'data': { 'nvme': 'GuestNVMeSmart' },
-  'if': { 'any': [ 'CONFIG_WIN32', 'CONFIG_LIBUDEV' ] } }
+  'if': { 'any': [ 'CONFIG_WIN32', 'CONFIG_LIBUDEV', 'CONFIG_FREEBSD' ] } }
 
 ##
 # @GuestDiskInfo:
 #
-# @name: device node (Linux) or device UNC (Windows)
+# @name: device node (Linux, FreeBSD) or device UNC (Windows)
 #
 # @partition: whether this is a partition or disk
 #
@@ -987,7 +987,7 @@
   'data': {'name': 'str', 'partition': 'bool', '*dependencies': ['str'],
            '*address': 'GuestDiskAddress', '*alias': 'str',
            '*smart': 'GuestDiskSmart'},
-  'if': { 'any': [ 'CONFIG_WIN32', 'CONFIG_LIBUDEV' ] } }
+  'if': { 'any': [ 'CONFIG_WIN32', 'CONFIG_LIBUDEV', 'CONFIG_FREEBSD' ] } }
 
 ##
 # @guest-get-disks:
@@ -995,13 +995,14 @@
 # Returns: The list of disks in the guest.  For Windows these are only
 #     the physical disks.  On Linux these are all root block devices
 #     of non-zero size including e.g. removable devices, loop devices,
-#     NBD, etc.
+#     NBD, etc.  On FreeBSD these are nonzero-size GEOM DISK and PART
+#     providers.
 #
-# Since: 5.2
+# Since: 5.2 (Linux, Windows); 12.0 (FreeBSD)
 ##
 { 'command': 'guest-get-disks',
   'returns': ['GuestDiskInfo'],
-  'if': { 'any': [ 'CONFIG_WIN32', 'CONFIG_LIBUDEV' ] } }
+  'if': { 'any': [ 'CONFIG_WIN32', 'CONFIG_LIBUDEV', 'CONFIG_FREEBSD' ] } }
 
 ##
 # @GuestFilesystemInfo:
-- 
2.56.0


