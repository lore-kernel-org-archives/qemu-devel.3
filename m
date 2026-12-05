Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E6E606A330
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 07:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e4CiBDIO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZkBU-0000gH-O1; Sat, 05 Dec 2026 02:27:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBS-0000fF-Gb
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:50 -0500
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBQ-0004KU-Q9
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:50 -0500
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6b87408c797so2235160a12.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 23:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796455667; x=1797060467; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4VPL8xnNU56oCwjqG5Tbjs3wkqb1Qe3ei6+REVCgC0Y=;
 b=e4CiBDIOJmdzO5BUBFZnN/rD3AcfRdWbgLjLY4AdhzkmpwcnaQApnAApZHJAF7it5h
 ykET/HlBJraYS5YNHhtFwevFQcQF4PBES/FSMEqC9Rl9o+jdmwSSXr9t3tvgg24uSzYk
 ah2tCrnCQPAY47Z06sx2/adt1T+QjaNfh+bc2R6G0iShCfksuo/hoe65KBHAjGUqsuYl
 kTH8SN2UFqVObaFxJNmUPTZBolAfxiGUVlDmFej1gQjHcIGoUVWdPFW/OnwY+cHpvotN
 iPTA98a7NR+rBt8Lj3mR39zdcLUBJlU66mOFAIUO+PQGMUVkgvCMSEe/q6GXOBKX3WH1
 UFxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796455667; x=1797060467;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4VPL8xnNU56oCwjqG5Tbjs3wkqb1Qe3ei6+REVCgC0Y=;
 b=T29lNPEM9af+fAx5+6N6/aCwMWDyC/ecTZNhD6HZ6dIwih98gRBtWZEoKwrPdM+Gx2
 qz6e78lsHLensT2oc4SDG8qJwVw7a1VMwm3eEHSXZCoQ83gLHdyp6O7lQTRtGOKUcDkW
 wWvRoDOiodkcoqGLK97s76nTW2h/mqzkgn5ikoIdPCzMhIVcLgL/PlI0J6kQ+fKeTj9T
 b/53tXMRl1+WN8bqdmFSInEVb58P9E6kVkWl7Oj4kjaJNzAkRLXsjJZq9+VmUipbh9/H
 2NEn/N7nV6JARucHdWSzqUMilGkPvrW52V47J1s0kBjgV4n15TvH8+stZHoGlXY4ggU2
 ecnA==
X-Gm-Message-State: AB4q+uFltqZU4TYdlasJopHRKGIZnZJ4XN7mqc6fiImrI/5AYrj8LnCR
 +94NC//mu0Npx4IFmYZRH2B89AiaQMFffjO1ZOi42jUYVtiCogG9cf7kyZtag1nx2YM=
X-Gm-Gg: AZFdTZd1/4svFE/NYQN1aF2RsXQ7fdduBffvUDl3kaI3UiwS+hB+OL6m1i9+ib9Cc+2
 1H/zPdRbaATEKf+8ZPQKmhp6euG/lg/cM9cpdsrnrc1BDt1CqG5H140HyIU5aAfBZpNe5OZq9l+
 DAD1VxfxqLILw3nBEe3kla/nS8f2rUm59/7bbJssnACVTFnSNJMDEptgLGbrtoh/pV/CUYPT6AX
 fn3cR22/+JY4SWkgpyFKmPjnscVTOjTnsGNHSxpaInR1f7u7cCHHEqexlnT7JV71sr7FpA3qSh4
 dbkQdwt91EpjP5NIWlQlzwe6L/fxWZ4hUsXIJ5Ih8L40e/qAiWQrmlSFdGb+47irlbcbZp6WGuK
 wCW86DppazUlSS326GeQy1n8aCjkurrtVHfdOsw8UGmYXI/j4ObPQjpPxe/kIS/XelNsuKR/Dqw
 n+fHBvx3XslgR57pbeIePReTA5nDy7GO+XvSWOfgbqytOZW2M/hqF65pUTxoeOLX7kg9ibE7Jvc
 tiCHdwq9FUmsbXyEv+Uq9/KqzNi/gSEoAfrjvhJiUi79QtCXjtKzNrwBOQCIO5Q1izFy/Mh0xDm
 vQ5CM8cLI+AsXfBI+BWIvDKqrYWchnzR8BF/AJHbjCfnk1xZjh61wG0X4cL06U3AXE2TN5AEws3
 qodbQHFX/jpLhsZk513hd7r8jJXpYF187NPDtix8=
X-Received: by 2002:a05:6402:274a:b0:6bb:82a:eb8 with SMTP id
 4fb4d7f45d1cf-6bcc1c15935mr2559777a12.8.1796455666626; 
 Fri, 04 Dec 2026 23:27:46 -0800 (PST)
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
Subject: [PATCH v2 1/5] qga: implement 'guest-get-vcpus' for FreeBSD
Date: Sat,  5 Dec 2026 08:26:32 +0100
Message-ID: <20261205072637.90459-2-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261205072637.90459-1-bogorodskiy@gmail.com>
References: <20261205072637.90459-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ed1-x534.google.com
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

Use cpuset_getaffinity() to get vCPUs. This function is specific
to FreeBSD, and other BSDs use other mechanisms, so just
put that under #ifdef __FreeBSD__.

FreeBSD does not support offline CPUs, so reported vCPUs
are always online.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
Acked-by: Markus Armbruster <armbru@redhat.com>
---
 qga/commands-bsd.c    | 32 ++++++++++++++++++++++++++++++++
 qga/qapi-schema.json  |  6 +++---
 tests/unit/test-qga.c |  4 ++++
 3 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/qga/commands-bsd.c b/qga/commands-bsd.c
index 830ad08ac0..99657b6796 100644
--- a/qga/commands-bsd.c
+++ b/qga/commands-bsd.c
@@ -23,6 +23,7 @@
 #include <net/if_dl.h>
 #include <sys/statvfs.h>
 #if defined(__FreeBSD__)
+#include <sys/cpuset.h>
 #include <sys/sysctl.h>
 #include <net/route.h>
 #include <net/if.h>
@@ -526,4 +527,35 @@ GuestNetworkRouteList *qmp_guest_network_get_route(Error **errp)
 
     return head;
 }
+
+GuestLogicalProcessorList *qmp_guest_get_vcpus(Error **errp)
+{
+    cpuset_t mask;
+    GuestLogicalProcessorList *head, **tail;
+    int bit;
+
+    head = NULL;
+    tail = &head;
+
+    if (cpuset_getaffinity(CPU_LEVEL_WHICH, CPU_WHICH_CPUSET, 0,
+                           sizeof(mask), &mask) != 0) {
+        error_setg_errno(errp, errno, "getaffinity");
+        return NULL;
+    }
+
+    for (bit = 0; bit < CPU_SETSIZE; bit++) {
+        if (CPU_ISSET(bit, &mask)) {
+            GuestLogicalProcessor *vcpu;
+            vcpu = g_new0(GuestLogicalProcessor, 1);
+            vcpu->logical_id = bit;
+            vcpu->online = true;
+            vcpu->has_can_offline = true;
+            vcpu->can_offline = false;
+            QAPI_LIST_APPEND(tail, vcpu);
+        }
+    }
+
+    return head;
+}
+
 #endif /* __FreeBSD__ */
diff --git a/qga/qapi-schema.json b/qga/qapi-schema.json
index de42dfe77d..4a56549095 100644
--- a/qga/qapi-schema.json
+++ b/qga/qapi-schema.json
@@ -735,7 +735,7 @@
   'data': {'logical-id': 'int',
            'online': 'bool',
            '*can-offline': 'bool'},
-  'if': { 'any': ['CONFIG_LINUX', 'CONFIG_WIN32'] } }
+  'if': { 'any': ['CONFIG_LINUX', 'CONFIG_WIN32', 'CONFIG_FREEBSD'] } }
 
 ##
 # @guest-get-vcpus:
@@ -744,11 +744,11 @@
 # Returns: The list of all VCPUs the guest knows about.  Each VCPU is
 #     put on the list exactly once, but their order is unspecified.
 #
-# Since: 1.5
+# Since: 1.5 (Linux only); 2.6 (Windows); 12.0 (FreeBSD)
 ##
 { 'command': 'guest-get-vcpus',
   'returns': ['GuestLogicalProcessor'],
-  'if': { 'any': ['CONFIG_LINUX', 'CONFIG_WIN32'] } }
+  'if': { 'any': ['CONFIG_LINUX', 'CONFIG_WIN32', 'CONFIG_FREEBSD'] } }
 
 ##
 # @guest-set-vcpus:
diff --git a/tests/unit/test-qga.c b/tests/unit/test-qga.c
index b1c84c188b..a8387bd8e8 100644
--- a/tests/unit/test-qga.c
+++ b/tests/unit/test-qga.c
@@ -1117,9 +1117,13 @@ int main(int argc, char **argv)
     g_test_add_data_func("/qga/info", &fix, test_qga_info);
     g_test_add_data_func("/qga/network-get-interfaces", &fix,
                          test_qga_network_get_interfaces);
+#if defined(CONFIG_LINUX)
     if (!access("/sys/devices/system/cpu/cpu0", F_OK)) {
         g_test_add_data_func("/qga/get-vcpus", &fix, test_qga_get_vcpus);
     }
+#elif defined(CONFIG_FREEBSD)
+    g_test_add_data_func("/qga/get-vcpus", &fix, test_qga_get_vcpus);
+#endif
     g_test_add_data_func("/qga/get-fsinfo", &fix, test_qga_get_fsinfo);
     g_test_add_data_func("/qga/get-load", &fix, test_qga_get_load);
     g_test_add_data_func("/qga/get-memory-block-info", &fix,
-- 
2.56.0


