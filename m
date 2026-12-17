Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26668606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=gAHSm7em;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=M4k3Vdzd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=X6Wk7U4AfTljbAIihc+Mr817B1wg0Tdpb3tFT/OlYR8=; b=gAHSm7em+UYRyusvSF3g
	WsG5xACynoB0/Tw61R+ApdODCanazklSWQkeWZTy/aUzTGKrDJ4NMl2eT50KRpbYThgZfmqkYlsV0
	NetoY9q+IpPsxlzSed0Y2RA/5BxwcE2zzIQvYPrqBvNbVYOEpIY3Fbod9U7d6Aka/K6nEFpsUNCSa
	vhwx2QhgGTpAdGOZeF7k3iWOSo5lVAmnf6tNCELQutAgK/DGR88PasYJpmOYg2Qt8UL9YJbcrExic
	d0TUGrOH+vYZvwA9QMQkS7tIGV7TPCpRR+juP/4pFvF64j37tmhuBV5/VWp05YXI9opN2iQlCg3Av
	EZrjB5OVxufSCw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD0w-0005V7-EA; Thu, 17 Dec 2026 10:03:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026121714514240287c20bb000207c1-Mzpy_2@rts-flowmailer.siemens.com>)
 id 1xeCzg-0005K0-7w
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:15 -0500
Received: from mta-65-226.siemens.flowmailer.net ([185.136.65.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026121714514240287c20bb000207c1-Mzpy_2@rts-flowmailer.siemens.com>)
 id 1xeCzZ-0002kg-O7
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:05 -0500
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id
 2026121714514240287c20bb000207c1 for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=X6Wk7U4AfTljbAIihc+Mr817B1wg0Tdpb3tFT/OlYR8=;
 b=M4k3VdzdZex108RF6QLfkcs1YlI/37aI+XIxCMRHsJa4W2J9Wt4iUo5xYyBdCUddubuj6e
 CywQzx96Vxoz8iaXhitGS6viOZzJ4gH3Ew4ts1f+kzsuCf9i+mOYGS55UzHQy0Jl4QDd10wL
 R85VM4QWsw3As3AB5VkpNT3cYElhEEg2ScT8BQ6L2B44etLOKVTPpKz59iIERMDewOuPwgnY
 0SrdiBV/wjwiR1nBVpZSpe5vWlpuZQ0pUM4Bo9M5wGuD8npaASDp7CCA1fxAD6U9ravn/WTp
 1L/KhCuS3uvMZ0ri9zF11STVN1h8Kz6gEp55c8MkptMrbXzOPsRpy/+Q==;
Date: Thu, 17 Dec 2026 15:51:35 +0100
Subject: [PATCH v2 06/16] qapi/net: add NetdevUserHostFwd types for user
 mode host forwarding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-6-6351528cfae7@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.226;
 envelope-from=fm-1329275-2026121714514240287c20bb000207c1-Mzpy_2@rts-flowmailer.siemens.com;
 helo=mta-65-226.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Host forwarding rules are only available as strings ("hostfwd" option,
"hostfwd_add" HMP command), which the QAPI schema itself calls a no-no
for QMP. Add NetdevUserHostFwd as their structured form: a protocol, the
host address to bind to and the guest address to forward to. Users
follow in later patches.

The host side reuses SocketAddress, like NetdevStreamOptions does;
only inet with numeric host and port, and unix with tcp, are supported.
The guest side reuses InetSocketAddressBase: the extra members of
InetSocketAddress control host socket setup and are meaningless inside
the slirp network. An empty guest host means the first DHCP address,
like an omitted guest address on the command line.

AI-used-for: docs
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 qapi/net.json | 45 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/qapi/net.json b/qapi/net.json
index f0312dfb71..9a3626a931 100644
--- a/qapi/net.json
+++ b/qapi/net.json
@@ -269,7 +269,8 @@
 #    document syntax and semantics here.  We do in qemu-options.hx.
 #    Parsing structured configuration from strings is a no-no for QMP.
 #    This should really be a struct.  Not sure it's worth the bother
-#    now.
+#    now.  NetdevUserHostFwd is the structured form used by the QMP
+#    commands for host forwarding rules.
 #
 # Since: 1.2
 ##
@@ -1430,3 +1431,45 @@
 { 'command': 'x-query-network',
   'returns': 'NetworkInfo',
   'features': [ 'unstable' ] }
+
+##
+# @NetdevUserHostFwdProtocol:
+#     Protocol of a user mode network host forwarding rule.
+#
+# @tcp: forward TCP connections
+#
+# @udp: forward UDP datagrams
+#
+# Since: 12.0
+##
+{ 'enum': 'NetdevUserHostFwdProtocol',
+  'data': [ 'tcp', 'udp' ],
+  'if': 'CONFIG_SLIRP' }
+
+##
+# @NetdevUserHostFwd:
+#     A user mode network host forwarding rule.  This is the
+#     structured form of the "hostfwd" option of "-netdev user",
+#     which still takes the rule as a @NetdevUserHostForward string.
+#
+# @protocol: the protocol of the rule.  Default is tcp.
+#
+# @host: the host address to bind to.  Only types inet and unix are
+#     supported, the latter only with protocol tcp.  For type inet,
+#     host and port must be numeric.  An empty host means all host
+#     IPv4 addresses, and port "0" lets the host pick a free port.
+#     The optional members of InetSocketAddress and UnixSocketAddress
+#     are not supported, except for numeric.
+#
+# @guest: the guest address and port to forward to.  The host must
+#     be a numeric IPv4 address, or empty for the first address
+#     handed out by the built-in DHCP server.  The port must be
+#     numeric and not 0.
+#
+# Since: 12.0
+##
+{ 'struct': 'NetdevUserHostFwd',
+  'data': { '*protocol': 'NetdevUserHostFwdProtocol',
+            'host': 'SocketAddress',
+            'guest': 'InetSocketAddressBase' },
+  'if': 'CONFIG_SLIRP' }

-- 
2.56.1


