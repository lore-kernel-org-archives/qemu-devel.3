Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F56606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFopVKEc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcktu-0006dF-34; Sun, 13 Dec 2026 09:50:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4q-0000K2-2c
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:20 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4o-0000xr-3k
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:19 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso1196480a91.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 04:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797166397; x=1797771197; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8M6WkBAmFmlvZznpBINfApIBaIEIMNogpe9jo3yfzPk=;
 b=GFopVKEcGGXLaCbPT/ctftDWzWVfrsbZ/UJPX+rK2oJLHWdKiUpf6YvHXb105JbUER
 9mFmEnMBmmoi25opNJ5p1/rRRVF0Zg/8qhltG7jvFVJAINTNTD060IjLXmGJU6iCAeSJ
 Ub8Ijd4PHMJ49EREzbu3cacRrdXkdheVEDfNh3MISnEM1Mzi67Ix7Q+QIKCGYX4p04cA
 2YomAY43Ay8PHwvMCunb2rxZVX7RQuiMgJxdUFeQ3kYkG8gaYJjvpRwgzWvHeUjvVDJL
 4/fPWbBSx8P+sUax6ppmZIQHQtNdqpWeI9M0cY1nqCGEQ/26RtfvJpQ11FTOu+jHwJzu
 HDVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797166397; x=1797771197;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8M6WkBAmFmlvZznpBINfApIBaIEIMNogpe9jo3yfzPk=;
 b=yBVe/WV8VJiwAheydC7NxgfSIQ4J5VqxFPhexCnODnRwSoizcOw6tjdtIkuZCx0Bku
 HW27AzyS8VNO5lziwgofQt8LB7Aw96l4IqRFB6MwFqq1Pplwins40YiOTkYWuDFYMwPD
 C+ZJz1FK6ZkaLyCUrefmNX6V68UqAC6svvget9YrsYvfZab6XCmWc5SseDIp7yGGmY3Q
 xJC4nmGae9EW7MghIiKRlRep58F6waA0TnTYvJKZrSExJXF5vDy2/aYPHJyjhhR1RbiM
 45U3QHpG3aBh2xaMopU1gsaOlGm0NXvQMII3ux4pMIqQNiVfHY5N5ltv+H3uWNGy8No9
 bdHQ==
X-Gm-Message-State: AB4q+uEcB17iwxdjVEU3f2ZhqtEvAWDeHKmWJ62WpzY2KGifHDTf+SlZ
 x4L3ov+YEpWcgLY3mJBYlfP3z9Xza2GsCO3ep59mLREfNsgl4A68uu56
X-Gm-Gg: AZFdTZdXYbTGCQjg62Q5QQfVc57moHqQ7BDS9uXseaiRk06m+gXZvBfpwd4tnWFOYWE
 /v53ohhxT0SlZbsSLSdvQ6sewe85jVmr/lU8xOQ5cyY1McsDDDbyXWTAfEWiex6GtXrBFBBR672
 02kqXY0sg5lLf40XkNumSs+crO6N57jIEyu0xJVhZ/ZNYxXOLa1mpi4Aw3hz2zgycpyS1KG8klr
 T3N+xE814fLOwVwW99OWXeTKmMl8xLu9e7K2WbDj7m/Z+LPVHZPClm/KYD/EO1Rcc/k/cyzRUSz
 /WnSi+dSpJPw8NKXPG5sCiDOSNfvNdpg5ThmC2hZSCWWEFr1hvxW8amJf0apZgH1Y7EYHj3KiJw
 llCrZURec27ZOXpWkVYZcCU6bJBL8JSLFRBMYiYT8ciniJfcsaxWIVEqj5N87ajtLnHMMa83gD6
 o99ucDx724Oha6Bqwr1M6i4wWSOsmKU2Fqth7CbROFmcni6CceXlS8aE1kguMO67VzlTRTMXbFY
 uo0+6sydpBX7ZiqniGrOwBpY28B6zPcDUORSDpQDzUF9VmdEsxxTJxARxumwoi/U6AREOXkwl5/
 g/HSCT7nng4IhqNbdF6OcgkznEz7W1/xhNzr06cyHL/oMQJx4s1LMktezaJq1H2LNL3wzGfKVmw
 =
X-Received: by 2002:a17:90b:3f50:b0:3b3:ba43:54bf with SMTP id
 98e67ed59e1d1-3b8ea0244d2mr2236561a91.27.1797166396592; 
 Sun, 13 Dec 2026 04:53:16 -0800 (PST)
Received: from mksrv01.blvr.hmlab (KD027093035128.au-net.ne.jp. [27.93.35.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm12110053a91.6.2026.12.13.04.53.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:53:16 -0800 (PST)
From: Masaki Kimura <masaki.kimura.kz@gmail.com>
Date: Sun, 13 Dec 2026 21:52:58 +0900
Subject: [PATCH 3/6] net/tx_pkt: Preserve GSO when splitting large TCPv4
 requests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-net-tx-tso-qtest-v1-3-412f1db0be54@gmail.com>
References: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
In-Reply-To: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Masaki Kimura <masaki.kimura.kz@gmail.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=masaki.kimura.kz@gmail.com; helo=mail-pj1-x102e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:49:56 -0500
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

Sending one MSS at a time turns a 261340-byte request at MSS 1460 into
179 backend calls. A backend supporting vnet headers can instead
segment whole-MSS batches, reducing this example to five calls.

Keep each batched buffer within 64 KiB including the virtio and
Ethernet headers so it does not rely on extra headroom in NET_BUFSIZE.
Enforce the IP datagram length limit independently, and advance the
IPv4 ID by the number of segments represented by each batch.

Set the TCP checksum of each GSO batch to the pseudo-header partial
sum for its batch length. When at most one segment remains, there is
nothing left to offload, so compute the full checksum in software and
send it without GSO metadata.

AI-used-for: code
Signed-off-by: Masaki Kimura <masaki.kimura.kz@gmail.com>
---
 hw/net/net_tx_pkt.c | 48 ++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 44 insertions(+), 4 deletions(-)

diff --git a/hw/net/net_tx_pkt.c b/hw/net/net_tx_pkt.c
index 81edc7dfaa..981f8f4a40 100644
--- a/hw/net/net_tx_pkt.c
+++ b/hw/net/net_tx_pkt.c
@@ -27,6 +27,8 @@
 
 #define NET_TX_PKT_MAX_TCP_DATA (256 * KiB)
 #define NET_TX_PKT_MAX_TCP_SEGS 256
+/* Includes the virtio header and the complete Ethernet frame. */
+#define NET_TX_PKT_MAX_GSO_BATCH (64 * KiB)
 
 enum {
     NET_TX_PKT_VHDR_FRAG = 0,
@@ -693,7 +695,9 @@ static void net_tx_pkt_tcp_fragment_advance(struct NetTxPkt *pkt,
     struct tcp_hdr *th = l4hdr->iov_base;
 
     if (gso_type == VIRTIO_NET_HDR_GSO_TCPV4) {
-        ip->ip_id = cpu_to_be16(be16_to_cpu(ip->ip_id) + 1);
+        unsigned count = DIV_ROUND_UP(fragment_len, pkt->virt_hdr.gso_size);
+
+        ip->ip_id = cpu_to_be16(be16_to_cpu(ip->ip_id) + count);
     }
 
     th->th_seq = cpu_to_be32(be32_to_cpu(th->th_seq) + fragment_len);
@@ -799,7 +803,35 @@ static size_t net_tx_pkt_linearize(struct NetTxPkt *pkt, int *src_idx,
     return copied;
 }
 
+static size_t net_tx_pkt_batch_size(struct NetTxPkt *pkt, size_t tcp_len)
+{
+    size_t hdr = sizeof(pkt->virt_hdr) + pkt->virt_hdr.hdr_len;
+    size_t ip = pkt->vec[NET_TX_PKT_L3HDR_FRAG].iov_len + tcp_len;
+    size_t mss = pkt->virt_hdr.gso_size;
+    size_t room;
+
+    if (!mss || hdr >= NET_TX_PKT_MAX_GSO_BATCH ||
+        ip >= ETH_MAX_IP_DGRAM_LEN) {
+        return mss;
+    }
+    room = MIN(NET_TX_PKT_MAX_GSO_BATCH - hdr, ETH_MAX_IP_DGRAM_LEN - ip);
+    return MAX(mss, room / mss * mss);
+}
+
+static void net_tx_pkt_prepare_tcp_gso(struct iovec *fragment, size_t tcp_len)
+{
+    struct tcp_hdr *th = fragment[NET_TX_PKT_PL_START_FRAG].iov_base;
+    void *ip = fragment[NET_TX_PKT_L3HDR_FRAG].iov_base;
+    uint32_t offset, sum;
+
+    assert(tcp_len <= UINT16_MAX);
+    sum = eth_calc_ip4_pseudo_hdr_csum(ip, tcp_len, &offset);
+    th->th_sum = cpu_to_be16(~net_checksum_finish(sum));
+}
+
+/* Split in software, retaining GSO for batches of multiple TCP segments. */
 static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
+                                           bool offload,
                                            NetTxPktSend callback,
                                            void *context)
 {
@@ -821,7 +853,6 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
     };
 
     /* Copy headers */
-    fragment[NET_TX_PKT_VHDR_FRAG].iov_base = &virt_hdr;
     fragment[NET_TX_PKT_VHDR_FRAG].iov_len = sizeof(virt_hdr);
     fragment[NET_TX_PKT_L2HDR_FRAG] = pkt->vec[NET_TX_PKT_L2HDR_FRAG];
     fragment[NET_TX_PKT_L3HDR_FRAG] = pkt->vec[NET_TX_PKT_L3HDR_FRAG];
@@ -834,6 +865,9 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
                                           &last_flags)) {
             return false;
         }
+        if (offload && (pkt->virt_hdr.flags & VIRTIO_NET_HDR_F_NEEDS_CSUM)) {
+            src_len = net_tx_pkt_batch_size(pkt, l4hdr_len);
+        }
         break;
 
     case VIRTIO_NET_HDR_GSO_UDP:
@@ -850,6 +884,7 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
 
     /* Put as much data as possible and send */
     while (true) {
+        fragment[NET_TX_PKT_VHDR_FRAG].iov_base = &virt_hdr;
         dst_idx = pl_idx;
         fragment_len = net_tx_pkt_fetch_fragment(pkt,
             &src_idx, &src_offset, src_len, fragment, &dst_idx);
@@ -874,6 +909,11 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
                 th->th_flags |= last_flags;
             }
             net_tx_pkt_tcp_fragment_fix(pkt, fragment, fragment_len, gso_type);
+            if (fragment_len > pkt->virt_hdr.gso_size) {
+                fragment[NET_TX_PKT_VHDR_FRAG].iov_base = &pkt->virt_hdr;
+                net_tx_pkt_prepare_tcp_gso(fragment, l4hdr_len + fragment_len);
+                break;
+            }
             net_tx_pkt_do_sw_csum(pkt, fragment + NET_TX_PKT_L2HDR_FRAG,
                                   dst_idx - NET_TX_PKT_L2HDR_FRAG,
                                   l4hdr_len + fragment_len);
@@ -927,7 +967,7 @@ bool net_tx_pkt_send_custom(struct NetTxPkt *pkt, bool offload,
         if (!net_tx_pkt_can_split(pkt, gso_type)) {
             return false;
         }
-        return net_tx_pkt_do_sw_fragmentation(pkt, callback, context);
+        return net_tx_pkt_do_sw_fragmentation(pkt, offload, callback, context);
     }
 
     if (offload || gso_type == VIRTIO_NET_HDR_GSO_NONE) {
@@ -946,7 +986,7 @@ bool net_tx_pkt_send_custom(struct NetTxPkt *pkt, bool offload,
         return true;
     }
 
-    return net_tx_pkt_do_sw_fragmentation(pkt, callback, context);
+    return net_tx_pkt_do_sw_fragmentation(pkt, false, callback, context);
 }
 
 void net_tx_pkt_fix_ip6_payload_len(struct NetTxPkt *pkt)

-- 
2.56.1


