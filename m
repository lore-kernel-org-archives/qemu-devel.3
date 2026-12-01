Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5921606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=hDf4x+91
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQIz-0007gO-OF; Tue, 01 Dec 2026 11:02:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIp-0007Re-1U
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:02:02 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIk-0001Z7-TY
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:57 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f0621eec70so86422105ad.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140913; x=1796745713; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ul4jMiZ0b8uRwvwz/cvcQ2IKtuqoSqGs8MRHxzL6KHA=;
 b=hDf4x+91sE/F2JBw4MVmKip9EDIjwNd5C0iZ7EOukRw2jpjefKdWiM+XGxgV6Z3rbj
 8X84VARrfRp923yCp7TG4b06jho/BUsOErYxukqZSXhMHzsPmwvyUXdbHDmJs7MUOgv/
 yuG4XVqzsR89wlaCyVjh0f7izX98NCaPkAvfoe8T9ZSDVuBuIB6RVFc7tMrNgyR+2lTG
 m7fET/lEk8JnnRpcgC6tbL0jRQTV5m1P0GOqQpnFctEUwlTr8LgNStm3NGfA7rQmHpdz
 CxY/fUWTrA3+Tomt6jPM49v3F+MJX4p28D6aEsFpDZPbcA/EUZlOx1tixt82KUKma4eI
 Z3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140913; x=1796745713;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ul4jMiZ0b8uRwvwz/cvcQ2IKtuqoSqGs8MRHxzL6KHA=;
 b=RYuXQBOvmBcX7eEVpnmXq3IrDpwdaDxAxyApCXm8g/nePz3AFZx12GC3rfB8cFGLxk
 tW5nK5TF3xU0qsYYmTvTKWNDB5lRQ0XE/GS9lvsAB3K9apfraS9afC43nrcYMpiQ6Fj8
 CpVigTFbdkNS+FxfsQQYrK92UTf1yxoSvdFpjIr2wi9Hfm95zK/wWOZARbfg6DrUy/yJ
 0ZY2/ME1vbYijS680AkTVsGDivWXE3iM8DzMFpO9Q3MWvZp1zWYx2WzULqhwzcX0vDjf
 pv7h+vjxJv75GFSXSOeOb/TmtcAtnQvS/ZxkqCJfH4M+RPUPA2QALqIs9nE81IdX7T8y
 4o+A==
X-Gm-Message-State: APuU4Z8Xl1vHDHN/2hbMjFcmyKpt9jF5yslc/LGt/pl5C7ddKpKZGGS1
 5Qq1SFvvafJsDhHQ1ZCbuO78Yhm6tF+qDw3kXJ2QL44SH5znHEuRg8BYocM7nqSzBKKW0pD3YfN
 TCTxM611zFpkqBhFYcNBur0nZyajOFOE4gvEkn6ROYrlqV/NI/DutlT0e7GTsJk3gnOt73rZ9J0
 NrHTrodXXKIstQhAPHcSGPyz1R00c3J+ffvdCBdIs=
X-Gm-Gg: AZFdTZcUpkGJ5GWHNghsRlDebnZdzB4NuepNnft1+iQbNHPwQAO0WYcr+NHezUi3P2F
 bAm83RoISM+pDGViOWj26tNSQmXrP4Jce5epDBa9PmG7hEfGaaoolZstLHrFho+8r+BEnUw4wZm
 3KWSwuRGOEikpKQPJXmbuxVP+sDJsDoLNfV/YbaGnXbszTIuhFV/D8l6EfWYzaUqzn3pDn59/Ta
 yaXSe50YxzJYcmmrrO0YxVqiM4GEuBZ3xALoEjcMFHfIdCPinNStSTWm1o+DmWUjk5QHI6OMtyQ
 FtJBjL1K3B+0JJDJ2LV3FPa2S50EkblaiUshWr+3WYchi8p83dhZzf1CfVXpmy3cpTrfq3Cpvvj
 KPTJvf53nhjv51W+p96YT2TB7v1kdpFwpm7PKOTuPHrmIODHsyNMr1ZYbsApyVc5mD8SPsPP0k2
 X/PLVQ6LrY8T25czOxQZoxdcgnj69I+bEjKrI96MT0MnG6mMwu93EdcUbBekCGKJJWgAuCfwRM0
 FpcUrFdF59mzaOjJtKxn9nW+Q4vjpuEzFlf2FbAcFQ2JhP8KY6SkRbcwR7Q3PJA415AL1j/DdVe
 /Q8R1AZvZ0AOn60r+CPz6WnrBO+Llz8llGqvmTGsj79HThgo5ENecJ1xslq7cl0E0PWeUUIajQD
 KgAHoTJQjBj2h+BCNpFYOuH52lFEQqoWgdE8pkiqZT+nh/vorHVUJn5r1pruz7A209WfIYF5yE6
 AkqGEUKPXYSF4MPw==
X-Received: by 2002:a17:903:3244:b0:2eb:4a05:4b4b with SMTP id
 d9443c01a7336-2f03f26c1f0mr411373695ad.49.1796140912699; 
 Tue, 01 Dec 2026 08:01:52 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:52 -0800 (PST)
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
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>
Subject: [PATCH v1 14/38] disas/riscv: Support Zvfwdota16bf extension
Date: Wed,  2 Dec 2026 00:00:34 +0800
Message-ID: <20261201160100.1911581-15-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62a.google.com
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

Add disassembler support for the vfwdota.vv instruction from the
Zvfwdota16bf extension.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 disas/riscv-op.c.inc | 1 +
 disas/riscv.c        | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/disas/riscv-op.c.inc b/disas/riscv-op.c.inc
index ec767ccbf8b..aeb9423f130 100644
--- a/disas/riscv-op.c.inc
+++ b/disas/riscv-op.c.inc
@@ -614,6 +614,7 @@ OP(vfwcvt_rtz_xu_f_v, "vfwcvt.rtz.xu.f.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfwcvt_x_f_v, "vfwcvt.x.f.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfwcvt_xu_f_v, "vfwcvt.xu.f.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
 OP(vfwcvtbf16_f_f_v, "vfwcvtbf16.f.f.v", rv_codec_v_r, rv_fmt_vd_vs2_vm)
+OP(vfwdota_vv, "vfwdota.vv", rv_codec_v_r, rv_fmt_vd_vs2_vs1_vm)
 OP(vfwmacc_vf, "vfwmacc.vf", rv_codec_v_r, rv_fmt_vd_fs1_vs2_vm)
 OP(vfwmacc_vv, "vfwmacc.vv", rv_codec_v_r, rv_fmt_vd_vs1_vs2_vm)
 OP(vfwmaccbf16_vf, "vfwmaccbf16.vf", rv_codec_v_r, rv_fmt_vd_fs1_vs2_vm)
diff --git a/disas/riscv.c b/disas/riscv.c
index 2acded0c915..62feb4c653e 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -2640,6 +2640,10 @@ static const rv_opcode_data *decode_inst_opcode(rv_decode *dec, rv_isa isa)
                 case 39: return &op_vqwdotas_vv;
                 }
             }
+            if (((inst >> 12) & 0b111) == 1 &&
+                ((inst >> 26) & 0b111111) == 36) {
+                return &op_vfwdota_vv;
+            }
             if (((inst >> 25) & 1) == 1 && ((inst >> 12) & 0b111) == 2) {
                 switch ((inst >> 26) & 0b111111) {
                 case 32: return &op_vsm3me_vv;
-- 
2.43.0


