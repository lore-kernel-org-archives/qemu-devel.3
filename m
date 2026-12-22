Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D684D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdNMsGNF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBd-0003pm-LZ; Mon, 21 Dec 2026 19:57:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBW-0003SJ-5P
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:59 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBT-0001h9-Bc
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:57 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8f2384e6587so117309b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901014; x=1798505814; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zbl59/q8wrHXC+Kzz4DkGCyasQalR7fKGFVa8LXVszo=;
 b=xdNMsGNFBxmDNqu8hMKSBGhP7lP/LVwgDWirGguSCIsNK6QuZ9aaL9xND4P2latyS+
 AHaWQomkr4oKbyZvFmYB41sMznsgARvzP9kIWolW/1NANqv1HoWmySK9z1fHkpy/2JX4
 6jTEPJMCY4dEeLTJ4LxW5/prUCGxkLefu9mlAR2rjEXKN/88To43l1zy7jHWNkJTgNrm
 XeK1YdNFv6U5X+6NKX63sV9WTJldZKO5T1XLWq52mX6ws3ivBcHWkWnmNeEtKY5ZugSp
 yvQvxlP+g9whp/yASTpJSA5YQIaVm4Lbno4+UmXmGdH7lVEZhZd4VL0I8gZRsKYKI3Uo
 HJ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901014; x=1798505814;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zbl59/q8wrHXC+Kzz4DkGCyasQalR7fKGFVa8LXVszo=;
 b=ldGaOMU+9zTWhfQ+XaP2LZUpOyTYjPPgnGAx1hhUUk+vhMX3tq2EntJI52zERsn3eh
 8bFOJxfAv8H5j2RTJ3u+IaCOWrTt4CP51bN/mIJDTDT6S+Ysbaa3yC7lUhjJybLbo7Y/
 G4GThD9Icg8qjIkMqsYDjvV8HAZHy3Jy/QsDsPTyL6LqAPe7ycpTRCClnZpaOMzwuRoJ
 Fn4lptwFRJdVkKUge0MBata5Py13VBjkbo/N1XTUQc3KuAmK/IcV7jVU8XT6lmgP8FSv
 ntWECMP9FChi9HloLYrXiSyhlEdFtnt90Teo7DbCUrGiitMPvgJqGetn6lvMkd3rOlN4
 JoIw==
X-Gm-Message-State: AB4q+uGMQTrCkAZHVlaxC8Svig/5M+ik60SzLEVSThbbCn39kwkz57bF
 QFV3aM/XjpX7glTH5/WwU+p0QgN4hTgxcFboS5L7/gidjIg2wL6MMiAGJ9yDUVmt
X-Gm-Gg: AZFdTZe1uNfrMuQZ0o+8OCAcguBCEN9gNVx7rQtMvsjDWUmujWicHZf9mVXtvdylvyZ
 4+YuGSq5BBBL9vxF5A0mwYW7El2iw+D6cGBqyYVBZ/znfHXOjEhRuza5fokDG2unsZ55bKyl0IL
 4vngjNruuMeiBtmExoVUajZH1xNIPjQMQLbNeB2WOPgXfy27W/Tk5rIlAlBOP35nlprIVG5FFBw
 9Ez4jPIKueTqIwu36WeXSKWU3g7XU12uFfoUYowFj6hjL4OEH6JFpBMtN4c6GmHLoo5HGWnqZbl
 K5KS++GLQlLETQZ61vjWngP6/vjZSVLMWgwuSUfiupMnvAnCYyM1MSyQePoevoS6RhEnEwitVOk
 jd9+gNcu+tQi/5wQp0+YQ9hEOPoWJ2eSQPdo8X/2y121FDFdh9nglJOSuUbe7xWRMozGQsUMfAU
 r7KhFbCpHbxMxbWwXmry4jOJ3EyqkLYVZhw6Jb+Ji4KoEzwOlSsy1tIAdGN4RgGBhck88bgZe3i
 hFgRUrvxEcoTKe+M+sWUST++5I6QCFq71c0sPp+VgDSHKzFE8yh1p7nH17IGcRQmhvUGm0rP9sb
 Y4CmyWGHo14vMtqG7gwdd5msAFQEntrsG54+zcvz1Rm8C9B8JSbi+p/pGjQt2qU4Rg0D
X-Received: by 2002:a05:6a00:98d:b0:8f2:3e59:6fb6 with SMTP id
 d2e1a72fcca58-8f274db0378mr373704b3a.20.1797901013968; 
 Mon, 21 Dec 2026 16:56:53 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:53 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Gary Zancanelli <quic_gzancane@quicinc.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PULL 71/91] target/riscv: Add SiFive S7-AD CPU model
Date: Tue, 22 Dec 2026 10:51:02 +1000
Message-ID: <20261222005122.284896-72-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42c.google.com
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

From: Gary Zancanelli <quic_gzancane@quicinc.com>

Add the 'sifive-s7-ad' vendor CPU: RV64IMAC with S and U modes
(privileged spec 1.12), Zba, Zbb, Zkt, Zihintpause, Sscofpmf, 8 PMP
regions and no paged virtual memory (satp Bare mode only).

See https://www.sifive.com/cores/automotive-s7-ad for more details.

Acked-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu-qom.h |  1 +
 target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
index 72570ed47e96..e3e3db30ebba 100644
--- a/target/riscv/cpu-qom.h
+++ b/target/riscv/cpu-qom.h
@@ -49,6 +49,7 @@
 #define TYPE_RISCV_CPU_SIFIVE_E31       RISCV_CPU_TYPE_NAME("sifive-e31")
 #define TYPE_RISCV_CPU_SIFIVE_E34       RISCV_CPU_TYPE_NAME("sifive-e34")
 #define TYPE_RISCV_CPU_SIFIVE_E51       RISCV_CPU_TYPE_NAME("sifive-e51")
+#define TYPE_RISCV_CPU_SIFIVE_S7_AD     RISCV_CPU_TYPE_NAME("sifive-s7-ad")
 #define TYPE_RISCV_CPU_SIFIVE_U         RISCV_CPU_TYPE_NAME("sifive-u")
 #define TYPE_RISCV_CPU_SIFIVE_U34       RISCV_CPU_TYPE_NAME("sifive-u34")
 #define TYPE_RISCV_CPU_SIFIVE_U54       RISCV_CPU_TYPE_NAME("sifive-u54")
diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 13cc131e0aea..68ccd67acd6d 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -3667,6 +3667,30 @@ static const TypeInfo riscv_cpu_type_infos[] = {
         .misa_mxl_max = MXL_RV64
     ),
 
+    DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_S7_AD, TYPE_RISCV_VENDOR_CPU,
+        .misa_mxl_max = MXL_RV64,
+        .misa_ext = RVI | RVM | RVA | RVC | RVS | RVU,
+        .priv_spec = PRIV_VERSION_1_12_0,
+
+        .cfg.mmu = true,
+        .cfg.ext_zifencei = true,
+        .cfg.ext_zicsr = true,
+        .cfg.pmp = true,
+        .cfg.pmp_regions = 8,
+        .cfg.ext_zihintpause = true,
+        .cfg.ext_zba = true,
+        .cfg.ext_zbb = true,
+        .cfg.ext_zkt = true,
+        .cfg.ext_sscofpmf = true,
+        .cfg.ext_svadu = false,
+        .cfg.pmu_mask = MAKE_64BIT_MASK(3, 29),
+        .cfg.max_satp_mode = VM_1_10_MBARE,
+
+        .cfg.mvendorid = 0x489,
+        .cfg.marchid = UINT64_C(0x8000000000000d07),
+        .cfg.mimpid = UINT64_C(0x0a231123),
+    ),
+
     DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_U54, TYPE_RISCV_CPU_SIFIVE_U,
         .misa_mxl_max = MXL_RV64,
     ),
-- 
2.56.1


