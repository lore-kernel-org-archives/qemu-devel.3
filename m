Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C29606A31C
	for <qemu-devel@archiver.kernel.org>; Sat, 28 Nov 2026 16:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=KC7SFF4D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXLRA-0001bs-4S; Sat, 28 Nov 2026 11:38:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXLR1-0001a3-Vv
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 11:38:00 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXLQy-0002Fa-Cm
 for qemu-devel@nongnu.org; Sat, 28 Nov 2026 11:37:59 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b4ea3c5afaso61210927b3.1
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 08:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1795883875; x=1796488675; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Meb7fIYlWwvLLnhadWjh4JtDDK0c6uZgWQakFhNQxgw=;
 b=KC7SFF4DgdfC9MDV+P4GA+oW2QG+/sANT+IkPpu+3vvm+YK1HNYULDyaeIG7pEywGx
 u/G9pVTZo3nhW896wrLiRb9rFayoDBFuWlgT9r8fQfWT1oE9bF20T1EYs4AMYQj/H+7I
 3IUB0/jWH1eDeAUKwWAfqZp/E0p0MXbSC/WfKqUtrzpi9OnTui90ZVinN/88BmBG34JR
 U6Fhzw5EifbkxNg/HNzs7h7u7Kf9tc5/1bIdJyTba3eRO05v3luRJVC2qNSpIji9VAup
 hSq6iHwIUBjCKtffCZVWktPqCWGx0btpNAf+zi/6k4tGlJhvDQ3aW2q5LSjsLqnY6UnO
 fzxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795883875; x=1796488675;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Meb7fIYlWwvLLnhadWjh4JtDDK0c6uZgWQakFhNQxgw=;
 b=uZyqyp7AQlyJWlDFy9iIdRyWKetgIKHV2I4ij8Sfj8JttnTCYDjelGfp4FzxuB1q0z
 Z8WR36Di6RYrzFy/NrDfWw3WMHYWIAe0Sy5jABLykAGhFd7HreWMaJANIVMUmGngMJor
 iIUglVvAeknW7hCbBolg4ODV+Sorx8xP53+50WBHgD4MzTAWGEo7IFmCaerJ/9E3pnmt
 ExUn/AedQanAjQFPVH83WyMAuDu+yc4+fj49vHOCQySZ1v2nUIUt2h4E6yHSuTHvreVO
 gQB7vw7zzLEeyCd2M8N7dqZmzZ0/J5NiZEEK68pauG9tqSey/MLn7b9K+g6Yu2bRiaab
 AI5Q==
X-Gm-Message-State: APuU4Z8/DpDhUSTRZfnXv4IbfAJrn6KQhcGZsQGMeRW/9x0F7SzsiV6v
 +2j+dBdf0nqvIFrijTo+bUhnObkiwuHzwue6toP0kIXpC+6B9kM7DTLhmO423p8sgcY=
X-Gm-Gg: AZFdTZfJCYGhIpeuCkMnHXw1lGSfr8X8+2n8YhNNKMcszPygV2zuYR3vbJgEzD39iyn
 d5SUDy3TScX6ao3RER9yzMj2xIDYy2JbTK+JU/ih6pjGLm4uHgZ7eZ0Wsu1KJPyfat1XdAMK7DD
 f6dfpLS3peoGOUVlHBxa66QFSqTatN0JKxqP3z71YR91GU2Dxco2VgSGBxAcXIAy/2byKNcxdeV
 vnjMy/z85Fhw54CBZIk/mJQUajaxGU6nO/4aQ8ztCcQ/J7eh25tng9Tl47f2HcdFGyxWtpUazBX
 70IcL8I7Rn2OInCntavINWDpjJ94YALgaeT9vmX4R9j/9fwwzWzEPJ3OCeqgMUoTcG5RlqsiGjm
 MIDr0O/l4c+KVhSU3669OYIRJ1iI4OOCgXFA9yAG4H5YLkUMYteXGml3lmpRlpUWw0wy0O+1gkX
 2ywjK2Yj681OiE+wrU+pUgjoSZ4w7i7EGYqp175AcOKi1TbLxJ6AaFwKGpBa66PjS0sThk2ga5U
 9e8Q+xgaFE4QHWDXibWqGbGdbYkPJkDi3HiLpd6UKQjAiz3X2VbafxEHpraUfDF0avGJi1G52Ik
 0rQL7qoRqFEjckO+lksLF4eSy0amLAM3+i/3iqAuvoP0YI67A8mfa26T46EFDf5KwZnbjEjA8mK
 GDrIZ2CBp
X-Received: by 2002:a05:690c:445:b0:8b5:9d75:1855 with SMTP id
 00721157ae682-8b59d751d05mr10123987b3.28.1795883875242; 
 Sat, 28 Nov 2026 08:37:55 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:5675:77c5:ae62:545e])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b5201ba5c1sm108442047b3.3.2026.11.28.08.37.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 08:37:54 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sat, 28 Nov 2026 10:37:38 -0600
Subject: [PATCH v3 1/2] test/qtest/aspeed_smc-test: Send write enable
 before each page program command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-m25p80_write_enable_fix-v3-1-3868feabf9a8@oss.tenstorrent.com>
References: <20261128-m25p80_write_enable_fix-v3-0-3868feabf9a8@oss.tenstorrent.com>
In-Reply-To: <20261128-m25p80_write_enable_fix-v3-0-3868feabf9a8@oss.tenstorrent.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112a.google.com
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

The M25P80 specification [1] dictates that a write enable (WREN) must
be sent before a page program (PP), and that the write enable latch
(WEL) is reset at some point before the PP command has finished.

The current tests that make use of page program send WREN only once at
the beginning, before issuing multiple PP commands. The m25p80
implementation in QEMU doesn't deassert WEL at the end of each PP
operation (so this isn't an issue currently), but real hardware would
unset WEL at the end of the first PP command the second PP command would
fail. Update the tests to send WREN before each PP command.

The current m25p80 model does not reset the WEL at the end of each PP
command. This is a bug, and a subsequent commit will fix this.

[1] https://www.alldatasheet.com/datasheet-pdf/download/22807/STMICROELECTRONICS/M25P80.html

Fixes: 3e62a32ddb89 ("test/qtest: Introduce a new aspeed-smc-utils.c to place common testcases")
Cc: qemu-stable@nongnu.org
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 tests/qtest/aspeed-smc-utils.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index 146332240d..d83fe92153 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -221,9 +221,17 @@ typedef void (*read_page_mem_fn)(const AspeedSMCTestData *data,
 static void write_page_mem(const AspeedSMCTestData *data, uint32_t addr,
                            uint32_t write_value)
 {
-    spi_ctrl_setmode(data, CTRL_WRITEMODE, PP);
-
+    /*
+     * Direct mode (AHB) writes deassert CS after each PP,
+     * which clears WEL. Re-send WREN before each PP
+     */
     for (int i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, WREN);
+        spi_ctrl_stop_user(data);
+
+        spi_ctrl_setmode(data, CTRL_WRITEMODE, PP);
+
         flash_writel(data, addr + i * 4, write_value);
     }
 }
@@ -465,13 +473,17 @@ void aspeed_smc_test_write_page_mem(const void *data)
     spi_conf(test_data, 1 << (CONF_ENABLE_W0 + test_data->cs));
     spi_ctrl_start_user(test_data);
     flash_writeb(test_data, 0, EN_4BYTE_ADDR);
-    flash_writeb(test_data, 0, WREN);
     spi_ctrl_stop_user(test_data);
 
-    /* move out USER mode to use direct writes to the AHB bus */
-    spi_ctrl_setmode(test_data, CTRL_WRITEMODE, PP);
-
     for (i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
+        /* Send WREN before each PP as WEL is cleared */
+        spi_ctrl_start_user(test_data);
+        flash_writeb(test_data, 0, WREN);
+        spi_ctrl_stop_user(test_data);
+
+        /* Switch to direct mode to execute PP */
+        spi_ctrl_setmode(test_data, CTRL_WRITEMODE, PP);
+
         flash_writel(test_data, my_page_addr + i * 4,
                make_be32(my_page_addr + i * 4));
     }

-- 
2.43.0


