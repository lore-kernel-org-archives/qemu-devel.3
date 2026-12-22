Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B18D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y5ipBw4c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9W-0004mO-09; Mon, 21 Dec 2026 19:54:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8f-0004eE-3A
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:08 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8b-0007z1-T1
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:00 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so141208b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900836; x=1798505636; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dw7nKBjMV7W/NKqjhQ9XgKod/PlArM9ds9PniKvJuoQ=;
 b=y5ipBw4cq2R5KnbgaDFt/TXB8sKqoHLR/S+YVfycC0REHApMUwIdmjIRYgSOBQVXH7
 a1thPaGZZZrIgHJ7nEHCuIepDBhHQswmh3FYBDyytL9Lm1odeBaD0yps3NSfHz1Zusgd
 IJXu9/hbK/OqdN5jQzV7Ys5Gs2HRd2OeuFYqSQPCAgVtRle73LAXuqAE149I5pZe8K8d
 WGR0jdz4piUQ8UhfKPWnNFHtKzVrF9cCAk88uhj/SrrooWTS3kkNqyZnSSeOuEKAnByY
 0Cx9BI0mUAMakboWnb7IGB+HyHq6Dv2g96qTlolRupd3rVXOx1E18keUDN+hMxOK//U0
 Th8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900836; x=1798505636;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dw7nKBjMV7W/NKqjhQ9XgKod/PlArM9ds9PniKvJuoQ=;
 b=JDwZpLSWO6F58S8akvRReIlt1TLaPS0yIuigy37s8UpDOFRRYc4Ax1rEVYUBOnALNc
 TMAd7NTuKD0J/ta4ISgAmFdChpOBsrM2R4KxGq7tGryqO87rNsSM7aTQBHzQ2CNV6H5j
 RmxkYjEBTJ/9eeTYfrWstFxeRkxbbaNO7F6wLRlcdjFoyQEnuxhmb9MQV3FyJmEejnEP
 ZkBDEXAhUo58McsS1RERNNHw8P1m28887cvAh9vAT9Z4lzEhj26VUFFnuJI2bPS4UwcL
 SLNxn4HJr5ynhf59iX1auvZDdoZtOsHKn9b6zCH4po/siYq2xSxXOthhLwqsF0oEbIWI
 6FkA==
X-Gm-Message-State: AB4q+uFAiwH4mHzwm9N5YxNJ4uZQPbtwkYD3ybDQOSOXRqEbG1HjMsH8
 /P2jceqnrrRB/f8ne2WwO6ySB9auGdrmwN7vleixqVwyAWrOeZkp8400dyx8qqw3
X-Gm-Gg: AZFdTZdRP7KsKQj2qHFdfJWFOX1bJ3i6Pnpc3SA+Rf350hLP/oVCaxnXekJVHPaR3Ol
 U/k+BZ6xC3Xryp3G6M0iA2wVKESuGN6pgQI9upluE39sXIh9gKqb7uu4vADmm0hB/qAhKkEmzbl
 RK4ut1hWj+AbdOUDjnxVsmG5WMdqGm+KkU+8JooH6zDMI6WKQiDB1TwGkH5/D4Lr2NTHk9Nk1BE
 s5daPSFmCqdj98yyr5l0dpqycFUj/ClDxIuMeSCMoJX5Gk8utyTDmyDgL97h5St4hb8ARkdic6S
 BZieELBRjYB4CbUUe3a8rwTRhRiacia77AVT54aVyVsv72GsS9Jj8fK+8Sw18WApi5DZ/4GYwiv
 Pc4846rnm9nKYlvAIbBlPlyF6iAti39LBTcBoPYU4vtDgfnBpxGZDJDcTGW7s45fTBSWzeum6IW
 gKxhds9HqN2tJQTySP9EDGRuFKicbj5NBWIsua48bd7+cr5ZZfsehkb2PO6r1RWLpTtDR3prtBn
 HRtaP/+MWkH1al7iRqopkTkV2ELap86/vALh+y/RNnIi1Tr4ZyIPqoWvn/MPls6hpjiwlhatlNo
 ssRahE0f6SqhwG4rRJ1YvkMIMhGCOMUJaMT5mcnopfUg3YSLGCjGMM7Kg9xZfNIehaNCDoR41le
 6YmoSj/n6WR8EAA==
X-Received: by 2002:a05:6a00:9a5:b0:89f:3447:2ddd with SMTP id
 d2e1a72fcca58-8f26fc37175mr1039943b3a.30.1797900836278; 
 Mon, 21 Dec 2026 16:53:56 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.53.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:53:55 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Jay Chang <jay.chang@sifive.com>, Frank Chang <frank.chang@sifive.com>,
 Jim Shu <jim.shu@sifive.com>, Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 08/91] hw/dma/xilinx_axidma: Don't start transfer on TAILDESC
 write when halted
Date: Tue, 22 Dec 2026 10:49:59 +1000
Message-ID: <20261222005122.284896-9-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42f.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jay Chang <jay.chang@sifive.com>

Spec: "If the AXI DMA Channel is halted (DMASR.Halted = 1 and
DMACR.RS = 0), a write by the CPU to the TAILDESC_PTR register has
no effect except to reposition the pause point."

Check DMASR.Halted and DMACR.RS in axidma_kick() so that a TAILDESC
write while the channel is halted only updates the pointer and does
not start a transfer.

Signed-off-by: Jay Chang <jay.chang@sifive.com>
Reviewed-by: Frank Chang <frank.chang@sifive.com>
Reviewed-by: Jim Shu <jim.shu@sifive.com>
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261015033733.35116-6-jay.chang@sifive.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/dma/xilinx_axidma.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/hw/dma/xilinx_axidma.c b/hw/dma/xilinx_axidma.c
index 687b5080e0c7..a9c2c2a27596 100644
--- a/hw/dma/xilinx_axidma.c
+++ b/hw/dma/xilinx_axidma.c
@@ -536,6 +536,10 @@ static uint64_t axidma_read(void *opaque, hwaddr addr, unsigned size)
 
 static void axidma_kick(XilinxAXIDMA *d, struct Stream *s, int sid)
 {
+    if (stream_halted(s) && !stream_running(s)) {
+        return;
+    }
+
     s->regs[R_DMASR] &= ~DMASR_IDLE;
     if (!sid) {
         stream_process_mem2s(s, d->tx_data_dev, d->tx_control_dev);
-- 
2.56.1


