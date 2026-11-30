Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D170606A32D
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BXKjkqgX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1EH-0001uk-EC; Mon, 30 Nov 2026 08:15:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EC-0001sU-W7
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:33 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EB-0005N1-6f
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:32 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso8137263f8f.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044529; x=1796649329; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=M66zUcYwDfsRAvW5JXZkKV1StxlGjcuNLOR2DoZ9klU=;
 b=BXKjkqgXBReAVVfA4EmYJUB+YuQ1ZMN12mTpEUXI+tdgu2fDMvaOfgU0XwVJKVZZ0N
 pvkHXla07OPxDBQK0vHdE20xFy244OgRL+Fo+FzJbzZhCfNcu9QChk4Q2Olfkw8DF9qy
 gLT/UhUFYVg21dxv+9G1TysFpvnWrpzkLq4/E/GiruyTqIPnaR9MB6lEFErkqiazVFGm
 oz8Unvtxjqd+ouxqK7EpPvR5E0jhM/hwtY9DDwit+D4XyAj9/1Q5jK1QgmMbnDlkHSUJ
 uZtuGhLrA+rrPQmeA84m726qCDxwVArCqpuhdQCmdBrELER7r3zwF/Sfr5gaPzU2dYtd
 k6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044529; x=1796649329;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M66zUcYwDfsRAvW5JXZkKV1StxlGjcuNLOR2DoZ9klU=;
 b=KCJA6M5u+l3DBwNoLeFvTG6x2mzc9wGaItMXn1Spw4MdoEKpEbht5FkGS5chVIj6yA
 A2yQuMpRH7srkv7xQC1YWK750Oja94P7dMhsqRH8PlVrMCphjLDO4bz2LHyHWfqzuRTi
 oPmR6WVklXee3uXRN/stDGsxHFkzK3+J13rmahl2w9s5H5Ec3CR15UBKX5cwKmkUgqwh
 LZa++CM8J23/JqwqNniRkquSfiCLMHz4xseQ2T+Y9VgynDN5hvlHKImThgEsCz7tpiuS
 uEC1xOcm9+t8rxpl7Ae0buxVwbwwXEMpopDwfIJGFkKR9n+zdtwh2iNzBUMU7b/Wxgss
 qkCA==
X-Gm-Message-State: APuU4Z9ubnNkMPg/wBdCUeoF7ju07Gk4HsHZDdx4bFUAsiSdVonQEeY3
 jui++mRJB1Dmy3eSJq/HfDlOrSB0Y3Nlxbmp3JIicwpDcVOcTTdWounnLVmNU/pkI3Q=
X-Gm-Gg: AZFdTZfWlDJOqiwghuQhilRqfMNVeLPWZOXbWg4dzOo+fSH0qQHakQPHDWeBs44rwZT
 xclnL7aRZPwMLr7VCOSt2o6kcHYGmWSoQ5YQaowQNpm25n9gkLwPCLFTqMI9025DdCl9e5j6igb
 vnBYQvoDH+PjfC5ZnjkHT4Uue+upHisbH2IARzEfafkvM1V4P9s1m1dKcWd+8KgwKHL8pJMNblj
 5wkf/qud3qV9MhyNIVCGJtbbqx1izbzSJfRftB/mDs+42daxchYx5lD56uY3jMPL27/ptwKv8vf
 IrHnJxLZznEEMM0E+w/bk9r8kIWy2QtIwmF3PIYgOzHnTfj/hxmggMDw+Ct0Vv3pqu16PEM/4Pd
 8Gm7ltyTqzfVsXruHh3YnIYbBFI8BExfMpOzjo1WKFrIgk0omPk1wCkkYtflFX8yMWhnZw8BAqW
 zPa9XkvjFWVB/lbMXYIPXR4GLMZClu47f9mTqg83gJ7E1LHkUvkLCH0q2QUYzZcVGD5gmCHWiPH
 YQRSf5juTZfZ8KVn9ulimKsVX+dAxWRDyOFR3T5RxNUAs7l1vAXwJy8PbULiPnT4oTAheXwwkKK
 1VDhLyedCPyuF5+fa4jSIZMh8PI8
X-Received: by 2002:a05:600c:3511:b0:4ba:73f:ef5 with SMTP id
 5b1f17b1804b1-4bb88828304mr707775335e9.34.1796044529390; 
 Mon, 30 Nov 2026 05:15:29 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c50sm63563640f8f.37.2026.11.30.05.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:15:25 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9D26D5FA8F;
 Mon, 30 Nov 2026 13:15:24 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PULL 4/8] MAINTAINERS: update security reporting links
Date: Mon, 30 Nov 2026 13:15:19 +0000
Message-ID: <20261130131524.35590-5-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130131524.35590-1-alex.bennee@linaro.org>
References: <20261130131524.35590-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x436.google.com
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

We've updated the online pages but we should make sure MAINTAINERS
doesn't point people to the wrong place.

Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
Message-ID: <20261126143607.2374676-5-alex.bennee@linaro.org>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

diff --git a/MAINTAINERS b/MAINTAINERS
index cf701b11cf1..ad9dfc43898 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -82,9 +82,7 @@ F: docs/glossary.rst
 
 Responsible Disclosure, Reporting Security Issues
 -------------------------------------------------
-W: https://wiki.qemu.org/SecurityProcess
-M: Michael S. Tsirkin <mst@redhat.com>
-L: qemu-security@nongnu.org
+W: https://www.qemu.org/contribute/security-process/
 
 Trivial patches
 ---------------
-- 
2.47.3


