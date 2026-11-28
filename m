Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4B8606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 12:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SW89Y5/C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXHw7-0002j1-9q; Sat, 28 Nov 2026 07:53:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xXHw5-0002is-BJ
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 07:53:49 -0500
Received: from mail-pj2-x03.google.com ([2607:f8b0:4864:39::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xXHw3-0005cS-Ij
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 07:53:49 -0500
Received: by mail-pj2-x03.google.com with SMTP id
 d9443c01a7336-2f08b80a840so52082725ad.1
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 04:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795870426; x=1796475226; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WuWvEw2QLQ2XMuD44/bQO3yEfh48ZqLIVi7p5yrgUFI=;
 b=SW89Y5/C5Ago2R7Uq71mPkum4IE5Xfk5JB8CIFGGe0gvGmYvX08j5iiq11ETSAGSQH
 OssXkwuqYTyuahP4Kc67HP/ywPq58fSK0FUdr7s1sBaHa+HWnW1lMsxWjaLaMsalc3DA
 SVATo4AVK87DSPA1d594hAfoiTuqXmsaJGE0rfG113E+3mRAZ4iuwXHT6FzJKnIWS4Pv
 8PhF7xbRKJx4T9A4AAnQ8C9039T5limmD3G8bkrCuwp+ZTCqzKI0bczMd1I5Hnlo2p42
 tjhT1MNCrRzE/WGoo2Ob+vJmdYzEfKiDchLyxtY2LosgPzZwbmBoC2ZU0kn1OB0kLQHg
 4tyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795870426; x=1796475226;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WuWvEw2QLQ2XMuD44/bQO3yEfh48ZqLIVi7p5yrgUFI=;
 b=lX1Q8LXp+uCOv68jZWP/tzDomoQ6OkD5+TAWJfEclapMffATpq/efUNm0rfM5wYVzz
 Reprha++OwgjSqGU51vKkQael/LSm7HyJ57wyvxivmEcvs/nt8hgx8YPno6hwzmoi4zM
 FPERfCvEB+Uh6V35LQgfBk/j2pfdSqr5YkrI+KFUu/oZZEsu3SYqNQpi/BwdSdUvNkr4
 iuSdpauycuOpQD9FSp25MYTlPuGtLT839uCvQ9ceOJ0dI1ShZp5dyyVgQ/fFG0kwfvv4
 sc2vv0h9xQ9G1Q5xSU2uob+HNvhu6g25S7RcCZMXEFnrAZpNXBm1P75bNZV0Dgf8H4q3
 izBQ==
X-Gm-Message-State: APuU4Z+aS53QMY7DdfSMrpL5TxzSt1sZ9vaDaewPURTUpuz+zaus/oHe
 vZJDMUpFYxioYnJZdXhaUS2aM7JsZUS2RuXPItJOtw+JYV11hx62fw2+GLypVJQtxPU=
X-Gm-Gg: AZFdTZcl+ZIxMwKKCZ/eabtMw+5deWGGO73n3mQVjQXnHcLgElUqk4PEftM6vebamc7
 vCThnHcucIN/L4VRZhSV+CcKSIPk/MQGgDoZAN67OE+arS2hj2r3CIwn1vaZ+yYUCyd5/a5cIXI
 PzcUwRVg48861GI1xs46yEDw68vsK5UWL8d3r+4PeMiPd/pzozDVwserDbM5G1WmQmyIF5B1GWD
 2PR3qQHkfQV4rNWXzm+Y/2qoFSAelHfObE+ilFeGCLUUU4eDG6Jfmc1+ENa95n7MSYaOOMISR9M
 Om8/2B656FRfAKAvqeSDWDZ8OpZqaM7un746h9n8tCLEcmxYdGGug5aCbtbfExNi+SE6HO0JdDs
 k/c8JI3DEQ+PUVYEZDaIKIseNfyxij9xZr0SE/kgRum940Z/dRym1zxry9Tq8SIXM3eMe8eEk8W
 J4j4Nelgx7Yl00TtJVD6mfQygmwsauU8i1h8AYLaIs9/jjrEnOIGE+aEFzUV6PJFcc+WWHy0Fyy
 J8C7m2plPn8O4+ZGNb/mHwokw9ASKcEMPJvoD1HZCh9e45v7FaS98OsGPYGMnFtBlWK1pCWK9Lw
 0r/BbsFkjuhlOaAD4qDpRIMF+w==
X-Received: by 2002:a17:90b:3c05:b0:3b5:35eb:5e9d with SMTP id
 98e67ed59e1d1-3b535eb601bmr6579995a91.3.1795870425713; 
 Sat, 28 Nov 2026 04:53:45 -0800 (PST)
Received: from nixos ([2409:8a28:ae4:7f20:c549:2fb1:e189:bced])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm44682766a91.1.2026.11.28.04.53.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 04:53:45 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 0/2] tests/qtest: add functional virtio-serial coverage
Date: Sat, 28 Nov 2026 12:53:24 +0000
Message-ID: <20261128125326.1087986-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::3;
 envelope-from=w1355457260@gmail.com; helo=mail-pj2-x03.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add functional qtests for virtio-serial.  The first patch verifies the
advertised features and the maximum number of ports in the config space.
The second patch sends a small buffer through the port 0 transmit
virtqueue and verifies that the host chardev receives it.

The data path test exercises the non-multiport backward-compatible path.
Multiport and control queue coverage is left for follow-up work.

Testing:
- built qemu-system-x86_64 and qos-test
- ran the virtio-serial qtest group three consecutive times; all runs
  passed 4/4:
    QTEST_QEMU_BINARY=./build/qemu-system-x86_64 \
        ./build/tests/qtest/qos-test -p \
        /x86_64/pc/i440FX-pcihost/pci-bus-pc/pci-bus/virtio-serial-pci/virtio-serial/virtio-serial-tests
- the group covers console-config, console-write, serialport-config
  and hotplug
- confirmed no temporary /tmp/qtest-virtio-serial-* files remain after
  the test runs

Signed-off-by: Zixin Wang <w1355457260@gmail.com>

Zixin Wang (2):
  tests/qtest/virtio-serial: check config space and features
  tests/qtest/virtio-serial: exercise console data path

 tests/qtest/virtio-serial-test.c | 115 +++++++++++++++++++++++++++++--
 1 file changed, 108 insertions(+), 7 deletions(-)


base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
-- 
2.54.0


