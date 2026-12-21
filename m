Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56385606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX1PDa0t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xff33-0004G4-0n; Mon, 21 Dec 2026 10:11:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <precinctlxy@gmail.com>)
 id 1xfVd2-0000hW-M0
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 00:08:09 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <precinctlxy@gmail.com>)
 id 1xfVd0-00067Z-Qc
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 00:08:08 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cd61cef87f1so1543128a12.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 21:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797829683; x=1798434483; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8yLG9t2RcIv27hJZAWpZfQ5HRPFGIq/1wZ82bw32Kac=;
 b=fX1PDa0tH/DsOyY4oBLE1ZZljW0hJLkxVvVE2D/f5zBMBh3RvsT7dIeq2gomt7Jeee
 vr3U1V3PIVXVTpdMmZ5nt6W5ulksPd5m6QITXFPKdwbztBcSCh0g5aE+5in2kLKh5XMG
 L7xSUeY1QALNZkKvCVJr9U8gWuIZueVJxjB/ugiEk8E/mEhcETaZ1qmF5V9wI1BHu8Jx
 8CWsXSJ917FKoTuto+aYuUCgUmpcNPfcs702K9O9kRks/EGYTgvzKQk+M190/OZlCBGj
 gajj6P0x/QNNZcJS/K3ki7x8fZPjIqcfcKQqsNcYrriycNQYaUDsn//EmcxM+uZVJnGr
 WguA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829683; x=1798434483;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8yLG9t2RcIv27hJZAWpZfQ5HRPFGIq/1wZ82bw32Kac=;
 b=W/OiqS29JVUnxqt5FOMww0qTyg2Oc+IV4eDCJfHYC2sOHX4TUoS/cKsa3lO/IuuV5r
 d5iq5NAo6FG17DOQxX5clEYwDpn8PQX4N1QYqdShAAP0qDDPBIK58L8IMMA7bY8nPJ1U
 2Iv52BTxQ9pgffvQadUKI/mbGbEq6v5kyw7QbZosH25bMth061ZwaZYokJSNF98tUrhZ
 aTqgozxcoRb+X/7DkBU+6Q/kQ0yOXiciDl5MI2eFpttByuOQdJRvEd5wJAzNvsTNpgbi
 jPrxgudY3/ijy2kjZRn428psNCYputffVS5p/jM94gqs471BNnT2ZTC+qAoQV3ZUAq7b
 pfrA==
X-Gm-Message-State: AB4q+uGsF95Y+X6GeTr4ITACcRgO46EfFEzsvd7sktzfWNcBaWIALYn0
 7uXky7ygKktavCzVxGvOcFCH7eGiqbSrsKLEpzvQ/6xJXTooJwbK70lk27xVfKuJYOQBKg==
X-Gm-Gg: AZFdTZcbBoWkUaQSXd5GdLwLxaTOAQbjzrvdiP57Ted4iSnOLWadWpbGPgbzho+Fnts
 04H5iUhnw36QtzK+ciELe5UUVRp95mrOfemVzfEmFEQBTcxk9lPYIVCdfEPgOGn5bigvxO4A8ym
 3TikYuVOTyakKMuOIIAfLZ9lA0Aw6+3QWJCTsq8l7JmRZD9X3NM+Yfvx+zS/p1Pw5XinXWQKLQr
 4BbpRwTvwHWpfsi/oV01Zg9gS7wnHMqRtyNuDTsTU16kvakif4fawHMT7rew0uF484OLmGscLcY
 nqAGDBykp4xlvE8+eXzIbM8akm48fFb1ZratZlVuhcyFAPmrVvprok07FZAldy58tHDnMfoCa6c
 FSmZNh10iqGrQxdTJDtFHfrk/AdqC4ozraBwfn5mNXi3ZajEswx48bmDZPCgBzxYJDTGvqKADMx
 iIQrwivBVhbT9dDgAc1ax4mh8N+WTNzBnUYIWUKRC8H1KqUeF8HAtkQgdO5eQu4wyV29A/hrvCX
 fc8mfPfpn7L9OfUyEib+49iIV3y9t8ReYj2ug8xIcIBB9xHadTLD7Pu/dRS6tRMZL8l0qYLyNJr
 QrWULXM8FONb03TnBNNYLnshnTBiHsovIqJAeU+offXjLLBc9hcH/aBGVOl9dRNVe6YAE4goOZ/
 K
X-Received: by 2002:a17:90b:4b92:b0:3b9:7259:fbc5 with SMTP id
 98e67ed59e1d1-3b9b3f24f5cmr4312726a91.19.1797829683073; 
 Sun, 20 Dec 2026 21:08:03 -0800 (PST)
Received: from lxy-MS-7D25 ([123.123.133.127])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm4952127a91.8.2026.12.20.21.08.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:08:02 -0800 (PST)
From: Xinyu Li <precinctlxy@gmail.com>
To: qemu-devel@nongnu.org
Cc: 17746591750@163.com, maobibo@loongson.cn, lixianglai@loongson.cn,
 Xinyu Li <precinctlxy@gmail.com>
Subject: [PATCH v2] target/loongarch: Report the 3A6000 identity for LA664
Date: Mon, 21 Dec 2026 13:07:31 +0800
Message-ID: <20261221050738.182283-1-precinctlxy@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=precinctlxy@gmail.com; helo=mail-pg1-x529.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HK_RANDOM_ENVFROM=0.014, HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:11:27 -0500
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LA664 inherits the LA464 processor ID, so Linux reports an LA464 core
and GCC selects -march=la464 for -march=native.

Set the 3A6000 PRID and IOCSR model name in loongarch_la664_initfn().
The max CPU inherits both values from la664.

Fixes: 2dfba02c3050 ("target/loongarch: Add la664 CPU type")
AI-used-for: code
Signed-off-by: Xinyu Li <precinctlxy@gmail.com>
---
Changes since v1 (Bibo Mao)
- Keep the inherited 3A5000 device tree compatible string.
- Update CPUCFG0 and the IOCSR name directly in loongarch_la664_initfn().
- Keep loongarch_host_initfn() calling loongarch_max_initfn().

v1: https://lore.kernel.org/qemu-devel/20261218170600.2627026-1-precinctlxy@gmail.com/

 target/loongarch/cpu.c | 4 ++++
 target/loongarch/cpu.h | 1 +
 2 files changed, 5 insertions(+)

diff --git a/target/loongarch/cpu.c b/target/loongarch/cpu.c
index 1f3022265a..9697597c34 100644
--- a/target/loongarch/cpu.c
+++ b/target/loongarch/cpu.c
@@ -468,6 +468,10 @@ static void loongarch_la664_initfn(Object *obj)
 
     loongarch_la464_initfn(obj);
 
+    data = FIELD_DP32(cpu->env.cpucfg[0], CPUCFG0, PRID, 0);
+    cpu->env.cpucfg[0] = FIELD_DP32(data, CPUCFG0, SERID, PRID_SERIES_LA664);
+    memccpy(&cpu->env.cpu_id, CPU_MODEL_3A6000, 0, 8);
+
     cpu->env.cpucfg[2] = FIELD_DP32(cpu->env.cpucfg[2], CPUCFG2, HPTW, 1);
     cpu->ptw = ON_OFF_AUTO_AUTO;
     cpu->env.cpucfg[1] = FIELD_DP32(cpu->env.cpucfg[1], CPUCFG1, MSG_INT, 1);
diff --git a/target/loongarch/cpu.h b/target/loongarch/cpu.h
index 8dae4e12cf..0d39e3aea1 100644
--- a/target/loongarch/cpu.h
+++ b/target/loongarch/cpu.h
@@ -327,6 +327,7 @@ typedef struct CPUTimerState {
 
 #define CPU_VENDOR_LOONGSON   "Loongson"
 #define CPU_MODEL_3A5000      "3A5000"
+#define CPU_MODEL_3A6000      "3A6000"
 #define CPU_MODEL_1C101       "1C101"
 typedef struct CPUSysState {
     /* LoongArch CSRs */

