Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E48606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Z1jZuH9z;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=k4uwflqb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=RSV0tUlH9xGTO/7BxLdn1wVTJrPwt309semU8gWRxEk=; b=Z1jZuH9zAytbpHAod53k
	3Um15j6N4Y93UDsP4kuxRQW1+39EW9kIUhgxTOSOZMmCv3CrckRNs1iugGFu4CyuQAsrSihQ+EZkC
	LtEEPE/2KHsuplHt+xXYkh/QTSyZSrp/v17PsXmxZHgHv2rjxlToyBMxSdAMAyotXoH9iDVZ/gG6/
	SWHUfS3wY+lIiuYexAismOiejyzFsMVmHIP12MKjVZmElb6E3NhLCQkL0x4/vsa21Vvx9KAq4NtCk
	SqfaIcMDgDEiBtCQOU7A+NVryCaeytZWx0Uz2kjqHg25EuNynYqLjiUe2yhtmgSD98xnijH339m5s
	mlvj6koQSsplxQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwr-000528-8W; Fri, 04 Dec 2026 05:55:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612041045035774af761600020787-Rl6cGH@rts-flowmailer.siemens.com>)
 id 1xZQwp-00051D-EU
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:27 -0500
Received: from mta-65-228.siemens.flowmailer.net ([185.136.65.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612041045035774af761600020787-Rl6cGH@rts-flowmailer.siemens.com>)
 id 1xZQwm-0005Ns-Ok
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:27 -0500
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id
 202612041045035774af761600020787 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=RSV0tUlH9xGTO/7BxLdn1wVTJrPwt309semU8gWRxEk=;
 b=k4uwflqbcUobWtHh4bMQTeh0jC8g+hULvGGnhX/3TrkiHUyh6Mhz8fCBW0AHZGTZvdZAfj
 jwsIGN1GlaVQDhihMRO+QQYPjIdfXmGvmQ2T3ol1AQQlVOKV8pHdZxzQgj9qjT6NPXxzKC3w
 4E/UQXsOsQF+WTbMCTdHB2cLHX70HBdGbARVF3HftrnKQM75wz7e+QHeq0NMhaH9r0Wwh1Xq
 +K0Tvtve7HnpvrddpiPF7ZZMGdw2JqKR3DHGJSJ2P/eEkSbOk+Vzm5ZUIDcm0+CZ6XpRaJwc
 tVJZu4RVbjNHDEZgN7Y5JV5XfhXgo267KDMcxHG5gB+pd6aLEFLR3udA==;
Date: Fri, 04 Dec 2026 11:44:57 +0100
Subject: [PATCH 05/16] qapi/net: add NetdevUserHostFwd types for user mode
 host forwarding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-5-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.228;
 envelope-from=fm-1329275-202612041045035774af761600020787-Rl6cGH@rts-flowmailer.siemens.com;
 helo=mta-65-228.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

The "hostfwd" option of "-netdev user" and the "hostfwd_add" HMP
command take the host forwarding rule as a string. The QAPI schema
notes that "Parsing structured configuration from strings is a no-no
for QMP" and "This should really be a struct".

Add NetdevUserHostFwd as the structured representation of a rule: a
host endpoint, which is either a TCP/UDP IPv4 address and port or a
Unix domain socket path, a guest address and a guest port. The types
are only added here, users follow.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 qapi/net.json | 85 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)

diff --git a/qapi/net.json b/qapi/net.json
index f0312dfb71..71d2ae4cf3 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -1430,3 +1430,88 @@
 { 'command': 'x-query-network',
   'returns': 'NetworkInfo',
   'features': [ 'unstable' ] }
+
+##
+# @NetdevUserHostFwdProtocol:
+#
+# Protocol of a user mode network host forwarding rule.
+#
+# @tcp: forward TCP connections from a host IPv4 address and port
+#
+# @udp: forward UDP datagrams from a host IPv4 address and port
+#
+# @unix: forward connections from a host Unix domain socket to a
+#     guest TCP port
+#
+# Since: 12.0
+##
+{ 'enum': 'NetdevUserHostFwdProtocol',
+  'data': [ 'tcp', 'udp', 'unix' ],
+  'if': 'CONFIG_SLIRP' }
+
+##
+# @NetdevUserHostFwdInet:
+#
+# Host IPv4 endpoint of a TCP or UDP host forwarding rule.
+#
+# @addr: host IPv4 address to listen on.  Default is to listen on
+#     all host addresses.
+#
+# @port: host port to listen on.  0 lets the host pick a free port.
+#
+# Since: 12.0
+##
+{ 'struct': 'NetdevUserHostFwdInet',
+  'data': { '*addr': 'str', 'port': 'uint16' },
+  'if': 'CONFIG_SLIRP' }
+
+##
+# @NetdevUserHostFwdUnix:
+#
+# Host Unix domain socket endpoint of a host forwarding rule.
+#
+# @path: absolute path of the Unix domain socket to listen on
+#
+# Since: 12.0
+##
+{ 'struct': 'NetdevUserHostFwdUnix',
+  'data': { 'path': 'str' },
+  'if': 'CONFIG_SLIRP' }
+
+##
+# @NetdevUserHostFwdHost:
+#
+# Host endpoint of a user mode network host forwarding rule.
+#
+# @protocol: the protocol of the rule
+#
+# Since: 12.0
+##
+{ 'union': 'NetdevUserHostFwdHost',
+  'base': { 'protocol': 'NetdevUserHostFwdProtocol' },
+  'discriminator': 'protocol',
+  'data': { 'tcp': 'NetdevUserHostFwdInet',
+            'udp': 'NetdevUserHostFwdInet',
+            'unix': 'NetdevUserHostFwdUnix' },
+  'if': 'CONFIG_SLIRP' }
+
+##
+# @NetdevUserHostFwd:
+#
+# A user mode network host forwarding rule.  This is the structured
+# form of the "hostfwd" option of "-netdev user".
+#
+# @host: the host endpoint to listen on
+#
+# @guest-addr: guest IPv4 address to forward to.  Default is the
+#     first address handed out by the built-in DHCP server.
+#
+# @guest-port: guest port to forward to
+#
+# Since: 12.0
+##
+{ 'struct': 'NetdevUserHostFwd',
+  'data': { 'host': 'NetdevUserHostFwdHost',
+            '*guest-addr': 'str',
+            'guest-port': 'uint16' },
+  'if': 'CONFIG_SLIRP' }

-- 
2.56.1


