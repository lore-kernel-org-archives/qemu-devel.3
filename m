Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE24606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RkNX4kdB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kS-0006Jv-60; Thu, 03 Dec 2026 06:13:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jG-0003vb-0m
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:59 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jD-0000MV-Vv
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:57 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-491971ac844so12334104f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296314; x=1796901114; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i9811KYWOU7szjcSkgYJQrRTxfTxVK43z+KdukoX/nw=;
 b=RkNX4kdBg0FIlfc7cD4Mnep21KMwD0N4Sze3+R+TpwbmbdMHc3OWo9gaX4WgqKWJvU
 JL6zR7A5BuGgo8aHiweHI9FZpx4GCxuYKcR3J3bHx+3Y/gFkac/2rXXyvRiIHDgfbAgt
 Pvk6Gv6K0Stxf55J+SG0inZaKURaeba+PM5tFIuDFWG0wopfDau+sXhieyP4bH44xdfK
 aSi5FkTeLQyJxZwlGPIj9bDYDbuwbFwzk0uCmqFA83LXzRlySJVdWVdTyfpqR0vVEWFU
 UwZyKK9e+4hfnxEKhaL4BoVP65kmlJUfz9AujtN9J/yidyFK2YvaKB+5bcT2EtFt6IKr
 t22w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296314; x=1796901114;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i9811KYWOU7szjcSkgYJQrRTxfTxVK43z+KdukoX/nw=;
 b=n4OlNVU8yXQIXAMxb6h5tGVIZEMXXr/NU1UXZfMj0/FOxGNS7PyUB07gBao8LCqQ3F
 yA0fqlWF4Cel9t2V2wQtJ7crDQG4GUaFJ5OqfmP22j+LG0KPUMulAdFHWnhkPTlLW28G
 S8Gss0ei+zBjErJvevuO4XXiD9hPKILCZX1TgMjlo7cIlpJKuWXjaFHoL5wGV8jMwMXM
 mnxwRcSHGTngFpZYo4Eg37OcikOX8F7tANwwwDXVzs+XKy6tEH0aDx1Kgfuh411QEfso
 FRwL8JjzPZ72idR1HsnVxo5/c2PCP/F1nywoHJdAlzMQAXgz0vfLLvHSK95pa0ATMYjv
 1Oyg==
X-Forwarded-Encrypted: i=1;
 AL+hErGd1DDvPb+YirfkYl5TCEun18v+U5NSdPGYNjniDspoNQecskIjDh2EkQ77F+MPN6rnYuGjhdcpYYWI@nongnu.org
X-Gm-Message-State: APuU4Z+AutHbD0VRB/9BM98NlSBPTGSnZrR4jjX2Ac0cwxMPKJxB7Dbw
 FhkHcAo+SthOaqosN4kVm4CQdU7fEq+7JQQZEejugkNVBn41DJqcRfpogtlkG95pfZM=
X-Gm-Gg: AZFdTZfZJ8MJjWkVMhq9PSWNCVwcZQs/JZ9AqXYtblVIia9sXhDHvMy8zyoFJhn4iJ+
 9GNkOYf1zmT1UUIIHcMYGtXmND61UAkym1w1jI4r3jSTyVdKr1h/NHKdNzTa3iS58JyANqQS7VD
 L8AD8LEZ0+UyZL9mziMllPIo4LdR+mphrixOhAGZYpgCfW1RYGIOTk2HF2cC1bogRCunYiwez0J
 WcBWLxnIpnUOkoKUW/d6k9fyEaCxqjFFige8KH86VVVh7bTY8F3z+/KQqqSYY5kl3IzQKQES6cL
 6J3pHwAUQYtoLyVveOnQQ/exvyJAv8f+60003tbxuloV9IkIK5L7nsD6DvbKDYjroaW4/DC3uRE
 o3quomFBwB4kS26ZFSjsVsCu3Md8YSAKkPPHxZpDENSkoTeNF3CX1mVax5JEI1F7TTJ7TOA1MQn
 aHPOJFTzIBNdX9RrYbR6jNFjdczuWAhMydgKQe+bjlk4EFOLPPtqP1JcNM6Rh1Kr6bRUEH4T8zT
 t/2+7T2kiORwPN6qepegPVnR0fvesQyfMK/XiDlj+DNcteXwC3U/Uws6QuxZHXxNv6yGVA2Mn3K
 ot2jqcgh2fDODrZKpFGBOxiuA6phzT7Z3uMFPYhk6RYfZGNvL3OgKeYAlXCpuCLfg1XYtPKJ6jM
 OEOqVLSaF5D+vKBI1DoNaF7f9zzGP3aSn+kCPHtEwiyxWXJYL6r+cyaHe
X-Received: by 2002:a5d:6f0d:0:b0:4af:cd40:6fcb with SMTP id
 ffacd0b85a97d-4afcd40712emr69703130f8f.57.1796296314570; 
 Thu, 03 Dec 2026 03:11:54 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:53 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 34/77] target/arm: GICv5 cpuif: Implement GIC LDnnn insns
Date: Thu,  3 Dec 2026 11:10:35 +0000
Message-ID: <20261203111118.1380524-35-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GIC cpu interface has a set of GIC LDnnn insns which behave
exactly like the GIC CDnnn ones except that they always operate on
the logical interrupt domain.  (EL3 can use these to examine and
update the state of the interrupts in the physical interrupt domain
for lower exception levels.)

We won't need these until we implement EL3 support, but since
we've put in all the necessary groundwork for the reginfo
structs to just work, we might as well add them now. The writefns
will select the domain to use based on the opc1 field.

As with VD, there is no LD insn for CDIA, CDNMIA or CDEOI.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 40 ++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 277755fd4a1..6fd3efc2880 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1501,6 +1501,46 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .accessfn = access_gicv5_ich_reg,
         .writefn = gic_cdhm_write,
     },
+    {   .name = "GIC_LDDIS", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 6, .crn = 12, .crm = 1, .opc2 = 0,
+        .access = PL3_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .writefn = gic_cddis_write,
+    },
+    {   .name = "GIC_LDEN", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 6, .crn = 12, .crm = 1, .opc2 = 1,
+        .access = PL3_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .writefn = gic_cden_write,
+    },
+    {   .name = "GIC_LDPRI", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 6, .crn = 12, .crm = 1, .opc2 = 2,
+        .access = PL3_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .writefn = gic_cdpri_write,
+    },
+    {   .name = "GIC_LDAFF", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 6, .crn = 12, .crm = 1, .opc2 = 3,
+        .access = PL3_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .writefn = gic_cdaff_write,
+    },
+    {   .name = "GIC_LDPEND", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 6, .crn = 12, .crm = 1, .opc2 = 4,
+        .access = PL3_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .writefn = gic_cdpend_write,
+    },
+    {   .name = "GIC_LDRCFG", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 6, .crn = 12, .crm = 1, .opc2 = 5,
+        .access = PL3_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .writefn = gic_cdrcfg_write,
+    },
+    {   .name = "GIC_LDDI", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 6, .crn = 12, .crm = 2, .opc2 = 0,
+        .access = PL3_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .writefn = gic_cddi_write,
+    },
+    {   .name = "GIC_LDHM", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 6, .crn = 12, .crm = 2, .opc2 = 1,
+        .access = PL3_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .writefn = gic_cdhm_write,
+    },
     {   .name = "ICC_IDR0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 2,
         .access = PL1_R, .type = ARM_CP_CONST | ARM_CP_NO_RAW,
-- 
2.43.0


