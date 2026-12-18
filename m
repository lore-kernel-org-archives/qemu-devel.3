Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D47606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jiteEI9B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaW7-0002dB-69; Fri, 18 Dec 2026 11:09:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUw-0000u9-LS
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:59 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUs-0000k5-TR
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:56 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so15274275e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610073; x=1798214873; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+71VsaQPWF3eONoIfEFdOXB0wN4S+DnBUvmnHsssi6U=;
 b=jiteEI9BFKiqcjP0Kwmhlb5GHanmqgxz+U32n1ifVUmf+d+J/lbtbWfpXqgCZ6QyFd
 BTfuqFZpq3O9qJ0zCfBMbFe1I5qqzcoHAEv2cJg4XMzL6ytxQmM9ZwbWJtikYvgdc1Wn
 ybjDELv278pdkdqfyIpHbRY7QJ3vglWXWfH/EE5NfDx/Sj6mMVJzehQL284EKVQJbDFz
 1myl04jFbWTQZv0pb8CD+6xrazkDxfKOocMYZnmlN8LoJLES6YgnawYwLHk5TbqUr8nz
 jO4pHTfKupH1JiB4uwC9kZtmY+nrTcQ65xaffBaHyU7q7RMN2N7jWidO5jGBy1dljIVp
 JF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610073; x=1798214873;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+71VsaQPWF3eONoIfEFdOXB0wN4S+DnBUvmnHsssi6U=;
 b=1VrtovRVS7V2uCRMMVWvenAQAHmidZRig/dWOAzx/ufVxUyrbPjGQbx/nwAYZgS7Vx
 TdxPtKQyjDeK4adN0+crfkPQZ+PoKSdFYZISaUS8Gjpr145CJS2H2Z/zYofZ08+Qsi8v
 7Ijo+MpthoYe7XPHBLRlBFscSAYV4fR07NNYC0GtdScNwU0DKVeyngwPP5s2WZ/T8Y7w
 qtD8NahScjYwNAdcjuwysNZBDYy2SvIhdwC0ncuBJsU5AsVrlCLvy8KWpfOcyf3Xl94J
 ZILD5Z6zGxLB/cnVoVf0RAV8D0LijnmblQmQ0KYJE/1hykZC5Xx9IJo3c6vYdwz7ELKY
 qBGA==
X-Gm-Message-State: AB4q+uEhE/sZGazEwJ73Gjq4haNjUFLwHO/oBxM9+ne5iHM2/iaJoNXL
 obIxf88cX9yeRf7TVzgqiN2sLQB8Q7MCG8j2IIwuf1TM1A8hHeBvykzyFwVt4UQE8HgjiDNvCnN
 AB8VaolU=
X-Gm-Gg: AZFdTZcxCpfcnDAQG9qihr8wY5HmnV2jWtbTt/yMUEd7lRurQ9QJ43G+IbSyxin27Sp
 tDjVoD4oMGTdXBH2QwS9mmHD/6YGioY/ez3oU47OH9U6nS4sO44Zg+t42fyuUt+6vb3GjBz7352
 F2FT2xgMOf4NwWo6eYaWpu+FtaotcSTjkYOut0cj7MZ0qAIJgkcCI+sp0CU7dL5QOWhgrXcw5Ml
 ofrBx1unC8BFXcN+FuBY5ZXQJj6Ne+DrnB9hzerLFwCXtt4Z62mncMz8ZQyJb9tG1AmvcwoA/i9
 leYYPK5zD7mSr43QGiXQgc6pa2lvamCHtYBhza6TMHpLVCIFARKMQchDCRMM5Piy7/mldxkacry
 KdQDRfv17tJiI6H2dSpmmOHGaNHUoOnZOdbQn1Ij5oKem1TK30k1EBLMVJTI2vXYNc7wGn2a6T5
 RYtQf6vhjNFCKfblU0vA409utYsxo+fij+O/7wslekSJKtaPGkHlBl5In9sh+uOxC6Z5ByCzIV1
 5BKvb+WetwhEtschW38aTCYS7SacDKxGrZq43/FcdDPwTkrfaWz2e+B5jEbOY3Wqx4f8lTxRnyV
 xwycVSFGN5mRxVQYYHf0tzw+IdxK1ip+PpxTS0lctv4w23Bphf4h0meLu43tk42c1OFYghCBguY
 pBvXtj3vaJc8gY4twFH/X27rSK+jrz/nt1Pv1u/HgrkDsQuRq7H+z2k4=
X-Received: by 2002:a05:600c:5395:b0:4bd:848b:553c with SMTP id
 5b1f17b1804b1-4bd9e0b42c7mr108803185e9.8.1797610073429; 
 Fri, 18 Dec 2026 08:07:53 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.52
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:52 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 17/42] target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
Date: Fri, 18 Dec 2026 16:07:11 +0000
Message-ID: <20261218160736.656188-18-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x329.google.com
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

From: Wei Zhang <q1969730106@gmail.com>

The GCSPR_EL3 entry in gcs_reginfo[] sets .fieldoffset to
cp15.gcspr_el[2] instead of cp15.gcspr_el[3].

Because a64_translate_init() maps cpu_gcspr[3] to cp15.gcspr_el[3],
writing GCSPR_EL3 overwrites GCSPR_EL2 while leaving cpu_gcspr[3] at 0,
causing EL3 GCS instructions such as GCSPUSHM/GCSPOPM to fault at
0xfffffffffffffff8.

Point GCSPR_EL3 at cp15.gcspr_el[3].

Cc: qemu-stable@nongnu.org
Fixes: d8bf1761efa7aa0c ("target/arm: Add GCS cpregs")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5172
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Message-id: 20261214062622.5172-1-q1969730106@gmail.com
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpregs-gcs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/arm/cpregs-gcs.c b/target/arm/cpregs-gcs.c
index 9c9ae9cd715..ccf7c7c9dcf 100644
--- a/target/arm/cpregs-gcs.c
+++ b/target/arm/cpregs-gcs.c
@@ -121,7 +121,7 @@ static const ARMCPRegInfo gcs_reginfo[] = {
       .opc0 = 3, .opc1 = 6, .crn = 2, .crm = 5, .opc2 = 1,
       .access = PL3_RW, .fgt = FGT_GCSPR_EL3,
       .writefn = gcspr_write,
-      .fieldoffset = offsetof(CPUARMState, cp15.gcspr_el[2]) },
+      .fieldoffset = offsetof(CPUARMState, cp15.gcspr_el[3]) },
 
     { .name = "GCSPUSHM", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 3, .crn = 7, .crm = 7, .opc2 = 0,
-- 
2.43.0


