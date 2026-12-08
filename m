Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946C4606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dUvrh0/O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xax0M-00065m-T0; Tue, 08 Dec 2026 10:21:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xax0L-00065c-9i
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:21:21 -0500
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xax0J-0000fI-EC
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:21:21 -0500
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6b8627e0eb2so5787671a12.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 07:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796743278; x=1797348078; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=y/XjJmvv4RFnLVsYpMaTwnEkRAOMs9ICjmxQNhHu3Ro=;
 b=dUvrh0/Or+UevY44bljZdorQrp77egSUJaFBf6bhXHSriTEU55hU1mPYL3KO3/FD2Y
 n9VAZVBhmV/g3HRRJ/NP8ALFH4H7IF7MuSWe+n0rp4j8hAUz+6Guir/i4uT12auG3jAO
 fauoGlcVByNJy6zDlYH2soLX+igKyy5rnKLjet2zd1qGBENfx4AXXCqql4AT4ZZSp3Cl
 7mpa99BDFmv6xM9Ol+E5V2VYoMaOTTWQ7bJsLGjoImngv6utZc42dTgr/yljURZPtiut
 oOBZuiMGTkXuUpA6J8oQ2W1P0ZiDzf94i/I630IY6gwcHl94AvGsBl0onWi7CspnxLdo
 TISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796743278; x=1797348078;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y/XjJmvv4RFnLVsYpMaTwnEkRAOMs9ICjmxQNhHu3Ro=;
 b=SVA0ym1QoiV0rK2YrReWo2z9ODfNteLXmqHfZoASZ3+WfLGX+bO4OuhP0/+BnCy7nk
 9GBztv5rYcC3ayGFuKgI7XUhCze7UoJeR+w7VssCsROy+23G2eX300bkmAzIF/zEziKP
 no+el4iF8quNM2gbasqBT8omlrVRWta7pLJtxdS8y+MVTh+UIv4aXhgrH+G8+qJuPdTP
 uiuRIBsEUIFWqFX4DwLzAhaa2ceBJ5CNnlzg2F1UOCt46d3cwMHqbmpDO1d0CKBYh6ZQ
 aiH4bTBvcciXBczz2ZZjxpiGurYQeSYuQicuJmDlfJCaNvthzGfGtGQFQ9gfJFCp/Xx2
 YK4Q==
X-Gm-Message-State: AB4q+uFhLykM/8XnvMTQ4Wo16JTapEo0O+h6OJgayrbmS0pwTISHS6D3
 OoM+BPD0NEJS/mosh0EW0b0+XOb9mHOweEtvVGkIB/AqgWJUsaHA8nPkbu63TpYXODfDDfdWNqr
 m34VSLC4=
X-Gm-Gg: AZFdTZeKf0f3sg+k+3hFd9CYDTtRTkR3B9d9GjorC5ycQXNx5CoVLzw6zUpC68E/6ER
 nMXeKC9ruVyQ6iq0IxwXWcjHuD0CyPy5o8pn8munpVpzSLzfnPOSC1hR5VU7rBYUjE97Gpwi4nk
 WlHJAvrJUNHIgC+Ka8xQPv/o1+/wwOxNsCa6RRcWZmDuw2ZuicO8QaPbnFpUMep8qc2kpTLlnJI
 cOzwr3iA+e53wyMMo+fqw0NjlwyrOFSkAzzXPTjbPRr8ugr3A+RNMurd5cuJ5EPn3PKqUIcvQjI
 FQ8bDKryUg+8iIkZrE8gZh5vPG4++camPvFNzmz5wn/ejLt8WavPljRo/m4UMhVE/bpesLKg03S
 QRZULIM2uZd58tDP3oxTZTdU56DhcdQmRxxs62qepe9sPQ1TKPAs54QGb2X4BoFy0PCtdMRo2BW
 CypJweB7npc55aqTqS4U0csmv36NLImy0pZX82qAMGZrkS2qQnbjmhoBVMfv3lUiDoP11NICsth
 XIBbBg4dmwLx5hP86yTBk3vf1rp9eZRDN/cP0wmcxLAtnz81857He50ZKlk9KCrsTYBPTV281fK
 sUu8KjqLKQZdzocqad20LiVAYKy7WloFN13zF+8gY3LGzTdbfJa7pNxcts251zCnLfYL856/bKD
 0H0e2lvM3lNFI5TkLnW4MX9reLNUBk+zuibsgiB4DZzMF
X-Received: by 2002:a05:6402:4286:b0:6ba:38c1:57e7 with SMTP id
 4fb4d7f45d1cf-6bcc1f46d15mr8126535a12.24.1796743277525; 
 Tue, 08 Dec 2026 07:21:17 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbff379esm4208654a12.23.2026.12.08.07.21.15
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 07:21:16 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Mohamed Mediouni <mohamed@unpredictable.fr>,
 Pedro Barbuda <pbarbuda@microsoft.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH] whpx: i386: disable CET by default
Date: Tue,  8 Dec 2026 16:21:13 +0100
Message-ID: <20261208152113.58811-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x533.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://gitlab.com/qemu-project/qemu/-/work_items/5031 reports that
crashes are observed after a while when using CET.

Disable CET for the time being.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/i386/whpx/whpx-all.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
index 1c868a010e..e0b524bffe 100644
--- a/target/i386/whpx/whpx-all.c
+++ b/target/i386/whpx/whpx-all.c
@@ -2965,8 +2965,16 @@ static void whpx_cpu_max_instance_init(X86CPU *cpu)
         whpx_get_supported_cpuid(0xC0000000, 0, R_EAX);
 }
 
+/*
+ * TODO: CET/IBT is known to have breakage.
+ *
+ * This is suspected to be a target/i386/emulate bug.
+ * See https://gitlab.com/qemu-project/qemu/-/work_items/5031
+ */
 static PropValue whpx_default_props[] = {
     { "x2apic", "on" },
+    {"cet-ss", "off"},
+    {"cet-ibt", "off"},
     { NULL, NULL },
 };
 
-- 
2.54.0 (Apple Git-157)


