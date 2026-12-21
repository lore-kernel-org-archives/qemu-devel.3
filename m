Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3A3606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=FTWhKD64;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=HUTpY/l+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=LPThkYYCN3rv5ENxTsNE30aso2TalJq7srWm/y7BBTE=; b=FTWhKD64GzGuDZ4+C3Cf
	UGDIyyUWm3G4GyR61DIT/r20ow0wBkCCc65/EIR/EzYKHONIN7in4Grltn10GcBicQ51sfOYtkb6j
	UuxGN1vaaku1g4PxVmXaOAxde3U92fDSJWwyT/VnGJf8Fy1FkqqbkyWsUg7+wk7/OGpFMS+yN6oGf
	Qpb0HVmd/r91A2xG1437GbZB6oxUgbS7QdKx8+jeUGZ65aww0JHvVfVh5o01UEjMBq/Hyosly+TSh
	lWBmLd3GMVzIT0J+T6iInf/3rfsdJe4WqvbTjJoBYBNuFgoATpeQBaeFtadmhqvsOo4ctEeFcxFDW
	DRi5qIPSWG2lJQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffel-0002KB-8U; Mon, 21 Dec 2026 10:50:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261221153933957ea62860000207be-Sx6zJu@rts-flowmailer.siemens.com>)
 id 1xffeB-00025C-1h
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:50:04 -0500
Received: from mta-65-225.siemens.flowmailer.net ([185.136.65.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261221153933957ea62860000207be-Sx6zJu@rts-flowmailer.siemens.com>)
 id 1xffe1-0003z8-Si
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:49:52 -0500
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id
 20261221153933957ea62860000207be for <qemu-devel@nongnu.org>;
 Mon, 21 Dec 2026 16:39:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=LPThkYYCN3rv5ENxTsNE30aso2TalJq7srWm/y7BBTE=;
 b=HUTpY/l+IQd1+3kX/8YkSkdLgu6Z6eZsXAGPdfTxwAhKVHJ8KRwuAIKarNc9c2D4PXmDkt
 i+aC37xvwUiyAgt4S89oVo+e3aGaK2Vr4KQYlAOPGmO+JR1R1wwUpBV0eA1Pqon3lcl7r8io
 /8/zALd+hrKlpBRkVhmlBaEu2fFcP6seVqhNleyis37+zW2BsPWnOu19E6pQcm9OKH6ei4Ys
 yCviA259hUDc9sZG+FAW5CWmHoSJvUvwjq3fmAzCP4G2O/KFMve8fbI6FFOXhbA6Y6+cRRjw
 U1oAJoq5egFz/MiRPqkLuMp1e+WxmIhhhJgub4QWao/auSOBzP+Map7A==;
Date: Mon, 21 Dec 2026 16:39:00 +0100
Subject: [PATCH v3 06/16] qapi/net: add NetdevUserHostFwd types for user
 mode host forwarding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-adrianf-netdev-user-hostfwd-v3-6-4a1c4364d9ac@siemens.com>
References: <20261221-adrianf-netdev-user-hostfwd-v3-0-4a1c4364d9ac@siemens.com>
In-Reply-To: <20261221-adrianf-netdev-user-hostfwd-v3-0-4a1c4364d9ac@siemens.com>
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.65.225;
 envelope-from=fm-1329275-20261221153933957ea62860000207be-Sx6zJu@rts-flowmailer.siemens.com;
 helo=mta-65-225.siemens.flowmailer.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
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
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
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


