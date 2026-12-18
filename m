Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D7B606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/X+gsxB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xecG8-0006zY-0p; Fri, 18 Dec 2026 13:00:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <precinctlxy@gmail.com>)
 id 1xebPh-0003se-1o
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 12:06:37 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <precinctlxy@gmail.com>)
 id 1xebPa-0008L0-CP
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 12:06:36 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ce3f51d444aso467247a12.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 09:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797613583; x=1798218383; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SsJzR7NfuRpMwyPGlvmBhQ20MRxCdEOuOpHuGWSrQEk=;
 b=h/X+gsxBpmTsmuknC9e4ozNoTPW3ep+cFBKsnHUXwmGSKeHQJdRVwY+7MEbZoZqfqU
 sEpknZKH2qPBN0+8CER0A7fM323fcesMKOB0LAA8oDR3Cr/Ftqwb2afYqnuk4xge7+P0
 TZlZmQzxMDzx8Zo1TT73laQnYajRcVqkqKi9/VmZnoexjFnfyKVRuZS5Xbg5j3LiF7jR
 ihQil/0tF1n1+4TqBqUE2JzReAjd3mFn8ZbrGeE5o0g7dSIbMS4EJqeYi8B38PcAX5Dp
 7y/pbig+UTOhe6TL+kcZrBHfxBa9dSKQp64ydnczp9AxE6PVVqdI5/BeEwktLH3W3qkG
 Ntbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797613583; x=1798218383;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SsJzR7NfuRpMwyPGlvmBhQ20MRxCdEOuOpHuGWSrQEk=;
 b=ftlCMDAnCKI+DDKbudPm/lMmrp07qWqQ18K+4xhlRIh4Mjh+mJMGhnABCWlxOFjjEi
 UYCCd9QXpkySAEvWW9eqUtpPCyLIFcR+odZGAf+3z0bjMSnyoEhSsrIdmamggvLVwRa/
 0jOabWH7rqd7UQIJRsFvCQ7fPUJrlPEhvajDUmEIjN9Y1MY9zHH4xU5zYwdnBt3Bdzt5
 RxEqO2Pg1HhwMbULpFRiDnCPLomIkCrgJ+nAg7LHaNnsVdoYH4YIFUPb8EtjSaUyg2K2
 JRYRtyKl6Y4/cvjJZW7uJlb+VlONBT2oiEtkw01CG0HNIJA2Fb4bg947k+PN8JI3LJfy
 1GdQ==
X-Gm-Message-State: AB4q+uE1rEo4vOeVPcOZcDcEKgc+Z8hC17eBMyVoPuxmF2s8gEY8ELhu
 P4kjBDXgQek5QDEhzrMJGbc4QBeuKvauIMO6GD4fnHjZm6w84Q3TQKAxEy1c0fP9AIC8xOS8
X-Gm-Gg: AZFdTZe0e16xBDBvcinvBz84s8vOfBm1FWHbarabgDvpTmOCpuHqliT59KMqEjKGgs0
 MpnnjafFiK+lHUgYdABRC1/c+VBP2piIqEm1HoxAhCNJQvD8ABubmwWbynyJ42tS8sQX/7fq+5u
 PW+fProXeMrj8xIawY7uc1gq/kBCqmowIsg1xqNfG0NS347vLNaDihuNDNbCVodUkyPE67GMXYL
 pEx668yQrPJMBmSWcUPSIqtI0zw0ZpRT5SQmPU0102x9yQpITZC8sgeuvTmEBv8HDP6VGBXNxv4
 /ZHbvIPiy/ki+bqhyYCXc91DjdYBQH6uBDqK3oOSMk+cQQ37jIIZlyD5p1K/lsSDrWAuzu6ETZ5
 1GzSiZSiRpuOJ17rZMoenKRRixgiccE8M7yc4uw7ZLSLf8cDQCiUHWDw8dT2zgZxbO6M4FD2KPc
 5jfK/pxcnKrbGqeBQKADCgsxwazvi3ihDbCe43DPEXwaZvzqx7U6whYo73z5aAJDoDpvO8T90xe
 HVHugf/i6VSAMO2zdq9SqLUvHhey6B97HB6DTvwdEsEnTqrjPsXPJPGYgH/nPI62geFfC19OfhE
 mj+TLRLM1irKh0qHTMvMv5ICZG8Vx/R3u4Pq1Bsgl9Sqi8iptDoj4Ck=
X-Received: by 2002:a05:6a20:7f82:b0:41d:9f71:c945 with SMTP id
 adf61e73a8af0-42c3b76fd8cmr426057637.3.1797613583173; 
 Fri, 18 Dec 2026 09:06:23 -0800 (PST)
Received: from lxy-MS-7D25 ([123.123.133.127])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce403c9413csm2945536a12.8.2026.12.18.09.06.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:06:22 -0800 (PST)
From: Xinyu Li <precinctlxy@gmail.com>
To: qemu-devel@nongnu.org
Cc: 17746591750@163.com,
	maobibo@loongson.cn,
	lixianglai@loongson.cn
Subject: [PATCH] target/loongarch: Report the 3A6000 identity for LA664
Date: Sat, 19 Dec 2026 01:06:00 +0800
Message-ID: <20261218170600.2627026-1-precinctlxy@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=precinctlxy@gmail.com; helo=mail-pg1-x52d.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HK_RANDOM_ENVFROM=0.016, HK_RANDOM_FROM=0.998, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 18 Dec 2026 13:00:40 -0500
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

Set the 3A6000 PRID, IOCSR name and DT compatible string for la664 and
max. Keep the host CPU's existing defaults by sharing only the LA v1.1
feature initialization.

Fixes: 2dfba02c3050 ("target/loongarch: Add la664 CPU type")
AI-used-for: code
Signed-off-by: Xinyu Li <precinctlxy@gmail.com>
---
 target/loongarch/cpu.c | 17 +++++++++++++++--
 target/loongarch/cpu.h |  1 +
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/target/loongarch/cpu.c b/target/loongarch/cpu.c
index 1f3022265a..b0bcac6310 100644
--- a/target/loongarch/cpu.c
+++ b/target/loongarch/cpu.c
@@ -461,7 +461,7 @@ static void loongarch_la132_initfn(Object *obj)
     cpu->ptw = ON_OFF_AUTO_OFF;
 }
 
-static void loongarch_la664_initfn(Object *obj)
+static void loongarch_init_v1_1(Object *obj)
 {
     LoongArchCPU *cpu = LOONGARCH_CPU(obj);
     uint32_t data;
@@ -487,6 +487,19 @@ static void loongarch_la664_initfn(Object *obj)
     cpu->env.cpucfg[3] = data;
 }
 
+static void loongarch_la664_initfn(Object *obj)
+{
+    LoongArchCPU *cpu = LOONGARCH_CPU(obj);
+    uint32_t data;
+
+    loongarch_init_v1_1(obj);
+
+    data = FIELD_DP32(cpu->env.cpucfg[0], CPUCFG0, PRID, 0);
+    cpu->env.cpucfg[0] = FIELD_DP32(data, CPUCFG0, SERID, PRID_SERIES_LA664);
+    cpu->dtb_compatible = "loongarch,Loongson-" CPU_MODEL_3A6000;
+    memccpy(&cpu->env.cpu_id, CPU_MODEL_3A6000, 0, 8);
+}
+
 static void loongarch_max_initfn(Object *obj)
 {
     /* '-cpu max': use it for max supported CPU features */
@@ -571,7 +584,7 @@ static void loongarch_host_initfn(Object *obj)
     uint64_t cpuid;
     LoongArchCPU *cpu = LOONGARCH_CPU(obj);
 
-    loongarch_max_initfn(obj);
+    loongarch_init_v1_1(obj);
     data = get_host_cpucfg(0);
     if (data) {
         cpu->env.cpucfg[0] = data;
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
-- 
2.53.0


