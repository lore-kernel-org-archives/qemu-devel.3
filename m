Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7777E606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XX6Xzoim
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4k2-0004k1-Mh; Thu, 03 Dec 2026 06:12:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iz-0003f2-5V
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:43 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ix-00086O-7K
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:40 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso135029685e9.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296297; x=1796901097; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=teCzdnr91U//PYnWhwEkLqbFeMGq73qk1u6j8NDlcw0=;
 b=XX6XzoimDoIXWSHC62CxSptZeSyFBW6vHjqwZ314N8ar7EWdpawb1ISVIcXmU/yEZg
 K1vHPRBoNTkzhnv1AnIXVfX215GrLe6vAzzMM0G+bLulUqUq8veJKvHHDr31qyp4FZOo
 86DFfzLn4+7JszGHrjnt9tW0vrWeX3FwTziXtQlMQSNRPetxa3dBR90DqNIuAvviinE9
 jBvF08fPZqQsB8I9SVfOzs8jwv1H+kQYqibphPm+T4sBZ5wvFAH9x7EwT05py8NSuhKe
 Ayct5tTR6IPngjKPD4na8u69+kB2lIs0CzM0zvAK3okbB9YF797jss0AY5dQUtXiEYRz
 PC3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296297; x=1796901097;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=teCzdnr91U//PYnWhwEkLqbFeMGq73qk1u6j8NDlcw0=;
 b=R98GXZUNwFOnIU6DHwjYoDII5dlKQ4O3yprH/F71hCHXZake0eKdUAVjhqtSqa6CuN
 rnSuCzkE7ITQrijRiCLXJANS0c3PIfN5XQOxhJjn0JNG4MFjdK27Ghg0s/MOjTvpkxgr
 TSzaLHi5n6LFPgso/EG2rc5FSJpWXdv9khTOSHV2R/viIaiOAJQVOa6s/vHz6hLcnbb/
 K7upHJkT1jJNVIVL1Nm5GPSIHTTlCX+LHTxU3bFsg4SG1JCTY/KGKRM1muKHdJLKbR13
 ID1GZSr+0nkgOurT9P6Lf6eD4x34uUu7SXctkUBCoUoPXXYtgo8IsxeKAHqELPcO3+2x
 KFlg==
X-Forwarded-Encrypted: i=1;
 AL+hErFgkA3TD9/1qdeDzH45/pJssQgb09gWG6B1JJVsV7GbEmax5dLF7h5dUESewhJZD95aipNjvHYd9woH@nongnu.org
X-Gm-Message-State: APuU4Z/bJV1Wtv++p8KhqSFK1m7DU3NeXjFkMFWVwZ7LBjHkAWct4GDE
 sXyG4VgtwkUFgvnmi3Y8lJj8baqgaImdhwOP9K8DubbZ33GphJX3BcvnSO1NQ4tn0QxCW4ev7e5
 ulYbO
X-Gm-Gg: AZFdTZdPx5eQ9BwkHKWciQacsgxP5NANPsXyYkIuYmcCFCHUmWN6axiCNsG6z4tpJX5
 5zLQ8XpBOzPtMQ+77qBNMUhNcdhmJUB+O6FQEWv+usgact1LDMK7VAiauPIRgcAuYo2X+ylg658
 iixAFM9/X5ASlHH1nmKv8DnfWL+Sr1UwwcZjXZD50YY2UggQsjpeKVKHKEkpGgZoobAm58nS4bS
 CQOiKm4NJbs0ym6uA92WWqnv3NZJooDti9L9SEEQgsG5SL8nu2yKy3BQkh/Oyxk4ko/9vWLQx7R
 +yvFn8fMEXms2I4bZebNpurogJsT/0KmNvUb18xQikHMUzFRZ3+m7gE3N8neeBr28juCZ5FWdnI
 9uG6Opj5BWd/13M31fPz0Dumr68MEIV+9MUg0tKfDAey9hUCpnBCdZFpbRzsnSQNNzLjQ98lp7z
 gKB1/pkZmA7Q9hJGPAzhpXshYIidE32JCrUPj42oaqe47/uy3Pp1h+5SZSAbZ56tbtwwEwoDb9k
 QHgTCiokmbZoViqIBvEgnwhhLoLTGjRMwHWUbQaQ/ANYAKojznGnwmgSyO/YRwgh5fMJYGhZ5C3
 1zo0ZENznxu4Cltfdyi8Eb7YvfPeTcrzwWgut5Jtx88vgA8Vnxl+eCtZFRuv1j5/8QpJ0F0KDuU
 wq0W4d0utbv+lfZd+ZMZ4izIUST1jkUvTNkogMuObjXQgamdDP2Ou8JQ=
X-Received: by 2002:a05:600c:1548:b0:4a1:e00b:a10b with SMTP id
 5b1f17b1804b1-4bb88800020mr910938225e9.7.1796296297212; 
 Thu, 03 Dec 2026 03:11:37 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:36 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 17/77] target/arm: GICv5 cpuif: Implement
 ICV_PPI_ENABLER<n>_EL1
Date: Thu,  3 Dec 2026 11:10:18 +0000
Message-ID: <20261203111118.1380524-18-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32d.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the redirection of ICC_PPI_ENABLER<n>_EL1 to
ICV_PPI_ENABLER<n>_EL1; the data for this is stored in
ICH_PPI_ENABLER<n>_EL2.

For the ICV access we need to honour the "make this RAZ/WI"
config bits in ICH_PPI_HVIR<n>_EL2.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 6e7625b0537..8de0aeb87be 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -463,11 +463,28 @@ static void gic_ppi_spend_write(CPUARMState *env, const ARMCPRegInfo *ri,
     gic_recalc_ppi_hppi(env);
 }
 
+static uint64_t gic_ppi_enable_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    if (gicv5_icv_access(env)) {
+        uint64_t r = env->gicv5_cpuif.ich_ppi_enable[ri->opc2 & 1];
+
+        r &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        return r;
+    } else {
+        return raw_read(env, ri);
+    }
+}
+
 static void gic_ppi_enable_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                  uint64_t value)
 {
-    raw_write(env, ri, value);
-    gic_recalc_ppi_hppi(env);
+    if (gicv5_icv_access(env)) {
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        env->gicv5_cpuif.ich_ppi_enable[ri->opc2 & 1] = value;
+    } else {
+        raw_write(env, ri, value);
+        gic_recalc_ppi_hppi(env);
+    }
 }
 
 static void gic_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -998,6 +1015,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ENABLERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_enable[0]),
+        .readfn = gic_ppi_enable_read,
         .writefn = gic_ppi_enable_write,
     },
     {   .name = "ICC_PPI_ENABLER1_EL1", .state = ARM_CP_STATE_AA64,
-- 
2.43.0


