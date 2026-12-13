Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14392606A32D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4OY29tA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcktx-0006f9-3A; Sun, 13 Dec 2026 09:50:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4s-0000KL-Q7
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:22 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4q-0001Qy-TN
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:22 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cc758830601so1815011a12.2
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 04:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797166399; x=1797771199; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QkRagzkGFivMBcIeZYsmZfYAzzq2ZNTRa1UYGLtawi0=;
 b=f4OY29tAOcSntkCUDNRlIwH6r4d0q5xjEQy4ea3H/cc4p8XMb6i37QFPFgVrMAZE+F
 mavynZpird177/5lZBHEdPBb2zbwYXF0yqQVvmd9pYX0RFQpYpmf+k5OAd4zI4Nd5nSe
 powMGZiuQL2PMnCWspL8AqNGRaBD9IAsdUUlVOqsr6Hslzlfu44SCwpcagEDql9dOMw8
 38dTaom05iUGcxH5BIWNrt7PZkTrHArlk2Dtez3PV7iuEx2LlXlS3+/TWKmDlHb3l9zb
 xXq5Vq9utl0btbnLAjdTM4q6u4Xnj7G7zXo3sp1s/YKNTA/ng/dEQQ3Nv8Q3N46C4tzi
 L3Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797166399; x=1797771199;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QkRagzkGFivMBcIeZYsmZfYAzzq2ZNTRa1UYGLtawi0=;
 b=TuVTGsQ+Mz2Pu14Y46oywHpYXeyb32iUfSPyWO9GzJJmOS03qLVkwvL0cq0g/V4Xm7
 zhfSzRY1iWWOL/9rOIohyocvTpSgiMw8iFc9KqLDwJi3rLURiX1gacafi45g1OLRAdD5
 JqurLBrE6mctT/zFhU2yJfK0zSkX2TK0Jb428ms+ITZGz+KqNkLmyIfcs1Xq0dqfgkKX
 xyOysGDplZHNf9J466eTd2f/MU8/JfnDes5fqRW2XrblzEXpSbgsS4Ii3hy7JaxzYg0W
 opuMOkPDDOMsVcHM4K2yUmNjZcsw/0ooYB2M8nt7E35MmtVDRFJpimKNCW+cuPmbxUG0
 RaAg==
X-Gm-Message-State: AB4q+uGYULklJ2rb/6rO2kKIe90TueRRc3JEiG6lbyybMFtIdEX9oE1g
 77E2LUUQr4QAhpNlB7c/I1VDanJb53SurPYXDZqOg5AdaJnHF5tBytlT
X-Gm-Gg: AZFdTZdiqZWmsQ17lsWRkDKaKfMw1chJ6HIeKpGpw9y31mAjGkx6LpJbzZAPRL0z/HI
 8T7XeP2x6PC+p9KMHXfC1Dx0uhhhrc0l9b9m9qZoowT0dP5E5Qo5mTbfqTtg8p7YowFQpBbsswb
 G5aCowB0HfiCffltbUOdj0CO5lbxkZjD7mj3KbgtQZjusOl3Ss5u5WR/OSVjXcBeWkbNfLrPjW8
 ToVn5EyxOiY7fzVti2PtC0kC82JdgFUpGSuP+Lraz8phBZtLTSjTf1QmwUwWuiHn6zpDgzGaXxL
 duuSek/awUkY6Ww3gLEXyqCGPFBRbBHM2L/oQ9IUVLennzkMbDMZasTvjinfdNCZL6oTc+6ukp2
 xtjozM5xIiWeZzWzXoQ++Tuea28Ityz8Mbt14TtvRXYqiEhM07Y1UomxLfI0ukklPEDYvLaMjFO
 rV4xZYtpQvJ52aI6U/p2suu9q174XHTVdYs7vOmpSWZ6E2rcGQowU6/tb0voQHT3vgzuXxAV6Xz
 ROGAm4QKN4NrOVNCcnxr4QRO5Jn7y2hHZtCAZMuEKD4j2gffpvnyE4a2+9cjjUfl4CDN7CSwFvl
 oVlFT7bedwKEFLzHzD+PWklznovteavbNGQCRzVP+83OnZiTj1BKfk0W+5ixsAoN6lPwEpDCtQ=
 =
X-Received: by 2002:a17:90b:5784:b0:3b8:adcd:d078 with SMTP id
 98e67ed59e1d1-3b8e9d2f64fmr2778959a91.8.1797166399436; 
 Sun, 13 Dec 2026 04:53:19 -0800 (PST)
Received: from mksrv01.blvr.hmlab (KD027093035128.au-net.ne.jp. [27.93.35.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm12110053a91.6.2026.12.13.04.53.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:53:19 -0800 (PST)
From: Masaki Kimura <masaki.kimura.kz@gmail.com>
Date: Sun, 13 Dec 2026 21:52:59 +0900
Subject: [PATCH 4/6] net/tx_pkt: Split oversized TCPv6 requests without
 extension headers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-net-tx-tso-qtest-v1-4-412f1db0be54@gmail.com>
References: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
In-Reply-To: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Masaki Kimura <masaki.kimura.kz@gmail.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=masaki.kimura.kz@gmail.com; helo=mail-pg1-x530.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:49:57 -0500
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

Large TCPv6 requests are dropped by the same pre-segmentation length
limit, so apply the same segmentation and GSO batching support to
TCPv6.

Reuse the existing TCP splitting and batching path, computing the GSO
partial checksum with the IPv6 pseudo-header. Keep QEMU's existing IP
datagram length limit even though the IPv6 payload length field
excludes the base header.

Restrict this to packets whose base IPv6 header is immediately
followed by TCP. Simply copying an extension header chain could
duplicate Fragment header offsets or use the wrong pseudo-header
destination for a Routing header, so oversized requests with extension
headers continue to be rejected.

AI-used-for: code
Signed-off-by: Masaki Kimura <masaki.kimura.kz@gmail.com>
---
 hw/net/net_tx_pkt.c | 18 ++++++++++++++----
 hw/net/net_tx_pkt.h | 10 +++-------
 2 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/hw/net/net_tx_pkt.c b/hw/net/net_tx_pkt.c
index 981f8f4a40..8724e72e93 100644
--- a/hw/net/net_tx_pkt.c
+++ b/hw/net/net_tx_pkt.c
@@ -754,7 +754,11 @@ static bool net_tx_pkt_can_split(struct NetTxPkt *pkt, uint8_t gso_type)
     size_t mss = pkt->virt_hdr.gso_size;
     size_t tcp_len, data_len;
 
-    if (gso_type != VIRTIO_NET_HDR_GSO_TCPV4) {
+    /* Extension headers may require per-segment updates. */
+    if (gso_type != VIRTIO_NET_HDR_GSO_TCPV4 &&
+        !(gso_type == VIRTIO_NET_HDR_GSO_TCPV6 &&
+          ip_len == sizeof(struct ip6_header) &&
+          pkt->l3_hdr.ip6.ip6_nxt == IP_PROTO_TCP)) {
         return false;
     }
     if (!mss || pkt->virt_hdr.hdr_len <= pkt->hdr_len) {
@@ -818,14 +822,19 @@ static size_t net_tx_pkt_batch_size(struct NetTxPkt *pkt, size_t tcp_len)
     return MAX(mss, room / mss * mss);
 }
 
-static void net_tx_pkt_prepare_tcp_gso(struct iovec *fragment, size_t tcp_len)
+static void net_tx_pkt_prepare_tcp_gso(struct iovec *fragment, size_t tcp_len,
+                                       uint8_t gso_type)
 {
     struct tcp_hdr *th = fragment[NET_TX_PKT_PL_START_FRAG].iov_base;
     void *ip = fragment[NET_TX_PKT_L3HDR_FRAG].iov_base;
     uint32_t offset, sum;
 
     assert(tcp_len <= UINT16_MAX);
-    sum = eth_calc_ip4_pseudo_hdr_csum(ip, tcp_len, &offset);
+    if (gso_type == VIRTIO_NET_HDR_GSO_TCPV4) {
+        sum = eth_calc_ip4_pseudo_hdr_csum(ip, tcp_len, &offset);
+    } else {
+        sum = eth_calc_ip6_pseudo_hdr_csum(ip, tcp_len, IP_PROTO_TCP, &offset);
+    }
     th->th_sum = cpu_to_be16(~net_checksum_finish(sum));
 }
 
@@ -911,7 +920,8 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
             net_tx_pkt_tcp_fragment_fix(pkt, fragment, fragment_len, gso_type);
             if (fragment_len > pkt->virt_hdr.gso_size) {
                 fragment[NET_TX_PKT_VHDR_FRAG].iov_base = &pkt->virt_hdr;
-                net_tx_pkt_prepare_tcp_gso(fragment, l4hdr_len + fragment_len);
+                net_tx_pkt_prepare_tcp_gso(fragment, l4hdr_len + fragment_len,
+                                           gso_type);
                 break;
             }
             net_tx_pkt_do_sw_csum(pkt, fragment + NET_TX_PKT_L2HDR_FRAG,
diff --git a/hw/net/net_tx_pkt.h b/hw/net/net_tx_pkt.h
index 0a716e74a5..70fcadb342 100644
--- a/hw/net/net_tx_pkt.h
+++ b/hw/net/net_tx_pkt.h
@@ -219,13 +219,9 @@ bool net_tx_pkt_has_fragments(struct NetTxPkt *pkt);
 
 /**
  * Fix IPv6 'plen' field.
- * If ipv6 payload length field is 0 - then there should be Hop-by-Hop
- * option for packets greater than 65,535.
- * For packets with a payload less than 65,535: fix 'plen' field.
- * For backends with vheader, we need just one packet with proper
- * payload size. For now, qemu drops every packet with size greater 64K
- * (see net_tx_pkt_send()) so, there is no reason to add jumbo option to ip6
- * hop-by-hop extension if it's missed
+ * Fill in a missing payload length when it fits in the IPv6 header.
+ * Oversized TCPv6 requests are split separately in net_tx_pkt_send_custom().
+ * This helper does not construct IPv6 jumbograms.
  *
  * @pkt            packet
  */

-- 
2.56.1


