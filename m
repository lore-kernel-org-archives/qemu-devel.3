Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BE9606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eCBSyGE1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSSC-0002ai-AB; Tue, 15 Dec 2026 08:20:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRq-0001uP-JQ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:20:08 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRo-0001Zn-7l
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:20:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340803;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=qlKv62K1lEwmgWLnzBCM6QmlFKhyFhIn5Gfp8xd7MpQ=;
 b=eCBSyGE14jr0rLq6uUDQ1PHdfFtRghNRgTUV0Us6bPKvlQsXrK/y/TxS9hgl6uJPhPDPUZ
 8lCW1k8Y0khPdiq3wTgcw2YYNs9bRETA5kjNmXxPqUPFPo3Hbuie3/9G8fsB6VaRja0oGe
 r/Jk2LRHIB+McF1+xqMCg0i4wJNyyfA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-16-z1qKR7whOjCqwExL9xfLGw-1; Tue,
 15 Dec 2026 13:20:00 +0000
X-MC-Unique: z1qKR7whOjCqwExL9xfLGw-1
X-Mimecast-MFC-AGG-ID: z1qKR7whOjCqwExL9xfLGw_1797340799
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EA35D18002CE; Tue, 15 Dec 2026 13:19:58 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id F3CBB1956086; Tue, 15 Dec 2026 13:19:56 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>,
 Jason Wang <jasowangio@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Cc: qemu-devel@nongnu.org
Subject: [PATCH 12/13] hw/net/i82596: Disallow DMA transfers to IO memory
Date: Tue, 15 Dec 2026 14:19:22 +0100
Message-ID: <20261215131924.618737-13-thuth@redhat.com>
In-Reply-To: <20261215131924.618737-1-thuth@redhat.com>
References: <20261215131924.618737-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

There is no compelling reason that a NIC like the i82596 can
do DMA transfers into the IO memory of itself or other devices,
so limit its transfers to plain memory now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 hw/net/i82596.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/hw/net/i82596.c b/hw/net/i82596.c
index cd7bd0f7fef..daec54dd7df 100644
--- a/hw/net/i82596.c
+++ b/hw/net/i82596.c
@@ -488,7 +488,7 @@ static void i82596_tx_tfd_read(I82596State *s, hwaddr addr,
     desc->tbd_addr = get_addr(s, addr + 8);
     desc->tcb_count = get_uint16(addr + 12);
     address_space_read(&address_space_memory, addr + 14,
-                      MEMTXATTRS_UNSPECIFIED, desc->dest_addr, 6);
+                      MEMTXATTRS_RAM_ONLY, desc->dest_addr, 6);
     desc->length_field = get_uint16(addr + 20);
 }
 
@@ -501,7 +501,7 @@ static void i82596_tx_tfd_write(I82596State *s, hwaddr addr,
     set_addr(s, addr + 8, desc->tbd_addr);
     set_uint16(addr + 12, desc->tcb_count);
     address_space_write(&address_space_memory, addr + 14,
-                       MEMTXATTRS_UNSPECIFIED, desc->dest_addr, 6);
+                       MEMTXATTRS_RAM_ONLY, desc->dest_addr, 6);
     set_uint16(addr + 20, desc->length_field);
 }
 
@@ -524,9 +524,9 @@ static void i82596_rx_rfd_read(I82596State *s, hwaddr addr,
     desc->size = get_uint16(addr + 0xE);
 
     address_space_read(&address_space_memory, addr + 0x10,
-                      MEMTXATTRS_UNSPECIFIED, desc->dest_addr, 6);
+                      MEMTXATTRS_RAM_ONLY, desc->dest_addr, 6);
     address_space_read(&address_space_memory, addr + 0x16,
-                      MEMTXATTRS_UNSPECIFIED, desc->src_addr, 6);
+                      MEMTXATTRS_RAM_ONLY, desc->src_addr, 6);
     desc->length_field = get_uint16(addr + 28);
 }
 
@@ -544,9 +544,9 @@ static void i82596_rx_desc_write(I82596State *s, hwaddr addr,
         set_uint16(addr + 0xE, desc->size);
 
         address_space_write(&address_space_memory, addr + 0x10,
-                          MEMTXATTRS_UNSPECIFIED, desc->dest_addr, 6);
+                          MEMTXATTRS_RAM_ONLY, desc->dest_addr, 6);
         address_space_write(&address_space_memory, addr + 0x16,
-                          MEMTXATTRS_UNSPECIFIED, desc->src_addr, 6);
+                          MEMTXATTRS_RAM_ONLY, desc->src_addr, 6);
         set_uint16(addr + 0x1C, desc->length_field);
     }
 }
@@ -585,7 +585,7 @@ static int i82596_tx_copy_buffers(I82596State *s, hwaddr tfd_addr,
             return -1;
         }
         address_space_read(&address_space_memory, tfd_addr + 16,
-                          MEMTXATTRS_UNSPECIFIED, s->tx_buffer, frame_len);
+                          MEMTXATTRS_RAM_ONLY, s->tx_buffer, frame_len);
         total_len = frame_len;
 
     } else {
@@ -596,7 +596,7 @@ static int i82596_tx_copy_buffers(I82596State *s, hwaddr tfd_addr,
         }
         if (tcb_len) {
             address_space_read(&address_space_memory, tfd_addr + 16,
-                              MEMTXATTRS_UNSPECIFIED, s->tx_buffer, tcb_len);
+                              MEMTXATTRS_RAM_ONLY, s->tx_buffer, tcb_len);
             total_len = tcb_len;
         }
 
@@ -619,7 +619,7 @@ static int i82596_tx_copy_buffers(I82596State *s, hwaddr tfd_addr,
 
             if (buf_size > 0 && buf_addr != 0 && buf_addr != I596_NULL) {
                 address_space_read(&address_space_memory, buf_addr,
-                                  MEMTXATTRS_UNSPECIFIED,
+                                  MEMTXATTRS_RAM_ONLY,
                                   s->tx_buffer + total_len, buf_size);
                 total_len += buf_size;
             }
@@ -1060,7 +1060,7 @@ static size_t i82596_rx_copy_to_rfd(I82596State *s, hwaddr rfd_addr,
 
     if (to_copy > 0) {
         address_space_write(&address_space_memory, rfd_addr + data_offset,
-                           MEMTXATTRS_UNSPECIFIED, buf, to_copy);
+                           MEMTXATTRS_RAM_ONLY, buf, to_copy);
     }
     return to_copy;
 }
@@ -1101,7 +1101,7 @@ static size_t i82596_rx_copy_to_rbds(I82596State *s, hwaddr rbd_addr,
         size_t to_copy = MIN(remaining, buf_size);
         if (to_copy > 0) {
             address_space_write(&address_space_memory, buf_addr,
-                               MEMTXATTRS_UNSPECIFIED,
+                               MEMTXATTRS_RAM_ONLY,
                                buf + bytes_copied, to_copy);
             bytes_copied += to_copy;
         }
@@ -1230,7 +1230,7 @@ static ssize_t i82596_receive_packet(I82596State *s, const uint8_t *buf,
                 rfd_frame_size = MIN(remaining_to_copy, rfd_size);
                 address_space_write(&address_space_memory,
                                     rfd_addr + data_offset,
-                                    MEMTXATTRS_UNSPECIFIED,
+                                    MEMTXATTRS_RAM_ONLY,
                                     packet_data + bytes_copied,
                                     rfd_frame_size);
                 bytes_copied += rfd_frame_size;
@@ -1302,7 +1302,7 @@ rx_complete:
         if (simplified_mode) {
             address_space_write(&address_space_memory,
                                 rfd_addr + 0x1E + bytes_copied,
-                                MEMTXATTRS_UNSPECIFIED, crc_data, crc_len);
+                                MEMTXATTRS_RAM_ONLY, crc_data, crc_len);
         }
     }
 
@@ -1422,7 +1422,7 @@ static void set_individual_address(I82596State *s, uint32_t addr)
     nc = qemu_get_queue(s->nic);
     m = s->conf.macaddr.a;
     address_space_read(&address_space_memory, addr + 8,
-                       MEMTXATTRS_UNSPECIFIED, m, ETH_ALEN);
+                       MEMTXATTRS_RAM_ONLY, m, ETH_ALEN);
     qemu_format_nic_info_str(nc, m);
     trace_i82596_new_mac(nc->info_str);
 }
@@ -1440,7 +1440,7 @@ static void set_multicast_list(I82596State *s, uint32_t addr)
     for (i = 0; i < mc_count; i++) {
         uint8_t multicast_addr[ETH_ALEN];
         address_space_read(&address_space_memory, addr + i * ETH_ALEN,
-                           MEMTXATTRS_UNSPECIFIED, multicast_addr, ETH_ALEN);
+                           MEMTXATTRS_RAM_ONLY, multicast_addr, ETH_ALEN);
         unsigned mcast_idx = (net_crc32(multicast_addr, ETH_ALEN) &
                               BITS(7, 2)) >> 2;
         assert(mcast_idx < 8 * sizeof(s->mult));
@@ -1669,7 +1669,7 @@ static void i82596_port_dump(I82596State *s, uint32_t dump_addr)
     i82596_init_dump_area(s, dump_buffer);
 
     address_space_write(&address_space_memory, dump_addr,
-                      MEMTXATTRS_UNSPECIFIED, dump_buffer, sizeof(dump_buffer));
+                      MEMTXATTRS_RAM_ONLY, dump_buffer, sizeof(dump_buffer));
 
     set_uint32(dump_addr, 0xFFFF0000);
     s->scb_status |= SCB_STATUS_CX;
@@ -1687,7 +1687,7 @@ static void i82596_command_dump(I82596State *s, uint32_t cmd_addr)
 
     i82596_init_dump_area(s, dump_buffer);
     address_space_write(&address_space_memory, dump_addr,
-                      MEMTXATTRS_UNSPECIFIED, dump_buffer, sizeof(dump_buffer));
+                      MEMTXATTRS_RAM_ONLY, dump_buffer, sizeof(dump_buffer));
     status = STAT_C | STAT_OK;
     set_uint16(cmd_addr, status);
     if (cmd & CMD_INTR) {
@@ -1711,7 +1711,7 @@ static void i82596_configure(I82596State *s, uint32_t addr)
     s->config[7]  &= 0xf7; /* clear zero bit */
 
     address_space_read(&address_space_memory, addr + 8,
-                       MEMTXATTRS_UNSPECIFIED, s->config, byte_cnt);
+                       MEMTXATTRS_RAM_ONLY, s->config, byte_cnt);
 
     if (byte_cnt > 12) {
         s->config[12] &= 0x40;
-- 
2.56.1


