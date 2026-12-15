Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0AC606A324
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OxRHNSMa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSRm-0001hy-7q; Tue, 15 Dec 2026 08:20:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRi-0001c9-Bq
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRg-0000Tv-0d
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340795;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cTajj9iXTkWvGsPPKzjhk2Hn7qnJBtEOiZEjdPDeFEE=;
 b=OxRHNSMaUDmliwYxOGD19JeZ7IIp0Z1xkBXtv61bmnT37VepPdXEle39dc+l6fJumnm6Uk
 kG9j+9ffOWw9iQrdgrqA4yTX/AGoTZN4TzWQtmZobP4Eb305U2+kBXCWXzTIbpZJEVzmez
 iPRGOObrEJbGR5l5TPW5mHe8M2vv7LM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-296-TSeVPn-cNSe5bpfGNDJAmw-1; Tue,
 15 Dec 2026 13:19:53 +0000
X-MC-Unique: TSeVPn-cNSe5bpfGNDJAmw-1
X-Mimecast-MFC-AGG-ID: TSeVPn-cNSe5bpfGNDJAmw_1797340791
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CB81919541B0; Tue, 15 Dec 2026 13:19:51 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 133FF1956088; Tue, 15 Dec 2026 13:19:49 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>, Jason Wang <jasowangio@gmail.com>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-arm@nongnu.org
Subject: [PATCH 09/13] hw/net/bcm2838_genet: Disallow DMA transfers to IO
 memory
Date: Tue, 15 Dec 2026 14:19:19 +0100
Message-ID: <20261215131924.618737-10-thuth@redhat.com>
In-Reply-To: <20261215131924.618737-1-thuth@redhat.com>
References: <20261215131924.618737-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is no compelling reason that a NIC like the bcm2838 can do
DMA transfers into the IO memory of itself or other devices, so
limit its transfers to plain memory now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 hw/net/bcm2838_genet.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/net/bcm2838_genet.c b/hw/net/bcm2838_genet.c
index 0d61980a0cf..a02e4676b22 100644
--- a/hw/net/bcm2838_genet.c
+++ b/hw/net/bcm2838_genet.c
@@ -504,7 +504,7 @@ static uint64_t bcm2838_genet_tx(BCM2838GenetState *s, unsigned int ring_index,
         }
 
         if (address_space_read(&s->dma_as, data_addr,
-                               MEMTXATTRS_UNSPECIFIED,
+                               MEMTXATTRS_RAM_ONLY,
                                s->tx_packet + packet_off,
                                buflength) != MEMTX_OK) {
             qemu_log_mask(LOG_GUEST_ERROR,
@@ -954,7 +954,7 @@ static ssize_t bcm2838_genet_rdma(BCM2838GenetState *s, uint32_t ring_idx,
                  desc->length_status);
 
         mem_tx_result = address_space_write(&s->dma_as, dma_buf_addr,
-                                            MEMTXATTRS_UNSPECIFIED,
+                                            MEMTXATTRS_RAM_ONLY,
                                             dma_buf, buf_size);
         if (mem_tx_result != MEMTX_OK) {
             desc->length_status = FIELD_DP32(desc->length_status,
-- 
2.56.1


