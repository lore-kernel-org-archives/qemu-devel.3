Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF294606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=FrAUsmei;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=IK8Gcg70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=yHrce5ZAQiPgXuE+GCW/8OwcEgY3diXk4EHlk4FH27I=; b=FrAUsmeiQU/LsKdpW1Vm
	F4zOxGoeTDs8ZPK9cYwi1SbcO+3eFfD2at6GtNEP5HuqeBnL01in/pzK9ukD1QabS/BjMTfm+jto5
	jPbWWcd/G7hjWqbVEYMZI6fxeSJFkuNSuLzoQbYcTaKFyv0gne3mt8iR+lYFuveLWUjgSSFX6jAy3
	ExMmKQBiWaSEonWcG87UiZtXbVi0itnD4RHnc8GiqZr246yzgqmU1FtuN049ORtd0LfklbXljBzc3
	hX45Q/iFHDrbkOKbKFKPSDPDCYy0unWU3YLMVoe1llUogqCnR0ujvviSkkI1XzpXzi3BkaBUJHNW9
	HbwCtSWFWJbpcw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD1I-0005uu-Qy; Thu, 17 Dec 2026 10:03:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145144bc9357e9950002076a-aOH_Kw@rts-flowmailer.siemens.com>)
 id 1xeCzn-0005KT-Jo
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:31 -0500
Received: from mta-64-228.siemens.flowmailer.net ([185.136.64.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145144bc9357e9950002076a-aOH_Kw@rts-flowmailer.siemens.com>)
 id 1xeCzd-0002jC-Ln
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:09 -0500
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id
 20261217145144bc9357e9950002076a for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=yHrce5ZAQiPgXuE+GCW/8OwcEgY3diXk4EHlk4FH27I=;
 b=IK8Gcg70AgMALCpajUicOlukdBKxyg1Cn2d9Z1dtVakHL6NAKJZ6TlvNcILqgvGeOT6ip2
 G8dFZFR4PsbNHB7CSVR3hmQHIGneuaMIShPQcmup7mgk9piOaFSsd46z/HRhsVQC3SC85g3b
 K2lNUbpDyVR1AHrqkZNVkglStfA38oZpzEPUYfVu08qlcvrzvRpjFozHVp8zfGBZUKjLej+Y
 JovDe/MxNSuOkchTR6C3qkD2sKu8vMv51X/xacMrVjovwm8exe7M6sfxzXCr28cwj0UXA2cq
 Xs/jrwmR4YfOmXDMo0jXlkCKnDtE3Xts0OAovmQ4cIllW8ktXiyJ4wkQ==;
Date: Thu, 17 Dec 2026 15:51:42 +0100
Subject: [PATCH v2 13/16] net/slirp: add netdev-user-hostfwd-add QMP
 command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-13-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.64.228;
 envelope-from=fm-1329275-20261217145144bc9357e9950002076a-aOH_Kw@rts-flowmailer.siemens.com;
 helo=mta-64-228.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Host forwarding rules of a user mode network backend can only be added
at run time with the "hostfwd_add" HMP command. It takes the rule as
a string, implicitly picks the first backend when no netdev id is given
and reports errors as free form text that does not even distinguish
success from failure.

Add netdev-user-hostfwd-add as a stable, structured QMP equivalent. It
requires the netdev id, takes the rule as NetdevUserHostFwd, as also
returned by query-netdev-user-hostfwd, and reports failures as QMP
errors. On success, it returns the rule as added. With libslirp 4.10 or
later this includes the host port picked for a host port of 0.

This enables management applications to let QEMU bind the host ports
itself and fall back to another port if the preferred one is in use,
instead of probing for free ports before starting QEMU, which is racy.

AI-used-for: docs
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c   | 13 +++++++++++++
 qapi/net.json | 41 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/net/slirp.c b/net/slirp.c
index f528703687..28e77f7e89 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -1163,6 +1163,19 @@ NetdevUserHostFwdInfoList *qmp_query_netdev_user_hostfwd(const char *id,
     return g_steal_pointer(&head);
 }
 
+NetdevUserHostFwd *qmp_netdev_user_hostfwd_add(const char *id,
+                                               NetdevUserHostFwd *hostfwd,
+                                               Error **errp)
+{
+    SlirpState *s = slirp_find(id, errp);
+
+    if (!s || slirp_add_hostfwd_rule(s, hostfwd, errp) < 0) {
+        return NULL;
+    }
+    /* slirp_add_hostfwd_rule() appends the rule as added */
+    return QAPI_CLONE(NetdevUserHostFwd, g_slist_last(s->hostfwds)->data);
+}
+
 #ifdef CONFIG_HMP
 static bool slirp_hostfwd_host_equal(NetdevUserHostFwdProtocol protocol_a,
                                      SocketAddress *a,
diff --git a/qapi/net.json b/qapi/net.json
index 6087831c5e..b659d0a501 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -1529,3 +1529,44 @@
   'data': { '*id': 'str' },
   'returns': ['NetdevUserHostFwdInfo'],
   'if': 'CONFIG_SLIRP' }
+
+##
+# @netdev-user-hostfwd-add:
+#     Add a host forwarding rule to a user mode network backend.  This
+#     is the structured equivalent of the "hostfwd_add" HMP command.
+#
+# @id: the netdev id of the backend
+#
+# @hostfwd: the rule to add
+#
+# Returns: the rule as added, with the host address and port of TCP
+#     and UDP rules it is effectively bound to, as
+#     @query-netdev-user-hostfwd reports them
+#
+# Errors:
+#     - If @id is not the netdev id of a user mode network backend
+#     - If the rule is invalid
+#     - If the host endpoint cannot be set up, e.g. because the host
+#       port is already in use
+#
+# Since: 12.0
+#
+# .. qmp-example::
+#
+#     -> { "execute": "netdev-user-hostfwd-add",
+#          "arguments": { "id": "net0",
+#                         "hostfwd": {
+#                           "host": { "type": "inet",
+#                                     "host": "127.0.0.1",
+#                                     "port": "0" },
+#                           "guest": { "host": "", "port": "22" } } } }
+#     <- { "return": {
+#            "protocol": "tcp",
+#            "host": { "type": "inet", "host": "127.0.0.1",
+#                      "port": "40123" },
+#            "guest": { "host": "10.0.2.15", "port": "22" } } }
+##
+{ 'command': 'netdev-user-hostfwd-add',
+  'data': { 'id': 'str', 'hostfwd': 'NetdevUserHostFwd' },
+  'returns': 'NetdevUserHostFwd',
+  'if': 'CONFIG_SLIRP' }

-- 
2.56.1


