Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB30B606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QB/qSINi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcktz-0006fj-Nb; Sun, 13 Dec 2026 09:50:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4j-0000Iz-Gn
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:13 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4h-0000Cy-Tb
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:13 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8d9a1df134eso1076320b3a.2
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 04:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797166390; x=1797771190; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kChE4ayExMSLEdJHN1CtKCK0b6tc6QNrP6ZnAXoL400=;
 b=QB/qSINi6R+dwya9t642qQyPtX4zVJ2ax8lOdeToxpkYZZa9ICA+T1ue466UXDQvG9
 37oVSxW7o0VS43EVXKK3r+q5suVIGs8sbi5wHxTbNQxI89rKjSahmFSj9Sj5j9g3YBUX
 ATaj1509pgEUhktUR0K4DgRF2QhMh+6y06xg36/OLQp0n0+EM4If5LaAVVsy5V7ddO+X
 bBi//jCYkTffKbY7nFKLjdA0irHb3NaahY1FTzt00oUtH8zo9R9jePUgI/1U1HJDnt9a
 1Jv6xYhOwj2IJkq66O/mIBImQi6BEWjeI7PxoSqXSZgCQCeYtOijl53zAfZBbBs02FuX
 8t/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797166390; x=1797771190;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kChE4ayExMSLEdJHN1CtKCK0b6tc6QNrP6ZnAXoL400=;
 b=PjARVMrI6EC1Y15MmKtzS7beIsqINqcrLhJGaIzMyg7wpe8qP4sgtPfG7HnWYJNyJy
 tQdpe5mt9ycwJUvWf0H8iMU+Gs8QsVYj43mSd/hemN7h9iEW9j5f3OFHtx2iAqFWPurM
 87rrLEfqFb3vznMOfpUxpMsX0Xfzhxv9j910QA6aEnrWc6y5HYWCBxvsoL4A2UAu2Tin
 Exi9AjIlI8/+WrrLN6iB0QysiqFJMlv9c2uGe3vGpp8Lf/SmyoMGeCnPpJLHt9pNDE+1
 ON9MbOCyUDbgh3FFBSrEnoOwFuGz6+e/91N+oLYBdGZ7sb51XQPtcn7jFTOYgoeeXAh6
 6LtQ==
X-Gm-Message-State: AB4q+uHxhn47qg1MEaBZJsbjNNlmZvZFzbK2aimfwDItd61Rjue3Jo+1
 jQ/NllXKNlOXyIq94n2MOY68NVOVwUvszUFHkORbxx1RbzFr4o3cgKII
X-Gm-Gg: AZFdTZfYsXxUGKfP+CpjjtJB1/ZKrpOxT1QSj/WINzQgFSmdxQWWu6ljAB+NuMT6T7t
 Gs0MNslXvPHJOMg67AMfShDZPlpd0ClHFi4fH7Hwm8RBJsrAlZ0T3rppyUetMv8skkMKRkPNgVU
 SA3soIn5froFwnCF/y/mWDMY55Uub7Umk2amVOw9d4qd84V1jvXCXiDGQc77nWfr2GvVwxLgQON
 8uMAzH38a2MR85E/w5wJtgZckyxh01knbZkqBoSG3WnM+Td8zx+rUzUo48JSS5b9EnMndg0/hwW
 fFUPUJk/YesDJzgcV2xjwMtxbzN9pgqnEmsaTVGhzliM96PHAb3YoJDDEbSwW5bvntNJ4YQHvck
 D3vIKejL4DkpNx3d/gjlEBzYiDubtvN/NKVn4bHZTRufnIqpjgfLxOeN160D7+ZCEfx/ATvH9eD
 8CNyMQhcAD/jexE5bvqTtVt7cfolUuLDGtLVe52lvfyE8fbZkFjLUTXZKKgjubQeezPtBdIhdnR
 ip5kP9r2TzqTt31rZbEA7QFH0jnnFxX72ZW7rdIvF85ozCb5KF2QJ0CSmPTNcfZEG00xWrEP0Th
 2HIJu9qP3Ct/KL3u2HFQnlX99dTxRWTOGO7c2yOjKqiox0gEhR6qAtfLTFTMLYa7K/FetBM/yQ=
 =
X-Received: by 2002:a17:90b:442c:b0:3ad:3e8:12 with SMTP id
 98e67ed59e1d1-3b8e0713addmr2552822a91.48.1797166390218; 
 Sun, 13 Dec 2026 04:53:10 -0800 (PST)
Received: from mksrv01.blvr.hmlab (KD027093035128.au-net.ne.jp. [27.93.35.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm12110053a91.6.2026.12.13.04.53.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:53:09 -0800 (PST)
From: Masaki Kimura <masaki.kimura.kz@gmail.com>
Date: Sun, 13 Dec 2026 21:52:56 +0900
Subject: [PATCH 1/6] net/tx_pkt: Restore FIN and PSH on the final software
 TSO segment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-net-tx-tso-qtest-v1-1-412f1db0be54@gmail.com>
References: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
In-Reply-To: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 qemu-stable@nongnu.org, Masaki Kimura <masaki.kimura.kz@gmail.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=masaki.kimura.kz@gmail.com; helo=mail-pf1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:49:53 -0500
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

In the current software segmentation path, FIN and PSH are cleared on
the internal copy of the TCP header to avoid closing the stream or
pushing data early. However, the final segment is also sent with both
bits cleared, so FIN and PSH are lost even when requested by the guest.

Save the original bits and restore them before checksumming the
segment that consumes the final byte, for both IPv4 and IPv6.

Fixes: 02ef5fdc092b ("hw/net/net_tx_pkt: Implement TCP segmentation")
Cc: qemu-stable@nongnu.org
AI-used-for: code
Signed-off-by: Masaki Kimura <masaki.kimura.kz@gmail.com>
---
 hw/net/net_tx_pkt.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/hw/net/net_tx_pkt.c b/hw/net/net_tx_pkt.c
index c331628134..23fafb9d37 100644
--- a/hw/net/net_tx_pkt.c
+++ b/hw/net/net_tx_pkt.c
@@ -606,7 +606,8 @@ static bool net_tx_pkt_tcp_fragment_init(struct NetTxPkt *pkt,
                                          size_t *l4hdr_len,
                                          int *src_idx,
                                          size_t *src_offset,
-                                         size_t *src_len)
+                                         size_t *src_len,
+                                         uint8_t *last_flags)
 {
     struct iovec *l4 = fragment + NET_TX_PKT_PL_START_FRAG;
     size_t bytes_read = 0;
@@ -638,6 +639,7 @@ static bool net_tx_pkt_tcp_fragment_init(struct NetTxPkt *pkt,
            *src_offset);
 
     th = l4->iov_base;
+    *last_flags = th->th_flags & (TH_FIN | TH_PUSH);
     th->th_flags &= ~(TH_FIN | TH_PUSH);
 
     *pl_idx = NET_TX_PKT_PL_START_FRAG + 1;
@@ -744,6 +746,7 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
     int src_idx, dst_idx, pl_idx;
     size_t src_offset;
     size_t fragment_offset = 0;
+    uint8_t last_flags = 0;
     struct virtio_net_hdr virt_hdr = {
         .flags = pkt->virt_hdr.flags & VIRTIO_NET_HDR_F_NEEDS_CSUM ?
                  VIRTIO_NET_HDR_F_DATA_VALID : 0
@@ -759,7 +762,8 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
     case VIRTIO_NET_HDR_GSO_TCPV4:
     case VIRTIO_NET_HDR_GSO_TCPV6:
         if (!net_tx_pkt_tcp_fragment_init(pkt, fragment, &pl_idx, &l4hdr_len,
-                                          &src_idx, &src_offset, &src_len)) {
+                                          &src_idx, &src_offset, &src_len,
+                                          &last_flags)) {
             return false;
         }
         break;
@@ -788,6 +792,13 @@ static bool net_tx_pkt_do_sw_fragmentation(struct NetTxPkt *pkt,
         switch (gso_type) {
         case VIRTIO_NET_HDR_GSO_TCPV4:
         case VIRTIO_NET_HDR_GSO_TCPV6:
+            if (fragment_offset + fragment_len + l4hdr_len ==
+                pkt->payload_len) {
+                struct tcp_hdr *th =
+                    fragment[NET_TX_PKT_PL_START_FRAG].iov_base;
+
+                th->th_flags |= last_flags;
+            }
             net_tx_pkt_tcp_fragment_fix(pkt, fragment, fragment_len, gso_type);
             net_tx_pkt_do_sw_csum(pkt, fragment + NET_TX_PKT_L2HDR_FRAG,
                                   dst_idx - NET_TX_PKT_L2HDR_FRAG,

-- 
2.56.1


