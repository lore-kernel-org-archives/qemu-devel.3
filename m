Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C75606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/rH+ISR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xckty-0006fT-1C; Sun, 13 Dec 2026 09:50:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4g-0000IQ-SO
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:10 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <masaki.kimura.kz@gmail.com>)
 id 1xcj4f-0008ML-13
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:53:10 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so1119959a91.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 04:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797166387; x=1797771187; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bi3LajUjmkorf8tJGeY4a3e2fPAKI2wjMWT2+OG7ppI=;
 b=x/rH+ISRm2f+UddNNb8dnrf09uOe+xiQOGg/Nj8Z+eNHybL6SykZAWaVLZl6Fhs/yc
 ZKrdkEJSRnKAGMBPWhqfZZdCxVh2mdasrRb73UIkJz1Yje062XhjTqkK/TNnu3ZluTse
 R0Q9iJ/3VP86cGCF3m00hr4cQBuBJMXtcZEoSJx0LbVEsx+WRQ5a0O5T75r8B1xjjF/o
 +K6ddtu7ZVXCU6fqUCooIlR9jWAuqSy9L8jVhtkze7VAMRzg4zsdRE55MeFijghcIBIf
 6a8H2jFZlF/FuskNWWeA81QUjBu9TFWmztLFVNyxr/V6VQvDopPQm/8gxP18JaryDhqD
 5RgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797166387; x=1797771187;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bi3LajUjmkorf8tJGeY4a3e2fPAKI2wjMWT2+OG7ppI=;
 b=mOIjxnkJGF1f+kdpQBqZXwjpcxbtkMeTX/wJExNH1mkQXcEkg39QMKHlSbMelovoqQ
 GvA4xyKCWP4zyYgfVK+U5ddrhyYFIiY/sZnlKpQr+3UAPcaeVwLo6Syg41qMablFli7Z
 EyK/+Y0rcuJ2EuuoQunR+qt3EmrJi5GnIuMvIlAWSSaRhY2LKPBwUwiblNSr7NpwOsZ0
 pTcfSYDjKWae6AL5tSl9Zg+dKXxLKLlOq93qWbmtecx/s1k5fDJhHASQNNGhZC76jGom
 NDFMNvshxcwqQfMDFcARtoJVDY8oX+fI0lyWR61LYTSdSR0PBdHBvHBOQBZS3QrA/X+y
 R22g==
X-Gm-Message-State: AB4q+uEXiEENNkRK4AoGhZDukRhyGYQFlV76CdpuWQpbVrkzmLt9y4jy
 lneCMJnrIEMAOPmYl0SKxOpmx2dLQ1477H7i7XBwzaa89gL31RwWgaWP
X-Gm-Gg: AZFdTZfBI4qUmJHSWM2C3f7n9XjhzCSi29jsNQMgbFIrT50ZUeyFSLKu9nYjh+JQi4L
 4ErN7/QDOIO60L5Vcs0ERBEAQpZT4IaGu9xdZpOZVe/lMH5jp8GStxupHaDKOniomrMrVf4rz02
 JHnp7V0U5mwcM2YLcmlgxew7pE0JWsD/PU0IfVhowLXIqwTWzK0b6otkFJeiR6pfdAlsAGcx3SN
 FAlVd6Q4g80nvkiE9o4hgt7vD0h7Vop9WNiOqKd/UesJ3QlOED+fsSGbJKcHkTiJkU140mR5hGD
 F7eMJdiGbxT/3E0R/LEtuTLdyclTE/0tCZ4Q+KNw8+GJ8p1Rcv0WRnPTwpPc8kUVIg92+alo3Je
 /hpdFmOEnIgj51UquCd/YdyyJ+IydCU6lp32llV0SDPMBlpryG57xvkSFetCbCyuM5OT0XnTFsc
 p4tWMng4TqKoVZp2QPHZP2NnMgRAe7ZzmGgG7QBDmMgrvUGCE2vd4ICpWEpdusAXp9tqzS/Iadb
 rrUZn/+IxbOzBI7M3Snen/03OzE0dcsDoZ3JLj4WacVL8/3Oz1iPBE73lrc2qNSjdIWweq6f5JN
 prYx3Xh81//hxESbG3Kle520K7Hd9GcYA8yToWtwzH1Wqv7fhe4M2hZvERWW79gCHhRJku18AA=
 =
X-Received: by 2002:a17:90b:1fc3:b0:3b3:be94:8ddc with SMTP id
 98e67ed59e1d1-3b8e9fd8957mr2075156a91.12.1797166386909; 
 Sun, 13 Dec 2026 04:53:06 -0800 (PST)
Received: from mksrv01.blvr.hmlab (KD027093035128.au-net.ne.jp. [27.93.35.128])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm12110053a91.6.2026.12.13.04.53.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:53:06 -0800 (PST)
From: Masaki Kimura <masaki.kimura.kz@gmail.com>
Subject: [PATCH 0/6] net/tx_pkt: Segment large TCP requests and retain GSO
Date: Sun, 13 Dec 2026 21:52:55 +0900
Message-Id: <20261213-net-tx-tso-qtest-v1-0-412f1db0be54@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqEMAwF0KuEvzbQVpCZXmVwIZpqNnWmCSKId
 x/wHeBdMGkqhkwXmhxquldkih1h3qa6CuuCTEghDTHFnqs4+8luO/9czDmUd1ri9JpDCegI3yZ
 Fz6f8jPf9B4H6GchiAAAA
X-Change-ID: 20261213-net-tx-tso-qtest-0f92d1a8c0f0
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 qemu-stable@nongnu.org, Masaki Kimura <masaki.kimura.kz@gmail.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=masaki.kimura.kz@gmail.com; helo=mail-pj1-x1036.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 13 Dec 2026 09:49:52 -0500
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With LSO enabled on vmxnet3 in Windows Server 2022 and 2025 guests, an
entire TCP transmit request can be lost. NetTxPkt checks a large
segmentation request from the guest as if it were already a single IP
datagram, so the TX descriptor completes even when no frame reaches
the backend.

IPv4 total length and IPv6 payload length are both 16-bit fields, and
QEMU limits an entire IP datagram to 65535 bytes. NetTxPkt performs
both that length check and the software segmentation shared by NICs
such as vmxnet3.

This series splits oversized TCP requests into valid chunks so the
output length limit is preserved and transmission also works when the
backend does not support segmentation offload.

- Patch 1 restores FIN and PSH on the final segment of software TSO.
- Patches 2-4 split oversized TCPv4 requests, preserve GSO when
  offload is available, and extend both paths to TCPv6 without
  extension headers.
- Patches 5 and 6 add tests to verify the behavior of patches 1-4.

The tests in patches 5 and 6 can be run as follows to verify failures
on the base and passes with this series applied:
- On the base, the unit tests detect lost FIN/PSH in flags and
  rejected sends in tcp4 and tcp6 (invalid passes), and both qtests
  time out waiting for frames after TX completion.
- With the series applied, all four unit test cases and both qtests
  (six cases in total) pass.

  ninja qemu-system-x86_64 tests/unit/test-net-tx-pkt tests/qtest/qos-test
  for t in flags invalid tcp4 tcp6; do
      tests/unit/test-net-tx-pkt -p "/net-tx-pkt/$t" || echo "$t exit=$?"
  done
  export QTEST_QEMU_BINARY=./qemu-system-x86_64
  bus=/x86_64/pc/i440FX-pcihost/pci-bus-pc/pci-bus
  for t in tso4 tso6; do
      tests/qtest/qos-test -p "$bus/vmxnet3/vmxnet3-tests/$t" ||
          echo "$t exit=$?"
  done

In guest testing with Windows Server 2022 and 2025 on KVM using
vmxnet3 and TAP, rejected oversized requests dropped from 159/159 on
the base to 0/2,022 with this series, guest TX throughput recovered
from roughly 100 Mbit/s to several to over ten Gbit/s, and
bidirectional SHA-256 checks passed. With the same workload, e1000e,
igb, and RHEL 9.6 on vmxnet3 stayed within the limit on the base.

---
Masaki Kimura (6):
      net/tx_pkt: Restore FIN and PSH on the final software TSO segment
      net/tx_pkt: Segment oversized TCPv4 requests before transmission
      net/tx_pkt: Preserve GSO when splitting large TCPv4 requests
      net/tx_pkt: Split oversized TCPv6 requests without extension headers
      tests/unit: Exercise NetTxPkt TCP segmentation and GSO batching
      tests/qtest/vmxnet3: Check oversized TCPv4 and TCPv6 TSO requests

 MAINTAINERS                  |   1 +
 hw/net/net_tx_pkt.c          | 158 ++++++++++++++++++++++--
 hw/net/net_tx_pkt.h          |  10 +-
 tests/qtest/vmxnet3-test.c   | 258 +++++++++++++++++++++++++++++++++++++++
 tests/unit/meson.build       |   5 +
 tests/unit/test-net-tx-pkt.c | 285 +++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 698 insertions(+), 19 deletions(-)
---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20261213-net-tx-tso-qtest-0f92d1a8c0f0

Best regards,
-- 
Masaki Kimura <masaki.kimura.kz@gmail.com>


