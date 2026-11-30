Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF78D606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cQ44sfeu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1EC-0001sE-S0; Mon, 30 Nov 2026 08:15:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EB-0001rm-Ad
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:31 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1E9-0005Md-I2
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:31 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso4647137f8f.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044527; x=1796649327; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4RZhY2eJQtDzCxFL92irBDLwGC0cpMrU8iwah9oYfmI=;
 b=cQ44sfeuWcSa9/uhddABh3W6oRqxxb48We6fOgDI8hBq6DQKDXXTPZ8zLsqCGezbKs
 hd5IIZavSo8xvFvfm6a1/ushqndH9eT+ko1GTp5d92mepTwN8iLFMR7TiaLqLXoXPC22
 +ISShci2L+zLK+0sTU96YjIJNYkKz/WMh+D3jozFKW5fBNBpuWYNVb+fpX+dgjHOGdNy
 PmYTQoU0w/kbP0k1Y3LetaraSFStcpqGOvyp3/KVZOaHaRjJyygS0fTcjoZ6qqiqpAmG
 yfy39Er9tYddFubqIjPn6CUUaUlMGM8qwUTQI7+xFDZd8XIm0GYudasHef8o9QZNNee1
 OrOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044527; x=1796649327;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4RZhY2eJQtDzCxFL92irBDLwGC0cpMrU8iwah9oYfmI=;
 b=YtniqFgWjAeiJXtYPdBxpkn6y6sqBsZjYuQGAYFBWJNo7XzREogQ8amjBhFwRQhepG
 4Szfmsdn+dpFzS4EfAbDVNI75SXfdGNTazApLy7rYCZl/QhfmuuO4JqdRiomNpKIUnq4
 /AJbXINaAe4gQCnm6kaWXZh6zEc7peWjH1WXn00Gh40x9DjlIfk3BqdONnscyGv/Fbjv
 Qg0qcjiV4fZnSrOfr8bPj1BAQ7w/6BY3ylGPI0UcHgav8FO/B61JelLx32/0s8jPPCdn
 ylfHG2+pnhoqMiJ1Zws2mmmj6GbMszzTJlQ6dxeK8GxRN1R0viA5TN8H2qz0l1QUyGBp
 CmzA==
X-Gm-Message-State: APuU4Z9RghgFgsMMcnth5P0ebUor6Hn0+Y17TscdOAztxw/qUVaRYM1U
 geb2xaE+b+/95nPTJeMPg5bGMzCuY/Y/SWCyl/ZAS12asbPX63C7WFDWQyRVjaqk09JZJARaoOb
 5F283
X-Gm-Gg: AZFdTZfoTLhD2UglyAADgKMLxlZz3mRQDc7Ym2oadZnK1MF76znM900gzzBZ7ZLgEAi
 QWykQmMYJOxxpXwbDv/NM5QlGCFYAYZZQw7+2h8Fd2RIGumv74NOPVyrITqNsOH/HRKVNVgfl5W
 HpHRt5cxQGfdXEUa6ew4MVP5vJfspH8PngA3oIOdVju7CV5SswH1djXDe4yE6Fm7hGm8SKscMmX
 t19Jsg9ZIlGr0eLqQlNs/6Qu9pj8L7NHb/lkbQspujWxiZizB+RTniiZ1umpvMEewIKu5YDGWD9
 tXXFnzEw9uwHD67sjDckj3ZXBuXmyVpv8m/3QaQqPvYvCskqT+Qucay6s+K6RHh1RusBwbHYEEK
 iF6KMzpOa4Scgj0KpKpp0rUdDOOqpoIi/Uh4NgErxfFlO3KaOBausAL8ikVSQX9X9rJE2g5cOh6
 PwLeIeG27ubBKpkE4UEo96DCNHgnsc/232JshvO/Yl93oxxiT7yy4dLre0vzRtZmr/waYHu+Aby
 YyY+/IxvMX3g5/PyhNIBCiWbeGSQmlKymErQmmBkN1FSV78v/WQmnXBBClGcUZQI1kAwVmqLEW2
 luKVRiD/9WiA5NY4n8czdvfN1e6y
X-Received: by 2002:a05:6000:2883:b0:4a4:39bb:970d with SMTP id
 ffacd0b85a97d-4abab02c469mr63528704f8f.2.1796044526847; 
 Mon, 30 Nov 2026 05:15:26 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bc8ce06sm61701254f8f.47.2026.11.30.05.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:15:25 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 8962D5F9D9;
 Mon, 30 Nov 2026 13:15:24 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 3/8] MAINTAINERS: use consistent capitalisation for Alistair
Date: Mon, 30 Nov 2026 13:15:18 +0000
Message-ID: <20261130131524.35590-4-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130131524.35590-1-alex.bennee@linaro.org>
References: <20261130131524.35590-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x435.google.com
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

The last emails with capitalisation where in 2019, make it consistent.
We can also tweak .mailmap so this sticks in history as well.

Cc: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261126143607.2374676-4-alex.bennee@linaro.org>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

diff --git a/MAINTAINERS b/MAINTAINERS
index 048ea6a5034..cf701b11cf1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -878,7 +878,7 @@ F: tests/functional/arm/test_canona1100.py
 F: docs/system/arm/digic.rst
 
 Goldfish RTC
-M: Alistair Francis <Alistair.Francis@wdc.com>
+M: Alistair Francis <alistair.francis@wdc.com>
 L: qemu-riscv@nongnu.org
 S: Maintained
 F: hw/rtc/goldfish_rtc.c
@@ -1807,7 +1807,7 @@ F: tests/functional/ppc64/test_fadump.py
 RISC-V Machines
 ---------------
 OpenTitan
-M: Alistair Francis <Alistair.Francis@wdc.com>
+M: Alistair Francis <alistair.francis@wdc.com>
 L: qemu-riscv@nongnu.org
 S: Supported
 F: hw/riscv/opentitan.c
@@ -1845,7 +1845,7 @@ F: include/hw/riscv/shakti_c.h
 F: include/hw/char/shakti_uart.h
 
 SiFive Machines
-M: Alistair Francis <Alistair.Francis@wdc.com>
+M: Alistair Francis <alistair.francis@wdc.com>
 M: Palmer Dabbelt <palmer@dabbelt.com>
 L: qemu-riscv@nongnu.org
 S: Supported
@@ -4242,7 +4242,7 @@ F: hw/i386/amd_iommu*
 F: tests/qtest/amd-iommu-test.c
 
 OpenSBI Firmware
-M: Alistair Francis <Alistair.Francis@wdc.com>
+M: Alistair Francis <alistair.francis@wdc.com>
 R: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
 L: qemu-riscv@nongnu.org
 S: Supported
@@ -4343,7 +4343,7 @@ F: tcg/ppc64/
 
 RISC-V TCG target
 M: Palmer Dabbelt <palmer@dabbelt.com>
-M: Alistair Francis <Alistair.Francis@wdc.com>
+M: Alistair Francis <alistair.francis@wdc.com>
 R: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
 L: qemu-riscv@nongnu.org
 S: Maintained
diff --git a/.mailmap b/.mailmap
index bd8bf07feb7..c44990fd3d6 100644
--- a/.mailmap
+++ b/.mailmap
@@ -80,6 +80,7 @@ Aleksandar Rikalo <aleksandar.rikalo@syrmia.com> <arikalo@wavecomp.com>
 Aleksandar Rikalo <aleksandar.rikalo@syrmia.com> <aleksandar.rikalo@rt-rk.com>
 Alex Williamson <alex@shazbot.org> <alex.williamson@redhat.com>
 Alexander Graf <agraf@csgraf.de> <agraf@suse.de>
+Alistair Francis <alistair.francis@wdc.com> <Alistair.Francis@wdc.com>
 Andrew Jones <andrew.jones@oss.qualcomm.com> <ajones@ventanamicro.com>
 Andrew Jones <andrew.jones@oss.qualcomm.com> <drjones@redhat.com>
 Ani Sinha <anisinha@redhat.com> <ani@anisinha.ca>
-- 
2.47.3


