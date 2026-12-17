Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9DE606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=e94dnpBx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKGO-0001sk-O0; Thu, 17 Dec 2026 17:47:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBJ-00021Y-CX
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:47 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBB-00041j-Hs
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:28 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso558575a91.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543502; x=1798148302; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=blbqz59DbMA2Fm5FApGDZtSJt9x9uPWy6bE75vXl3o0=;
 b=e94dnpBxBgTxCbpZoYnDumdqoHZuoDpv7aeFGAkr0ZYEaUe0zUpSCcApTHSgOr/ncS
 rqKT/Tl/IP4H5LwDstyDYmi7VbQhEeFcSb1bm2qMvJ6KNSApXgw53eF6uCX1j2N1naBo
 956asNz7CcBjZ3G3vDoNS2xnygNK1BO68HA6FLtnWzHwFQuqkqVQZQ6Ah0d9NDm7cras
 8ByHhEm/TCvGVRZJ6Ki+PU2Sb9h6oYqx5qzMGsH7ga/+z9aeTER4xUaISLxyrIK0CUg3
 loNK90zKz9KLd32VoK2rT6i3/3OjDA4pfkNadyuwIRh0Qo+syHfODhwEAx+vZScWA2mF
 srPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543502; x=1798148302;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=blbqz59DbMA2Fm5FApGDZtSJt9x9uPWy6bE75vXl3o0=;
 b=mlxhUXjaMT/zOgkVUTzqwHuGaNn6EgMMOrdMFr/ve+LLw/wfgPpwCekxBLkwd4q1zc
 VUqbxHtkb4xMI++h6PkeeSBTeLSjO/Woj02HlciPOO3YJPTRfYqbqs/D3H+mTB37FGAs
 1jt5EmYJ5tIXSB1dC4LiD1aemR1Jxailv7DOh/ob0SveklzOoODshNaKG8cnvOYqBbVX
 gkTRdGqbd8pxA2O9rbM+IKJqnSpV6nTvuHOm59+0o53eZxU7cVu47z1lMKrrJUzfna5n
 oMSwzs7iHIvBLsEPXpXMMWmstcE4umhPIuiT2rzPdS5JO5T4zzMd3oIz4IkOlnHGjulp
 UCvg==
X-Gm-Message-State: AB4q+uFw7XncU9dmNdPEES9StUmkLGfGR4wOzWrdXhon1rkXlCeuEFXm
 bZM+/jLmSSXzid3uj2lQ+h7sYUicBz8TU92Aq3DP5NiINla409/pdHrS04vjXriYAwc=
X-Gm-Gg: AZFdTZcrbKWJJC2zeEk/t7BnBWTTMbn2zSteVkFYeoW3EcdPrG16WdxqN8B/z3S6gCG
 aYerJuMt3q8f7WyNWBlqu9/T/hXqQg2lHiCqJl7yIts83mWH63TWBUrZCP7R60xfR3AVBfU03MT
 3Y4XK6sr6nnkZqKYJqmVMtWxGuhhcBtsmRgAAjpQuEUtu+6oLM8yOdqUKOhNcfL7gMRdgqoLy5c
 fSk5OFC5WFbwhbNZ0ggEFxJjI6n6B4d+iWVCMEY5cLVAIzIUNlavYhH03t0LKGUjjfd30L4tzok
 PqHeNnfNGVH8We5gYDrnbYy7MIJBxq98kCCHOT4cVixmu0ZZp2THjgy6i3ATRXd83OdgMd4NTB5
 RJ5eJS+5RcH39uhMWITdkVlVRnoVVnVl2LQQZKJzuTDRT02aRKOuinHNgq47KmIQX7juSMVl6Wp
 zciXCUMbURJCztnr4GXXKnpwPUHmJVuPD9VjDGQkkwZ2k0rfHkwH6O1kvQDUVXmwYpWAu36bdsK
 uI3hyKqUdGWRqcdlikiQlaE2rCNEWN/FjrMR6PKSAUFQKgDViyHshyIe/D90yMnOpDGejIxzgCi
 vjcO/94CE1fl40BcXwWxUQGh1/aE3WHHE+S4RBORiRqet6qJ4yNZXDLMZgT8OBK/1DkfSGFxhds
 v
X-Received: by 2002:a17:90b:3c8a:b0:3b4:d312:8fb4 with SMTP id
 98e67ed59e1d1-3b9701a4a76mr2278088a91.43.1797543502302; 
 Thu, 17 Dec 2026 13:38:22 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:21 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 13/24] target/arm/cpu: Don't read Realm registers
Date: Thu, 17 Dec 2026 15:37:46 -0600
Message-ID: <20261217213757.2945959-14-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x1030.google.com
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
 target/arm/cpu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ffdd6fd..526d277bc54e 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -975,6 +975,13 @@ static void aarch64_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     const char *ns_status;
     bool sve;
 
+#ifndef CONFIG_USER_ONLY
+    if (MACHINE(qdev_get_machine())->cgs) {
+        qemu_fprintf(f, "the CPU registers are confidential to the realm\n");
+        return;
+    }
+#endif
+
     qemu_fprintf(f, " PC=%016" PRIx64 " ", env->pc);
     for (i = 0; i < 32; i++) {
         if (i == 31) {
-- 
2.53.0


