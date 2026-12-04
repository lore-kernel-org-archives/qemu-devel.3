Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C3F606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FJyS5P4a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRdV-00015p-RB; Fri, 04 Dec 2026 06:39:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZRdT-00015B-Rb
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:39:31 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZRdS-0006ao-77
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:39:31 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso544969f8f.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 03:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796384368; x=1796989168; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K3QrACES2JjFRqDb1Sun/WVr5DJ55lV3K5g0blYBz8Y=;
 b=FJyS5P4a/dbtCDPo+o1Z8BcwyU0ueyQcMfA1IShRZnoCTAyDtj0Nmi/f1dwPbhuS9m
 Kqg9WF/inlGG8KdlvmJV0zxp7CO+qr/vK5vnattmnggsFbtGRfqLsvPTSRGR1vOlHSV2
 kFw6t/sSbASGngm4Z02XTi92ab06MSd7tSEX7V/xkm6r6wDBviUAhuUzdn3+v0OjZS6R
 hCVNpZIPQroN9xgj7vYdbFnTh/53FrOFgmQYosWFOyMFTcYxVAJJBtK7Hzi9kTV/NmD7
 Tk2FKIOME0nus/4ZOdG22QtXp/Jz+VXNF8CJhHbp57igSQiZb3ky+wUNC5CK/F3/89b4
 EcLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796384368; x=1796989168;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K3QrACES2JjFRqDb1Sun/WVr5DJ55lV3K5g0blYBz8Y=;
 b=mKwzuBQIL/L2HshDUGbZs9RskovnPfyOZL7cKBEOwhfEt7okk0FXD18ofcsUw4p04W
 4NEkVcvb+Ii1pt/SsdrJJI1UIO5ZSFe6Wgt2Q4UzMNMH2tCNS5UFE5GloyEOJww+8II7
 +6w06UFQ1lzdaFyLABM6A4FEh7YHV/7EnJbzt/jdn2uQONsDZxENxM54SkQN9STXWw5p
 bCUx58XjTxhguKI0roo/gi27SWsO+s14v6MZWCL1zSTsSuzH2vgp9x0bGZyYlbluriRu
 2sFAUeNafdFImTUonVMgQEucCnpTKKJxbR512UzN2DaJwh/EIJNC3ibqtQJD+fPy9npP
 76Wg==
X-Gm-Message-State: APuU4Z8ya3fqQuFbkdwHgk1VKrDlwncF/qUdFSwGWE9YHfb3okJ78UEM
 EY84grKKISIi2WfVN0SgDJMb7M8SGlmfpXO9C1F0MOgKqySw08ms4AeKB2n7UTKd5/wmSg9vQvA
 glYjy
X-Gm-Gg: AZFdTZdJXNKb2JP4aogtmGs7SU1759VZNtrOtS8Ktw7+0x2FQYqp3MVOUwX0+z08C0R
 3XFEmDnialSoVfupiGd2TYkDeCXYzES9SqEJwJTvOvfnXP5vJ0BJy723thT8GP2AmbyzCYGcfzC
 R8e0tfKAUczhzBRapGhzAaCHXUUOwn4Ktck/guZVEx+houKs5VQbznD8mv8oDDW98zS2G6kKIWm
 Zigj7qo5r3gi67+k+evSofUoA7ThYP69lMpwRusqvWtUbE4oyyra2aEE20yy9NS5GZr2nSwXPb9
 VXxLpAhoYh/gVszftA5Y7XuzUW4UFmxCuC1Vm0M09vKmAKbjeEt8zefHTdoHJVsDLaZJTX6m0M/
 dGMdN1nSQhA4RlE7p5yb1Im0txZXmEw50zBeJRrigggHemYcMrFjEwqotN9Y830PFdcoxfWyD24
 K9JzXre6VdHPQjXuJ5UCJnpfvoeZXD/ZsxwCDa5hQbJpFF8vOQ43iW+cU14JMhe6sUa/rMsxO/K
 60y7g4VvBASw0Q1iBDQCy7H2z4/Q1ZMQC0B9tRZ6wrb7t0NvFbJRG8aTLEm6F9RqP6UQyYdJRGR
 mNHo3w3Xb8hJ0Fs3BFSGDkqq6GLpZdXrzAUGbr+9UuKB0wAn6DlZ+IKHem0gzHGHUW7Ufdoi2lD
 Fq7pFxg/KeuLeE0AchLLophQqPFgDJ9BSeA==
X-Received: by 2002:a5d:5d12:0:b0:4d0:3569:6982 with SMTP id
 ffacd0b85a97d-4d035696a16mr9340072f8f.21.1796384368401; 
 Fri, 04 Dec 2026 03:39:28 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b07dsm4748402f8f.30.2026.12.04.03.39.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 03:39:27 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Gonglei (Arei)" <arei.gonglei@huawei.com>,
 zhenwei pi <zhenwei.pi@linux.dev>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 2/2] backends/cryptodev-lkcf: Return error for close of
 invalid session
Date: Fri,  4 Dec 2026 11:39:24 +0000
Message-ID: <20261204113924.2038677-3-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204113924.2038677-1-peter.maydell@linaro.org>
References: <20261204113924.2038677-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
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

cryptodev_lkcf_close_session() asserts that the session ID it is
passed is valid, but this is a value from the guest, so we can't
assume that.  Instead we should treat an invalid session value as an
error; return -VIRTIO_CRYPTO_INVSESS for this, as
cryptodev_builtin_close_session() does.

Cc: qemu-stable@nongnu.org
Fixes: 39fff6f3e8b3d ("cryptodev: Add a lkcf-backend for cryptodev")
Reported-by: huntr bubble <https://gitlab.com/bubblehuntr>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3624
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 backends/cryptodev-lkcf.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/backends/cryptodev-lkcf.c b/backends/cryptodev-lkcf.c
index 3fe29d3104c..407204344b8 100644
--- a/backends/cryptodev-lkcf.c
+++ b/backends/cryptodev-lkcf.c
@@ -609,7 +609,10 @@ static int cryptodev_lkcf_close_session(CryptoDevBackend *backend,
     CryptoDevBackendLKCF *lkcf = CRYPTODEV_BACKEND_LKCF(backend);
     CryptoDevBackendLKCFSession *session;
 
-    assert(session_id < MAX_SESSIONS && lkcf->sess[session_id]);
+    if (session_id >= MAX_SESSIONS || !lkcf->sess[session_id]) {
+        return -VIRTIO_CRYPTO_INVSESS;
+    }
+
     session = lkcf->sess[session_id];
     lkcf->sess[session_id] = NULL;
 
-- 
2.43.0


