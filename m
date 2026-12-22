Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A78E606A33A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwXGkgr6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoCk-0006Id-D3; Mon, 21 Dec 2026 19:58:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCQ-00069I-8g
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:54 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCO-0000wL-GS
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:53 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ce1525052a1so78493a12.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901070; x=1798505870; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OxwNzgAa4wDInOh85eSqe7/naoc1QFpUEbQKwLACoOQ=;
 b=EwXGkgr68SRH11GFhDlUR49KlYf1VTOzhnEqS5cFxeOZmntzou4VUC9LrdwCFL1Zrw
 dVViOV6DZVGqQJ5BfDue/lt3gDZ40McZbNGuCzri6b7wdm034EXdy9pJXi/igPp0qYY2
 QR+ZI2hZiCDPTOQNpQatXPmsqJwGSJR8XDkTQ1KRPuFx1p1jTgpNvUMRO0dOtEQL7MYL
 Znofok7gQ5bKaMXrABCldtlWSzf2remLsuKoou8eQk3krm7Kzwl0g1sChjSSN+i9/iSX
 t+WbP3Wf1MWkMiBcnr6YQwziAdb3k2ujv6vPNr2rNnVENP9NbXUieaUvsybFncvyOaJe
 DxGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901070; x=1798505870;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OxwNzgAa4wDInOh85eSqe7/naoc1QFpUEbQKwLACoOQ=;
 b=vw7aX9hEGgK9Cj/jWMONEyndYeLQCi9whTmbZ+soxc6HPQiD0G4pWBKxkTElfXK093
 CGa7J3OPwRL5OCQnsrZJJ73GqQu/SCK03ZRjQo3Rb3qTa+g95kQJCsuIpm5yz9ATw6ST
 ZvfZ+iJx3/kQmrRKn3tSahuZ0txfE929dNaDToJoudF9tH/aKskMZHZQ2R8nr1onsx7E
 64LReE1o3DwVoX9HjWLxHKcXziqR0IucbNMbkURIWUjUoeJJmQLP0uS3NZz/XHJMOTs5
 7/Sb6x87BrWXyMyqp2Ejhts1UKZf7Sexz3BLphl7I3mxtEqa2ttrerAd3ZmVeAGK2cN+
 xPeg==
X-Gm-Message-State: AB4q+uFTFWD6Qyb8TxfT/TXy3MsXV/MIRZlCPEpmvzCv8xIgfEC2XF5m
 WAmfOfsWcqNAXnRLMPKB4NaW/tKClcTT6tlIbcK8Z6NYgKxQ1l2v5ABPcrD2lbwC
X-Gm-Gg: AZFdTZcY6YUg60++9Xxh0+XulsVxmGJ9FuZ+9ZIiug9jNrpPJNVNapp8VlBAbn0Ev62
 XVKpyBCf01iROyqP3s2eCyyzeJ0e7qEkWHuKoaHnaDvG+VucL/9nEA8k5Ddf5aP8oDvU4F3Re5e
 H5g0h9PDPSK7qtaNrMQPDpNH8fNqTvG+lXFh2XFEYy55q+oqbd6h6EActN9h/AsflsvvtErH1vU
 WZpoQZkzIxiEcMyeQ9ULy36Bmn9PYZCxodvfCen3cfG+NHSZdi+buTD8xS0fe49BYkKwhbXWkrl
 9BaJFsp9nVwmML2JMDBXdt1UDUTX0zHV3BFqEWv09qbU+/5VCm3f1e47AZjQG/5r/xXw6pEDj/U
 Stzj7SgtilSb1XPY+ph3a95J0Ugjmz3RvWM9hFQKP8hT53fyOm5vErBLiWq6HZfdFoC0Nz89XRE
 HZTjcQM4kZ5bcbX8CMnjjKOT/NtIbASlVW0vKZjn9+TnsAKPOmHO/2oNXBdZL770pnM0h3XG/Cs
 ZUy/YzeGGJbrPmhq46eciR4EuFgoo9zvb3uWpN6ZgXNAK2kQ6QbFz2vXBdjUgCTxmS7x53I6ZDp
 mVuaBiekdJUJ1Yob1fJbOMia77xlklnLEVNH1x1xlEDl2jV+sTtrQ0qFItHXj+N64KhS
X-Received: by 2002:a05:6372:4592:b0:42f:a5cf:d08 with SMTP id
 adf61e73a8af0-430daddc5f7mr400924637.2.1797901069716; 
 Mon, 21 Dec 2026 16:57:49 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:49 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Dmitry Kokorev <domestos48@mail.ru>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 91/91] target/riscv: fix exception handling for SIREG2-SIREG6
 accesses
Date: Tue, 22 Dec 2026 10:51:22 +1000
Message-ID: <20261222005122.284896-92-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=alistair23@gmail.com; helo=mail-pg1-x52d.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Kokorev <domestos48@mail.ru>

Fix the `virt` flag in rmw_xireg_csrind() to use a range
check covering VSIREG2 through VSIREG6. Avoid the early
return for AIA isel ranges so that they are handled by the
virtual instruction exception check.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5008
Signed-off-by: Dmitry Kokorev <domestos48@mail.ru>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261128033449.122558-1-domestos48@mail.ru>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 8202d55103a4..734b3842096f 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -3013,14 +3013,15 @@ static int rmw_xireg_csrind(CPURISCVState *env, int csrno,
                               uint16_t isel, target_ulong *val,
                               target_ulong new_val, target_ulong wr_mask)
 {
-    bool virt = csrno == CSR_VSIREG ? true : false;
+    bool virt = CSR_VSIREG <= csrno && csrno <= CSR_VSIREG6 &&
+                csrno != CSR_VSIREG4 - 1;
     int ret = -EINVAL;
 
     if (xiselect_cd_range(isel)) {
         ret = rmw_xireg_cd(env, csrno, isel, val, new_val, wr_mask);
     } else if (xiselect_ctr_range(csrno, isel)) {
         ret = rmw_xireg_ctr(env, csrno, isel, val, new_val, wr_mask);
-    } else {
+    } else if (!xiselect_aia_range(isel)) {
         /*
          * As per the specification, access to unimplented region is undefined
          * but recommendation is to raise illegal instruction exception.
-- 
2.56.1


