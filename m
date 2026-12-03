Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0191E606A332
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=O/05A1mx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZDfI-0001Vu-6m; Thu, 03 Dec 2026 15:44:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZDfG-0001VQ-Df
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:44:26 -0500
Received: from fly.ash.relay.mailchannels.net ([23.83.222.61])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZDfE-0005mx-Bq
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:44:26 -0500
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
 by relay.mailchannels.net (Postfix) with ESMTP id 86EA94E2A05;
 Thu, 03 Dec 2026 20:44:21 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com
 (trex-green-8.trex.outbound.svc.cluster.local [100.96.1.178])
 (Authenticated sender: dreamhost)
 by relay.mailchannels.net (Postfix) with ESMTPA id 517744E3531;
 Thu, 03 Dec 2026 20:44:21 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Gusty-Unite: 0a2077c57c1df942_1796330661412_1848910531
X-MC-Loop-Signature: 1796330661412:3765750702
X-MC-Ingress-Time: 1796330661411
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162]) (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
 by 100.96.1.178 (trex/8.0.2); Thu, 03 Dec 2026 20:44:21 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dave@stgolabs.net)
 by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jgRSN4n2Vz12c; 
 Thu,  3 Dec 2026 12:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
 s=dreamhost; t=1796330661;
 bh=IGWiTbDhl3FzVpW7V/bXeekCFR+3AIDfE5NLo8sio6k=;
 h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
 b=O/05A1mxnXnQqz+XeacNy6eosPJ3YqvfzZjnAZyIoITliY8joOAblL8zaomZyVHvZ
 7lOkvZKUpkloB6xqL9N2AoEd0jHAktp2SZnvGw72Ndf8ny/znnusTarfq2Ri5HBWVp
 P9HLeQlbfQ3c876CYOdO72IJlduTzMqaIEnJtAJbULiKzgmZ1MBgGtBSMm/gybUdJL
 Q9ffy0XPUUU9+H+uF5zRye+5IeoFQo7lMpmnG6jet/4g/8lF8sqG0wcAiIfwLDPCJx
 N25iqyfpxJp5oe6GJXLIQFHSf/XJG433W5xjgomoYvVJmPkVwdVHgmRR8ocQw9cdHT
 hy92VWjn2iSwg==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev, anisa.su@samsung.com, qemu-devel@nongnu.org,
 linux-cxl@vger.kernel.org, dave@stgolabs.net,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v2 3/4] hw/cxl: Set CEL[11:10] Valid for the FM DCD commands
Date: Thu,  3 Dec 2026 12:44:10 -0800
Message-Id: <20261203204411.4126019-4-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261203204411.4126019-1-dave@stgolabs.net>
References: <20261203204411.4126019-1-dave@stgolabs.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: softfail client-ip=23.83.222.61; envelope-from=dave@stgolabs.net;
 helo=fly.ash.relay.mailchannels.net
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_SOFTFAIL=0.665 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set DC Region Configuration, Initiate Dynamic Capacity Add and Initiate
Dynamic Capacity Release report a configuration change after a
Conventional and after a CXL Reset, bits 10 and 11 of their command
effects. Per CXL r4.0 Table 8-254 (CEL Entry Structure) those two bits
are only valid when bit 9, CEL[11:10] Valid, is set as well.

Fixes: 1befc7bde30d ("hw/cxl: mailbox-utils: 0x5602 - FMAPI Set DC Region Config")
Fixes: 42cbc937d4f6 ("hw/cxl: mailbox-utils: 0x5604 - FMAPI Initiate DC Add")
Fixes: fdd48ce20ce1 ("hw/cxl: mailbox-utils: 0x5605 - FMAPI Initiate DC Release")
Reviewed-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Davidlohr Bueso <dave@stgolabs.net>
---
 hw/cxl/cxl-mailbox-utils.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index cbd6ebf9fea2..5d225ff4dd28 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -4571,6 +4571,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
     [FMAPI_DCD_MGMT][SET_DC_REGION_CONFIG] = { "SET_DC_REGION_CONFIG",
         cmd_fm_set_dc_region_config, 16,
         (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
+         CXL_MBOX_CEL_10_TO_11_VALID |
          CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
          CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
          CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
@@ -4580,6 +4581,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
     [FMAPI_DCD_MGMT][INITIATE_DC_ADD] = { "INIT_DC_ADD",
         cmd_fm_initiate_dc_add, ~0,
         (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
+        CXL_MBOX_CEL_10_TO_11_VALID |
         CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
         CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
         CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
@@ -4587,6 +4589,7 @@ static const struct cxl_cmd cxl_cmd_set_fm_dcd[256][256] = {
     [FMAPI_DCD_MGMT][INITIATE_DC_RELEASE] = { "INIT_DC_RELEASE",
         cmd_fm_initiate_dc_release, ~0,
         (CXL_MBOX_CONFIG_CHANGE_COLD_RESET |
+         CXL_MBOX_CEL_10_TO_11_VALID |
          CXL_MBOX_CONFIG_CHANGE_CONV_RESET |
          CXL_MBOX_CONFIG_CHANGE_CXL_RESET |
          CXL_MBOX_IMMEDIATE_CONFIG_CHANGE |
-- 
2.39.5


