Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE5D606A684
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0SzfMp05
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAg-00077d-HT; Mon, 21 Dec 2026 19:56:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAL-0005lR-KQ
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:47 -0500
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAJ-0000dr-9a
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:45 -0500
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-ce1ded16011so140609a12.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900940; x=1798505740; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SfLIz0OeLSx+j9BF5n9iK4aQig4Cd/tPahKPGP82cwc=;
 b=0SzfMp05e83YLW/ueiigxHgk7wulo6oasCUFE0tjp0dyrJ4t8ThBZP9uMbgqb3fMcf
 sx8lD1hmU65wsoYj6q2SRtv0IAXky608x5sRumC6w1lEbpe7/O5NmAiAQq9zSPkmEdBj
 9kJH3j2VynFp6Bz4WNTga3/mQpFKYq47kZFd71VRicJJhOP6gMD7zzOGGlcOHvrfIZTo
 6J94yNewS5zfDYUnyvBYFtmgeY2Ex0Lh1ti/1rC3qs0OjwZEXvOzP4HOYkjewNzoN7Ka
 CrFzTV8KvkLsdgbaQPJqPyZueirzYrJ8Z3tMpv8DizsiVSFHKdUIF9wqnU3b2RwCMfIS
 AYfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900940; x=1798505740;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SfLIz0OeLSx+j9BF5n9iK4aQig4Cd/tPahKPGP82cwc=;
 b=Jh5XiloUmF+qYfjFQlonbp2f/JAnFoAIH90/Pw1cv/Jfk2vijvpcnb3bT3S4o3DgCg
 zPldsJeO8whsCLVW8p/ZuIIU6qS3KzqLM+pwYC/zi1fJUi5lL5ZWjokop/D//xlut5dS
 sUA6nTG8fenksJ7HTI1oIxvFx7yCYkg49tF9Wb0oOXrlWxVmvsgym7/gH+4r1E2G/n0M
 ZJ2HdTQRK9Q7fEYJKvWNFerTMoRxnRt6ys4aZ62TyHD/UecJxLTMTBo5oYq8KkVB1Ss6
 Vh/+3xXBsNG6y71Lu0qBOZkXurhwp0bK8m7BqT2OSo4V29aNuTIJap7JNHe0jpvlpPaz
 xaGg==
X-Gm-Message-State: AB4q+uGGI8Zd8H/wfETEuiiCBYeDWeIDEWrQwuJNVkfoON5Ejrbfdhlg
 5HcTXrylDDgtoZ6Dzy/bvjhOrmzbHXPa6SOkl+xwsg7FJA+tfDke9TP+be/PMv0L
X-Gm-Gg: AZFdTZd5i2e5Fypnx90+koHVoWbyXZwATMbLT3KZUZQE5bEUzAmkOjJmS1GAPUDhPAA
 XL0rhB1FKpF4qqlP9fCX0Iv+hmBY7llFvIJORumlSB/NAaEWn36R6201xUAVFuxEKrSqRNgBACw
 w3kAfDr1HTzNBmtEoq+tWpC9zIhFZdieulrRTThEQGH/dsCdlwGxnvPQCTIIelRAemKm34ToHTV
 PAPB4bBLBhZEd5aHGTXepLzBEZqvk9AbsUiY5RZfabmCtdn8431ZXXa7cwS7c+ghRdCAjZ1D5Gi
 Q2xnJPecKNrS5xfYZm854PV7+ox3iybzIAT5qFpqD+NgYDoIBAY491HE8P8QYgvLtibQXj1eG3C
 ARHHCcYrTfK+1PMvDxWrNdGfo7L1tHjRBLsmmtR975VLxLUEDUcYhCBUvPVXJgDO70t4A95plQe
 KvNtjR5uStJHHgF3YP1ZjdC3CjnlJLb0dqlt3/NSywbvNayibs2Gkie/9Md2kExI+AkFksqcnik
 bFjH0dDJ7PkT2kX7BGKDTHHVFgQaGzLl9Hc0bSJEdBGDuFqr14eSqv3l0M9q8MrzPNBfLIJXV+T
 bh5v4n6WiTgrd/CSOYbX7BgT1kzIStP6URgpp7G7cRNAIN9ahAGCTy4UCNHMvBe8SzUry2bZlC0
 3Fj55+bd7tpweiNM=
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id
 98e67ed59e1d1-3bbbb7b6fe1mr462806a91.61.1797900939717; 
 Mon, 21 Dec 2026 16:55:39 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:39 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 43/91] target/riscv: Keep cycle overflow deadlines in virtual
 nanoseconds
Date: Tue, 22 Dec 2026 10:50:34 +1000
Message-ID: <20261222005122.284896-44-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=alistair23@gmail.com; helo=mail-pg1-x52c.google.com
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

The cycle counter uses icount_get(), which already returns virtual
time in nanoseconds. The PMU overflow helper applies icount_to_ns()
to both cycle and instruction counters, so cycle overflow timers
are delayed by the icount shift.

Pass the counter context to the helper and scale only instruction
counts.

Fixes: b2d7a7c7e4e30 ("target/riscv: Implement privilege mode filtering for cycle/instret")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261119222036.71913-1-philmd@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/pmu.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/target/riscv/tcg/pmu.c b/target/riscv/tcg/pmu.c
index 0165faf06b86..cd4de9cde0ab 100644
--- a/target/riscv/tcg/pmu.c
+++ b/target/riscv/tcg/pmu.c
@@ -281,12 +281,15 @@ static gboolean pmu_remove_event_map(gpointer key, gpointer value,
     return (GPOINTER_TO_UINT(value) == GPOINTER_TO_UINT(udata)) ? true : false;
 }
 
-static int64_t pmu_icount_ticks_to_ns(int64_t value)
+static int64_t pmu_icount_ticks_to_ns(CPURISCVState *env, uint32_t ctr_idx,
+                                      int64_t value)
 {
     int64_t ret = 0;
 
     if (icount_enabled()) {
-        ret = icount_to_ns(value);
+        /* The cycle counter counts ns of virtual time, see icount_get() */
+        ret = riscv_pmu_ctr_monitor_instructions(env, ctr_idx) ?
+              icount_to_ns(value) : value;
     } else {
         ret = (NANOSECONDS_PER_SECOND / RISCV_TIMEBASE_FREQ) * value;
     }
@@ -456,8 +459,9 @@ int riscv_pmu_setup_timer(CPURISCVState *env, uint64_t value, uint32_t ctr_idx)
 
     if (riscv_pmu_ctr_monitor_cycles(env, ctr_idx) ||
         riscv_pmu_ctr_monitor_instructions(env, ctr_idx)) {
-        overflow_ns = pmu_icount_ticks_to_ns((int64_t)overflow_delta);
-        overflow_left = pmu_icount_ticks_to_ns(overflow_left) ;
+        overflow_ns = pmu_icount_ticks_to_ns(env, ctr_idx,
+                                             (int64_t)overflow_delta);
+        overflow_left = pmu_icount_ticks_to_ns(env, ctr_idx, overflow_left);
     } else {
         return -1;
     }
-- 
2.56.1


