Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB73606A31C
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 16:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hmMhAAtd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXLR4-0001aq-L9; Sat, 28 Nov 2026 11:38:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXLR1-0001Zr-HK
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 11:37:59 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXLQy-0002FJ-7V
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 11:37:59 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b4d5e645d1so55526507b3.1
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 08:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1795883874; x=1796488674; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ESq1AJbM4tQZ1gx2GUZK3jkOUsvm9l3JvOQ94gN8aeY=;
 b=hmMhAAtdGXPBYfy2L8IcdS/rWL5iKawo4EOwnc5Cg2wazA18KWHZ2+8pXUmWRfGOoO
 tVcZNGifDeFO/PGWLcz/fY/D+sv7TFuZp2hIiihY4Zs5YhSWtG7z9pSK9Q53p3RO+hzx
 p3lURjf6pjCCM6vduOh4Bsc8uA82sQSebJC3/TZp3cdUhzjmLBra7AYd5V+gnflFMxXX
 uA8m7ftitahwOBKKrZVt/QFQrjy6bk6y50C1h2uEiqkvu65YSRyqyWh+ybspqR6nVvyW
 JQoLShbTeQI6kUnwckkTCgu7+Cn12O73tLR1pYzvHa028LCG5q1Ht9JG1UKE/ojKH0uy
 DUKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795883874; x=1796488674;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ESq1AJbM4tQZ1gx2GUZK3jkOUsvm9l3JvOQ94gN8aeY=;
 b=OymME6GbMDbeXBOY1uR5/eUF0NR0YV52ymmo45iWCj9xds6rQgGWxv5cqHdnniA2oH
 oAGWvtLWTeoCv7zRvfOehu2N8wljlcHUJTiize/i7eQ8u7OTz2l8Ltue+dKPQPHbkgW2
 0Z9c0cEClG1rpw2Hsk1JXWkOkHe2N9U01DT/0lgp/Bh4Gs/8MhOvFRRG3teSO9HP+PXG
 9uCu1yO9IZ+FO9prSxLrdR9rjOZ9vm98pKrFs08/UulxOGZe9SmSs0i80csVtpCy+yfb
 YVX4hSS0rKKGToNp0GdxTi/+F7AMPxzDBGZJZ/F1cECYzcGXfZCcFPxsheXT6JDZBGT5
 X0SA==
X-Gm-Message-State: APuU4Z/OSQkYqvaRIqctcb7MxtS+aHhKezhNxWyGJ9Spx1mYbZizgx2S
 hE0/S8fTO/erNtvKyXjH9xnztgk2DYUix555JnEQtDmeinU5Xgq9O5xziIbPasPf7r4=
X-Gm-Gg: AZFdTZfc7JfUWi/JRqICtCU29LQ5qmTNs6e2h9gQaCcpE9XII8+NxBlDdhbNCa8c9jO
 lYDMr1LsMEJVBgcJ+r1c7i9kIiDJFTwT4pLL3tvmJ9kmmtcmwHG5GKQ6/p+inclDk3OK/fGUgnp
 /0GQCK6BeuJK+7rvqnU5ku2ncyvWw+ROYQHBmS1UDff7jzSIiGAb8+6zEKFPWmH0uCPGMl+C0D/
 F4L+IHiAuCI/YSrxufU300FqwiSWS3xANHHwvw/ELy2yQtsY09Uoeh5orYjRwteyusIGNGPKs5U
 NQYPlJENba4AHex9rnBxOaSPKUdo21tzg2NTioxn1y2R8AOkirpJOV3RK0XFdeqDO4bwilNDKTb
 T//4yTU3oSaI396iMG6PUg8Eg4rRFpmFACyVeLZia1B5RF1mOgKdzCLR8OjoKHqAa1yxD8XL7t2
 MQkW62rmOp7lF/rGzUyMqicVpBUW7osjbzcSLf8y+GfdrvYUEmeWfJgeBMZTVRs4gLSyZqgfkMi
 VFIfFg97QAxM2/CSU+dKDyaqLrUWTA+LaPyXv06K/7mkBDwoit53SDwMs/lQ+qU8bkP7rCNYYpR
 cJBPxEgOvoWeYxr11H/wjS1VkfVJRxWbvU5TzBPeGmF6a+Y88ogtTlsoQcg0MXrUDueL7FuyD4m
 2iz1o53Q4
X-Received: by 2002:a05:690c:7:b0:8b4:dd2b:10ca with SMTP id
 00721157ae682-8b5204ed757mr112389237b3.53.1795883874203; 
 Sat, 28 Nov 2026 08:37:54 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:5675:77c5:ae62:545e])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b5201ba5c1sm108442047b3.3.2026.11.28.08.37.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 08:37:53 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH v3 0/2] m25p80: Clear write enable latch (WEL) at the end
 of SPI operations
Date: Sat, 28 Nov 2026 10:37:37 -0600
Message-Id: <20261128-m25p80_write_enable_fix-v3-0-3868feabf9a8@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFEDC2sC/4XNQQ7CIBAF0KsY1mKGQa248h7GNJROLcbSBrBqT
 O8u6MaFxuWf/Hn/wQJ5S4FtZw/mabTB9i4FOZ8x02p3JG7rlBkCroUQwDtcDRsor95GKsnp6kx
 lY2+8Lhq1kiAKlMTS9+ApnV/y/vDO4VKdyMTM5UZrQ+z9/TU9itz7vzIKDlxq1JUBKLCCXR/CI
 pLLlCcXF6bvWN4b8UNE+VvEJII2atkoRUo038Vpmp7uoN0ALAEAAA==
X-Change-ID: 20261110-m25p80_write_enable_fix-d7f95301723e
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 Jamin Lin <jamin_lin@aspeedtech.com>, Kane Chen <kane_chen@aspeedtech.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 qemu-stable@nongnu.org, Alistair Francis <alistair.francis@wdc.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1130.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The m25p80 model in qemu doesn't deassert the write enable latch (WEL)
at the end page program and erase operations. This series contains a fix
for that, to match real hardware behaviour.

This series also has a fix to the aspeed_smc tests. These tests exercise
the m25p80 flash model by sending page program (PP) ops, but do not send
write enable (WREN) before each PP op as the spec requires. The test is
updated to do so.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Changes in v3:
- Drop flash_write_enable helper
- Cleanup comments around tests that need WREN sent every time
- Link to v2: https://lore.kernel.org/qemu-devel/20261123-m25p80_write_enable_fix-v2-0-0ac94f99e91f@oss.tenstorrent.com

Changes in v2:
- Add Fixes tags to both commits
- Link to v1: https://lore.kernel.org/qemu-devel/20261110-m25p80_write_enable_fix-v1-0-3a2abc0072b0@oss.tenstorrent.com

---
Anirudh Srinivasan (2):
      test/qtest/aspeed_smc-test: Send write enable before each page program command
      m25p80: Clear write_enable after page program and flash erase operation

 hw/block/m25p80.c              |  6 ++++++
 tests/qtest/aspeed-smc-utils.c | 24 ++++++++++++++++++------
 2 files changed, 24 insertions(+), 6 deletions(-)
---
base-commit: 73294d096cc591e122fde9e63db4739de6d84f2b
change-id: 20261110-m25p80_write_enable_fix-d7f95301723e

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>


