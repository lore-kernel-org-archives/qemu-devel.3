Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663C1606A327
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlQgHSJ9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcktx-0006fL-BL; Sun, 13 Dec 2026 09:50:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4o-0000Jm-Rm
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:18 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4l-0000UN-6t
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:18 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so974776b3a.2
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 04:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797166394; x=1797771194; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zn0v3RkJIUwkk87t6GUkAYQPsJZbR3D7xijgqrTJ3Fs=;
 b=GlQgHSJ9xdrYuTEgfTHMyftj/xT+L8vBu+9wzMu4fvhZ7oMODqyUd0Hr++W0CVHJGt
 KMThnpTwRH2sKnTq/095q0OQd+Zfa70bD84C6NnBM8wpuM/3yoJsQbD8gWxferV/Bm7X
 EHSIkLuPlufo/8IwQvmfsD5qzizxfPLu7E7YwJMS1OOFxXaMwWzcWffRO6GxICjEBW/T
 kMgZVTD7uWC2d+n+vxP3nGWLw5GbsM3ECrg+tUFRgM1be+QhHEIIUmZys30jiTvghU8W
 XIbddSwJt58gcvBSA/jp50/GH1nL6mzngM3V6uiidPwlfW7d+w4OGRDZ8BXlFCvV+vu+
 AGnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797166394; x=1797771194;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zn0v3RkJIUwkk87t6GUkAYQPsJZbR3D7xijgqrTJ3Fs=;
 b=RL5obC0pgsbhpQP9Bm85c2Kpbd49DY9Ibp2kxAS84E/261Kos0/KjW1cG35lthUep7
 zUq/ZcFRZQIiL/gtG5vS9gLfvh2EGrQR+VI49V/DXw9L/MwI6//t4rtCJAmYHlbr6c4a
 b4UHjhHoBEZA75jg3KkaKi6HAtFKGqq7l/Q7g33ZSZmhKcrRvk9OX0rLar3qDT9ubFmX
 UeK+in0ygU13pzXv3hhIUPvSbjx/m5D0mGoLx8VTDgTAwpmrL/NfZFsK0Tdwznh8wtXE
 jHZcy6wbT/gikuLFmfmkDCXekCSqvsIRbro/Bs7phyTzP/1tTt5gufA5zYn7krnDA664
 5VcA==
X-Gm-Message-State: AB4q+uEZpg1Vnvk2KP+Hx+ioLHOhOx5ts2tQdUFfuuWA8u7QakGSPKty
 ZtKLBdQrsh8aSQ7Ni9EWdoKNrQKgwALa+uSzUoiAEHssoL7JPGhzQPTO
X-Gm-Gg: AZFdTZeT+VBPhD/jExkSenGqVdoIbZp+V+x4eotRLMMfwuQfLQnyh7Lo+7jVrbtcY0G
 ytjlkAvgQknNx7N8EwhR4aDDoeA2qTf1PNKVN7DAV56t14wqY7YT1QdAB+sk1rEq/e3ghaXzW0s
 aEqw4Y17cXm/WzY8EJMIcYn0I+X2YInto9pg+ftq0ZY90/Thkwj8YZ62ozwSE2riGPfRy6wneSC
 d5vHhfBsqnyUffadQcnw5izTDFghCZTCsi5S/BLIdnaAMDO1RJMNs96nKpYFYDj28LxIcWe4ZXN
 djyemOw88MWm3UK7cgTmBJNAZVpD8GhqJNn1xGsuWwlO2r4lYFa9chpknYYaUIAnYaipMPdKoWq
 RWpsthtGttI+Gba+F5qwwziZNBybQRNGCa8bixiskPziyZhZVpuc0tLqaV3ODZ4NCZCNidAqKx+
 VUJa7ul99NQ5w0ZRLzKgLBbuiTo/KDm5o2u+uXNoDvFAtwPSvljxX55Xwus2LnGiRPM05cXAX4R
 5kiDCIdBDQJQWJ1YLsZ49AePrhj5BKAiyborIjgZSZROb3jcj05TtCBa8HkvoPiy+dQ76gjdxSb
 xT+TstzNpWI5CvvoKD7O0ATiQDl1S66IdzCau4owUAer5Dm8r74OGAQXOSB2NdAAs2d1tU2fJg=
 =
X-Received: by 2002:a17:90b:5785:b0:3b5:32db:11c with SMTP id
 98e67ed59e1d1-3b8e06242admr3150716a91.12.1797166393770; 
 Sun, 13 Dec 2026 04:53:13 -0800 (PST)
Received: from mksrv01.blvr.hmlab (KD027093035128.au-net.ne.jp. [27.93.35.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm12110053a91.6.2026.12.13.04.53.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:53:12 -0800 (PST)
From: Masaki Kimura <masaki.kimura.kz@gmail.com>
Date: Sun, 13 Dec 2026 21:52:57 +0900
Subject: [PATCH 2/6] net/tx_pkt: Segment oversized TCPv4 requests before
 transmission
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-net-tx-tso-qtest-v1-2-412f1db0be54@gmail.com>
References: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
In-Reply-To: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Masaki Kimura <masaki.kimura.kz@gmail.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=masaki.kimura.kz@gmail.com; helo=mail-pf1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:49:55 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With LSO enabled, the Windows Server vmxnet3 driver can submit more
than 65535 bytes in a single TCPv4 request. NetTxPkt applies the IPv4
length limit before segmentation and drops the entire request.

Split such requests in the existing NetTxPkt software TSO path even
when the backend supports offload. Verify that each segment fits
within the IP datagram limit, and reject an MSS that would be
truncated when stored in the virtio header.

This patch makes the following changes:
(1) Allow up to 256 KiB of TCP data for oversized requests, as testing
    on Windows Server 2022 and 2025 still showed dropped sends with a
    128 KiB limit.
(2) Cap each oversized request at 256 segments to prevent small MSS
    values from forcing excessive per-segment work (at MSS 1460 the
    256 KiB byte limit applies first, while at MSS 536 transmission
    stops at 137216 bytes).
(3) Because the fragment vector has only 60 payload slots left after
    the headers, emitting a short segment when those slots fill would
    break the 256-segment bound. For software TCP segmentation, copy
    only the overflowing chunk into a reusable temporary buffer. This
    keeps the input cursor moving forward without rewinding and avoids
    payload allocation on the normal scatter-gather path.

AI-used-for: code
Signed-off-by: Masaki Kimura <masaki.kimura.kz@gmail.com>
---
 hw/net/net_tx_pkt.c | 87 ++++++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 80 insertions(+), 7 deletions(-)

diff --git a/hw/net/net_tx_pkt.c b/hw/net/net_tx_pkt.c
index 23fafb9d37..81edc7dfaa 100644
--- a/hw/net/net_tx_pkt.c
+++ b/hw/net/net_tx_pkt.c
@@ -17,6 +17,7 @@
 
 #include "qemu/osdep.h"
 #include "qemu/crc32c.h"
+#include "qemu/units.h"
 #include "net/eth.h"
 #include "net/checksum.h"
 #include "net/tap.h"
@@ -24,6 +25,9 @@
 #include "hw/pci/pci_device.h"
 #include "net_tx_pkt.h"
 
+#define NET_TX_PKT_MAX_TCP_DATA (256 * KiB)
+#define NET_TX_PKT_MAX_TCP_SEGS 256
+
 enum {
     NET_TX_PKT_VHDR_FRAG = 0,
     NET_TX_PKT_L2HDR_FRAG,
@@ -357,7 +361,7 @@ bool net_tx_pkt_build_vheader(struct NetTxPkt *pkt, bool tso_enable,
         bytes_read = iov_to_buf(&pkt->vec[NET_TX_PKT_PL_START_FRAG],
                                 pkt->payload_frags, 0, &l4hdr, sizeof(l4hdr));
         if (bytes_read < sizeof(l4hdr) ||
-            gso_size == 0 ||
+            gso_size == 0 || gso_size > UINT16_MAX ||
             l4hdr.th_off * sizeof(uint32_t) < sizeof(l4hdr) ||
             l4hdr.th_off * sizeof(uint32_t) > pkt->payload_len ||
             pkt->hdr_len + l4hdr.th_off * sizeof(uint32_t) > UINT16_MAX) {
@@ -732,6 +736,69 @@ static void net_tx_pkt_udp_fragment_fix(struct NetTxPkt *pkt,
     eth_fix_ip4_checksum(l3hdr->iov_base, l3hdr->iov_len);
 }
 
+static bool net_tx_pkt_is_oversized(struct NetTxPkt *pkt)
+{
+    size_t ip_len = pkt->vec[NET_TX_PKT_L3HDR_FRAG].iov_len;
+
+    return ip_len > ETH_MAX_IP_DGRAM_LEN ||
+           pkt->payload_len > ETH_MAX_IP_DGRAM_LEN - ip_len;
+}
+
+static bool net_tx_pkt_can_split(struct NetTxPkt *pkt, uint8_t gso_type)
+{
+    size_t ip_len = pkt->vec[NET_TX_PKT_L3HDR_FRAG].iov_len;
+    size_t mss = pkt->virt_hdr.gso_size;
+    size_t tcp_len, data_len;
+
+    if (gso_type != VIRTIO_NET_HDR_GSO_TCPV4) {
+        return false;
+    }
+    if (!mss || pkt->virt_hdr.hdr_len <= pkt->hdr_len) {
+        return false;
+    }
+    tcp_len = pkt->virt_hdr.hdr_len - pkt->hdr_len;
+    if (tcp_len < sizeof(struct tcp_hdr) || tcp_len > pkt->payload_len ||
+        ip_len + tcp_len + mss > ETH_MAX_IP_DGRAM_LEN) {
+        return false;
+    }
+
+    data_len = pkt->payload_len - tcp_len;
+    return data_len <= NET_TX_PKT_MAX_TCP_DATA &&
+           data_len <= NET_TX_PKT_MAX_TCP_SEGS * mss;
+}
+
+/*
+ * The vector filled before an MSS boundary. Copy this chunk instead
+ * of rewinding the source cursor, reusing the buffer on later spills.
+ */
+static size_t net_tx_pkt_linearize(struct NetTxPkt *pkt, int *src_idx,
+                                   size_t *src_offset, size_t len,
+                                   struct iovec *frag, int pl, int *end,
+                                   uint8_t **buf)
+{
+    size_t copied = 0;
+
+    if (!*buf) {
+        *buf = g_malloc(len);
+    }
+    for (;;) {
+        copied += iov_to_buf(frag + pl, *end - pl, 0, *buf + copied,
+                             len - copied);
+        if (copied == len) {
+            break;
+        }
+        *end = pl;
+        if (!net_tx_pkt_fetch_fragment(pkt, src_idx, src_offset,
+                                       len - copied, frag, end)) {
+            break;
+        }
+    }
+    frag[pl].iov_base = *buf;
+    frag[pl].iov_len = copied;
+    *end = pl + 1;
+    return copied;
+}
+
 static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
                                            NetTxPktSend callback,
                                            void *context)
@@ -747,6 +814,7 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
     size_t src_offset;
     size_t fragment_offset = 0;
     uint8_t last_flags = 0;
+    g_autofree uint8_t *linear = NULL;
     struct virtio_net_hdr virt_hdr = {
         .flags = pkt->virt_hdr.flags & VIRTIO_NET_HDR_F_NEEDS_CSUM ?
                  VIRTIO_NET_HDR_F_DATA_VALID : 0
@@ -792,6 +860,12 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
         switch (gso_type) {
         case VIRTIO_NET_HDR_GSO_TCPV4:
         case VIRTIO_NET_HDR_GSO_TCPV6:
+            if (dst_idx == NET_MAX_FRAG_SG_LIST && fragment_len < src_len &&
+                fragment_offset + fragment_len + l4hdr_len < pkt->payload_len) {
+                fragment_len = net_tx_pkt_linearize(pkt, &src_idx, &src_offset,
+                                                    src_len, fragment, pl_idx,
+                                                    &dst_idx, &linear);
+            }
             if (fragment_offset + fragment_len + l4hdr_len ==
                 pkt->payload_len) {
                 struct tcp_hdr *th =
@@ -846,15 +920,14 @@ bool net_tx_pkt_send_custom(struct NetTxPkt *pkt, bool offload,
     uint8_t gso_type = pkt->virt_hdr.gso_type & ~VIRTIO_NET_HDR_GSO_ECN;
 
     /*
-     * Since underlying infrastructure does not support IP datagrams longer
-     * than 64K we should drop such packets and don't even try to send
+     * Keep oversized IP datagrams away from the backend. Split eligible
+     * TCP requests first and reject other oversized GSO requests.
      */
-    if (VIRTIO_NET_HDR_GSO_NONE != gso_type) {
-        if (pkt->payload_len >
-            ETH_MAX_IP_DGRAM_LEN -
-            pkt->vec[NET_TX_PKT_L3HDR_FRAG].iov_len) {
+    if (gso_type != VIRTIO_NET_HDR_GSO_NONE && net_tx_pkt_is_oversized(pkt)) {
+        if (!net_tx_pkt_can_split(pkt, gso_type)) {
             return false;
         }
+        return net_tx_pkt_do_sw_fragmentation(pkt, callback, context);
     }
 
     if (offload || gso_type == VIRTIO_NET_HDR_GSO_NONE) {

-- 
2.56.1


