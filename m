Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB927606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+znMJX2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYz5F-0007Jr-C2; Thu, 03 Dec 2026 00:10:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4m-00076n-Rd
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4l-0005wU-22
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:09:48 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b41188c8b9so8828641a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274584; x=1796879384; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JZcpXujCNPT/OKZQJplNud+1NX3AzaMwGPkwgM6QlQM=;
 b=J+znMJX226s+9UahGW61jTQl7jXcpCj/XPdLW9agp49r3iidAZLHS85PXqHgi9dZd8
 8pqTu+ncO/LAIW5oyauMOQd9O3JQlv22uqsXbBNMbHPXt8oXjN8SHn7vXoAXOV+b/APx
 seO2avF5RtYWRjAvVEknL4wGR06z7VbgAf2OVGGkwX6D1lWBNJE7DNGDPx6FF8OJEiqz
 VK6bxrVx93GwYddWkdn7rLb4i1ebauDypctOL2czhyRkV8a9cV7hRJFiCgKNm1fWdBsf
 zVJ03txdZSV11NqspbBHxfjp9CgVqH5Z1ueehFvX6Tpt7a0NM2bMo9IBM5kVXZukpiic
 qjAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274584; x=1796879384;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JZcpXujCNPT/OKZQJplNud+1NX3AzaMwGPkwgM6QlQM=;
 b=PTRK/GHyivUrYpQlGJ0J6BdCinQfrt2c7y2CuwUJMdTSySA8bX0FtZV2FCrAdZb8ph
 XZdwHDEicDy04h3UKrZwVHRQ0sPjPWr4o7G7PyiGY854tWL/6ORRjg9co6Gcj5iiODNp
 7R38Q6bYNP0KQ0Qv+dSFViC1MakUxLyiamr1EnZY1iaIQON8/8JMhUSlD2Piof/AQoOo
 lY/KBpn2giOOSuttjruCzTzhNdF/1xt2ljSsjwt9lTjnPN4SxLDzo+WdRDAZvGgD21BM
 yNacDGAo9zWOx4rBJtvGCwMKqepGI3Sq17t4PVJlRlZZfMK/Bhh+JKc72Rog0vA0L1pP
 Ulag==
X-Gm-Message-State: APuU4Z/c6ET7xlIAHWxkHi7cbyflnCJtUZh1I9nxhkKcboKB90ZrbwrH
 9r8pmJi6nmxyQuuv/J/dWOk2A8A9LEfmJTKxLYrColgLgd8T6ol0TEMg
X-Gm-Gg: AZFdTZfLzj6SI36WVQkcBKHrFbUbD6MVupREyHa5Ezs4Ia1NTKuxgXPj+1G9G80n5WJ
 hvUQXzD2bw+OLlHa/C89eRsKhCMpqZUpDCqzWsVPRlQ3tIc839342ulrSGHyU6W0njNh/Kus7t0
 8cHSNXQcnIbZaM6+EhlHJv6i/PlWGAnRBKkXnPpk/uZjBP/l059FiI+C3DaNXUpRQFG0MI2MwY3
 QkEEkyq50DiMw4agt3Fd8iscfnow+lcla+f3l+eGd9QVRuGxvWma4bKY+68z9AfFR1MWDdIPstU
 mCviWI5OWXojjuTrPSB1AWgzPIYR4XuO3RdV10Dad1X5OWVxYnOZku/lIt9oftcOpn0j73Vvexx
 96OR/d9gt8NL/W21N19Va/hpT496nF2KeR9MhAmTa9GS1TIHO0VdtCCJBMPupTKWiZhjKrtmkIL
 bDiJIyIn9gAFsXK9wc7QTrVsCxr2epqvHOafUf+n783G4OvFouY30VogVJ89ZsET0uvEoDbCmBk
 zVAecCwdxdzPN1lrq3qh0kiJAnpodq8ftIjy97GltQk9yyDP23oZt0+kWEXNQSGTFwvpexEgqxg
 XEBO7ZHM4PHdsbQc/apqwyV1cMgbLCaCQ9h5/BmlGrvnmQgO4JDgxV1PYfpfdLWJbmLA5Du+fEI
 2RmvNE5HrKlWpxrcKPtZsFMaIdO2sL+g=
X-Received: by 2002:a17:90b:2e47:b0:3b4:1884:9846 with SMTP id
 98e67ed59e1d1-3b41c7e0d55mr39338174a91.6.1796274584426; 
 Wed, 02 Dec 2026 21:09:44 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/intc: Migrate ARM and Xilinx interrupt controllers
 to Resettable
Date: Thu, 03 Dec 2026 05:09:41 +0000
Message-Id: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQoCMQxG4asMWRto6yjFq4iLaf3ViFZJqhSGu
 btVl9/ivZkMKjDaDTMp3mLyKB1+NVC+TOUMlmM3BRe2Prg1KwyVpdTMk965yU1KY4yjS5uYYoy
 eevtUnKT9vvvD3/ZKV+T6ndGyfAAsEQuqeQAAAA==
X-Change-ID: 20261203-reset-intc-arm-xilinx-e440b58b8881
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series migrates armv7m_nvic, pl190, xlnx-pmu-iomod-intc, and
xlnx-zynqmp-ipi from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the
hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/intc/armv7m_nvic: Migrate from legacy_reset to Resettable
      hw/intc/pl190: Migrate from legacy_reset to Resettable
      hw/intc/xlnx-pmu-iomod-intc: Migrate from legacy_reset to Resettable
      hw/intc/xlnx-zynqmp-ipi: Migrate from legacy_reset to Resettable

 hw/intc/armv7m_nvic.c         | 7 ++++---
 hw/intc/pl190.c               | 7 ++++---
 hw/intc/xlnx-pmu-iomod-intc.c | 7 ++++---
 hw/intc/xlnx-zynqmp-ipi.c     | 7 ++++---
 4 files changed, 16 insertions(+), 12 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-intc-arm-xilinx-e440b58b8881

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


