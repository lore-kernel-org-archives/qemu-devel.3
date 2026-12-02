Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD84606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtaH19Om
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgVW-00025C-PY; Wed, 02 Dec 2026 04:20:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVL-00020K-6B
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:20:00 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVJ-0007G3-2z
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:19:58 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so6016353a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203195; x=1796807995; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9kZQvYR+pZmLAUoKqPxxcErABgoUElqzVfXVVSEigVI=;
 b=OtaH19OmRzAaOPBctSFRyS/k3I9nsb3Z7gfZCzUyDuimCDgZHI3geSxGoFqoLWzwky
 xlNjzkPF29GWPaRCEavIMfiSU9VKC09Lo6U40yE3RM80YGIqmpqoy2xdZ4rORB/IbE7Y
 Xjb/rNCBoCKpxq0H5KtWXBcwBd9K/ynx2Tyaq6ks44AipII7A2RyVVARBtYbibWNgkkj
 LjWX8inkZgslR+gkOqMSgvGQt+bOmLeEnj/H/WVyBxTjlBntVsicA2rO+DV1LcBlioj0
 tJUYJTpT5qZv76vfsF2Q0FJk92ZNR8NdrOA/XW3kgEWbjPQxxLgZA3x8L5ShMU0N9BkB
 P+2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203195; x=1796807995;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9kZQvYR+pZmLAUoKqPxxcErABgoUElqzVfXVVSEigVI=;
 b=0yFPazcVfO6KoBuBtL2PfsP3ZOMq/wjQzM8yjybGGA/6v1rlJzeaDkRaP5iEsZdJDN
 zlHAPIBbIw2/Uz5eD9Tz73WJdWIOpBnLVbDw3lWjO4AKeKwq8Xm580LXWK5GWB8lnS63
 sRsST7Bgm0Gz+H8bNDC1rfG0T4XkSn6DsndgL55s2VU3+H6hpwxSVwbIcMkg34RmB0Ec
 2kkSYSOmMVnxjGeXH4yQJem+A93Zri0ECIWKYuUuQaVPGHB34Hn4uoyMlBGR1corNnbw
 p9YSfAb/J4XCvXER3CVF4hOLcNZWjl99WeJGUwuts/3hXhU5sBeFpRs3C4gYGR4NVACQ
 VmWg==
X-Gm-Message-State: APuU4Z8F+kkdXFvpXGZWos/3bhls5TdErY0d2ISEfZgvsXDkdtRF1fxZ
 adCeFksGnrYEjLdtVaqnqmxXK72VXWTo4J2H+JRSdQ6Q4DzgQrQenCcX
X-Gm-Gg: AZFdTZfFyWomoBa2zaTuectv2xB8mTzO2q0GD2iVmlKSp069Cp53HA1BjLOtfAN/Fou
 f00uHR4LtNUyIxw1rh6YJqhk4lJjQtCU56WhDeIoQkhhXa/FLTbTfmcdPsjxP9OIYj+wjPAQm8q
 QonE+ZHks6QYfcvZhDI50KvXxod/SwKVHJS3/rJFa9nAvYL+Y7rSN/0sRVjFHYxtevOhim1GUsU
 ytDfHk718Ug/0T3nH21n9qOddS9ByVWc0XVqjf6HNVnEtcbXSf/Et6TYTmS1ltpQlQw8XqMltUH
 1TJR+wAeKqWKsFsAthrC1aegWaz0lfB/Uebm3iaGF0qA/2g5qE/JWhAhlG5b5Z9xLThsgoFa2hD
 avisbZk15leKrLYGX0asl8JdXg6k57u0A72Ujcc1OPEytqDOTNnOeMTyDVVPL/g7JZi/eYT2uAm
 Qa7S4j+lRQkGjYdE3sz7EcuJiflgUPndFPrkgKw+5U7lrvlLPZvyGPopy+kxIsRm1rbNvSDiJXH
 VNKbMSmT4gVoNxQW6PdMvTTuWtXWNiMLnYcXkC+ZqTc4/632eczAdIfkhlZdqvUEunLvzyjRpv9
 0CxS1lNdhbbKU7Fti8/i365p7duB5IHsaVL8y8LDnx2X/AAKtzk0MhCXYmDw7+WMKHNt+vhEKuT
 fKCB9MgFXtRDd8Tip5KVfGB9eVpeAh51X67C8XV69Uz0mHTDB2PpuwA==
X-Received: by 2002:a17:90a:ec86:b0:3b3:ab75:c940 with SMTP id
 98e67ed59e1d1-3b41c9b2ddamr40196694a91.18.1796203194704; 
 Wed, 02 Dec 2026 01:19:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.19.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/11] hw/ssi: Convert SPI controllers to Resettable interface
Date: Wed, 02 Dec 2026 09:19:51 +0000
Message-Id: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMBBE0atIrydgAlHwKuIixoq2iDOkowji3
 Y3OpuAt6p8kiAyhpjgpYmfh75qhPwX5ya0jFA/ZZEpT6TxKhFWEICXXL1CDtqE21vkQHOXTLyL
 w8Qbb7m/Z+hk+PRW6rhsRohUUcgAAAA==
X-Change-ID: 20261202-ssi-resettable-d15f725acffa
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert all remaining SPI controller device models in hw/ssi away from
the deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (11):
      hw/ssi/bcm2835_spi: Convert to Resettable interface
      hw/ssi/ibex_spi_host: Convert to Resettable interface
      hw/ssi/imx_spi: Convert to Resettable interface
      hw/ssi/mss-spi: Convert to Resettable interface
      hw/ssi/pl022: Convert to Resettable interface
      hw/ssi/pnv_spi: Convert to Resettable interface
      hw/ssi/sifive_spi: Convert to Resettable interface
      hw/ssi/stm32f2xx_spi: Convert to Resettable interface
      hw/ssi/xilinx_spi: Convert to Resettable interface
      hw/ssi/xlnx-versal-ospi: Convert to Resettable interface
      hw/ssi/xilinx_spips: Convert to Resettable interface

 hw/ssi/bcm2835_spi.c          |  7 ++++---
 hw/ssi/ibex_spi_host.c        | 10 ++++++----
 hw/ssi/imx_spi.c              |  7 ++++---
 hw/ssi/mss-spi.c              |  9 +++++----
 hw/ssi/pl022.c                |  7 ++++---
 hw/ssi/pnv_spi.c              |  8 +++++---
 hw/ssi/sifive_spi.c           |  7 ++++---
 hw/ssi/stm32f2xx_spi.c        |  7 ++++---
 hw/ssi/xilinx_spi.c           |  7 ++++---
 hw/ssi/xilinx_spips.c         | 21 ++++++++++++++-------
 hw/ssi/xlnx-versal-ospi.c     |  7 ++++---
 include/hw/ssi/xilinx_spips.h |  1 +
 12 files changed, 59 insertions(+), 39 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261202-ssi-resettable-d15f725acffa

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


