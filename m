Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CC0606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oO3badwb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcktz-0006fX-FY; Sun, 13 Dec 2026 09:50:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4y-0000L2-AE
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:34 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4t-0001iN-M5
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:25 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso1196501a91.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 04:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797166402; x=1797771202; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nbOMfESkr/9XatlP8ITzl9EXDGKTrBaUFhSvkvzDTSs=;
 b=oO3badwbaa+So5ePr6/m+888wT2NWpLqRO7NXjmt25+snswNNqvINkCKBlYKxUmEIS
 faHHtJhhF6FLgK2WLynYRNhJ66+141VPPW0K7+VJWXJqQjp7bsIb1GYBnxyCP0HS3xm1
 avZ6b9sKXBJipC6rwNmsWdcSxqNNFTApfFQOKStee/nqomvU2abw2GVZGtU5vEkHlnIm
 +uoQibWu+FZaRu/F/WVf1iHK1UwOVdgDfpg/SuZLzzomz2vUUg5hmGjpQTlLgPMBSPz5
 Bw8NU7rqbDx8ITbUYaTzodMoibWbVtc61nsyqfdXvZAfTtBeF3IX8aGwVI9szd5uh8uN
 ZL7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797166402; x=1797771202;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nbOMfESkr/9XatlP8ITzl9EXDGKTrBaUFhSvkvzDTSs=;
 b=Z2zzc57JcBiayFcO5Am2OoSXiG1ryGVndOidBRoES1Ac/y23x6F+ul+/0IXQW81DjJ
 Jds0BLOe8+o6V7jfpKGdP4QAKo6ZWBTlI5g96aeYgp/7XFpfIHdKmofVfJ6IvCl8cVkQ
 6Vcr/gfE770fduYaCvfv+xXrX2i6hqEiMUrEBSubOF4N3xs32EKWmQHVmnThm5bAnpRb
 8gEdQZOYkSJQNaG3vkIg4CU9IyhV857lhwhzs0NwLm00Pvg9cujfYTW9TCGdhJPvxeVp
 XoXOuiKKJQkgK2MQEdNV2Lbw6pj0PVDlmC4CQgA2+8dUz+wf/mBEV+6F5yMcophTktrW
 cZig==
X-Gm-Message-State: AB4q+uEtKfKux0sZhbUjakb05UAdnlAoYjaJ9FN/KKUyWfNKJFrcFIvQ
 aT9+udaS+f7/ZRTvOEI3Xxc702o7hRr9MQsfOGlJpkvi1+7rf2OIhLlI
X-Gm-Gg: AZFdTZcD4LgAiCWVhMuuKDon6h1FIknT+nLeQmy+VPWocC6KqwcQgtN+2BspWOqZBK8
 KvFcU85ZCgUZHxbC9ElOueBmLEq1IR2tulkaOPDmJJzSjnxSDwez9LfdJpps8au4VtVnyvlblh3
 RYWKWjihZfLD/gKrsPkmLQv9cru2d0ArTJczZxCWIZI9pWkGdeYvxpjCaxpYrQwUzAze8gZ+EdI
 y7amEQAfgaYWF/RJ3KHe9kS7fDnpDlJcgNnArSTW2qJEEeAJYn2H9fNBHL2mqLPGMvA8l1+Y8Hg
 CNd8Y/YwzjQQn2zl60hvGBxTEo79F3aSHnxF0uqyoOmHUh3LT9UurvE/XQXuKYJE+vOobjT4ZL9
 OseS7Ky7i46RZhNc1RkmNID+lLLPD7NK/OMy1rIpoT1hkliPBtPbl9V/wBDEs27nJc+hCYtaw9I
 6EaU/OlO47O4lMvIsnKgKIxHeAQ4GHjdN2nam0aMuytynYopT3s/Rf6PTqzCy9FpWV8e3QtdN7B
 9gZBR3ubwpdw7BQ8otg1cJsz9nnVP6VtZM8cc1tShNdQey8V6WdIOrGc0VsbNlskA9Z/gP1aIqh
 q2Sh4HTSxalli0PmoqoloPaI7bkl5Les6Vn0vy1SOS1cB8cTMaIWd2i20+W8wLRKkKA4vP+XMA=
 =
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id
 98e67ed59e1d1-3b8ea010227mr2444917a91.12.1797166401965; 
 Sun, 13 Dec 2026 04:53:21 -0800 (PST)
Received: from mksrv01.blvr.hmlab (KD027093035128.au-net.ne.jp. [27.93.35.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm12110053a91.6.2026.12.13.04.53.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:53:21 -0800 (PST)
From: Masaki Kimura <masaki.kimura.kz@gmail.com>
Date: Sun, 13 Dec 2026 21:53:00 +0900
Subject: [PATCH 5/6] tests/unit: Exercise NetTxPkt TCP segmentation and GSO
 batching
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-net-tx-tso-qtest-v1-5-412f1db0be54@gmail.com>
References: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
In-Reply-To: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Masaki Kimura <masaki.kimura.kz@gmail.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=masaki.kimura.kz@gmail.com; helo=mail-pj1-x1033.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:50:03 -0500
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

Add a unit test that drives net_tx_pkt_send_custom() with raw
fragments and a synchronous callback to verify both offload modes
without a TAP device. Specifically, it checks:

- MSS boundaries, payload contents, sequence numbers, flags, IP
  lengths, IPv4 IDs, and checksums for each emitted batch or segment.
- Transition to software checksums when a final single segment
  remains.
- Matching payload vectors with and without the virtio header.
- Fallback to software segmentation and checksums when NEEDS_CSUM is
  cleared even if offload is requested.
- Both sides of the byte, segment, and MSS limits, finely scattered
  input, invalid metadata, and IPv6 Destination Options.
- FIN and PSH restoration on ordinary-sized software TSO requests.

AI-used-for: tests
Signed-off-by: Masaki Kimura <masaki.kimura.kz@gmail.com>
---
 MAINTAINERS                  |   1 +
 tests/unit/meson.build       |   5 +
 tests/unit/test-net-tx-pkt.c | 285 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 291 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..d136f140f4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2823,6 +2823,7 @@ F: include/net/eth.h
 F: net/eth.c
 F: hw/net/net_rx_pkt*
 F: hw/net/net_tx_pkt*
+F: tests/unit/test-net-tx-pkt.c
 
 VMware
 M: Dmitry Fleytman <dmitry.fleytman@gmail.com>
diff --git a/tests/unit/meson.build b/tests/unit/meson.build
index 37b561d4a7..c1d154f23c 100644
--- a/tests/unit/meson.build
+++ b/tests/unit/meson.build
@@ -130,6 +130,11 @@ if have_system
   tests += {
     'ptimer-test': ['ptimer-test-stubs.c', meson.project_source_root() / 'hw/core/ptimer.c'],
     'test-iov': [],
+    'test-net-tx-pkt': [
+      meson.project_source_root() / 'hw/net/net_tx_pkt.c',
+      meson.project_source_root() / 'net/checksum.c',
+      meson.project_source_root() / 'net/eth.c',
+    ],
     'test-opts-visitor': [testqapi],
     'test-xs-node': [qom],
     'test-virtio-dmabuf': [meson.project_source_root() / 'hw/display/virtio-dmabuf.c'],
diff --git a/tests/unit/test-net-tx-pkt.c b/tests/unit/test-net-tx-pkt.c
new file mode 100644
index 0000000000..01404e86cd
--- /dev/null
+++ b/tests/unit/test-net-tx-pkt.c
@@ -0,0 +1,285 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#include "qemu/osdep.h"
+#include "qemu/units.h"
+#include "net/tap.h"
+#include "net/checksum.h"
+#include "net/net.h"
+#include "hw/pci/pci_device.h"
+#include "hw/net/net_tx_pkt.h"
+
+/* Raw fragments and a custom sender bypass guest DMA and the backend. */
+void *address_space_map(AddressSpace *as, hwaddr addr, hwaddr *plen,
+                        bool is_write, MemTxAttrs attrs)
+{
+    g_assert_not_reached();
+}
+
+void address_space_unmap(AddressSpace *as, void *buffer, hwaddr len,
+                         bool is_write, hwaddr access_len)
+{
+    g_assert_not_reached();
+}
+
+int qemu_get_vnet_hdr_len(NetClientState *nc)
+{
+    g_assert_not_reached();
+}
+
+ssize_t qemu_sendv_packet(NetClientState *nc, const struct iovec *iov,
+                          int iovcnt)
+{
+    g_assert_not_reached();
+}
+
+#define START_ID (UINT16_MAX - 1)
+#define START_SEQ (UINT32_MAX - 15U)
+
+typedef enum TxMode {
+    TX_SOFTWARE,
+    TX_OFFLOAD,
+    TX_NO_CSUM_REQUEST,
+} TxMode;
+
+typedef struct TxTest {
+    bool v6;
+    TxMode mode;
+    unsigned mss;
+    unsigned chunk;
+    unsigned size;
+    unsigned sent;
+    uint8_t *data;
+} TxTest;
+
+static void check_packet(void *opaque, const struct iovec *iov, int n,
+                         const struct iovec *virt, int nv)
+{
+    TxTest *t = opaque;
+    unsigned count = MIN(t->size - t->sent, t->chunk);
+    size_t ip_len = t->v6 ? sizeof(struct ip6_header) :
+                            sizeof(struct ip_header);
+    size_t tcp_len = sizeof(struct tcp_hdr) + count;
+    size_t tcp = ETH_HLEN + ip_len;
+    size_t len = tcp + tcp_len;
+    g_autofree uint8_t *buf = g_malloc(len);
+    uint8_t *ip = buf + ETH_HLEN;
+    const struct virtio_net_hdr *vh;
+    struct tcp_hdr th;
+    unsigned flags = TH_ACK;
+    uint32_t sum = IP_PROTO_TCP + tcp_len;
+
+    g_assert_cmpuint(count, >, 0);
+    g_assert_cmpint(n, >, 0);
+    g_assert_cmpint(nv, ==, n + 1);
+    g_assert_cmpuint(iov_size(virt + 1, nv - 1), ==, len);
+    g_assert_cmpuint(iov_size(iov, n), ==, len);
+    for (int i = 0; i < n; i++) {
+        g_assert_true(virt[i + 1].iov_base == iov[i].iov_base);
+        g_assert_cmpuint(virt[i + 1].iov_len, ==, iov[i].iov_len);
+    }
+    g_assert_cmpuint(iov_to_buf(iov, n, 0, buf, len), ==, len);
+    g_assert_cmpuint(virt[0].iov_len, ==, sizeof(*vh));
+    vh = virt[0].iov_base;
+    if (t->v6) {
+        g_assert_cmpuint(lduw_be_p(ip + offsetof(struct ip6_header, ip6_plen)),
+                         ==, tcp_len);
+        sum += net_checksum_add(2 * sizeof(struct in6_address),
+                                ip + offsetof(struct ip6_header, ip6_src));
+    } else {
+        struct ip_header h;
+
+        memcpy(&h, ip, sizeof(h));
+        g_assert_cmpuint(be16_to_cpu(h.ip_len), ==, ip_len + tcp_len);
+        g_assert_cmpuint(be16_to_cpu(h.ip_id), ==,
+                         (uint16_t)(START_ID + t->sent / t->mss));
+        g_assert_cmpuint(net_raw_checksum(ip, ip_len), ==, 0);
+        sum += net_checksum_add(2 * sizeof(h.ip_src),
+                                ip + offsetof(struct ip_header, ip_src));
+    }
+    memcpy(&th, buf + tcp, sizeof(th));
+    g_assert_cmpuint(be32_to_cpu(th.th_seq), ==,
+                     (uint32_t)(START_SEQ + t->sent));
+    if (!t->sent) {
+        flags |= TH_CWR;
+    }
+    if (t->sent + count == t->size) {
+        flags |= TH_FIN | TH_PUSH;
+    }
+    g_assert_cmpuint(th.th_flags, ==, flags);
+    g_assert_cmpmem(buf + tcp + sizeof(th), count, t->data + t->sent, count);
+    if (count > t->mss) {
+        g_assert_cmpuint(len + sizeof(*vh), <=, 64 * KiB);
+        g_assert_cmpuint(vh->gso_type, ==, t->v6 ? VIRTIO_NET_HDR_GSO_TCPV6 :
+                                                  VIRTIO_NET_HDR_GSO_TCPV4);
+        g_assert_cmpuint(vh->flags, ==, VIRTIO_NET_HDR_F_NEEDS_CSUM);
+        g_assert_cmpuint(vh->gso_size, ==, t->mss);
+        g_assert_cmpuint(vh->hdr_len, ==, tcp + sizeof(th));
+        g_assert_cmpuint(vh->csum_start, ==, tcp);
+        g_assert_cmpuint(vh->csum_offset, ==, offsetof(struct tcp_hdr, th_sum));
+        g_assert_cmpuint(be16_to_cpu(th.th_sum), ==,
+                         (uint16_t)~net_checksum_finish(sum));
+    } else {
+        unsigned expected = t->mode == TX_NO_CSUM_REQUEST ?
+                            0 : VIRTIO_NET_HDR_F_DATA_VALID;
+
+        g_assert_cmpuint(vh->gso_type, ==, VIRTIO_NET_HDR_GSO_NONE);
+        g_assert_cmpuint(vh->flags, ==, expected);
+        sum += net_checksum_add(tcp_len, buf + tcp);
+        g_assert_cmpuint(net_checksum_finish(sum), ==, 0);
+    }
+    t->sent += count;
+}
+
+static void send_tcp(bool v6, TxMode mode, unsigned size, unsigned mss,
+                     unsigned stride, bool dest_opts, bool accept)
+{
+    struct tcp_hdr th = {
+        .th_seq = cpu_to_be32(START_SEQ),
+        .th_off = sizeof(th) / sizeof(uint32_t),
+        .th_flags = TH_ACK | TH_CWR | TH_FIN | TH_PUSH,
+    };
+    size_t ip_len = v6 ? sizeof(struct ip6_header) : sizeof(struct ip_header);
+    size_t tcp = ETH_HLEN + ip_len + (dest_opts ? 8 : 0);
+    size_t hdr = tcp + sizeof(th);
+    size_t len = hdr + size;
+    g_autofree uint8_t *buf = g_malloc0(len);
+    uint8_t *ip = buf + ETH_HLEN;
+    TxTest t = {
+        .mode = mode, .v6 = v6,
+        .mss = mss, .chunk = mss, .size = size, .data = buf + hdr,
+    };
+    struct NetTxPkt *pkt;
+    bool ok;
+
+    stw_be_p(buf + offsetof(struct eth_header, h_proto),
+             v6 ? ETH_P_IPV6 : ETH_P_IP);
+    if (v6) {
+        ip[0] = 0x60;
+        ip[offsetof(struct ip6_header, ip6_nxt)] =
+            dest_opts ? IP6_DESTINATON : IP_PROTO_TCP;
+        if (dest_opts) {
+            ip[ip_len] = IP_PROTO_TCP;
+        }
+        ip[ip_len - sizeof(struct in6_address) - 1] = 1;
+        ip[ip_len - 1] = 2;
+    } else {
+        ip[0] = 0x45;
+        ip[offsetof(struct ip_header, ip_p)] = IP_PROTO_TCP;
+        stw_be_p(ip + offsetof(struct ip_header, ip_id), START_ID);
+        stl_be_p(ip + offsetof(struct ip_header, ip_src), 0xc0000201);
+        stl_be_p(ip + offsetof(struct ip_header, ip_dst), 0xc0000202);
+    }
+    memcpy(buf + tcp, &th, sizeof(th));
+    for (unsigned i = 0; i < size; i++) {
+        t.data[i] = i % 251;
+    }
+    net_tx_pkt_init(&pkt, DIV_ROUND_UP(len, stride));
+    for (size_t pos = 0; pos < len; pos += stride) {
+        g_assert_true(net_tx_pkt_add_raw_fragment(pkt, buf + pos,
+                                                  MIN(stride, len - pos)));
+    }
+    g_assert_true(net_tx_pkt_parse(pkt));
+    ok = net_tx_pkt_build_vheader(pkt, true, true, mss);
+    g_assert_cmpint(ok, ==, mss > 0 && mss <= UINT16_MAX);
+    if (ok) {
+        if (mode == TX_NO_CSUM_REQUEST) {
+            struct virtio_net_hdr *vh = net_tx_pkt_get_vhdr(pkt);
+
+            vh->flags &= ~VIRTIO_NET_HDR_F_NEEDS_CSUM;
+        } else if (mode == TX_OFFLOAD) {
+            unsigned room = 64 * KiB - sizeof(struct virtio_net_hdr) - hdr;
+
+            t.chunk = MAX(1U, room / mss) * mss;
+        }
+        net_tx_pkt_update_ip_checksums(pkt);
+        ok = net_tx_pkt_send_custom(pkt, mode != TX_SOFTWARE,
+                                    check_packet, &t);
+    }
+    g_assert_cmpint(ok, ==, accept);
+    g_assert_cmpuint(t.sent, ==, accept ? size : 0);
+    net_tx_pkt_uninit(pkt);
+}
+
+static void test_invalid(void)
+{
+    struct NetTxPkt *pkt;
+    struct virtio_net_hdr *vh;
+    const size_t len = 65536 + ETH_HLEN;
+    g_autofree uint8_t *buf = g_malloc0(len);
+    size_t tcp = ETH_HLEN + sizeof(struct ip_header);
+    struct tcp_hdr th = { .th_off = sizeof(th) / sizeof(uint32_t) };
+    TxTest t = { 0 };
+
+    stw_be_p(buf + offsetof(struct eth_header, h_proto), ETH_P_IP);
+    buf[ETH_HLEN] = 0x45;
+    buf[ETH_HLEN + offsetof(struct ip_header, ip_p)] = IP_PROTO_TCP;
+    memcpy(buf + tcp, &th, sizeof(th));
+    net_tx_pkt_init(&pkt, 1);
+    g_assert_true(net_tx_pkt_add_raw_fragment(pkt, buf, len));
+    g_assert_true(net_tx_pkt_parse(pkt));
+    g_assert_true(net_tx_pkt_build_vheader(pkt, true, true, 1460));
+    vh = net_tx_pkt_get_vhdr(pkt);
+    vh->gso_size = 0;
+    g_assert_false(net_tx_pkt_send_custom(pkt, true, check_packet, &t));
+    vh->gso_size = 1460;
+    vh->hdr_len = tcp;
+    g_assert_false(net_tx_pkt_send_custom(pkt, true, check_packet, &t));
+    vh->hdr_len = tcp - 1;
+    g_assert_false(net_tx_pkt_send_custom(pkt, false, check_packet, &t));
+    vh->hdr_len = tcp + sizeof(th) - 1;
+    g_assert_false(net_tx_pkt_send_custom(pkt, true, check_packet, &t));
+    vh->hdr_len = tcp + sizeof(th);
+    vh->gso_type = VIRTIO_NET_HDR_GSO_UDP;
+    g_assert_false(net_tx_pkt_send_custom(pkt, false, check_packet, &t));
+    net_tx_pkt_uninit(pkt);
+}
+
+static void test_flags(void)
+{
+    for (int v6 = 0; v6 < 2; v6++) {
+        send_tcp(v6, TX_SOFTWARE, 4097, 1440, 4096, false, true);
+        send_tcp(v6, TX_SOFTWARE, 4097, 1440, 16, false, true);
+    }
+}
+
+static void test_large(gconstpointer opaque)
+{
+    bool v6 = GPOINTER_TO_INT(opaque);
+    unsigned max = ETH_MAX_IP_DGRAM_LEN - sizeof(struct tcp_hdr) -
+                   (v6 ? sizeof(struct ip6_header) : sizeof(struct ip_header));
+    unsigned mss = v6 ? 1440 : 1460;
+    unsigned batch = (v6 ? 45 : 44) * mss;
+
+    for (TxMode mode = TX_SOFTWARE; mode <= TX_OFFLOAD; mode++) {
+        send_tcp(v6, mode, max + 1, mss, 4096, false, true);
+        send_tcp(v6, mode, 261340, mss, 4096, false, true);
+        send_tcp(v6, mode, 256 * KiB, mss, 512, false, true);
+        send_tcp(v6, mode, 256 * KiB + 1, mss, 4096, false, false);
+        send_tcp(v6, mode, 256 * 256, 256, 4096, false, true);
+        send_tcp(v6, mode, 256 * 256 + 1, 256, 4096, false, false);
+        send_tcp(v6, mode, max + 1, max, 4096, false, true);
+        send_tcp(v6, mode, max + 1, max + 1, 4096, false, false);
+        send_tcp(v6, mode, max + 1, 0, 4096, false, false);
+        send_tcp(v6, mode, max + 1, 65536, 4096, false, false);
+        if (v6) {
+            send_tcp(v6, mode, max + 1, mss, 4096, true, false);
+        }
+    }
+    /* Offload without NEEDS_CSUM must fall back to software checksums. */
+    send_tcp(v6, TX_NO_CSUM_REQUEST, max + 1, mss, 4096, false, true);
+    /* Exact batch, one-byte tail and single-MSS tail. */
+    send_tcp(v6, TX_OFFLOAD, 2 * batch, mss, 4096, false, true);
+    send_tcp(v6, TX_OFFLOAD, 2 * batch + 1, mss, 4096, false, true);
+    send_tcp(v6, TX_OFFLOAD, 2 * batch + mss, mss, 4096, false, true);
+    /* Even one MSS needs more payload vectors than the sender has. */
+    send_tcp(v6, TX_SOFTWARE, 65537, mss, 16, false, true);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+    g_test_add_func("/net-tx-pkt/flags", test_flags);
+    g_test_add_func("/net-tx-pkt/invalid", test_invalid);
+    g_test_add_data_func("/net-tx-pkt/tcp4", GINT_TO_POINTER(0), test_large);
+    g_test_add_data_func("/net-tx-pkt/tcp6", GINT_TO_POINTER(1), test_large);
+    return g_test_run();
+}

-- 
2.56.1


