Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131D2606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZNGnUZlJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKe-0001Bj-MJ; Sat, 19 Dec 2026 08:18:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKC-00016O-Pu
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKA-00007b-Jo
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686288;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0EwMOq/ZV1jFzKBOQRyRCpqZ/H2/+ZPswN7C7OGcL+E=;
 b=ZNGnUZlJbafhlST2eFjPCvz4WB1ccKTzrN6CR866YNyoBGSJ9rHlfISVLrlTPpqA9iXhQZ
 K6SxHdfmfA+SOO6UMGpoEkp7GgwbV7VhMMddMYlPo9WRzkoQuHiMxAWZmqiWYVPRNHkAfh
 dKWVliTrVv3IXb5GEfLcsyPOFvWYFFY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-441-LHaddAjkN-iEtjCWm3UzMQ-1; Sat,
 19 Dec 2026 13:18:07 +0000
X-MC-Unique: LHaddAjkN-iEtjCWm3UzMQ-1
X-Mimecast-MFC-AGG-ID: LHaddAjkN-iEtjCWm3UzMQ_1797686286
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 31BF4180047B
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:06 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 71B0A41F; Sat, 19 Dec 2026 13:18:04 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:41 +0400
Subject: [PATCH 06/23] ui/vdagent: limit chunk size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-6-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2108;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=ryezwUrnKIwlctwYMbp8PuepXsike8ELLl20lV71fSE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP23j9kwgof2y4zDK6of9T/FTnCsvYw6Z5GN
 5iR/zLXTtqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9gAKCRDa6OEJdZac
 5f8QD/9emMw6e4jIDl4d1SYNmepWGmYv8WbjCvuJ32Z9bitHhdvmkX5iIWmmrkEvoVVeMiMQ9XZ
 h4x34OK9LZcJ7lnwKc5wlv9QuQK48pjrq2dPKK+8g8+pXAsrFhMu6Dmv7RlpkA2qtry2NcbvoZa
 0VlNE2O934DSDV+TXcLAGhIw3WPQ3NNuF/UnCrie7q6VneBgc1PFyqXeON/HqApYx4u7gxG4NrL
 nnYrqW9mt4LgH6nCAbtsc02InAn8XeOfvupCIGbfPky20/CE5a23yq24BhJaxUJxbaUXf3tBq77
 aROZ3sv4R+zrxV5lpU3Z8T9siUvrLuOX0M6uRantdouOGikJezM3jqy8zknf8+ATj8P1nH6eLaF
 IUloi8wOQOfxmT+kW3l6SGlJOWAER4CtOqcYp9wAWXJ3A2gMchjtDMkgAAYtp23XCM13gcTaSgb
 ZC+Cz6HmQMxpe7OKDds+dlhRsbZ5qoCZ5CCjNPd2GbDMGwUF0EwyGu1O8SK1YL3JkixU5SLkJhu
 OTUOTiwRDmOn64PK8BPh2NahntzX0vwan86vVTbHAMVP3TqohcpXGebgh7UxctEs53qBN91mD9S
 A2DZFzI8B7wrIo13LUdXgubJ+rYkHe70ZMnul0PVBoOqrkiptLXjhck+PhFY5qACiphQzg8lgmH
 aNKwz8nzyMNAw/Q==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The chunk size, which sizes the chunk buffer, is guest-controlled and
unbounded: an 8-byte chunk header can make QEMU allocate ~4GiB before any
payload is even sent.

The agent does not send chunks larger than VD_AGENT_MAX_DATA_SIZE
(2 KiB). Reject chunks above VDAGENT_BUFFER_LIMIT (1 MiB) and reset the
connection, as done for oversized messages.

Empty chunks are skipped as well, instead of reporting a spurious
"message too small" error.

Fixes: de74a22cc82d ("ui/vdagent: core infrastructure")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index f38f78893f78..86ea19453c41 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -875,6 +875,13 @@ static int vdagent_chr_write(Chardev *chr, const uint8_t *buf, int len)
             }
 
             assert(vd->msgbuf == NULL);
+            if (vd->chunk.size > VDAGENT_BUFFER_LIMIT) {
+                error_report("%s: chunk too large: %u > %u", __func__,
+                             vd->chunk.size, (uint32_t)VDAGENT_BUFFER_LIMIT);
+                vdagent_protocol_error(vd);
+                break;
+            }
+            /* NULL for an empty chunk */
             vd->msgbuf = g_malloc0(vd->chunk.size);
         }
 
@@ -882,14 +889,16 @@ static int vdagent_chr_write(Chardev *chr, const uint8_t *buf, int len)
         if (copy > len) {
             copy = len;
         }
-        memcpy(vd->msgbuf + vd->msgsize, buf, copy);
+        if (vd->msgbuf) {
+            memcpy(vd->msgbuf + vd->msgsize, buf, copy);
+        }
         vd->msgsize += copy;
         buf += copy;
         len -= copy;
 
         if (vd->msgsize == vd->chunk.size) {
             trace_vdagent_recv_chunk(vd->chunk.size);
-            if (!vdagent_chr_recv_chunk(vd)) {
+            if (vd->msgbuf && !vdagent_chr_recv_chunk(vd)) {
                 vdagent_protocol_error(vd);
                 break;
             }

-- 
2.56.1.663.g77904e546de3


