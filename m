Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3348606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=PQOMPt9a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQLK-0005Nq-G0; Tue, 01 Dec 2026 11:04:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJo-0000Mq-LP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:03:00 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQJl-0006Lb-Gl
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:03:00 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f03920c477so99995265ad.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140976; x=1796745776; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AhpMmUFyfCN/y2HsOtX0ed5dC7k9SoB2dPQsqFnXex8=;
 b=PQOMPt9ab7/C62WdUKFxvT7BLfpMcg+jjehASnLr110MrSarDM8WeoYl2TK21iaM8V
 B7Xt8B5JJLbdLibjGbjt0p+ga7/N26Qw1ZlknW5NwTbwu/nGT+wBprvjgBenX6FCVXGT
 DQuGatwwKk0/blzQz4QFTKQqU1RZlWaMarWaAGMol3yqwN8U/74+QW+iQt7LatztvSld
 uycZniXrNPCBZsk/Sf8Wk6LsFKh87iy8aSAT7ggz6DJbsJi7SlIB/qx88lKKeyfY+8P1
 7wOWQpwCpTkDrxE227j7RSTcvXl0g/NJOBokLZlkdW3Jqj560qlDttZm2iyLB6aF+qBC
 Rewg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140976; x=1796745776;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AhpMmUFyfCN/y2HsOtX0ed5dC7k9SoB2dPQsqFnXex8=;
 b=K+C9QtJTufqbqXS96OLXWQFafsg2Gb1JvEY8U1UzWr88kR46Z9Q2eF9gufNuMGx76I
 BKJOY78brAqeNhOKlG03BTZRiqa77k3zteeAJvUjgFd/ZCVkmnDKvSbzxjnSUgnlxaHZ
 QsvRu7G7yc+EmoG6dII6xkzS07puqQOIJa6yuO/EuNZrC0JwvB//U1gsirlNvUO9hLNO
 V6SFCTr58Om3xeHEvwYaYSh+bgZV8oIos2Eu+jOPXBG3nBA6dhla+MTcvrXikmvOuid4
 uvUbebW2LLJ90CnL+T4mL7ouF5IcZ1FVHGvk/PFNbXnw8vF835EyCK7RfbvfU8+ADr+n
 t//w==
X-Gm-Message-State: APuU4Z8L35XGj3IHGsiFi1hqMi874bkfqsY11H2X/uvXirUXV8fdRJwn
 iaQwVcqfpq1gSc8mZsyHCVyvLLheQU9ehYokOSITWS6z1KCZOhhvlPkRoFGRtMeLdy3GZX/mpJt
 jTg9BT0d5+uYqt9Sbk58SxCNQbD8PiAQ2YT2wdnsREXQHAZYZcsx9OnZCG5X1JJ2ifWTOUp7+qz
 DL+c7k70e5ouLLlY2yI0ethKb1ZKJMM1j16AcEwQc=
X-Gm-Gg: AZFdTZeS5sqvJ3eudzXFuM617f1ZRmSobKI+2b7kLmZgyo9o77xv60e+v7EOhYLYKSM
 Ubs9bVM2c779zLxPn8SoEJ2wGCka81sk5tIDytfHQyLs3cpT4a64xMLKlDc/ZKfWXg6F7SAmeA3
 +1Cwz76P0Lawz+xtWGzopgtJ2S9UaQ9V3M7EaWSlH9D/zBnSAxpI3IdBQspGCMKgM3+0gj364mq
 zrrxmd1E0vFMwJP9Dd0IvvCFZEAdHdaRgrgO2DsGeq2yF/rIoz+5WLUvLAMjMI6XF+1+rhSyBDi
 XE2r5S0Ux5qYCtb2pnaRfKbk5+HLnByvGP43jHeYUiJT84Je/YfdhixoM4UiptQdo2kpnIJAPyW
 RDN+sR4bjWhA6A9Jt62ewzmA3EooNVGyYT1zc5qU/od3tYugNrzxl9S+af8AXp8FCaVzViObmpv
 A9sRsuY9VJlVPSQYDDAYpCmUUxiCVoQM3IDeNP+h/lyMBtixdvHPIg38/GcuFR6FXDecmqwNyTh
 KgHRGKd/cM1LuilNfCAgHCeM7DCHWaiZrql2GzRlvkzwy3usEx3IANjGeS0haJGqHsvN7g2mBRy
 n/uK1v+KGeVOBqylTox2SFZYyUXJKAHYZg3k3qKaKUnNOAO/TZuWOOVzvrRKd7osn4wt/3BA2Ma
 iH3PdZZVYKxZMmQEoRLMCbRWyP0P8dGpfF510VmiQRbNoxsjZM1ywlX+1dly6g/5+yLzEmFQmn3
 ZkxtXebw/QwJ7PnQ==
X-Received: by 2002:a17:903:2b0f:b0:2ef:d981:9576 with SMTP id
 d9443c01a7336-2f03f181ee6mr384696245ad.54.1796140975807; 
 Tue, 01 Dec 2026 08:02:55 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.02.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:02:55 -0800 (PST)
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
Subject: [PATCH v1 34/38] target/riscv: Add cfg property for Zvfbdota32f
 extension
Date: Wed,  2 Dec 2026 00:00:54 +0800
Message-ID: <20261201160100.1911581-35-max.chou@sifive.com>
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

Add CPU configuration property of Zvfbdota32f extension which depends on
the Zve32f extension per the specification.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c                | 2 ++
 target/riscv/cpu_cfg_fields.h.inc | 1 +
 target/riscv/tcg/tcg-cpu.c        | 5 +++++
 3 files changed, 8 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 085f3c1e986..6a3875f61f0 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -231,6 +231,8 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(zve64f, PRIV_VERSION_1_10_0, ext_zve64f),
     ISA_EXT_DATA_ENTRY(zve64d, PRIV_VERSION_1_10_0, ext_zve64d),
     ISA_EXT_DATA_ENTRY(zve64x, PRIV_VERSION_1_10_0, ext_zve64x),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(zvfbdota32f, PRIV_VERSION_1_13_0,
+                                    ext_zvfbdota32f),
     ISA_EXT_DATA_ENTRY(zvfbfa, PRIV_VERSION_1_13_0, ext_zvfbfa),
     ISA_EXT_DATA_ENTRY(zvfbfmin, PRIV_VERSION_1_12_0, ext_zvfbfmin),
     ISA_EXT_DATA_ENTRY(zvfbfwma, PRIV_VERSION_1_12_0, ext_zvfbfwma),
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 0385b58de0a..d85dd2cfd53 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -101,6 +101,7 @@ BOOL_FIELD(ext_zvks)
 BOOL_FIELD(ext_zvksc)
 BOOL_FIELD(ext_zvksg)
 BOOL_FIELD(ext_zmmul)
+BOOL_FIELD(ext_zvfbdota32f)
 BOOL_FIELD(ext_zvfbfa)
 BOOL_FIELD(ext_zvfbfmin)
 BOOL_FIELD(ext_zvfbfwma)
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index a52637f5ca9..32b6f9894fc 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -731,6 +731,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
         return;
     }
 
+    if (cpu->cfg.ext_zvfbdota32f && !cpu->cfg.ext_zve32f) {
+        error_setg(errp, "Zvfbdota32f extension depends on Zve32f extension");
+        return;
+    }
+
     if ((cpu->cfg.ext_zdinx || cpu->cfg.ext_zhinxmin) && !cpu->cfg.ext_zfinx) {
         error_setg(errp, "Zdinx/Zhinx/Zhinxmin extensions require Zfinx");
         return;
-- 
2.43.0


