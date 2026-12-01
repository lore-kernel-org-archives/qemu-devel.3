Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9211606A331
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=F/koARZi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTnX-0005AN-SO; Tue, 01 Dec 2026 14:45:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <baa5cd66e0b792641e1754f02c5a8cc4bd1bd43f@kylie.crudebyte.com>)
 id 1xYTnI-00058N-Sj
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:45:41 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <baa5cd66e0b792641e1754f02c5a8cc4bd1bd43f@kylie.crudebyte.com>)
 id 1xYTnH-0003sc-Cy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:45:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=18F2W5ME0zFb3bH0J039JTK0XPVsynHKnnEfXbgYCT8=; b=F/koA
 RZiIZDCGu45qpXL9YXEvzl8YswrSYohMXl+P1+cO8QvAZUh877LL+1Mm0QkQpaqByswNOzzGUIqYn
 cRMxDPLcqWIUfQpa/vnmhlVNlWJty2cr1oFfBghMQ/Ov/0sLTp3T2hpWzRrBwevg+/y0/LB+5B9qw
 O1cveYLzdAlsrYEcuTpMEKMpLlIWJSZNWxokA5HGSTQY9Rz6GYoOsuFnhtHVEHuun95wfq4PXygUs
 WzPBpjq23diRKa1K/tqQNg/6gJMj0GBp8twcXw7nN1K0IkXlNBprb2LSlwGwWssRGX8X/788BP738
 3CVmBR0ngMlVmWk1LODZQ+G3hp4NZo7mFzz8t4BY2xgRYd6dFyB0GCct6WTXPr+u6OO8RdijRh9Mi
 9HKy0hdURGTNGTntp9gn6NpLOkRAzie8WGANjWCeWSDDH/p6FwGRrzabAP0UI+BbD/vQFqdzmXSBQ
 yyie8VF+gMuxDkKdeT1pgzrfg8GKMJIzaShG4qNTjSU8THBu1oubq3BEjShx2Jj3vm439vQwzJIjk
 ibYEGNObWdQud6aUbA4ThyQxkcdZAYvvnx5WcW8RRzyaJU11d5ntye0bWVc7aa/zqE1xK7xGU9pP/
 H7exeNADRCKKtK+4Z9VmO+EdOFZS/HTEfedGstrSpCDRB6Wj4iWc6IFD0/MVlY=;
Message-ID: <baa5cd66e0b792641e1754f02c5a8cc4bd1bd43f.1796153898.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1796153898.git.qemu_oss@crudebyte.com>
References: <cover.1796153898.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Tue, 1 Dec 2026 20:36:22 +0100
Subject: [PATCH v2 5/7] tests/9p-client: move struct P9Hdr into the client
 header file
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=baa5cd66e0b792641e1754f02c5a8cc4bd1bd43f@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Move the struct P9Hdr declaration from virtio-9p-client.c into
virtio-9p-client.h, so that test cases can make use of it as well.

This is a preparatory patch, the P9Hdr struct will be used by the
subsequently added function which provides a popped response's 9p
header to the caller of the function.

Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/qtest/libqos/virtio-9p-client.c | 6 ------
 tests/qtest/libqos/virtio-9p-client.h | 7 +++++++
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/tests/qtest/libqos/virtio-9p-client.c b/tests/qtest/libqos/virtio-9p-client.c
index 6a8c442da6..6fad275c96 100644
--- a/tests/qtest/libqos/virtio-9p-client.c
+++ b/tests/qtest/libqos/virtio-9p-client.c
@@ -181,12 +181,6 @@ void v9fs_string_read(P9Req *req, uint16_t *len, char **string)
     }
 }
 
-typedef struct {
-    uint32_t size;
-    uint8_t id;
-    uint16_t tag;
-} QEMU_PACKED P9Hdr;
-
 P9Req *v9fs_req_init(QVirtio9P *v9p, uint32_t size, uint8_t id,
                      uint16_t tag)
 {
diff --git a/tests/qtest/libqos/virtio-9p-client.h b/tests/qtest/libqos/virtio-9p-client.h
index d0725c1915..28dec08d85 100644
--- a/tests/qtest/libqos/virtio-9p-client.h
+++ b/tests/qtest/libqos/virtio-9p-client.h
@@ -24,6 +24,13 @@
 /* Max size of a T-message or R-message */
 #define P9_MAX_SIZE (32 * 1024)
 
+/* size[4] id[1] tag[2] */
+typedef struct {
+    uint32_t size;
+    uint8_t id;
+    uint16_t tag;
+} QEMU_PACKED P9Hdr;
+
 typedef struct {
     QTestState *qts;
     QVirtio9P *v9p;
-- 
2.47.3


