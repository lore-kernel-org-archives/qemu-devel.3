Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE46606A33C
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jdvWg3nl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdYX-0000sm-Mo; Thu, 10 Dec 2026 07:47:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXE-0000Wr-9n
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:18 -0500
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX7-0001mw-FK
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:07 -0500
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6b87408c797so3075006a12.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906760; x=1797511560; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HxVMozUb7r8QdzyVyg9MJqCZ/6xKG04lb00DHjo65oM=;
 b=jdvWg3nll9XjpMc+EMBIk3qv+zXgJsZ56rDYLC5oTJ7dONoZTpxQzDDs24kVMjuKHm
 uAtm9GVRxFXwYHgnMKAfxlyADbDZ36R4EHfDejfSPQbBEGbF8hz1Yiiol82aDHTiIOTj
 9wGOnGuFTVg1oM0hMDzFO1uPIBKg8Ij23m8S+MFW2w9T4GUBCwUR6KyXh1KApjz+qKPQ
 bR9Recu3Likv6cdRnrLbi5dIs4DjmEEGCMg4t/Km8TVT5xPWeTFYtpH50eYj7zoDNJ3H
 7yG1Jt/6fEgJUH7ouSfxZlwDyxcCVOgtjt+pm6KjknY6Oc6gl5LeofB3dU8M6Yi+9RDV
 gS4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906760; x=1797511560;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HxVMozUb7r8QdzyVyg9MJqCZ/6xKG04lb00DHjo65oM=;
 b=2h7QE0cRJp1t0YMmwEvDmTnPmV8/y1V22P/NWrDFDEeOHz3o1GgHC5E14EjNTx3t5b
 4aReK5+V9oBsuz1RAFMa3ijVzuFZ6jW+3emYLQ1+bAkP0Q3a6fFagYAux9DVAmOij9Le
 uDPZRH6ctpEfY2aJ9+UF3VYaAEmlKnAWNaDXTeH+0aA0+BN0aqwPkFtLCMmKRcyaK1bD
 vRhTXjoXa3k//Heb0ZvxgfNQAxkuhTHyBsy5/lY0OYWLp2/auONS8yXdy5H0x/q8Jm2W
 7GxLatzWL1GN0B0QmiH2C02r+EUZZDMR2FTVpDVtkTVfpS4AlwmUJjfIMeFwzcXITTg6
 9ikg==
X-Gm-Message-State: AB4q+uE1OtlyCiSfF0dvosDB0/MEz0YvE9SYzGG35LKRWWolB2Q/QWBD
 ldCmubJ6aJr+w+k/Y6h02OacUH1+TEbDi/9YkQ/JMmhk5bJmJIPWS3yp9BCIjWsboPsQR1XUouL
 NJNukFm0=
X-Gm-Gg: AZFdTZduAYSiJVcc7xpDHTTTb84R9OmNHg1PhywJB5GCqCZLsfWxkc3ayAO/2HUHIRR
 /UwJwl1M7jgjn7vknDLCVMh2BmTjd1qLvLVO1T+AkeFGI1rYAA4eO0ZMVCs3wjFrAuKOHMaMoXV
 WCPO42gpo6uqbkKiICFOfzDPnEPkdE4qQw+OqFRGA4pRdma0ARPdkbUE7NeZmDF9co7Er29e628
 /mxl+MDxYDRqzW3ABNaSemwHRvI6zQH0BAmFyla82N+uSGqGA2JOHT/7fGcwP9LblmzL+uWULJH
 ajGaFOc153T1LwV2atqhxB4yLaAjrsksf2TPNQQlPT0bOXBzcwrrx6Txwz8+mWVhd1OJuFkDHQd
 qjJFTafszWGu6jnkojgSd99NsFHf6RmiJwf7MsonRMtXFIGIgw6XucqJbft+01UwOwZw4oNk2VT
 lG3pnVy9EFO4pQtxnSpdxsgTnTpm7cBWSyIFMB1wfUpb5VSdH57Ka/vKn5JHmWyZ6cgyaP1ZThj
 CzjjFm9NQJ13NmAHWBs8FQePnFAkddcJbbgsnSlXQlEMQhoP6cTVIFdUy1E0PMSDyB+nvylbQcM
 FNCVbi50Y7RwsQC4YJ554g7uBaiGop/E9rkDcaRTExH3ppa4a4sRfcWy4g8TpoHQv0NzpuyMyTk
 ritArVssBwXzN7n0643OM7ZgGINDMe0edXkb9X4JQrZba
X-Received: by 2002:a05:6402:c9e3:b0:6bc:a8dc:54f2 with SMTP id
 4fb4d7f45d1cf-6be65e2f9cemr3994742a12.31.1796906759721; 
 Thu, 10 Dec 2026 04:45:59 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.59
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:59 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 09/10] target/arm: cpu-v7m: expose PACBTI on Cortex-M85
Date: Thu, 10 Dec 2026 13:45:44 +0100
Message-ID: <20261210124545.79727-10-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::535;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x535.google.com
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

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/cpu-v7m.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/target/arm/tcg/cpu-v7m.c b/target/arm/tcg/cpu-v7m.c
index 3da2a2a5f7..c00db3d663 100644
--- a/target/arm/tcg/cpu-v7m.c
+++ b/target/arm/tcg/cpu-v7m.c
@@ -269,14 +269,7 @@ static void cortex_m85_initfn(Object *obj)
     SET_IDREG(isar, ID_ISAR2, 0x20232232);
     SET_IDREG(isar, ID_ISAR3, 0x01111131);
     SET_IDREG(isar, ID_ISAR4, 0x01310132);
-    /*
-     * Real Cortex-M85 CPUs can be configured with or without PACBTI.
-     * If PACBTI is present then ID_ISAR5[23:20] read as 0b0100,
-     * indicating that QARMA3 is used. QEMU does not yet implement
-     * PACBTI emulation for M-profile, so we report as a "no-PACBTI"
-     * CPU for now.
-     */
-    SET_IDREG(isar, ID_ISAR5, 0x00000000);
+    SET_IDREG(isar, ID_ISAR5, 0x00400000);
     SET_IDREG(isar, ID_ISAR6, 0x00000000);
     SET_IDREG(isar, CLIDR, 0x00000000); /* caches not implemented */
     cpu->ctr = 0x8303c003;
-- 
2.54.0 (Apple Git-157)


