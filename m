Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75038606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERXEeBaS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzrG-0002x1-5b; Thu, 03 Dec 2026 00:59:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzrB-0002wJ-7L
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:59:49 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzr9-0007BP-8t
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:59:48 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so82193545ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796277585; x=1796882385; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0ob5jz6DzsUw2cI9jjE6Z9igFWdBaR6JxG0W/nqyecM=;
 b=ERXEeBaSQUjF4+gx/+Wz7rb005hb6Yow7GQBHGVfBvm3dar1KlJ5P8H5hTXNQXIFou
 Wf11H6QTQ0ZngrcvDnlpdiI7CEdm6cHjaU+uLKbLxJMWohKK9WyrXmmH6ZQ/qYnq2YyJ
 CVzI8olWWEJiz9pEWZePPRQfMGioBaaI5hv0OIwCXM7fYNTZzAKX6X+YCkb+MpuTvSko
 RDwoRbXNUzqVk29diHdlHUUthuAooVaOu/Ry01gMQ4/f0MThio2OVSYQmCjIwalwM0QU
 pnhhlbU8QDI1cglc21kOQfkL4mSifQ95+TQVjfvIZAmivogOIbGt3kDYX4b69+4PQbOH
 kW+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796277585; x=1796882385;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0ob5jz6DzsUw2cI9jjE6Z9igFWdBaR6JxG0W/nqyecM=;
 b=L8bPxk//f84gOrEyIk6cPy/nLpttnYKN2YWzwqz+aKtBJjEM9VQOwLPy3rFtjdq7gZ
 D0kMCKjNtYJ3YBUV3qZdj7vHAtzRliS/6FQzaOyyqk3ziJ2rldR/FJ6fAMho0zmaCJWJ
 SMrRGgDm9rh/Cq6T4THHX1cYXgXQDjo1ZB7vEe2XxM0Pi3549YyyceTFbOnUmAFYJI0t
 Ugu8zXtrW/D6GtM/1D6M66OsHzNiSUBeoPA7XW/dL2VPgg0Ou4u4Twgc5kabAAcrKUXQ
 +cnfkq97x60+qLP/ZTwt33XCkgF+KLXkyp7bwbK9fh16Wp//nyUIHltVveoIkM7mr8AB
 46Pw==
X-Gm-Message-State: APuU4Z+qUoiQtlfT9nh8Ih8pj547m1UIaSxWenRX/i9t/pY+HjWOsYzk
 jl28ZdF3cmbNRM9UiOJKUOZTkU1+H91mJhLiZdtfIwRgaNzkZWoBpfwi
X-Gm-Gg: AZFdTZfmP0NxltKay6HGaJetq8JhZuqErrFhJgK7nyM3Upi//gbC3d41+a3fZFqtTMp
 Ty2qLz/7fZAAjKYUv6qPnIcInRdfh4uCF+l46DYWf1k5sn+k/tpXhl/RawHkPu16JGME/8Qfhxy
 qZAVlIO5VPOpixV4Vc7KWIcicIl37pLstmMoNVjL7k/R0Itp1SwZuBs//4SgD5X/ueLN3aad5kZ
 dK0BfmVNuKUs5K8Y2GpRNGA1WpudXGLw/ey1KHUdfuBLTCMi+N3jDENMGJXQAlDh8V/gz28J7LM
 1HmChN/7GMxkHCoA248Q68iaU0CYilhE/+zuaP/0gxiCAie0rMf0R/PPCP9ySO3HBP3LH3P19QL
 yYpDzhfNuDIdU7OoYIhDdRxo6ja0K/YhJ/DzK8C9h982Da4NDtwwunfFm+ZGmGtXBshYFq/sYmq
 HHx/LlxoT+KmxxWBqkxlxMxW4Qqe37irQKt+oiGrL2/v3n3guBpzWRWkjD8axIphRwpv/stpqhE
 jZN96rcvPlmg/vo6IN4pDWa0Pv7eSkjGo6pEn4AK7ea6MNGSF1GQryn0QsToDZEimZqfdkah64K
 ejQw43r6nwnnTTT2h4t8V/K3SdNV
X-Received: by 2002:a17:902:d60f:b0:2f1:3a0c:3327 with SMTP id
 d9443c01a7336-2f13a0c3389mr140821975ad.63.1796277585300; 
 Wed, 02 Dec 2026 21:59:45 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0d537a522sm142086775ad.47.2026.12.02.21.59.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:59:44 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Subject: [PATCH 0/3] target/riscv: Use GVEC for vmadd.vv, vnmsub.vv,
 vmacc.vv and vnmsac.vv
Date: Thu, 03 Dec 2026 13:59:16 +0800
Message-Id: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADQFEWsC/x3MQQrDIBBA0auEWVfQSeKkvUopZdQxcdEkaJFCy
 N1ru3yL/w8okpMUuHUHZKmppG1tMJcO/MLrLCqFZkCN1qDu1ba/00vlWp9zFa8GzRpjcJpNDy3
 as8T0+Q/vj2bHRZTLvPrlt4ks02RHS26YvCW8ErEPYh3RGAIJBjRovIHz/ALwXBR2mwAAAA==
X-Change-ID: 20261203-optim-rvv_gvec-40a02fdb0a13
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796277580; l=943;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=qvsPBeOblniSPhvyO3ukjmMhsj04tbYy8XbSERvyC08=;
 b=Q/ds6aghb7Im7bJ/NmFRMl+jTsMdXQXzwOswjCauEDCNlpQUnHgB7ad2aFeTjiqMExJWYHiyW
 dSTOqNP1nbyAzjYhfkwPwi1o9QCJHzX18QxPf4XITFHCk3x68y1Xmbh
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds GVEC support for:
- vmadd.vv
- vnmsub.vv
- vmacc.vv
- vnmsac.vv

BTW, I also tried to add GVEC support for the .vx forms of these
instructions, but GVecGen2s does not currently support loading the
old destination value during inline expansion.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
WX Chen (3):
      target/riscv: Add a macro for three-operand integer vector helpers
      target/riscv: Use GVEC for vmadd.vv and vnmsub.vv
      target/riscv: Use GVEC for vmacc.vv and vnmsac.vv

 target/riscv/helper.h                       |  16 ++
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 230 +++++++++++++++++++++++++++-
 target/riscv/tcg/vector_helper.c            |  33 ++++
 3 files changed, 275 insertions(+), 4 deletions(-)
---
base-commit: fae886567b48c672977acde6b775dd7e2d2121c1
change-id: 20261203-optim-rvv_gvec-40a02fdb0a13

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


