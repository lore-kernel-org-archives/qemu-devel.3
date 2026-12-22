Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA1B606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=YjOQuBty
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfobS-000582-A7; Mon, 21 Dec 2026 20:23:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfob5-0004zr-2u
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:24 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfob3-0006vx-1m
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:22 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3bba839b6caso28572a91.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 17:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902600; x=1798507400; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3cJ7bXhwV2rU+EZyitBlgro7LBm/AP3H8Vodi8Y5Y8E=;
 b=YjOQuBtyfzfrHUPE8nwZP/YGPIiJqZ4m8y9L2Y9bAR6jvDlzLZXxYcBx+k0r/3MkrC
 DuCb1MMuf7w2a/fpfVskaFbKjCouQ+tXs+GUi/86mXcdjluItQkTh+XPfIAgZL2xYC0I
 NL/xb7hLZtxMtpL8NkEl9eXDuFd4a+yOkPIrvQQSODIkDyuJes8rUM0m2TFpaJPFq1Sn
 cFcJSF7mNZZjHoSwEaCMRVxbFY39NxqPFA4DNSW1smXD1kB7BD3TV8U28Cvh57ZmCN6k
 VKf8iA9CvV+x+8Ts5pbyLKyrxPHTXlCbui8tj7BWcMG9zNz1cJXwBDG6pqg8/TEOkpM2
 RuUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902600; x=1798507400;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3cJ7bXhwV2rU+EZyitBlgro7LBm/AP3H8Vodi8Y5Y8E=;
 b=Jdw46vmiL55XVUsEcu2SbgP2HvtE6yCUz50XIAf9zS1dWXv47ErzuLZalqR5yRdLcB
 5yJzXl2cGZGi60hZxNsNit6xx4Pfc0kwdOY+gSewcng1BaK7cgJsIbmK2pGdslHFHvoH
 ID6KBFn7WkBpoZiFMV+5MsXCCb6pUWwe0J4QzAuJq9MEaHG/vzZnxoYz95eaPPTDx1Ye
 a8GVWornmVmk3TGH1tI/PsaI8RKe+pPkljF02ltjJyRie54dkY2xIaHWU4+NaQnRhPjt
 BkUKCD+Wz4SGkmdhgsiyw6/AcAR0TC4cWTTzTnVj1nA/uorZTc4cJv9qAAIFN7O7xrWX
 DWhA==
X-Gm-Message-State: AB4q+uFIrhgzmAdxfGK6HiWiTpqdEYd0a6iilraB2CqHFPZpOFvOBioh
 SVdUNmP7nVYV0sDDvC2Lx828TsfY7Cbhu2eEAFOcZkj8M9ubh+7Mitbpnoo0Yc91pIzkeKAC7mB
 6JLeppDQ=
X-Gm-Gg: AZFdTZcbvWsUbvNi/obPdncT24t77O1kd3A7zRdT6xR16ahxtWmVM/dTyMZFSULv0iz
 HCxFjA6EGtO5vXy+SKnGnVjgVUbNqOYQQtSQNxDNkM14HDeMC75rQ8S4+5GVzv528ZQLv/MCJMB
 kaKATqStH+DUpo3Au4Rpu1gXL1Hb8IwQVsacX+1plCm/+eKKwhlo4uZiGjhIf6GnO4FmvQVMQwj
 H9CODhfEpOm/09oecl26RuA5APzDGpD1cy8QYjZa8CjX9Mzijy3R6sUyG/aV4aUtDRJ9CEbhHeX
 o+1UFavkQuKS1op7Usp+sbwxiiALsWhvj/l0m5A5aNvkZJtlkpOd/rNQNUloI52ShwLSund8gJf
 3+jBfcrXQQ31/uVaHG176Zg0R5i3ee/suq/hYU3kDt1KHO9nkuF5gjwMkzB4dNokeXi/qpxGpLl
 P4myB22zKvu37MmRzWWKmnmmSL+4uG3bs4aEXulfWtSS9ufcjkL9M6cZtfpxfol/MidtbpkU2kU
 jbmEgpY5gTh5TLcA+9Pn/oB8Bv7fTCGhMXWlIHfcLgtIKXi/+amHWwEFrBiVSswQ4yyfwU/vyOX
 KV3cHKHn9a/Bql8rHnW4hxxrdAWRdT20pyDCzx/NeGC46ZE8b81uhk5IAwlHYaZ4BBr4hghvU8p
 1wx35VKobctqIBFk0bqLItfrYk6Du0zsH
X-Received: by 2002:a17:90b:4a01:b0:3b9:7f98:ba06 with SMTP id
 98e67ed59e1d1-3bbbb47ccccmr770620a91.3.1797902599701; 
 Mon, 21 Dec 2026 17:23:19 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:19 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Hanna Reitz <hreitz@redhat.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 qemu-riscv@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH 1/9] hw/ssi/dwc_ssi: Add support for varying frame width
Date: Tue, 22 Dec 2026 11:22:53 +1000
Message-ID: <20261222012301.201324-2-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=portias@tenstorrent.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dwc_ssi supports varying data frame size by setting the ctrlr0.dfs
field. It supports frames that are 4 bits through 32 bits. The frame size,
in bits, is the DFS field + 1, so DFS==3 is a 4-bit transfer and DFS==15
is a 16-bit transfer.

ssi_transfer takes a 32-bit value but the transfer functions called by
ssi_transfer all drop the upper 24 bits and only perform a single byte
transfer. In order to support frame widths greater than 8, ssi_transfer
must be called for each byte to be transferred. The number of bytes
transferred is the frame width rounded up to the next byte.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 hw/ssi/dwc_ssi.c | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/hw/ssi/dwc_ssi.c b/hw/ssi/dwc_ssi.c
index b5cc6d614c..a84266c10c 100644
--- a/hw/ssi/dwc_ssi.c
+++ b/hw/ssi/dwc_ssi.c
@@ -424,25 +424,20 @@ static uint32_t dwc_ssi_send_frame(DwcSsiState *s,
                                    uint32_t tx)
 {
     uint32_t mask = dwc_ssi_frame_masked(s);
-    uint32_t rx;
+    uint32_t dfs = FIELD_EX32(s->regs[R_CTRLR0], CTRLR0, DFS);
+    uint32_t frame_bytes = DIV_ROUND_UP(dfs + 1, 8);
 
-    tx &= mask;
+    uint32_t rx = 0;
 
-    /*
-     * For frame widths greater than 8 bits, 8-bit device models such as
-     * m25p80 consume only the lower 8 bits; the upper bits are ignored.
-     */
-    if (mask > 0xff) {
-        qemu_log_mask(LOG_UNIMP,
-                      "%s: frames wider than 8 bits are passed to the "
-                      "bus as-is; 8-bit peripherals drop the high bits\n",
-                      DEVICE(s)->canonical_path);
-    }
+    tx &= mask;
 
     if (FIELD_EX32(s->regs[R_CTRLR0], CTRLR0, SRL)) {
         rx = tx;
     } else {
-        rx = ssi_transfer(s->spi, tx);
+        for (int i = frame_bytes - 1; i >= 0; i--) {
+            rx = (rx << 8) |
+                 (ssi_transfer(s->spi, (tx >> (i * 8)) & 0xff) & 0xff);
+        }
     }
 
     return rx & mask;
-- 
2.43.0


