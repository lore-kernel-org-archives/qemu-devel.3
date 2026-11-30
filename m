Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E17F606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2oOyp7I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2Oq-0003jf-ET; Mon, 30 Nov 2026 09:30:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xY2Oj-0003iw-19
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:30:29 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xY2Of-0003G2-Ru
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:30:27 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-385c497bf94so13780333eec.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796049024; x=1796653824; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0t2NFWp7eALaWCOejGG3k3OpGnSOCnVLhGWc5sGN4co=;
 b=n2oOyp7IAEQqtJ0HfHvnBPD+5Z8YSKcdfL2lwBfZHoW6xZW1hUyAvNm7SHqmfGspPV
 1AbOibkgXQ3nGHJQH+wYJ8c5cMMobDOXZ4uaSEBEduDMOpfXDcFnVA+3q39xjKvkSImV
 HkG02HVZkIejkvWHBriRK2pTGUXgQyj1oiBu3lxHa82ksYH9iOzeSimyzDJmT18WDMJ6
 pIe1z55IJjfq+RWEcgX5xvMWeCjHu0+reXaqs3qQQ0FjT+O7zrwZxh5OleY+hKF6ruaK
 MDGlnxjw9EUFKd2Du1E2HGd7azkx0h0EDwA8jokQaNBPvIK2FEIMthatx7SB/HXMDxZm
 p9Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049024; x=1796653824;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0t2NFWp7eALaWCOejGG3k3OpGnSOCnVLhGWc5sGN4co=;
 b=r+bSxdF3LXgFzvzMAvfQET2J1Wzansl9qYpti8S75kTi/xnpNevgtaaO+g2g2jHdtg
 hFQDgEiLPiw+09OA4zHP2O517kSIPnO5qgePcyS2HM7sYP0H75pr04g0mVKsB9cKAtrK
 XCBvlcL+DniSUKzrQbp2x+SZe83XDopiI9X1ZjpJK5jQESeLaEk5Nu+nTvXcxyW9iUv4
 LWDg4YORHq5JpnDnbemOVx5UrPCz/e/MqVgfo1rKiCrXtI1w0s3gaxzw07m6FlN003/H
 MePB6SJYmhdsNW4NiLWqhMnV0OQwsV9WMuAl7U2HV5o0CbPPcZFYwZQhdfpKZj+ZV8SQ
 gn1w==
X-Gm-Message-State: APuU4Z+Z7ivYBzJH4z5yKMp2w0PRUz4IgKKPGhayNCFobOEAQtyf48Ti
 f8egEecuWwBA26fami0f3iv9SW7CmXzkl5cnDr2iOoXfPLC2kM5TtVAcCNPx5EIJOW8=
X-Gm-Gg: AZFdTZcLCoYxspTvkJeB4D8WXP8SDKvmz0mPQdcK1XW/0IqdBJX0pa/60SeXEM4Aezf
 VwsYMaLiQRGFpDFKQaCdsyNSuNyH8R188RmqyoSsqGemXZTC5LvJEw8fw2/zDpyCGfQMRefprft
 PUyxAczBNAZB6GYDa7MW8Fl4fd0cg8X+DYYsVStejQXXstDaKrqSDahljMWPmorjv03SsqOib2w
 5EZ1jrmdeDvub4cPdeIvPacy0PqnjpA2POM4gNN9oS2i1yD7lKdLgRIM25+UNWFsch6LqLcVvbV
 JJp7G3X0pY0WHtOWKL/QqGBmTvgJvuDAfPaWDTO3szJLDdrcBpw0OT3gi1SRPRBftXTGkoI3p2l
 5A6ktmCqWJrouXd0ehJ23YFe0+hjjhLjywbpfuOYzAehGv1GPx3CzLS0fCuTbDGX2lMOFPw5Cmp
 A0sx+6NgMV9rCocXiCJdDY9FZrREac7DKG+CIaNTe/Jgbjcz/sIiXPwW/4OjreD37vSfVNW1wF9
 PInscowoDaqP1KV4rXxJ0y5Lpj5qVagh//0aXAXDT5EfPGy0G1RG7QpK3oFKppb16zFI16s5FWI
 cl/BT0chBgpCuaBTE/JUTWDDUK5eFRNOXHv0fB2bqh3TBv1yJsvraHEPUSu3pVftCBdqPL1/knj
 zv8yVoFAc2a68hoIOxty6U6bNwo824HtlZRtW16UaSndu7buaWdz+Isav4oHY/gaWyMiL1umRJR
 lt7J2IZyA5PcXsCmn+EGR2fF3xNGEGbcdKNf8fIfLius/RyCyihr7C29OyrT0p2DmgmXwNdtBsw
 8c550FI
X-Received: by 2002:a05:7300:ce11:b0:381:a037:b060 with SMTP id
 5a478bee46e88-3856e63b3dfmr34558997eec.9.1796049023581; 
 Mon, 30 Nov 2026 06:30:23 -0800 (PST)
Received: from localhost.localdomain ([182.156.3.86])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e7fc3sm89114353eec.8.2026.11.30.06.30.18
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 06:30:23 -0800 (PST)
From: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 Jiri Novak <jnovak@fel.cvut.cz>,
 Jan Charvat <jancharvat.charvat@gmail.com>,
 Michal Lenc <michallenc7@gmail.com>, Ondrej Ille <ondrej.ille@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v4 0/2] hw/net/can/ctucan: send priority 0 TXT buffers,
 add a qtest
Date: Mon, 30 Nov 2026 20:00:13 +0530
Message-ID: <20261130143015.98626-1-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x132b.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CTU CAN FD model never sends a Ready TXT buffer that has priority 0.
Patch 1 fixes this. It is the same as in v2 and v3.

Patch 2 adds a qtest for the ctucan_pci device. Both cores of one device
are connected to the same can-bus object, so core 0 sends and core 1
receives. One test sends a frame with 8 data bytes and checks it on
core 1. Four tests make one or four TXT buffers Ready with one
TX_COMMAND write and check the order in which the frames arrive.

v4 changes comments only. Pavel Pisa pointed out in his review of v3
that the test relies on a simplification of the current model: a frame
is sent inside the TX_COMMAND write, so the test never sees a buffer in
TXT_RDY. A real device needs time to transfer the frame over the bus.
The test now says this above ctucan_make_ready() and at the three
places that will need a wait when the model emulates that time. No line
of code changed in either patch, so I kept Pavel's Tested-by and
Acked-by tags.

The wait for the RX or TX interrupt with a timeout, which Pavel
proposed for the longer term, is not part of this version.

I ran v4 with the x86_64 target on master 9751c6235807, the base of v3,
and on master 9cda597a1a39:

  9751c6235807 without patch 1:  tx_rx_basic and tx_prio_order pass.
                                 tx_prio0_single, tx_prio0_index_order
                                 and tx_prio_order_with_prio0 fail on
                                 TX_FR_CTR.
  9751c6235807 with patch 1:     all five tests pass.
  9cda597a1a39 with patch 1:     all five tests pass.

The test uses classic CAN frames only and does not check interrupts.
I have not run it with the i386 target, on the q35 machine, on a
big-endian host, or through meson test.

v4: Comments in patch 2 about the time on the bus (Pavel Pisa). Add
    Tested-by and Acked-by from Pavel Pisa to both patches.
v3: Add the qtest as patch 2. No change to patch 1.
v2: Use the unset buffer index to recognize the first candidate and
    leave the priority types unchanged (Pavel Pisa).

Earlier versions:
v3: https://lore.kernel.org/qemu-devel/20261130111155.17021-1-puranikyashaswinsharma@gmail.com/
v2: https://lists.gnu.org/archive/html/qemu-devel/2026-11/msg05510.html
v1: https://lists.gnu.org/archive/html/qemu-devel/2026-11/msg05509.html

Yashaswin Sharma Puranik (2):
  hw/net/can/ctucan: send a Ready TXT buffer that has priority 0
  tests/qtest: add a test for the CTU CAN FD PCI device

 MAINTAINERS               |   1 +
 hw/net/can/ctucan_core.c  |   2 +-
 tests/qtest/ctucan-test.c | 377 ++++++++++++++++++++++++++++++++++++++
 tests/qtest/meson.build   |   1 +
 4 files changed, 380 insertions(+), 1 deletion(-)
 create mode 100644 tests/qtest/ctucan-test.c


base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
-- 
2.56.1


