Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27176606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jazMFbOm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcku0-0006fl-Bn; Sun, 13 Dec 2026 09:50:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj50-0000L6-J4
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:34 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4y-00025i-19
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:30 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so877437b3a.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 04:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797166404; x=1797771204; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MOuKg6yxqeFvz3TP1O03EirW8h1xk19TMPfzkyvyc58=;
 b=jazMFbOmCMJirkB5Eh8SuyZbBGXFYsybc83fsFNrXxzXxP3jf2+XPKeRLN13EW4UAU
 fAIiEkVhPMXHxBO+4Hk4kYRuqy21bQ+x177zhXxZDOGi7Jk+PQZ5roBBUd1yhPz01vDF
 cufkht5LbYuh+nBigJR0Vv/V0MR2Po0aQ0AAtCkrfxvEOdYXkEP1W6Rp9D4b1K0UZgu6
 agttgovy7apMsD9aHr7bbWvfXFge3WRiLS1p4XGvqIBs2JfOCV7sCYsbjkX70wWtw1oS
 iM+7hUASn0x65bIp3LRzj0fbJKTBITr0jwbP4UP65DVIRVMotiU0ZbTd5G3h7BXv26jZ
 ABCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797166404; x=1797771204;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MOuKg6yxqeFvz3TP1O03EirW8h1xk19TMPfzkyvyc58=;
 b=DzvVEtxe2niotatIdWh7vCIuZX9jy7mfI+gRwbt1YKVVR//YFRKidjoogUGh7Dr00y
 c5V7hryKKwJtbxBFEdw2eFK90pPCTDq0MjDAqCZPGgDaW2QumIfNI7/hrgnzx4jgYHEE
 EjCbsnDT5iQQYd+jkKIzUsa3O0tujFcmfeHlfrTBZ9KZ9fF4j+SLwyDkNOfyKw44LoDC
 BUvoL3iF/ZQ6re18/aP1Ni6acRSVDTMK0x7JtwKh3PBLbMTryXqbGDyiCf2rh1WT2W6L
 NWilEmLLDIufTOgasKt5Y6od5bRp0VBwoPiW3T8LBokCkBamvvj3NhbVYjQnz0O18tt1
 z51A==
X-Gm-Message-State: AB4q+uG49dTx8JlzuFKkm5/st4Rc+xJzSxOXXjuO5NhrLIlCgJ751w+k
 gFb7H5IaCXju7cw3gDduLQhYJSwgZaUH9KTrfpRVTB9p2JCWWxzZPh9z
X-Gm-Gg: AZFdTZf8bZ3c1spnEKV0aF6gG1P14PQy0lhia2yX480mDscxwLOD1C02c7OPigBrjyb
 rewR9a/dmpEZP5cNLTy82ZAazv0uYIF94FkzmvLF6VDU77ypaeoFf8HYqpPlgaWvu5jkJ8W2y4N
 OlvKKMLzvC0Dp1GNeKhuIw86/ZsW+pbag/zTPLgJyW3u6GvPMXzsizjl55LYfKKimTEhdHKgSE1
 6rocDTm+q62JEcrm7SOF+0EuhIwYYoBGz4ditDko7rqH0Z/hZs7FeQwElZ8wt9fo5BLYzdRrPFg
 TVsAa2VrOh9ipDXSS2/mhozn4iomF/kbHWI5XhBqGgMTev6SMjzKRBq8Y8X7lebYeQG6siHZaJ3
 qa/imIWregjcE7bp5VM6fq5OfSN09TIU1PwIfSD3TkUWAcJcEtdZ6Hzno96+DKwMFNC/cAdvxhy
 Q/O3xbzfYwuFmkvhtzqBjWlBqUWZn20cwKVoxSY6NNUvqh0txmsJdxlan9PBi9eYK7cDuNJx2RH
 7/zZXk2c7vE93cAST6TBexvGR8wzXA3EUlXoNNfbXBBOK79MTyn+aiPoZTo+GO3/2g7L/caSS1Y
 dufbIJuJUEFJrEeYyty1LNDy+M9qd1dd0ZAvC2NKZFdo9hRy9nQPcUzBG7OADj7Z4RTTjgPsmRQ
 v1/xpwmPxEquY7z9NchME
X-Received: by 2002:a17:90a:ec8b:b0:3b4:c0a:9b01 with SMTP id
 98e67ed59e1d1-3b8e06cb334mr2237729a91.35.1797166404442; 
 Sun, 13 Dec 2026 04:53:24 -0800 (PST)
Received: from mksrv01.blvr.hmlab (KD027093035128.au-net.ne.jp. [27.93.35.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm12110053a91.6.2026.12.13.04.53.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:53:24 -0800 (PST)
From: Masaki Kimura <masaki.kimura.kz@gmail.com>
Date: Sun, 13 Dec 2026 21:53:01 +0900
Subject: [PATCH 6/6] tests/qtest/vmxnet3: Check oversized TCPv4 and TCPv6
 TSO requests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-net-tx-tso-qtest-v1-6-412f1db0be54@gmail.com>
References: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
In-Reply-To: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Masaki Kimura <masaki.kimura.kz@gmail.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=masaki.kimura.kz@gmail.com; helo=mail-pf1-x42b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:50:02 -0500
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

On vmxnet3, a TX descriptor can complete even when no frame reaches
the backend.

Add TCPv4 and TCPv6 TSO tests to verify this behavior, reusing the
POSIX socketpair setup from e1000e-test.c. Attach the socket backend
only to the TSO cases so the existing PCI test remains independent.

The tests verify:

- Submitting 65536 bytes of TCP data at MSS 1440 for both TCPv4 and
  TCPv6, confirming TX completion on the completion ring, and
  receiving all 46 frames on the non-GSO socket backend.
- Correct frame lengths, sequence numbers, flags, checksums, IPv4 IDs,
  and payload contents, with no extra frames left pending.

AI-used-for: tests
Signed-off-by: Masaki Kimura <masaki.kimura.kz@gmail.com>
---
 tests/qtest/vmxnet3-test.c | 258 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 258 insertions(+)

diff --git a/tests/qtest/vmxnet3-test.c b/tests/qtest/vmxnet3-test.c
index a81025252c..a789fe328a 100644
--- a/tests/qtest/vmxnet3-test.c
+++ b/tests/qtest/vmxnet3-test.c
@@ -12,6 +12,11 @@
 #include "qemu/module.h"
 #include "libqos/qgraph.h"
 #include "libqos/pci.h"
+#ifndef CONFIG_WIN32
+#include "net/eth.h"
+#include "qemu/sockets.h"
+#include "hw/net/vmxnet3.h"
+#endif
 
 typedef struct QVmxnet3 QVmxnet3;
 
@@ -43,6 +48,259 @@ static void *vmxnet3_create(void *pci_bus, QGuestAllocator *alloc, void *addr)
     return &vmxnet3->obj;
 }
 
+#ifndef CONFIG_WIN32
+/*
+ * The socket backend uses a POSIX socketpair.
+ * Socket setup and teardown adapted from e1000e-test.c (LGPL-2.1-or-later).
+ * Copyright (c) 2015 Ravello Systems LTD
+ * Developed by Daynix Computing LTD
+ */
+static void data_test_clear(void *sockets)
+{
+    int *test_sockets = sockets;
+
+    close(test_sockets[0]);
+    qos_invalidate_command_line();
+    close(test_sockets[1]);
+    g_free(test_sockets);
+}
+
+static void *data_test_init(GString *cmd_line, void *arg)
+{
+    int *test_sockets = g_new(int, 2);
+    int ret = socketpair(PF_UNIX, SOCK_STREAM, 0, test_sockets);
+
+    g_assert_cmpint(ret, !=, -1);
+
+    g_string_append_printf(cmd_line, " -netdev socket,fd=%d,id=hs0 ",
+                           test_sockets[1]);
+
+    g_test_queue_destroy(data_test_clear, test_sockets);
+    return test_sockets;
+}
+
+static void recv_exact(int fd, void *buf, size_t len)
+{
+    GPollFD pfd = { .fd = fd, .events = G_IO_IN };
+    uint8_t *p = buf;
+
+    while (len) {
+        int n;
+
+        g_assert_cmpint(RETRY_ON_EINTR(g_poll(&pfd, 1, 5000)), ==, 1);
+        n = RETRY_ON_EINTR(recv(fd, p, len, 0));
+        g_assert_cmpint(n, >, 0);
+        p += n;
+        len -= n;
+    }
+}
+
+static void vmxnet3_send_tso(QPCIDevice *dev, QGuestAllocator *alloc,
+                             uint64_t addr, size_t len, size_t hdr, int mss)
+{
+    enum { count = VMXNET3_RING_SIZE_ALIGN, chunk = 8192 };
+    struct {
+        struct Vmxnet3_TxQueueDesc tx;
+        struct Vmxnet3_RxQueueDesc rx;
+    } queues = { 0 };
+    struct Vmxnet3_DriverShared shared = { 0 };
+    struct Vmxnet3_TxDesc ring[count] = { 0 };
+    struct Vmxnet3_TxCompDesc comp;
+    QTestState *qts = dev->bus->qts;
+    QPCIBar bar0, bar1;
+    uint64_t ds = guest_alloc(alloc, sizeof(shared));
+    uint64_t table = guest_alloc(alloc, sizeof(queues));
+    uint64_t tx = guest_alloc(alloc, sizeof(ring));
+    uint64_t tc = guest_alloc(alloc, count * sizeof(comp));
+    size_t rx_size = count * sizeof(struct Vmxnet3_RxDesc);
+    uint64_t rx = guest_alloc(alloc, 2 * rx_size);
+    size_t rc_size = 2 * count * sizeof(struct Vmxnet3_RxCompDesc);
+    uint64_t rc = guest_alloc(alloc, rc_size);
+    unsigned tail = 0;
+
+    qpci_device_enable(dev);
+    bar0 = qpci_iomap(dev, 0, NULL);
+    bar1 = qpci_iomap(dev, 1, NULL);
+
+    /* Activation requires both TX and RX queues. Leave RX buffers empty. */
+    shared.magic = cpu_to_le32(VMXNET3_REV1_MAGIC);
+    shared.devRead.misc.numTxQueues = 1;
+    shared.devRead.misc.numRxQueues = 1;
+    shared.devRead.misc.mtu = cpu_to_le32(ETH_MTU);
+    shared.devRead.misc.queueDescPA = cpu_to_le64(table);
+    shared.devRead.misc.queueDescLen = cpu_to_le32(sizeof(queues));
+    shared.devRead.intrConf.numIntrs = 1;
+    queues.tx.conf.txRingBasePA = cpu_to_le64(tx);
+    queues.tx.conf.txRingSize = cpu_to_le32(count);
+    queues.tx.conf.compRingBasePA = cpu_to_le64(tc);
+    queues.tx.conf.compRingSize = cpu_to_le32(count);
+    queues.rx.conf.rxRingBasePA[0] = cpu_to_le64(rx);
+    queues.rx.conf.rxRingSize[0] = cpu_to_le32(count);
+    queues.rx.conf.rxRingBasePA[1] = cpu_to_le64(rx + rx_size);
+    queues.rx.conf.rxRingSize[1] = cpu_to_le32(count);
+    qtest_memset(qts, tc, 0, count * sizeof(comp));
+    qtest_memset(qts, rc, 0, rc_size);
+    qtest_memset(qts, rx, 0, 2 * rx_size);
+    queues.rx.conf.compRingBasePA = cpu_to_le64(rc);
+    queues.rx.conf.compRingSize = cpu_to_le32(2 * count);
+    qtest_memwrite(qts, ds, &shared, sizeof(shared));
+    qtest_memwrite(qts, table, &queues, sizeof(queues));
+    qpci_io_writel(dev, bar1, VMXNET3_REG_DSAL, ds);
+    qpci_io_writel(dev, bar1, VMXNET3_REG_DSAH, ds >> 32);
+    qpci_io_writel(dev, bar1, VMXNET3_REG_CMD, VMXNET3_CMD_ACTIVATE_DEV);
+    g_assert_cmpuint(qpci_io_readl(dev, bar1, VMXNET3_REG_CMD), ==, 0);
+
+    /* The first descriptor carries the TSO metadata for the entire chain. */
+    g_assert_cmpuint(len, <=, (count - 1) * chunk);
+    ring[0].om = VMXNET3_OM_TSO;
+    ring[0].msscof = mss;
+    ring[0].hlen = hdr;
+    for (size_t off = 0; off < len; off += chunk) {
+        struct Vmxnet3_TxDesc *desc = &ring[tail++];
+
+        desc->addr = cpu_to_le64(addr + off);
+        desc->len = MIN(chunk, len - off);
+        desc->gen = VMXNET3_INIT_GEN;
+        desc->eop = off + chunk >= len;
+        desc->cq = desc->eop;
+        desc->val1 = cpu_to_le32(desc->val1);
+        desc->val2 = cpu_to_le32(desc->val2);
+    }
+    qtest_memwrite(qts, tx, ring, sizeof(ring));
+    qpci_io_writel(dev, bar0, VMXNET3_REG_TXPROD, tail);
+    qtest_memread(qts, tc, &comp, sizeof(comp));
+    comp.val1 = le32_to_cpu(comp.val1);
+    comp.val2 = le32_to_cpu(comp.val2);
+    g_assert_cmpuint(comp.gen, ==, VMXNET3_INIT_GEN);
+    g_assert_cmpuint(comp.txdIdx, ==, tail - 1);
+
+    qpci_io_writel(dev, bar1, VMXNET3_REG_CMD, VMXNET3_CMD_QUIESCE_DEV);
+    qpci_iounmap(dev, bar1);
+    qpci_iounmap(dev, bar0);
+    guest_free(alloc, rc);
+    guest_free(alloc, rx);
+    guest_free(alloc, tc);
+    guest_free(alloc, tx);
+    guest_free(alloc, table);
+    guest_free(alloc, ds);
+}
+
+/* Fold network-order words independently of the device checksum code. */
+static unsigned sum_words(const uint8_t *p, size_t len, unsigned sum)
+{
+    while (len >= 2) {
+        sum += lduw_be_p(p);
+        p += 2;
+        len -= 2;
+    }
+    if (len) {
+        sum += *p << 8;
+    }
+    while (sum >> 16) {
+        sum = (sum & UINT16_MAX) + (sum >> 16);
+    }
+    return sum;
+}
+
+static void vmxnet3_tso(QVmxnet3 *d, int *sockets, QGuestAllocator *alloc,
+                        bool ipv6)
+{
+    enum { payload = 65536, mss = 1440 };
+    size_t ip_len = ipv6 ? sizeof(struct ip6_header) : sizeof(struct ip_header);
+    size_t tcp = ETH_HLEN + ip_len;
+    size_t hdr = tcp + sizeof(struct tcp_hdr);
+    size_t len = hdr + payload;
+    g_autofree uint8_t *buf = g_malloc0(len);
+    uint64_t addr = guest_alloc(alloc, len);
+    uint8_t segment[ETH_HLEN + ETH_MTU];
+    GPollFD pfd = { .fd = sockets[0], .events = G_IO_IN };
+    struct tcp_hdr th = {
+        .th_off = sizeof(th) / sizeof(uint32_t),
+        .th_flags = TH_ACK | TH_CWR | TH_FIN | TH_PUSH,
+    };
+
+    g_assert_cmpuint(hdr + mss, <=, sizeof(segment));
+
+    /* A valid MSS, but the entire request exceeds the IP length limit. */
+    memset(buf, 0xff, ETH_ALEN);
+    buf[ETH_ALEN] = 0x02;
+    stw_be_p(buf + offsetof(struct eth_header, h_proto),
+             ipv6 ? ETH_P_IPV6 : ETH_P_IP);
+    buf[ETH_HLEN] = ipv6 ? 0x60 : 0x45;
+    buf[ETH_HLEN + (ipv6 ? offsetof(struct ip6_header, ip6_nxt) :
+                           offsetof(struct ip_header, ip_p))] = IP_PROTO_TCP;
+    memcpy(buf + tcp, &th, sizeof(th));
+    for (size_t i = 0; i < payload; i++) {
+        buf[hdr + i] = i ^ (i >> 8);
+    }
+    qtest_memwrite(d->dev.bus->qts, addr, buf, len);
+
+    vmxnet3_send_tso(&d->dev, alloc, addr, len, hdr, mss);
+
+    for (size_t off = 0; off < payload; off += mss) {
+        size_t size = MIN(mss, payload - off);
+        uint32_t frame_len;
+        uint8_t *ip = segment + ETH_HLEN;
+        unsigned flags = TH_ACK;
+        size_t tcp_len = sizeof(th) + size;
+
+        recv_exact(sockets[0], &frame_len, sizeof(frame_len));
+        g_assert_cmpuint(be32_to_cpu(frame_len), ==, hdr + size);
+        recv_exact(sockets[0], segment, hdr + size);
+        if (ipv6) {
+            size_t plen = offsetof(struct ip6_header, ip6_plen);
+
+            g_assert_cmpuint(lduw_be_p(ip + plen), ==, tcp_len);
+        } else {
+            struct ip_header h;
+
+            memcpy(&h, ip, sizeof(h));
+            g_assert_cmpuint(be16_to_cpu(h.ip_len), ==, ip_len + tcp_len);
+            g_assert_cmpuint(be16_to_cpu(h.ip_id), ==, off / mss);
+            g_assert_cmpuint(sum_words(ip, ip_len, 0), ==, UINT16_MAX);
+        }
+        memcpy(&th, segment + tcp, sizeof(th));
+        g_assert_cmpuint(be32_to_cpu(th.th_seq), ==, off);
+        if (!off) {
+            flags |= TH_CWR;
+        }
+        if (off + size == payload) {
+            flags |= TH_FIN | TH_PUSH;
+        }
+        g_assert_cmpuint(th.th_flags, ==, flags);
+        /* Both addresses in the TCP pseudo-header are zero. */
+        g_assert_cmpuint(sum_words(segment + tcp, tcp_len,
+                                   IP_PROTO_TCP + tcp_len), ==, UINT16_MAX);
+        g_assert_cmpmem(segment + hdr, size, buf + hdr + off, size);
+    }
+    g_assert_cmpint(RETRY_ON_EINTR(g_poll(&pfd, 1, 0)), ==, 0);
+    guest_free(alloc, addr);
+}
+
+static void test_vmxnet3_tso4(void *obj, void *data, QGuestAllocator *alloc)
+{
+    vmxnet3_tso(obj, data, alloc, false);
+}
+
+static void test_vmxnet3_tso6(void *obj, void *data, QGuestAllocator *alloc)
+{
+    vmxnet3_tso(obj, data, alloc, true);
+}
+
+static void vmxnet3_register_tso(void)
+{
+    QOSGraphTestOptions opts = {
+        .before = data_test_init,
+        .edge.extra_device_opts = "netdev=hs0",
+    };
+
+    qos_add_test("tso4", "vmxnet3", test_vmxnet3_tso4, &opts);
+    qos_add_test("tso6", "vmxnet3", test_vmxnet3_tso6, &opts);
+}
+
+libqos_init(vmxnet3_register_tso);
+#endif
+
 static void vmxnet3_register_nodes(void)
 {
     QOSGraphEdgeOptions opts = {

-- 
2.56.1


