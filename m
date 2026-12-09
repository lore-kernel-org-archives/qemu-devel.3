Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46669606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wsR8TeB7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO6V-0005XA-Qx; Wed, 09 Dec 2026 15:17:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5t-0005JG-F0
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:53 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5q-0001jD-43
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:52 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so9932335ad.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847409; x=1797452209; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0b6HKx3khhheivO0aRWRtEEFkl+KdmVojGQdS/EcMmA=;
 b=wsR8TeB7zelHW5y2jeWQggujTlRJ2FFUwsC0qzVLU43yz3R6BPpO8tc9sCiheJwfBn
 zRsF6FfUcWgxUXrRmaNPcyz8uodgtvjS69DmqsJOi4RIX8/7TwsRaXOoYbT3yNThlOwg
 od38dooe4GyM4oPSfEUS77v88apm4C2j912Sngd7WkLvQIcc/O7cysa1M0ZiGrMTuslp
 Gm7ii5cVr+ew8UlOIAp6KA7M/WXs2I9o8r4ZpjE2qHjv9HB5ZmFN2IUkOH53gmkBGU/I
 FVZMxFQnPIpExCQFmri8BQqKc4gVSHJLeIrinYW70ep+dU7ckh69B1Y7+W1u+qsTdCeR
 exfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847409; x=1797452209;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0b6HKx3khhheivO0aRWRtEEFkl+KdmVojGQdS/EcMmA=;
 b=uAcVvX1gLivP4fEWkwbcTp3qSBDvFRfUQ5ZgI4QtWrCXVLCoHPFL0/u9/UeTFbSA6p
 tyJGIsKfDamfF5eRnnBdnHU0CZwsCyhsNfY1laBJQbs92CcIKnh2CO0MP2X6y/sYIYYS
 JbIs6eQu+w224zMqGNmhmcLeGkiLLCCvfFjWwJ9bI11fp1/n0ZbUMWvyJMlOmMCYCIz+
 fmH1cpqepyWmiOO5YPgO6uKBg7llrUhDDj/E5VvNTA+AchvBft92xco3pn9zXk/cX5O8
 eqKI2inm57CGKhqxNCK572T7oB17ybOpBcSbvEBBGdaC7XT2/6Zi+k0h1zv3xTPSno65
 +Lsw==
X-Gm-Message-State: AB4q+uFXb6gApKR4cBdgyen427ORtV1olhm3RtA3Sw/K8Xhi7v/R24rJ
 RHn5onFHslc7Cr4EcryVVTirQq/oNlGUeCbm544XuM2oP1hx5HeQazt1C7g3u6DkZQ8=
X-Gm-Gg: AZFdTZftLlxYc7SVzVy0aLtu7ik2pkrAevpAuWXmTVYlomhV3KRuY1rlxub9eCnbb1l
 OQQR20PUY7DJVbXOun1HLOQ2A3rhQUU76kdDmMnVC4oy1I3PL4M8bhtmtVkj7u21b4XI2wa3zzy
 kE2q29A230rI/CnQqZ2DZTh/e09EP5FQMDXdGeuWhvp3HVwQu+Fa4yIgaCxdzKdmNBKjP3QQ57I
 YSLZvSf44dRgvLiLYJCmlsJexThJt89H5PrDYF9+PShMlVx+5ARksRD//+5liB84lspX+wJVzI7
 0b1rglzmhhrwXvoqz51+O2jUDgAVmX4ixZh8Jd4oY6NpXDJoXzQaF3zgburO4cnIKp9oQLbuNf7
 8s5dLhtNQx/IDRu8GmR+6x3+QHj5Kc4jvQxEXwXp9hxjYkPVSvZ5TqY/7Tcg1RSdizBFbFeXS9g
 59H+fZyKfrFtUWdSrYhbHEdj7F9bUjm61aEsB1sB6FolmWpNY/iOOgkUqC71xnqK63LetyJ+o2j
 Klj3bYdAx8hvliqfioxVSC+DS8iPaChvheIhbHah52q5I9YR0LoKh2Ot0TR8xNPAV20YarJPKca
 NNaiN2xusBkVwuqOYKUkGHpLnk+TOWdhOkO8ikUVIkk6Z2OPz8kMSb0=
X-Received: by 2002:a17:902:ec85:b0:2f0:4dea:d2b9 with SMTP id
 d9443c01a7336-2f42c53835amr39146925ad.28.1796847408824; 
 Wed, 09 Dec 2026 12:16:48 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:48 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 13/24] target/arm/cpu: Don't read Realm registers
Date: Wed,  9 Dec 2026 14:16:16 -0600
Message-ID: <20261209201627.358877-14-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62f.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The host cannot access registers of a Realm. Instead of showing all
registers as zero in "info registers", display a message about this
restriction.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/cpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ffdd6fd..9d0bd8421e69 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -975,6 +975,11 @@ static void aarch64_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     const char *ns_status;
     bool sve;
 
+    if (MACHINE(qdev_get_machine())->cgs) {
+        qemu_fprintf(f, "the CPU registers are confidential to the realm\n");
+        return;
+    }
+
     qemu_fprintf(f, " PC=%016" PRIx64 " ", env->pc);
     for (i = 0; i < 32; i++) {
         if (i == 31) {
-- 
2.53.0


