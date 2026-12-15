Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DBF606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QbhK57wJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUd5-0008Tn-1v; Tue, 15 Dec 2026 10:39:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdUci-0008Kj-To
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:39:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdUcg-0003Xy-SY
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:39:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797349164;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=9xdmQMXSQ7f1djjX0c3ig5JvWhcpddpxRJ1QPd1qY4Q=;
 b=QbhK57wJv7LKJl517kZZvP+o/FFj04i7e+WKpYAYL4Ro6DrsKDqYFEpdHgZI4pPI4z0zr7
 pG3ortPo7SKj4ZPEHmA8AaxI9dSJTXCsBQR3OwO9jPyyCuF+0ePbOobnPYpadepqgjKAsp
 GzJRi+GTOtbIb5IP4w2lImQYpBhlXjY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-124-Tt_ewjOcNOS2dQMdPIl3nw-1; Tue,
 15 Dec 2026 15:39:18 +0000
X-MC-Unique: Tt_ewjOcNOS2dQMdPIl3nw-1
X-Mimecast-MFC-AGG-ID: Tt_ewjOcNOS2dQMdPIl3nw_1797349157
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 286E81800476; Tue, 15 Dec 2026 15:39:17 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4E395420; Tue, 15 Dec 2026 15:39:15 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
	qemu-arm@nongnu.org
Subject: [PATCH] hw/sensor/max31785: Prohibit possible out-of-bounds array
 accesses
Date: Tue, 15 Dec 2026 16:39:13 +0100
Message-ID: <20261215153913.735607-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The "receive_byte" handlers of a PMBus device can be called with
pmdev->page set to PB_ALL_PAGES = 0xff. In this case the max31785
device accesses its mfr_mode[], fault_response[] and time_count[]
arrays outside of their bounds. For reading, we should follow the
comment in pmbus_receive_byte():

 Reading from all pages will return the value from page 0

Thus make sure to use page index 0 here.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5015
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 hw/sensor/max31785.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/sensor/max31785.c b/hw/sensor/max31785.c
index 468858a60e4..c5fb62a432c 100644
--- a/hw/sensor/max31785.c
+++ b/hw/sensor/max31785.c
@@ -169,6 +169,8 @@ typedef struct MAX31785State {
 static uint8_t max31785_read_byte(PMBusDevice *pmdev)
 {
     MAX31785State *s = MAX31785(pmdev);
+    uint8_t page = pmdev->page < MAX31785_TOTAL_NUM_PAGES ? pmdev->page : 0;
+
     switch (pmdev->code) {
 
     case PMBUS_FAN_CONFIG_1_2:
@@ -220,7 +222,7 @@ static uint8_t max31785_read_byte(PMBusDevice *pmdev)
         break;
 
     case MAX31785_MFR_MODE:
-        pmbus_send16(pmdev, s->mfr_mode[pmdev->page]);
+        pmbus_send16(pmdev, s->mfr_mode[page]);
         break;
 
     case MAX31785_MFR_VOUT_PEAK:
@@ -245,11 +247,11 @@ static uint8_t max31785_read_byte(PMBusDevice *pmdev)
         break;
 
     case MAX31785_MFR_FAULT_RESPONSE:
-        pmbus_send8(pmdev, s->fault_response[pmdev->page]);
+        pmbus_send8(pmdev, s->fault_response[page]);
         break;
 
     case MAX31785_MFR_TIME_COUNT: /* R/W 32 */
-        pmbus_send32(pmdev, s->time_count[pmdev->page]);
+        pmbus_send32(pmdev, s->time_count[page]);
         break;
 
     case MAX31785_MFR_TEMP_SENSOR_CONFIG: /* R/W 16 */
-- 
2.56.1


