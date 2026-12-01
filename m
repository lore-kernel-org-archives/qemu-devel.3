Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9403B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=XJ0M2sdi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQIS-0007KL-UK; Tue, 01 Dec 2026 11:01:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIH-0007Ds-BP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:25 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIF-0007KS-5T
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:25 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f0213202fdso61712705ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140880; x=1796745680; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SzRw2VnprD54BGxK7NnCVe8Y6SXFjgQz+xVrhQcU5Z4=;
 b=XJ0M2sdiBgWlp2J02a+gQjp487reNYEof6CWb8NqsGTBiAo8gxtpWA8h6FFqkBwMik
 6r6UH5R5KURQb32PaJ+xnF+yBuQh3uDDusUNY2pjPznwRknk42NWE660cm14gMiCEn+L
 nZDWlK16eWFz4mD9VsvHH4coq2pyyfoaBbZz0m/i7pFIzio6nt1RXbg/iVl9Ei5ae1Od
 UV6uNHCbkPH9Xl4Nla4Wou2K0awUC1GzakuNiiItNRoYzS4nwpS0LHSzZOfG6xd0Mc92
 oUWDrKgT+ANluFZA2XgRYBr4xHDb2zvHS99Ket5Nw+j/xByCjVfJ987BO5X/+OHdFj4D
 KMJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140880; x=1796745680;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SzRw2VnprD54BGxK7NnCVe8Y6SXFjgQz+xVrhQcU5Z4=;
 b=xhcT4o42PFP3fbJHZdD290JC6E8pVjP74B/h9AJoj+gZ/PagSQJZY51h8vxqfQFE+O
 ygZCug/csqIS1JyIr20yQrvQ1Cwwp7neI1fNj5KEvRElkoWGJjxzHDTsjKJGt1kevfga
 /rQ5vH+8SD8wRE8Ld+uXKh10xNcNGhO11hWBC7DFwc479Xamo/QOIhvM5QCmiuTUSCLZ
 UDcW2YJXuTIlAR2im3/QizC6e94ZgVlRbANUa8iqiXu0KOgjiM7r4I3Y+jc9whZai7qt
 zmw6sfA7x518Zgbm65X7SBdZ/d//wC7aa3M4s0mMS0++9x+ZFLvtfcs4P40p2rsKDBJq
 ndTA==
X-Gm-Message-State: APuU4Z9UBUnrl2K1w3ArePO99VbBNb7zYs+fFoWaN/okheujq++jJHFh
 +V3xUJZTMTESh1zvFWbNfH3x55PEtdSUzx1haIALoah0Ng50wAVgP6cXIj1/CJAoqPckB/HJpA2
 QFEckIqZPIqoizt641IlVFUo+TybjrR7vnoQfn5W8zDKkjHUoi9OZEdcFEq21x4QaeYwIjGy+yw
 8BFSVfxJw0ov2A1WfHvUEi1vB31OMKO60ej5vZqno=
X-Gm-Gg: AZFdTZf7e7dctE8yV2yDiVsGErWVvojBEdlbszRcFKJSp3ajLtVuhzlmvZatFXuTtWP
 bosIc65h1mWA0IxYdiQ/1Tej0WIxjiQOIsT3jWzzq9RkTFgE1iSw8dMlkFOuZbwcGq0vNFYQeOC
 yqVjOErqAq+PDVmmMaGwGsnN6hkMzw7eNyUClyW3M5PcLJ/R1bMLSpNEBnaNCa5j4wpqSLeVXGh
 Rv0b0eutf4HRxDuT3RhY/V/d40q6HbXnME9ZtK9BGVed8mq/hvBabbeMJVY0hc0NrrhySs8+hEM
 wR/QcIsc1RAM4X6cMLEPoTpK8O6I8D4YKpg4ZBnA9z1lC7ylcPvJP++vwe/iij0b+/q1jTa11ha
 sEfsQddFKtBd37JqoFhqSIsuvlQxrzXAgjccqjYXvcOSm30R9BMcOVuyIMQmITzyDlvHVzL/YXd
 Cq66YM1XprDQVXdk2EMGijZKTBMvekuWhu/e/4RjaRuZfgdwBHHEstVb015NGMAjU8o/7Gl8gd9
 IR2Kiwv93IHjoB1aab1tgd4MaZJF3Cal+pwFIya3nOAHwtd20NJxOWQWAX0RNen8eYzRmTuoSFe
 VjD/mqdLKeyGbYqNhi8wVfu8Lo6o2yeMBoLVmAz1cxK5ZK8Y9wRxQWmaKxqRkApNMat1BBMkASV
 Im5hhb+kaQlMJ1iF7lSmFSBR+sCvQALdTeBuhR3TaOmaRzgXpdgOdU/rQMMEiegVcTIWRq7csqa
 PPfTYqm3WLciqCRw==
X-Received: by 2002:a17:902:ec8b:b0:2ed:2176:244f with SMTP id
 d9443c01a7336-2f03f1dfec5mr370172575ad.51.1796140875155; 
 Tue, 01 Dec 2026 08:01:15 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:14 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 02/38] target/riscv: Introduce riscv_init_fp_status
Date: Wed,  2 Dec 2026 00:00:22 +0800
Message-ID: <20261201160100.1911581-3-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create a function to set all default controls for the float_status.
And set e4m3_nan_is_snan to false to follow the RISC-V isa extensions.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 44348ed2e70..2e5c27639b5 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -992,6 +992,14 @@ static bool riscv_cpu_has_work(CPUState *cs)
 }
 #endif /* !CONFIG_USER_ONLY */
 
+static void riscv_init_fp_status(float_status *s)
+{
+    set_default_nan_mode(1, s);
+    /* Default NaN value: sign bit clear, frac msb set */
+    set_float_default_nan_pattern(0b01000000, s);
+    set_float_e4m3_nan_is_snan(false, s);
+}
+
 static void riscv_cpu_reset_hold(Object *obj, ResetType type)
 {
     CPUState *cs = CPU(obj);
@@ -1117,11 +1125,10 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType type)
     env->xl = riscv_cpu_mxl(env);
     cs->exception_index = RISCV_EXCP_NONE;
     env->load_res = -1;
-    set_default_nan_mode(1, &env->fp_status);
-    /* Default NaN value: sign bit clear, frac msb set */
-    set_float_default_nan_pattern(0b01000000, &env->fp_status);
     env->vill = true;
 
+    riscv_init_fp_status(&env->fp_status);
+
 #ifndef CONFIG_USER_ONLY
 #ifdef CONFIG_TCG
     env->debug_mode = false;
-- 
2.43.0


