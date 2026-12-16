Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E43606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sxddo07s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdham-0008M6-VP; Wed, 16 Dec 2026 00:30:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xdhag-0008JT-T9
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 00:30:14 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xdhaf-0008LV-6P
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 00:30:14 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so778037b3a.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797399011; x=1798003811; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nCoa5v3qwuVqXP/nojRlV5OqXo5FI9t18tWD9RY4wLY=;
 b=Sxddo07svIPr+bkliJ511CHztaDA3aEm+7Zh9ZTnOOKiIL1opHZKli4B4pxTFDZ7u7
 oiZUEcjBnX0RtZA3bnaiEJrwW0gAKDcJwIMmGWaflZ49venVJ+VME+aoOZlGuHnO46yv
 ddZTwXnJLzv6uQWT4WOlIAaaLgD+C+3WWks1yj5pUm08FmXQ4yEWTTJ9Olv5oOvjWunZ
 hzQMtl2Y2B3+HXmZO+b9HG6mfol+qIt/460e+9LG0wcYnv+fTymSdHR30fQq8sO5T7ou
 AR3QMTpw+vmTuipYGYPsXRJ6ICI8CUvNT9mv+mv7SKxuW/r8tQNGg6+UaWc76zLUTvuW
 pWJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797399011; x=1798003811;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nCoa5v3qwuVqXP/nojRlV5OqXo5FI9t18tWD9RY4wLY=;
 b=w/0Y/UtWPNaWGN54g+F05zoVi//2n2LqHpcsw66vMrx/ORiAUfbv77nTD76fqHv5jo
 wzA3lPJI/rZdMUQQ8hMyLCDaX2/u/oylgVQBNKZ9DTHhHUCaWik1GEqKNvmTuLkDcDY8
 NbOzxzcKUvhinVGezY1j2Y/YluBJ24YK5GOSexO0irzAXR0tcs0p14Qib+3OGnUXF369
 dMwye+5EP9CcEoh7AcxKq7ZvoFSWTexYLFQ82wWJlf7PaSe/k9FtTYg1dywhRroqBx7F
 srJYOgJzdZ4TkIyBdV1GADTluz9817uB2gM83zTdEuz5geAi21/ia0UZo+JUNkPp+B0D
 kPMg==
X-Forwarded-Encrypted: i=1;
 AL+hErEsIfpdVMe6FU+5MOcV/GlWReKq6B4DEaYsVwsh7G0XNB5vIoBh7WT0Zwqz0seNSw6RXgrJNbbfBCaB@nongnu.org
X-Gm-Message-State: AB4q+uGRBa9vy0FooeNJbWHLk1cFj1ZQpmK8AwKQIDKT/t7abmQIEp/M
 hImTX2DX2mKf0yPhMnQwLH4jEHsLrRsVqBhNeIEyosouAXXSpJ3Qo3Eb
X-Gm-Gg: AZFdTZcFglBK41W7Lsa2uf/6ELMhc+NNcaSGWzfK4G0XAhZ/Qw1eWvav5mPHnm6uO+Q
 HJafAeKlYYAE7UrIwcaMkqVx2C5HwcFAiGzQsrwv6z59NvUFXtb7gbFzoy7uUlTC0ecoKQx3U3M
 mfv75jqTHjayBXdAJrVtN/644E419aS9eLTi2VM5vqHX9ZA2Ensv+l7RItQ4P22g9tsCl9gy0zB
 pFCyCqadZuMQMdxEEktztyC5x6SiGQD1Rd5kj5xAlsF4v3Rn5kvG1n0iT5AVInGOHjO2UHAFcUW
 1rRmCL5GrBwZspgxTrqdAzSu220bVLWvsFRQYXJnPmtaptkFjyWI3MdytlAjYy7UEm2PTjjgzzD
 SuKZbDD7xFmL1McFa2wUmi3kDYBAX8QIt/GYl3Luiz1SIxDpvdxRQoIzaghT9TjLXbSLzDpJRvZ
 TjHqIQdD90/r4k4Nvp1C6WYYdoIWm809HYq6J9SSpKSlXNSgxxEXkyTMsixvUlpoXatgMYCU7l9
 uduvlXFAQKfxecMTXqUbEM3zpdfGHgqpOPKdfL6Wmk6/7bnihkmu9RaGTVFrQeUQuqgsmt/PmzX
 vIcVAcUWFoRRkvvMZprUJdn/AK1S01ocNi/y+L2LUC93xz7UTQ/NXP8SL6Alxm+aBTxt
X-Received: by 2002:a05:6a00:6c8a:b0:8e1:6fcb:ebfc with SMTP id
 d2e1a72fcca58-8f08e17162bmr1090186b3a.60.1797399010948; 
 Tue, 15 Dec 2026 21:30:10 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703cd4sm3821107b3a.14.2026.12.15.21.30.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 21:30:10 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Subject: [PATCH 0/2] target/riscv: Generate access fault if sc comparison fails
Date: Wed, 16 Dec 2026 15:27:57 +1000
Message-ID: <20261216052759.902340-1-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42c.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alistair Francis <alistair.francis@wdc.com>

This is the second attempt at fixing this. The previous commit tried to
generate access faults, but didn't correctly handle TLB_MMIO. As pretty
much the entire empty address space is system memory we didn't generate
a fault if trying to access that, when we should be.

This second attempt fixes that by using probe_access_flags() and
checking the return flags.

While fixing it the second time let's also add a test case.

Alistair Francis (2):
  target/riscv: Generate access fault if sc comparison fails
  tests/tcg/riscv64: Add a sc.w and lr.w test case

 target/riscv/tcg/op_helper.c         | 12 ++++-
 tests/tcg/riscv64/system/meson.build |  5 ++
 tests/tcg/riscv64/test-sc-w-traps.S  | 80 ++++++++++++++++++++++++++++
 3 files changed, 96 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/riscv64/test-sc-w-traps.S

-- 
2.56.1


