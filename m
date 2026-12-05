Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642FD606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 07:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnP8Sm0/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZkBW-0000gt-1B; Sat, 05 Dec 2026 02:27:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBT-0000fl-T8
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:52 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBR-0004O8-5w
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:51 -0500
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so2110669a12.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 23:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796455667; x=1797060467; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=izOnYk1y69iccC6wIUXomrOAcrGpUkQ87qNhp1NIdJ0=;
 b=hnP8Sm0/7EQ+++Jt3Y6emPjJshYPIawwX80IgbDEQ8sm3SqYBMUZU5rXYzzcIlbr0l
 CVLccuoIljxFia2tP6HywTuBXxBlUVL7+mEtrXnaR7bBH2PoqE0ycuDhk5XMbbJdR5qv
 /zivjinzWkjtNtftIXEnaCAp2+RZVnz1mFwq91NRJmwBbQCDGQg4d8zfuB7RJljdVFVr
 XWRZU1tcwXgCBAR/ng23ZCKy3/vHWqm9ddNSmVxJ6itwsYHjVDBfDXlj0wtu+Z/aYtIS
 4vAfBYWytJyTfGvt5L0uCnOALlzKfvKd4I+ybg/G6EBPMYiBx3Jm7/FbC4pdrY9phtFJ
 VrRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796455667; x=1797060467;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=izOnYk1y69iccC6wIUXomrOAcrGpUkQ87qNhp1NIdJ0=;
 b=UcZFkLm2XQKq5p4jTsLwg4Su8qA9OZ9hBz1M4OjKmHhVZ5w0i/jmotqaTUv9wy0SWn
 H4nxlXZ2c0ScT/cZBXcVOGDaISf39ekjj9CaxQXQ4rXIJjG/oo9a+L/+dSoP1oac/V8o
 lEUfDlqOAy67UV6PHJFbj1zfDbwR3x361PfbqaKCGpjn4PxA3v5yBcXANH9OoGGX8V8r
 4TN7jsVLYC3LAmq5cFsYUCy3GFJwgBZtVpmitcEhSpPFNCHasX9HmoGY66NialYfGtPa
 KK/7d2hl/E1+yAzdib08DO9jNfe6qcqGUUX6MJ4l5aWJh+7ZX8rYDuV69ll7+ORSEeKs
 Po5g==
X-Gm-Message-State: AB4q+uGw6cESTrsLd3Q3NXHYwIFiFH3T21ZE6Ht9bJQAKtvI/1hLUu39
 tPD+RyqREnRwdUGmvpv6bfCsFxYCHsLqaJlH+sjU2pYDPrkYAw0880rEIr0VDyfzZco=
X-Gm-Gg: AZFdTZdUeVNzWnDl0Y3SBa+iJR15i78BamrvnnbS7jBcc7bHePEmQmLwbSkmR4ufYHh
 +sgXSc8VEyEChUz4JX3lOXCnQIKgCsN5cjDUKSVgraz/fyEokLMxFf3BqLpbp6mkPNEO5/I4oO0
 skr/clNvpeuNnQB4WJnsLpUsQW3uMfGSvff8d5od3CTMEPwUHkCsZTQ0qLUfDC+mpiCaykZXRiW
 FMQAeZeFOtXa/drWUjbmRdZwcJ/j2riUWm39w9AKMCeYw36UGdMp6sws8B+K5gJ8MvjH7uLFfsi
 RB4qcimWiH3/9x2HKVLeIq3DIZnfAq+0+Xd7LSC6XcessuTGVDAOJ4BUXlC3JsSE6eHd3emIPgP
 1Cj57zmpAvbI2Mgc0cnP3KequkSugFG/ThxDzHUH1ScSXenDWLepv2q96cHqhi8CEM936xgTs+e
 SIDQx2lNwKpIoNwRBpzhgU3q0AiHvHq4HflGIYna8KQUxGgdZKZHUJTo9c+Sc2zUdoF8TI9ogoz
 zVhcpCaSmdyDGf5Ofc2QptMfaQawhqxRsdYw79kdqAZuYxFwNkOsQhXrBGj7bXOb1dYgpMYv1wv
 diOfCBMotDaaKnnZv8JjQOZKAWRCx/wID97OxlTg/dbkm2pKxT6A6k7p6w7D88A38GEH/kRtv8k
 ZicaXwbaK+TQ75ASvwJ90dqv3vojmV8NDu4SyyXt0
X-Received: by 2002:a05:6402:11cd:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6bcc2257733mr1899419a12.40.1796455667336; 
 Fri, 04 Dec 2026 23:27:47 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbfe0f76sm1590857a12.18.2026.12.04.23.27.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 23:27:46 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 Markus Armbruster <armbru@redhat.com>, Michael Roth <michael.roth@amd.com>,
 Kostiantyn Kostiuk <kkostiuk@redhat.com>, Eric Blake <eblake@redhat.com>
Subject: [PATCH v2 2/5] qga: implement 'guest-get-cpustats' for FreeBSD
Date: Sat,  5 Dec 2026 08:26:33 +0100
Message-ID: <20261205072637.90459-3-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261205072637.90459-1-bogorodskiy@gmail.com>
References: <20261205072637.90459-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ed1-x52a.google.com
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

Currently, 'guest-get-cpustats' is implemented for Linux and uses
a Linux-specific GuestLinuxCpuStats. Introduce a BSD specific
type 'GuestBsdCpuStats'. Current implementation adds FreeBSD support,
but it's expected that the type could be shared for other BSD
implementations.

This implementation is built on top of the "kern.cp_times" sysctl.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 qga/commands-bsd.c   | 62 ++++++++++++++++++++++++++++++++++++++++++++
 qga/qapi-schema.json | 46 +++++++++++++++++++++++++++-----
 2 files changed, 102 insertions(+), 6 deletions(-)

diff --git a/qga/commands-bsd.c b/qga/commands-bsd.c
index 99657b6796..0f97427d8b 100644
--- a/qga/commands-bsd.c
+++ b/qga/commands-bsd.c
@@ -558,4 +558,66 @@ GuestLogicalProcessorList *qmp_guest_get_vcpus(Error **errp)
     return head;
 }
 
+GuestCpuStatsList *qmp_guest_get_cpustats(Error **errp)
+{
+    GuestCpuStatsList *head = NULL, **tail = &head;
+    int maxcpu;
+    int maxid;
+    g_autofree long *times = NULL;
+    size_t size;
+    int i, j, empty;
+    struct clockinfo clockrate;
+    int hz;
+
+    size = sizeof(clockrate);
+    if (sysctlbyname("kern.clockrate", &clockrate, &size, NULL, 0) == -1) {
+        error_setg_errno(errp, errno, "sysctlbyname(kern.clockrate)");
+        return NULL;
+    }
+    hz = clockrate.stathz ? clockrate.stathz : clockrate.hz;
+
+    size = sizeof(maxcpu);
+    if (sysctlbyname("kern.smp.maxcpus", &maxcpu, &size, NULL, 0) == -1) {
+        error_setg_errno(errp, errno, "sysctlbyname(kern.smp.maxcpus)");
+        return NULL;
+    }
+    times = g_new0(long, maxcpu * CPUSTATES);
+    size = sizeof(long) * maxcpu * CPUSTATES;
+    if (sysctlbyname("kern.cp_times", times, &size, NULL, 0) == -1) {
+        error_setg_errno(errp, errno, "sysctlbyname(kern.cp_times)");
+        return NULL;
+    }
+
+    maxid = MIN(size / CPUSTATES / sizeof(long) - 1, CPU_SETSIZE - 1);
+    for (i = 0; i <= maxid; i++) {
+        GuestCpuStats *cpustat = NULL;
+        GuestBsdCpuStats *bsdcpustat;
+
+        empty = 1;
+        for (j = 0; empty && j < CPUSTATES; j++) {
+            if (times[i * CPUSTATES + j] != 0) {
+                empty = 0;
+            }
+        }
+        if (empty) {
+            continue;
+        }
+
+        cpustat = g_new0(GuestCpuStats, 1);
+        cpustat->type = GUEST_CPU_STATS_TYPE_BSD;
+
+        bsdcpustat = &cpustat->u.bsd;
+        bsdcpustat->cpu = i;
+#define TO_MS(X) ((uint64_t)(unsigned long)(X) * 1000 / hz)
+        bsdcpustat->user = TO_MS(times[i * CPUSTATES + CP_USER]);
+        bsdcpustat->nice = TO_MS(times[i * CPUSTATES + CP_NICE]);
+        bsdcpustat->system = TO_MS(times[i * CPUSTATES + CP_SYS]);
+        bsdcpustat->idle = TO_MS(times[i * CPUSTATES + CP_IDLE]);
+        bsdcpustat->irq = TO_MS(times[i * CPUSTATES + CP_INTR]);
+#undef TO_MS
+
+        QAPI_LIST_APPEND(tail, cpustat);
+    }
+    return head;
+}
 #endif /* __FreeBSD__ */
diff --git a/qga/qapi-schema.json b/qga/qapi-schema.json
index 4a56549095..7c243d26df 100644
--- a/qga/qapi-schema.json
+++ b/qga/qapi-schema.json
@@ -1700,12 +1700,14 @@
 #     Guest operating systems supporting CPU statistics
 #
 # @linux: Linux
+# @bsd: FreeBSD (Since 12.0)
 #
 # Since: 7.1
 ##
 { 'enum': 'GuestCpuStatsType',
-  'data': [ 'linux' ],
-  'if': 'CONFIG_LINUX' }
+  'data': [ 'linux', 'bsd' ],
+  'if': { 'any': ['CONFIG_LINUX', 'CONFIG_FREEBSD'] }
+}
 
 ##
 # @GuestLinuxCpuStats:
@@ -1751,6 +1753,34 @@
            },
   'if': 'CONFIG_LINUX' }
 
+##
+# @GuestBsdCpuStats:
+#     CPU statistics of BSD
+#
+# @cpu: CPU index in guest OS
+#
+# @user: Time spent in user mode
+#
+# @nice: Time spent in user mode with low priority (nice)
+#
+# @system: Time spent in system mode
+#
+# @idle: Time spent in the idle task
+#
+# @irq: Time servicing interrupts
+#
+# Since: 12.0
+##
+{ 'struct': 'GuestBsdCpuStats',
+  'data': {'cpu': 'int',
+           'user': 'uint64',
+           'nice': 'uint64',
+           'system': 'uint64',
+           'idle': 'uint64',
+           'irq': 'uint64'
+           },
+  'if': 'CONFIG_FREEBSD' }
+
 ##
 # @GuestCpuStats:
 #     Get statistics of each CPU in millisecond.
@@ -1762,8 +1792,12 @@
 { 'union': 'GuestCpuStats',
   'base': { 'type': 'GuestCpuStatsType' },
   'discriminator': 'type',
-  'data': { 'linux': 'GuestLinuxCpuStats' },
-  'if': 'CONFIG_LINUX' }
+  'data': {
+      'linux': { 'type': 'GuestLinuxCpuStats', 'if': 'CONFIG_LINUX'},
+      'bsd': { 'type': 'GuestBsdCpuStats', 'if': 'CONFIG_FREEBSD' }
+  },
+  'if': { 'any': ['CONFIG_LINUX', 'CONFIG_FREEBSD'] }
+}
 
 ##
 # @guest-get-cpustats:
@@ -1771,11 +1805,11 @@
 #
 # Returns: List of CPU stats of guest.
 #
-# Since: 7.1
+# Since: 7.1 (Linux only); 12.0 (FreeBSD)
 ##
 { 'command': 'guest-get-cpustats',
   'returns': ['GuestCpuStats'],
-  'if': 'CONFIG_LINUX'
+  'if': { 'any': ['CONFIG_LINUX', 'CONFIG_FREEBSD'] }
 }
 
 ##
-- 
2.56.0


