Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38517606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdiTpN/A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJlZ-000436-9j; Thu, 17 Dec 2026 17:16:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xeERC-0008JM-DG
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:35:00 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xeEQy-0006bh-QV
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:34:29 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-387486ad5abso1597797eec.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797525200; x=1798130000; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3wAMnFNjVXu1j+9LwzO/yH6VSGtBK8opzszt1RvG4+w=;
 b=OdiTpN/Ab3YcXY8exIahlWrPJ17acqyAXQ2ddG6tcXyFxoQ84ilmgeInb1UdKArFiN
 wqEjQQLrHMCV2Zx+hVC3ZSP7uOq/q/mljA/s8JIyZM7aGHjlIT9LXCs5kzt/Cwvu9+8F
 U8IRgCp0XrZB3GppcbRbIusotAbw2AYqAAI6V150Nrvwq3dJXGKv4SIXfwMiWKUx1mr9
 rA8YVrgz1Ce9Fxu/4WLDfqylyxZRHRDVLEOE2v0QekJk3rupOWiV71KxNwtHQLNV+B+U
 ybvhJybReUTXC/OBgYoHhpCBrQLfi0QqPgZjwjxF0gqG9tS3GWuBm3sHZXaLGIUykTJ+
 g/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525200; x=1798130000;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3wAMnFNjVXu1j+9LwzO/yH6VSGtBK8opzszt1RvG4+w=;
 b=Az3ZekwPaIpJbremOSuqDzLEeWip5Pwn5RmpbMkp20QwimuEt0Rra43nu4z0TpoyM/
 /zXLyCiZ+qE5zVIJh4X9s9t7TK6ch1y70x4dLBGarfcP3N+W3wWt2hruBHT5MJe7Tg1l
 kE4FUjtvCcYUvjBE0PdCf9TCG2ukjyoLGlFPzg0zbWi4Ddx/nf+1YDaCqkXHHg3LSw3u
 nKWAbT+jgpqlsWg8T+rPB3/CokhqYCJEStFwICbRYF41d6gvzc3lK3uBnCPzxE6MWmyn
 H5jRWHF+8ZHkljCLuSi4XIwCXevhriBsUBYzQHpaMG26MBs/MZwrUosRzgchH3SYVq8r
 NbYg==
X-Gm-Message-State: AB4q+uGR7tQg8qS3d2k74Qnmep7LfnoxBNlsfnwwWM8xpdeFywa2xDJu
 qVx30ev0nsQiwyx11LytkAqzpiFXHFkK+tXq73DJe/btMJlQg9/PxXixp4NUaSjR
X-Gm-Gg: AZFdTZeBr6SgMBgTtokTK4RnMs7DeOc20L+ldDe4iJFeILwBGdVsV0UUDnxMfbKydK5
 swADAoOb+pBwzkn4tBCzTREw6Pgmg3B4AgTLdnbvbLWl6fVCSX+DiG3rMi1YXsZRM0/GZNQZPjQ
 OfCHSPSQOSEZqa7pKLUx7Yz4602CjjosMvEeA4L4WfS9n2OhQjKXKbECKm4sbqdza7Cpw5E6TtY
 b+aJWZTboqaKtuRzL102WNAP6ecZ+NTU1RB1ivG16GsRvqszPr2z9qSV4Haw4FpLbmCQ1YlLdH1
 iZN1Lw5FKTGNeUnkTBDrhT3vda6gYykePJFbh4XP86Ib19r0SJpkfS+HQPv8ZrqQM5BImEnsgDA
 1o55fkKKgaRiRgUW3/2JOW7Itax4TH4AuNkCJuKtQ0HsO9VRj2yC1mCSz12dtUUnhvIVrosv6h4
 feqYPq9KqLA1RR7sllvcnYXgKEBk7z5cfrbOeC97L0zBpT/HlLPBzUcveEpwTd6yJMuiStRnOrE
 X5uqPeTfshin7vwStnGF6CqDQnxsF5hhwJaSCZfyTaLGlnLoYLZl6kPMbzgLQaw1JaCdQPArckj
 NcORPbtPCL0dNkYiuB5lNk9/O9tWcwXPf9VX8ThbUCQhhLUvCgDKgg4BgpUGTWRNp82ArzKhcUZ
 y4NIS3VJBmVbrYQ==
X-Received: by 2002:a05:7300:a508:b0:386:b351:d5eb with SMTP id
 5a478bee46e88-38a725b311bmr3100739eec.7.1797525199578; 
 Thu, 17 Dec 2026 08:33:19 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm19257495eec.15.2026.12.17.08.33.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 08:33:19 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v2] hw/intc/arm_gicv3_redist: Fix LPI bounds check in
 gicv3_redist_mov_lpi()
Date: Fri, 18 Dec 2026 00:33:15 +0800
Message-ID: <20261217163316.393513-1-q1969730106@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x132b.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In gicv3_redist_mov_lpi(), pendt_size is computed as 1ULL << (idbits + 1),
which is the number of INTIDs (bits in the pending table), not bytes.
Checking (irq / 8) >= pendt_size therefore allows INTIDs up to 8x past the
end of the LPI pending table, and there is no lower-bound check against
GICV3_LPI_INTID_START (which also catches negative irq values).

Reject INTIDs below GICV3_LPI_INTID_START or >= pendt_size, matching
gicv3_redist_process_lpi().

Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
Changes in v2:
- Fix commit message to reference gicv3_redist_process_lpi() instead of
  gicv3_redist_lpi_pending() (Peter Maydell).

 hw/intc/arm_gicv3_redist.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 90b238fac0..0ec5a1f698 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -946,7 +946,7 @@ void gicv3_redist_mov_lpi(GICv3CPUState *src, GICv3CPUState *dest, int irq)
                  idbits);
 
     pendt_size = 1ULL << (idbits + 1);
-    if ((irq / 8) >= pendt_size) {
+    if (irq < GICV3_LPI_INTID_START || (uint32_t)irq >= pendt_size) {
         return;
     }
 
-- 
2.43.0


