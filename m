Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA6E606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fCxUJGqs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSRd-0001ZE-AT; Tue, 15 Dec 2026 08:19:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRc-0001YM-3u
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRa-0008AE-Dk
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340789;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2SZKf54eyjSszv3YmtUEKCWpA1u53++bx3gQo0vZQ2U=;
 b=fCxUJGqsoAOTppbLIY3UyzrArf5FBAHR2TxUdRp0WD27b6rDAG++0CBE9y5x/dVC1lcpWO
 m6fUftQKWWBBaxWZabwHfNgQJTHYeTuEiEdHHsR5iwHs1RNigRek/+mXmcO4OwZvbbvhi5
 tj2qXMqcdBbnAkvrlVvGClJGmrOdWvc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-183-j26qPwYKPhSS0_w3VSYaQA-1; Tue,
 15 Dec 2026 13:19:45 +0000
X-MC-Unique: j26qPwYKPhSS0_w3VSYaQA-1
X-Mimecast-MFC-AGG-ID: j26qPwYKPhSS0_w3VSYaQA_1797340784
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 369BF1800471; Tue, 15 Dec 2026 13:19:44 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 51EB81956088; Tue, 15 Dec 2026 13:19:42 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>, Jason Wang <jasowangio@gmail.com>
Cc: qemu-devel@nongnu.org, Strahinja Jankovic <strahinja.p.jankovic@gmail.com>,
 qemu-arm@nongnu.org
Subject: [PATCH 06/13] hw/net/allwinner-sun8i-emac: Disallow DMA transfers to
 IO memory
Date: Tue, 15 Dec 2026 14:19:16 +0100
Message-ID: <20261215131924.618737-7-thuth@redhat.com>
In-Reply-To: <20261215131924.618737-1-thuth@redhat.com>
References: <20261215131924.618737-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is no compelling reason that a NIC like the sun8i-ema can do
DMA transfers into the IO memory of itself or other devices, so
limit its transfers to plain memory now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 hw/net/allwinner-sun8i-emac.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/net/allwinner-sun8i-emac.c b/hw/net/allwinner-sun8i-emac.c
index 8ddaa6101ff..93659375adc 100644
--- a/hw/net/allwinner-sun8i-emac.c
+++ b/hw/net/allwinner-sun8i-emac.c
@@ -352,7 +352,7 @@ static void allwinner_sun8i_emac_get_desc(AwSun8iEmacState *s,
 {
     uint32_t desc_words[4];
     dma_memory_read(&s->dma_as, phys_addr, &desc_words, sizeof(desc_words),
-                    MEMTXATTRS_UNSPECIFIED);
+                    MEMTXATTRS_RAM_ONLY);
     desc->status = le32_to_cpu(desc_words[0]);
     desc->status2 = le32_to_cpu(desc_words[1]);
     desc->addr = le32_to_cpu(desc_words[2]);
@@ -414,7 +414,7 @@ static void allwinner_sun8i_emac_flush_desc(AwSun8iEmacState *s,
     desc_words[2] = cpu_to_le32(desc->addr);
     desc_words[3] = cpu_to_le32(desc->next);
     dma_memory_write(&s->dma_as, phys_addr, &desc_words, sizeof(desc_words),
-                     MEMTXATTRS_UNSPECIFIED);
+                     MEMTXATTRS_RAM_ONLY);
 }
 
 static bool allwinner_sun8i_emac_can_receive(NetClientState *nc)
@@ -473,7 +473,7 @@ static ssize_t allwinner_sun8i_emac_receive(NetClientState *nc,
         }
 
         dma_memory_write(&s->dma_as, desc.addr, buf, desc_bytes,
-                         MEMTXATTRS_UNSPECIFIED);
+                         MEMTXATTRS_RAM_ONLY);
         allwinner_sun8i_emac_flush_desc(s, &desc, s->rx_desc_curr);
         trace_allwinner_sun8i_emac_receive(s->rx_desc_curr, desc.addr,
                                            desc_bytes);
@@ -526,7 +526,7 @@ static void allwinner_sun8i_emac_transmit(AwSun8iEmacState *s)
             break;
         }
         dma_memory_read(&s->dma_as, desc.addr, packet_buf + packet_bytes,
-                        bytes, MEMTXATTRS_UNSPECIFIED);
+                        bytes, MEMTXATTRS_RAM_ONLY);
         packet_bytes += bytes;
         desc.status &= ~DESC_STATUS_CTL;
         allwinner_sun8i_emac_flush_desc(s, &desc, s->tx_desc_curr);
-- 
2.56.1


