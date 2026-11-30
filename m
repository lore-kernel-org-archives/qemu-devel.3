Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC0D606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ToO50qIb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1EF-0001tp-5b; Mon, 30 Nov 2026 08:15:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EC-0001sH-Oj
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:32 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1E9-0005Ml-Rd
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:32 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so85558325e9.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044528; x=1796649328; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AcpkJ/YschXZwA4SxBZhzkmW7zirNJ3Ud1EbXiG2gKM=;
 b=ToO50qIbnf8JJgMSJ2HIF7mugwwE3UrANWlKJ7xRjTT/wL1GBbAhobSRwlVfo6qStG
 4TII+vYHCc9T/lsJ7mbYQQ66xQNrUld4R1Px9VQtTgMBwx41zp0lE+G5RlE4Qx3XEIj3
 8FLvjFCLy9d4u+2LBuqASc7k1ioTnWDaye3TogC/sHWmzP6D7KFzx+5wWKa0sJ1p8R4a
 XSNtB7yh5L6TkgbHNRLVU1p8S052tmzyXue7BoIUHZi8h5QqzRJ/DqNRcY7vQahEEV2n
 ycAq5aZ0MH/ILFzNVVhWw49HzR7xp7pYPsZP157DBJpUExY0anrZEMFSwtWYbwQqf6Mv
 aY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044528; x=1796649328;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AcpkJ/YschXZwA4SxBZhzkmW7zirNJ3Ud1EbXiG2gKM=;
 b=k0YY81oG4ypy8ukc56SWoPzK+wEP/XtoFitws2l5z8mUFLhMCKyfHZFeMePvtUz1Cu
 am7vR6hWBi7H7nGS8y7fzA6ZrvzxM02cufoiyb1rVuY48WH9Z9ldv4z4+FVQibveY8K1
 7uGUnP9OQhjxaVPX+otllr1e3L0nICGyrpiiK2WgXBnI6f28vj/cbEdEW3x0u/A8cw39
 pMcG2B5zmSER1+0XkZXD4V1CfOx+MKhlu4RBNDWSgvDw9dMShmFbRoBG5f3UvxIv1k6h
 hVCRQDU0RSHEZnXAqL+NmlYp6b7tBe8QyVCFcgDsersmI1oxMyvKn/SkRMvBNnJsjcb+
 /uzg==
X-Gm-Message-State: APuU4Z/CtRY8yWWh9Ijoy1GWYuK8zAw78ovxZYxIPI3QdN9gMd9FssFD
 1jMFm4lK4xAhzJwxFIlGShCGWrLNchG3fY1XhswepdvSeas5i+zv7H6k/niCY610hRBPMJP4Cbb
 p4yUA
X-Gm-Gg: AZFdTZcOc00N94UaC16/xC5ZsNQfJDB2YqobkYYNwXi5MHW4eiZ2J4iroS1M2iFnQJD
 y+YXI+uPgUPx1OA6i3jXXnKXsVHDTpv8nNWV/MKVCbvOrrXcHBRqbPAt8vIncsesahkPws5ZKs6
 thbVcyk4PP42kkHHx3HTRnXz9XfSWieh3+wDoQ92dgl1T3PBVwJUtY5T8MUaABjhSz1H0lAIAIe
 o57b6cK46TLWE69z7OhL6Z4ahFkQGJnPOOggX6br/+wCAxH4OCb4BHpxeRXUd/FR9kWz4th1TJP
 824xjF5/STNy6/Jlsb5PUXcseoRuFcWFbYCGlVhqt8O/oMxpxy9Tanwn46zpJoB/M0DxEj7W9gF
 QPcJfLLIkFGLxkVSgZgH330dSMLo9/SZgvBXzQBl/Jgs/GfMSafpdKF/FFm8HB0Jr7fJcvFpuWu
 9wuIJ0LyBua5hvJl6j9xHkW08oWnueOqi24JjcGImjJ6xwGASzOtqPyd3VcvCvAzHzXm+KV+n1W
 7VwvX7LWCVuQYl6hLF+DKXIqL53XM+nWRIzufhP9+TNzcnXPtAR/Aw0DwTP+6ox5XYjMwMyLykF
 eiUA4hCTEDETAA8XdRVuQo+2ia+7
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id
 5b1f17b1804b1-4bb889234a7mr636143125e9.16.1796044528185; 
 Mon, 30 Nov 2026 05:15:28 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9065744esm530137725e9.1.2026.11.30.05.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:15:25 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 724A55F8DC;
 Mon, 30 Nov 2026 13:15:24 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PULL 2/8] MAINTAINERS: make LIU's entries consistent
Date: Mon, 30 Nov 2026 13:15:17 +0000
Message-ID: <20261130131524.35590-3-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130131524.35590-1-alex.bennee@linaro.org>
References: <20261130131524.35590-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32d.google.com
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

All the commits and s-o-b's use capitalised entries.

Cc: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Message-ID: <20261126143607.2374676-3-alex.bennee@linaro.org>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

diff --git a/MAINTAINERS b/MAINTAINERS
index 8c5a40a6929..048ea6a5034 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -367,7 +367,7 @@ M: Palmer Dabbelt <palmer@dabbelt.com>
 M: Alistair Francis <alistair.francis@wdc.com>
 R: Weiwei Li <liwei1518@gmail.com>
 R: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
-R: Liu Zhiwei <zhiwei_liu@linux.alibaba.com>
+R: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
 R: Chao Liu <chao.liu@processmission.com>
 L: qemu-riscv@nongnu.org
 S: Supported
-- 
2.47.3


