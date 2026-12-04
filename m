Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC9C606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aQiNEkZr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZO9j-0001La-QQ; Fri, 04 Dec 2026 02:56:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZO9b-0001JW-0j
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 02:56:27 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZO9X-0004Kn-SZ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 02:56:26 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so4289565e9.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 23:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796370982; x=1796975782; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Z/IyQvdjKERTYpxb2QBkwU/Uy1JR7DEsN3BZXJqLvJA=;
 b=aQiNEkZrmG2ue8Okul6qMQVGblHwJSCVf0tXSGfv3M2WdMNDT+BgegBK3/WzuSHhRF
 j1CpXYnqt2pycj5fYv+bdP3Cj3PIccN69pdSAMHoFXx+1gc4uFSdto8FgNV6h+hDYzsd
 m8Juzj9Kf5Bl0H9LetsxUEn6fQDylctCNPA46cVgqZWMVVNBWtX52yPAWAj+anmZz8bi
 WRcfU8MXQYJT0g63VoKReid5Wp8paSwi1PaWbMvDXSurIB/1dbLdbj5NyzQPMKJvkNIu
 uJzPfAFVI6D+xJMh50eZGEWyfCG9U5Rqr9/MEJzgQwUFwX8++epcdUluVdkS+SpHWi+X
 2z1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796370982; x=1796975782;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Z/IyQvdjKERTYpxb2QBkwU/Uy1JR7DEsN3BZXJqLvJA=;
 b=pVqAy0PkaHA84xhYQpr8MxYIQ3qWxvoDgzhF9U5eHkVD3QHC4GTUHdQC289kanpoZa
 tQx7hoeILkxZroPsDrWULZQxGlSg2obt4D5qkOyfBYokvuZla1VtV09Tukg+aGCogi33
 5N7987feGFm+X0IjRD10iTq7iK3GzfbDp1fk1tN0JGmgJNJdbamLwgysDmTrL+Sih3Mz
 KRcWMj79oJtccL2uQlWLs8QpP3noDCJ4wGqVQqXpPtoVasc3BIj7ccsWnCFopaafLyMp
 wJol3tXjisJYRmV+79PNULCasLXpx1yrvsAXsSKKmMeuzfxZqfL48IoPnxT5LKwpEpY+
 CAHw==
X-Forwarded-Encrypted: i=1;
 AL+hErFzNAuXMwEeDpXWtyD/97bqWlkUcPGZeGJ0z2Fj9/6yUizYnyhTF0AgWFANVuD4e/pJgdMkSCQXKwKr@nongnu.org
X-Gm-Message-State: APuU4Z+9e0xy6SqmI+TwhrisZuYqhZXnATDmq2YFwqBM76B/gJvSWCOd
 IYIJu5PtClXSCqWiUCo13cbrZ3jsnAoeCR/baIbPUPZ3WNiLiPJMF9KJb0iCNNKN4X0=
X-Gm-Gg: AZFdTZeeGRul0Xv7yu4WiIkB8OIZgk0uvxbYoeLMfZ34gms7EferBk3R6AKd2ooeTqh
 VCpvA3AK5cYRCuaXGFHbVdKiZUp+6PvS1wNcvjqs1Vpu3Oh/A814h5Bo3zjaHJySuHsQ4/SBJzy
 kulFLgGnsOtQr609gGdXeZ+k9RDvWARrLLoczEhFMoM31vEYvBI2sH0qi+k4LPfmz3Mp2sH0MDG
 2o9kt6did7OHY4fwc4jWH5wZBVES4CtiptJBrtihuhdcks0IZTgFGSoqCKbGWoLnT2KjRWRtaBZ
 w1eJHiYdu3k9KqBz1hzm8Gt2xB//o1bZ8uktWebhzoToY8CiWbKcgVPeYhh1qocg7rcF+PaBMVp
 FFDAmplwqRmCVgUQBfgyO/lYXah+jQ6jebHmY7Kf8m4po2pRWcFKxQiWgV8VJX16UteiTDV9Ptr
 xSV9VIk0oXNLIqm/VNvxFt87tWQFkvIiW7GwyioMRMyUq5WduOeYF5MIw/x1Z8AuX6ZocRznNfS
 33KY9ZdKujmOaVsOqFtpPmWYbnGlfaI3TJxyZHFzBNHgEBihxUOZGhVMDZnfysiSoe4AqchCqKm
 qZpRwsLUpeCtbUkZz0clH3GoQgSxw37zDIZl24WQ5M6bHnHtnDylWukEQP3VuqDlFnFddhd0f+o
 Voe3kZMJhKesBJhprGx3K/PiJp+P+eh3JVeElp9CxGQ7h79UxzNra7PtDfwrCwQa1c8mpanCpeZ
 gB2YQn9gKnuRt+HIQXio2Xo2wCgC9B8HsH443u8LSd5cwJyS1VZaV+T+mRbpsYuDZ4Cl0i
X-Received: by 2002:a05:600c:3104:b0:4bb:7e4e:de53 with SMTP id
 5b1f17b1804b1-4bbeb8c8fcamr20982225e9.12.1796370981995; 
 Thu, 03 Dec 2026 23:56:21 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2886f6sm39199095e9.8.2026.12.03.23.56.21
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 23:56:21 -0800 (PST)
Date: Fri, 04 Dec 2026 09:56:04 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 40/77] hw/intc: Move GICv5 register and data
 definitions into a header
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-41-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-41-peter.maydell@linaro.org>
Message-ID: <tpigpw.33cgjdt6dc977@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UPPERCASE_50_75=0.008 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UPPERCASE_50_75 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>We put the definitions of GICv5 IRS registers and guest-memory data
>structures directly into arm_gicv5.c.  It turns out that there are a
>few cases where we would like them outside that file (for instance
>register reset is handled in arm_gicv5_common.c).
>
>Move the definitions to their own header file.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> include/hw/intc/arm_gicv5_regs.h | 286 +++++++++++++++++++++++++++++++
> hw/intc/arm_gicv5.c              | 270 +----------------------------
> 2 files changed, 287 insertions(+), 269 deletions(-)
> create mode 100644 include/hw/intc/arm_gicv5_regs.h
>
>diff --git a/include/hw/intc/arm_gicv5_regs.h b/include/hw/intc/arm_gicv5_regs.h
>new file mode 100644
>index 00000000000..c504d8642d7
>--- /dev/null
>+++ b/include/hw/intc/arm_gicv5_regs.h
>@@ -0,0 +1,286 @@
>+/*
>+ * ARM GICv5 emulation: Interrupt Routing Service (IRS) registers
>+ *
>+ * Copyright (c) 2025 Linaro Limited
>+ *
>+ * SPDX-License-Identifier: GPL-2.0-or-later
>+ *
>+ * This file has definitions of IRS register layouts and
>+ * in-guest-memory data structures, that shouldn't be needed
>+ * outside the IRS implementation.
>+ */
>+
>+#ifndef HW_INTC_ARM_GICV5_REGS_H
>+#define HW_INTC_ARM_GICV5_REGS_H
>+
>+REG32(IRS_IDR0, 0x0)
>+    FIELD(IRS_IDR0, INT_DOM, 0, 2)
>+    FIELD(IRS_IDR0, PA_RANGE, 2, 4)
>+    FIELD(IRS_IDR0, VIRT, 6, 1)
>+    FIELD(IRS_IDR0, ONE_N, 7, 1)
>+    FIELD(IRS_IDR0, VIRT_ONE_N, 8, 1)
>+    FIELD(IRS_IDR0, SETLPI, 9, 1)
>+    FIELD(IRS_IDR0, MEC, 10, 1)
>+    FIELD(IRS_IDR0, MPAM, 11, 1)
>+    FIELD(IRS_IDR0, SWE, 12, 1)
>+    FIELD(IRS_IDR0, IRSID, 16, 16)
>+
>+REG32(IRS_IDR1, 0x4)
>+    FIELD(IRS_IDR1, PE_CNT, 0, 16)
>+    FIELD(IRS_IDR1, IAFFID_BITS, 16, 4)
>+    FIELD(IRS_IDR1, PRI_BITS, 20, 3)
>+
>+REG32(IRS_IDR2, 0x8)
>+    FIELD(IRS_IDR2, ID_BITS, 0, 5)
>+    FIELD(IRS_IDR2, LPI, 5, 1)
>+    FIELD(IRS_IDR2, MIN_LPI_ID_BITS, 6, 4)
>+    FIELD(IRS_IDR2, IST_LEVELS, 10, 1)
>+    FIELD(IRS_IDR2, IST_L2SZ, 11, 3)
>+    FIELD(IRS_IDR2, IST_MD, 14, 1)
>+    FIELD(IRS_IDR2, ISTMD_SZ, 15, 5)
>+
>+REG32(IRS_IDR3, 0xc)
>+    FIELD(IRS_IDR3, VMD, 0, 1)
>+    FIELD(IRS_IDR3, VMD_SZ, 1, 4)
>+    FIELD(IRS_IDR3, VM_ID_BITS, 5, 5)
>+    FIELD(IRS_IDR3, VMT_LEVELS, 10, 1)
>+
>+REG32(IRS_IDR4, 0x10)
>+    FIELD(IRS_IDR4, VPED_SZ, 0, 6)
>+    FIELD(IRS_IDR4, VPE_ID_BITS, 6, 4)
>+
>+REG32(IRS_IDR5, 0x14)
>+    FIELD(IRS_IDR5, SPI_RANGE, 0, 25)
>+
>+REG32(IRS_IDR6, 0x18)
>+    FIELD(IRS_IDR6, SPI_IRS_RANGE, 0, 25)
>+
>+REG32(IRS_IDR7, 0x1c)
>+    FIELD(IRS_IDR7, SPI_BASE, 0, 24)
>+
>+REG32(IRS_IIDR, 0x40)
>+    FIELD(IRS_IIDR, IMPLEMENTER, 0, 12)
>+    FIELD(IRS_IIDR, REVISION, 12, 4)
>+    FIELD(IRS_IIDR, VARIANT, 16, 4)
>+    FIELD(IRS_IIDR, PRODUCTID, 20, 12)
>+
>+REG32(IRS_AIDR, 0x44)
>+    FIELD(IRS_AIDR, ARCHMINORREV, 0, 4)
>+    FIELD(IRS_AIDR, ARCHMAJORREV, 4, 4)
>+    FIELD(IRS_AIDR, COMPONENT, 8, 4)
>+
>+REG32(IRS_CR0, 0x80)
>+    FIELD(IRS_CR0, IRSEN, 0, 1)
>+    FIELD(IRS_CR0, IDLE, 1, 1)
>+
>+REG32(IRS_CR1, 0x84)
>+    FIELD(IRS_CR1, SH, 0, 2)
>+    FIELD(IRS_CR1, OC, 2, 2)
>+    FIELD(IRS_CR1, IC, 4, 2)
>+    FIELD(IRS_CR1, IST_RA, 6, 1)
>+    FIELD(IRS_CR1, IST_WA, 7, 1)
>+    FIELD(IRS_CR1, VMT_RA, 8, 1)
>+    FIELD(IRS_CR1, VMT_WA, 9, 1)
>+    FIELD(IRS_CR1, VPET_RA, 10, 1)
>+    FIELD(IRS_CR1, VPET_WA, 11, 1)
>+    FIELD(IRS_CR1, VMD_RA, 12, 1)
>+    FIELD(IRS_CR1, VMD_WA, 13, 1)
>+    FIELD(IRS_CR1, VPED_RA, 14, 1)
>+    FIELD(IRS_CR1, VPED_WA, 15, 1)
>+
>+REG32(IRS_SYNCR, 0xc0)
>+    FIELD(IRS_SYNCR, SYNC, 31, 1)
>+
>+REG32(IRS_SYNC_STATUSR, 0xc4)
>+    FIELD(IRS_SYNC_STATUSR, IDLE, 0, 1)
>+
>+REG64(IRS_SPI_VMR, 0x100)
>+    FIELD(IRS_SPI_VMR, VM_ID, 0, 16)
>+    FIELD(IRS_SPI_VMR, VIRT, 63, 1)
>+
>+REG32(IRS_SPI_SELR, 0x108)
>+    FIELD(IRS_SPI_SELR, ID, 0, 24)
>+
>+REG32(IRS_SPI_DOMAINR, 0x10c)
>+    FIELD(IRS_SPI_DOMAINR, DOMAIN, 0, 2)
>+
>+REG32(IRS_SPI_RESAMPLER, 0x110)
>+    FIELD(IRS_SPI_RESAMPLER, SPI_ID, 0, 24)
>+
>+REG32(IRS_SPI_CFGR, 0x114)
>+    FIELD(IRS_SPI_CFGR, TM, 0, 1)
>+
>+REG32(IRS_SPI_STATUSR, 0x118)
>+    FIELD(IRS_SPI_STATUSR, IDLE, 0, 1)
>+    FIELD(IRS_SPI_STATUSR, V, 1, 1)
>+
>+REG32(IRS_PE_SELR, 0x140)
>+    FIELD(IRS_PE_SELR, IAFFID, 0, 16)
>+
>+REG32(IRS_PE_STATUSR, 0x144)
>+    FIELD(IRS_PE_STATUSR, IDLE, 0, 1)
>+    FIELD(IRS_PE_STATUSR, V, 1, 1)
>+    FIELD(IRS_PE_STATUSR, ONLINE, 2, 1)
>+
>+REG32(IRS_PE_CR0, 0x148)
>+    FIELD(IRS_PE_CR0, DPS, 0, 1)
>+
>+REG64(IRS_IST_BASER, 0x180)
>+    FIELD(IRS_IST_BASER, VALID, 0, 1)
>+    FIELD(IRS_IST_BASER, ADDR, 6, 50)
>+
>+REG32(IRS_IST_CFGR, 0x190)
>+    FIELD(IRS_IST_CFGR, LPI_ID_BITS, 0, 5)
>+    FIELD(IRS_IST_CFGR, L2SZ, 5, 2)
>+    FIELD(IRS_IST_CFGR, ISTSZ, 7, 2)
>+    FIELD(IRS_IST_CFGR, STRUCTURE, 16, 1)
>+
>+REG32(IRS_IST_STATUSR, 0x194)
>+    FIELD(IRS_IST_STATUSR, IDLE, 0, 1)
>+
>+REG32(IRS_MAP_L2_ISTR, 0x1c0)
>+    FIELD(IRS_MAP_L2_ISTR, ID, 0, 24)
>+
>+REG64(IRS_VMT_BASER, 0x200)
>+    FIELD(IRS_VMT_BASER, VALID, 0, 1)
>+    FIELD(IRS_VMT_BASER, ADDR, 3, 53)
>+
>+REG32(IRS_VMT_CFGR, 0x210)
>+    FIELD(IRS_VMT_CFGR, VM_ID_BITS, 0, 5)
>+    FIELD(IRS_VMT_CFGR, STRUCTURE, 16, 1)
>+
>+REG32(IRS_VMT_STATUSR, 0x124)
>+    FIELD(IRS_VMT_STATUSR, IDLE, 0, 1)
>+
>+REG64(IRS_VPE_SELR, 0x240)
>+    FIELD(IRS_VPE_SELR, VM_ID, 0, 16)
>+    FIELD(IRS_VPE_SELR, VPE_ID, 32, 16)
>+    FIELD(IRS_VPE_SELR, S, 63, 1)
>+
>+REG64(IRS_VPE_DBR, 0x248)
>+    FIELD(IRS_VPE_DBR, INTID, 0, 24)
>+    FIELD(IRS_VPE_DBR, DBPM, 32, 5)
>+    FIELD(IRS_VPE_DBR, REQ_DB, 62, 1)
>+    FIELD(IRS_VPE_DBR, DBV, 63, 1)
>+
>+REG64(IRS_VPE_HPPIR, 0x250)
>+    FIELD(IRS_VPE_HPPIR, ID, 0, 24)
>+    FIELD(IRS_VPE_HPPIR, TYPE, 29, 3)
>+    FIELD(IRS_VPE_HPPIR, HPPIV, 32, 1)
>+
>+REG32(IRS_VPE_CR0, 0x258)
>+    FIELD(IRS_VPE_CR0, DPS, 0, 1)
>+
>+REG32(IRS_VPE_STATUSR, 0x25c)
>+    FIELD(IRS_VPE_STATUSR, IDLE, 0, 1)
>+    FIELD(IRS_VPE_STATUSR, V, 1, 1)
>+
>+REG64(IRS_VM_DBR, 0x280)
>+    FIELD(IRS_VM_DBR, VPE_ID, 0, 16)
>+    FIELD(IRS_VM_DBR, EN, 63, 1)
>+
>+REG32(IRS_VM_SELR, 0x288)
>+    FIELD(IRS_VM_SELR, VM_ID, 0, 16)
>+
>+REG32(IRS_VM_STATUSR, 0x28c)
>+    FIELD(IRS_VM_STATUSR, IDLE, 0, 1)
>+    FIELD(IRS_VM_STATUSR, V, 1, 1)
>+
>+REG64(IRS_VMAP_L2_VMTR, 0x2c0)
>+    FIELD(IRS_VMAP_L2_VMTR, VM_ID, 0, 16)
>+    FIELD(IRS_VMAP_L2_VMTR, M, 63, 1)
>+
>+REG64(IRS_VMAP_VMR, 0x2c8)
>+    FIELD(IRS_VMAP_VMR, VM_ID, 0, 16)
>+    FIELD(IRS_VMAP_VMR, U, 62, 1)
>+    FIELD(IRS_VMAP_VMR, M, 63, 1)
>+
>+REG64(IRS_VMAP_VISTR, 0x2d0)
>+    FIELD(IRS_VMAP_VISTR, TYPE, 29, 3)
>+    FIELD(IRS_VMAP_VISTR, VM_ID, 32, 16)
>+    FIELD(IRS_VMAP_VISTR, U, 62, 1)
>+    FIELD(IRS_VMAP_VISTR, M, 63, 1)
>+
>+REG64(IRS_VMAP_L2_VISTR, 0x2d8)
>+    FIELD(IRS_VMAP_L2_VISTR, ID, 0, 24)
>+    FIELD(IRS_VMAP_L2_VISTR, TYPE, 29, 3)
>+    FIELD(IRS_VMAP_L2_VISTR, VM_ID, 32, 16)
>+    FIELD(IRS_VMAP_L2_VISTR, M, 63, 1)
>+
>+REG64(IRS_VMAP_VPER, 0x2e0)
>+    FIELD(IRS_VMAP_VPER, VPE_ID, 0, 16)
>+    FIELD(IRS_VMAP_VPER, VM_ID, 32, 16)
>+    FIELD(IRS_VMAP_VPER, M, 63, 1)
>+
>+REG64(IRS_SAVE_VMR, 0x300)
>+    FIELD(IRS_SAVE_VMR, VM_ID, 0, 16)
>+    FIELD(IRS_SAVE_VMR, Q, 62, 1)
>+    FIELD(IRS_SAVE_VMR, S, 63, 1)
>+
>+REG32(IRS_SAVE_VM_STATUSR, 0x308)
>+    FIELD(IRS_SAVE_VM_STATUSR, IDLE, 0, 1)
>+    FIELD(IRS_SAVE_VM_STATUSR, Q, 1, 1)
>+
>+REG32(IRS_MEC_IDR, 0x340)
>+    FIELD(IRS_MEC_IDR, MECIDSIZE, 0, 4)
>+
>+REG32(IRS_MEC_MECID_R, 0x344)
>+    FIELD(IRS_MEC_MECID_R, MECID, 0, 16)
>+
>+REG32(IRS_MPAM_IDR, 0x380)
>+    FIELD(IRS_MPAM_IDR, PARTID_MAX, 0, 16)
>+    FIELD(IRS_MPAM_IDR, PMG_MAX, 16, 8)
>+    FIELD(IRS_MPAM_IDR, HAS_MPAM_SP, 24, 1)
>+
>+REG32(IRS_MPAM_PARTID_R, 0x384)
>+    FIELD(IRS_MPAM_PARTID, PARTID, 0, 16)
>+    FIELD(IRS_MPAM_PARTID, PMG, 16, 8)
>+    FIELD(IRS_MPAM_PARTID, MPAM_SP, 24, 2)
>+    FIELD(IRS_MPAM_PARTID, IDLE, 31, 1)
>+
>+REG64(IRS_SWERR_STATUSR, 0x3c0)
>+    FIELD(IRS_SWERR_STATUSR, V, 0, 1)
>+    FIELD(IRS_SWERR_STATUSR, S0V, 1, 1)
>+    FIELD(IRS_SWERR_STATUSR, S1V, 2, 1)
>+    FIELD(IRS_SWERR_STATUSR, OF, 3, 1)
>+    FIELD(IRS_SWERR_STATUSR, EC, 16, 8)
>+    FIELD(IRS_SWERR_STATUSR, IMP_EC, 24, 8)
>+
>+REG64(IRS_SWERR_SYNDROMER0, 0x3c8)
>+    FIELD(IRS_SWERR_SYNDROMER0, VM_ID, 0, 16)
>+    FIELD(IRS_SWERR_SYNDROMER0, ID, 32, 24)
>+    FIELD(IRS_SWERR_SYNDROMER0, TYPE, 60, 3)
>+    FIELD(IRS_SWERR_SYNDROMER0, VIRTUAL, 63, 1)
>+
>+REG64(IRS_SWERR_SYNDROMER1, 0x3d0)
>+    FIELD(IRS_SWERR_SYNDROMER1, ADDR, 3, 53)
>+
>+REG32(IRS_IDREGS, 0xffd0)
>+REG32(IRS_DEVARCH, 0xffbc)
>+
>+FIELD(L1_ISTE, VALID, 0, 1)
>+FIELD(L1_ISTE, L2_ADDR, 12, 44)
>+
>+FIELD(L2_ISTE, PENDING, 0, 1)
>+FIELD(L2_ISTE, ACTIVE, 1, 1)
>+FIELD(L2_ISTE, HM, 2, 1)
>+FIELD(L2_ISTE, ENABLE, 3, 1)
>+FIELD(L2_ISTE, IRM, 4, 1)
>+FIELD(L2_ISTE, HWU, 9, 2)
>+FIELD(L2_ISTE, PRIORITY, 11, 5)
>+FIELD(L2_ISTE, IAFFID, 16, 16)
>+
>+/*
>+ * Format used for gicv5_request_config() return value, which matches
>+ * the ICC_ICSR_EL1 bit layout.
>+ */
>+FIELD(ICSR, F, 0, 1)
>+FIELD(ICSR, ENABLED, 1, 1)
>+FIELD(ICSR, PENDING, 2, 1)
>+FIELD(ICSR, IRM, 3, 1)
>+FIELD(ICSR, ACTIVE, 4, 1)
>+FIELD(ICSR, HM, 5, 1)
>+FIELD(ICSR, PRIORITY, 11, 5)
>+FIELD(ICSR, IAFFID, 32, 16)
>+
>+#endif
>diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
>index c0e3e906754..2b9a8ad8718 100644
>--- a/hw/intc/arm_gicv5.c
>+++ b/hw/intc/arm_gicv5.c
>@@ -15,6 +15,7 @@
> #include "hw/core/registerfields.h"
> #include "hw/intc/arm_gicv5.h"
> #include "hw/intc/arm_gicv5_stream.h"
>+#include "hw/intc/arm_gicv5_regs.h"
> #include "qapi/error.h"
> #include "qemu/log.h"
> #include "trace.h"
>@@ -48,275 +49,6 @@ static const char *inttype_name(GICv5IntType t)
>     return names[t];
> }
> 
>-REG32(IRS_IDR0, 0x0)
>-    FIELD(IRS_IDR0, INT_DOM, 0, 2)
>-    FIELD(IRS_IDR0, PA_RANGE, 2, 4)
>-    FIELD(IRS_IDR0, VIRT, 6, 1)
>-    FIELD(IRS_IDR0, ONE_N, 7, 1)
>-    FIELD(IRS_IDR0, VIRT_ONE_N, 8, 1)
>-    FIELD(IRS_IDR0, SETLPI, 9, 1)
>-    FIELD(IRS_IDR0, MEC, 10, 1)
>-    FIELD(IRS_IDR0, MPAM, 11, 1)
>-    FIELD(IRS_IDR0, SWE, 12, 1)
>-    FIELD(IRS_IDR0, IRSID, 16, 16)
>-
>-REG32(IRS_IDR1, 0x4)
>-    FIELD(IRS_IDR1, PE_CNT, 0, 16)
>-    FIELD(IRS_IDR1, IAFFID_BITS, 16, 4)
>-    FIELD(IRS_IDR1, PRI_BITS, 20, 3)
>-
>-REG32(IRS_IDR2, 0x8)
>-    FIELD(IRS_IDR2, ID_BITS, 0, 5)
>-    FIELD(IRS_IDR2, LPI, 5, 1)
>-    FIELD(IRS_IDR2, MIN_LPI_ID_BITS, 6, 4)
>-    FIELD(IRS_IDR2, IST_LEVELS, 10, 1)
>-    FIELD(IRS_IDR2, IST_L2SZ, 11, 3)
>-    FIELD(IRS_IDR2, IST_MD, 14, 1)
>-    FIELD(IRS_IDR2, ISTMD_SZ, 15, 5)
>-
>-REG32(IRS_IDR3, 0xc)
>-    FIELD(IRS_IDR3, VMD, 0, 1)
>-    FIELD(IRS_IDR3, VMD_SZ, 1, 4)
>-    FIELD(IRS_IDR3, VM_ID_BITS, 5, 5)
>-    FIELD(IRS_IDR3, VMT_LEVELS, 10, 1)
>-
>-REG32(IRS_IDR4, 0x10)
>-    FIELD(IRS_IDR4, VPED_SZ, 0, 6)
>-    FIELD(IRS_IDR4, VPE_ID_BITS, 6, 4)
>-
>-REG32(IRS_IDR5, 0x14)
>-    FIELD(IRS_IDR5, SPI_RANGE, 0, 25)
>-
>-REG32(IRS_IDR6, 0x18)
>-    FIELD(IRS_IDR6, SPI_IRS_RANGE, 0, 25)
>-
>-REG32(IRS_IDR7, 0x1c)
>-    FIELD(IRS_IDR7, SPI_BASE, 0, 24)
>-
>-REG32(IRS_IIDR, 0x40)
>-    FIELD(IRS_IIDR, IMPLEMENTER, 0, 12)
>-    FIELD(IRS_IIDR, REVISION, 12, 4)
>-    FIELD(IRS_IIDR, VARIANT, 16, 4)
>-    FIELD(IRS_IIDR, PRODUCTID, 20, 12)
>-
>-REG32(IRS_AIDR, 0x44)
>-    FIELD(IRS_AIDR, ARCHMINORREV, 0, 4)
>-    FIELD(IRS_AIDR, ARCHMAJORREV, 4, 4)
>-    FIELD(IRS_AIDR, COMPONENT, 8, 4)
>-
>-REG32(IRS_CR0, 0x80)
>-    FIELD(IRS_CR0, IRSEN, 0, 1)
>-    FIELD(IRS_CR0, IDLE, 1, 1)
>-
>-REG32(IRS_CR1, 0x84)
>-    FIELD(IRS_CR1, SH, 0, 2)
>-    FIELD(IRS_CR1, OC, 2, 2)
>-    FIELD(IRS_CR1, IC, 4, 2)
>-    FIELD(IRS_CR1, IST_RA, 6, 1)
>-    FIELD(IRS_CR1, IST_WA, 7, 1)
>-    FIELD(IRS_CR1, VMT_RA, 8, 1)
>-    FIELD(IRS_CR1, VMT_WA, 9, 1)
>-    FIELD(IRS_CR1, VPET_RA, 10, 1)
>-    FIELD(IRS_CR1, VPET_WA, 11, 1)
>-    FIELD(IRS_CR1, VMD_RA, 12, 1)
>-    FIELD(IRS_CR1, VMD_WA, 13, 1)
>-    FIELD(IRS_CR1, VPED_RA, 14, 1)
>-    FIELD(IRS_CR1, VPED_WA, 15, 1)
>-
>-REG32(IRS_SYNCR, 0xc0)
>-    FIELD(IRS_SYNCR, SYNC, 31, 1)
>-
>-REG32(IRS_SYNC_STATUSR, 0xc4)
>-    FIELD(IRS_SYNC_STATUSR, IDLE, 0, 1)
>-
>-REG64(IRS_SPI_VMR, 0x100)
>-    FIELD(IRS_SPI_VMR, VM_ID, 0, 16)
>-    FIELD(IRS_SPI_VMR, VIRT, 63, 1)
>-
>-REG32(IRS_SPI_SELR, 0x108)
>-    FIELD(IRS_SPI_SELR, ID, 0, 24)
>-
>-REG32(IRS_SPI_DOMAINR, 0x10c)
>-    FIELD(IRS_SPI_DOMAINR, DOMAIN, 0, 2)
>-
>-REG32(IRS_SPI_RESAMPLER, 0x110)
>-    FIELD(IRS_SPI_RESAMPLER, SPI_ID, 0, 24)
>-
>-REG32(IRS_SPI_CFGR, 0x114)
>-    FIELD(IRS_SPI_CFGR, TM, 0, 1)
>-
>-REG32(IRS_SPI_STATUSR, 0x118)
>-    FIELD(IRS_SPI_STATUSR, IDLE, 0, 1)
>-    FIELD(IRS_SPI_STATUSR, V, 1, 1)
>-
>-REG32(IRS_PE_SELR, 0x140)
>-    FIELD(IRS_PE_SELR, IAFFID, 0, 16)
>-
>-REG32(IRS_PE_STATUSR, 0x144)
>-    FIELD(IRS_PE_STATUSR, IDLE, 0, 1)
>-    FIELD(IRS_PE_STATUSR, V, 1, 1)
>-    FIELD(IRS_PE_STATUSR, ONLINE, 2, 1)
>-
>-REG32(IRS_PE_CR0, 0x148)
>-    FIELD(IRS_PE_CR0, DPS, 0, 1)
>-
>-REG64(IRS_IST_BASER, 0x180)
>-    FIELD(IRS_IST_BASER, VALID, 0, 1)
>-    FIELD(IRS_IST_BASER, ADDR, 6, 50)
>-
>-REG32(IRS_IST_CFGR, 0x190)
>-    FIELD(IRS_IST_CFGR, LPI_ID_BITS, 0, 5)
>-    FIELD(IRS_IST_CFGR, L2SZ, 5, 2)
>-    FIELD(IRS_IST_CFGR, ISTSZ, 7, 2)
>-    FIELD(IRS_IST_CFGR, STRUCTURE, 16, 1)
>-
>-REG32(IRS_IST_STATUSR, 0x194)
>-    FIELD(IRS_IST_STATUSR, IDLE, 0, 1)
>-
>-REG32(IRS_MAP_L2_ISTR, 0x1c0)
>-    FIELD(IRS_MAP_L2_ISTR, ID, 0, 24)
>-
>-REG64(IRS_VMT_BASER, 0x200)
>-    FIELD(IRS_VMT_BASER, VALID, 0, 1)
>-    FIELD(IRS_VMT_BASER, ADDR, 3, 53)
>-
>-REG32(IRS_VMT_CFGR, 0x210)
>-    FIELD(IRS_VMT_CFGR, VM_ID_BITS, 0, 5)
>-    FIELD(IRS_VMT_CFGR, STRUCTURE, 16, 1)
>-
>-REG32(IRS_VMT_STATUSR, 0x124)
>-    FIELD(IRS_VMT_STATUSR, IDLE, 0, 1)
>-
>-REG64(IRS_VPE_SELR, 0x240)
>-    FIELD(IRS_VPE_SELR, VM_ID, 0, 16)
>-    FIELD(IRS_VPE_SELR, VPE_ID, 32, 16)
>-    FIELD(IRS_VPE_SELR, S, 63, 1)
>-
>-REG64(IRS_VPE_DBR, 0x248)
>-    FIELD(IRS_VPE_DBR, INTID, 0, 24)
>-    FIELD(IRS_VPE_DBR, DBPM, 32, 5)
>-    FIELD(IRS_VPE_DBR, REQ_DB, 62, 1)
>-    FIELD(IRS_VPE_DBR, DBV, 63, 1)
>-
>-REG64(IRS_VPE_HPPIR, 0x250)
>-    FIELD(IRS_VPE_HPPIR, ID, 0, 24)
>-    FIELD(IRS_VPE_HPPIR, TYPE, 29, 3)
>-    FIELD(IRS_VPE_HPPIR, HPPIV, 32, 1)
>-
>-REG32(IRS_VPE_CR0, 0x258)
>-    FIELD(IRS_VPE_CR0, DPS, 0, 1)
>-
>-REG32(IRS_VPE_STATUSR, 0x25c)
>-    FIELD(IRS_VPE_STATUSR, IDLE, 0, 1)
>-    FIELD(IRS_VPE_STATUSR, V, 1, 1)
>-
>-REG64(IRS_VM_DBR, 0x280)
>-    FIELD(IRS_VM_DBR, VPE_ID, 0, 16)
>-    FIELD(IRS_VM_DBR, EN, 63, 1)
>-
>-REG32(IRS_VM_SELR, 0x288)
>-    FIELD(IRS_VM_SELR, VM_ID, 0, 16)
>-
>-REG32(IRS_VM_STATUSR, 0x28c)
>-    FIELD(IRS_VM_STATUSR, IDLE, 0, 1)
>-    FIELD(IRS_VM_STATUSR, V, 1, 1)
>-
>-REG64(IRS_VMAP_L2_VMTR, 0x2c0)
>-    FIELD(IRS_VMAP_L2_VMTR, VM_ID, 0, 16)
>-    FIELD(IRS_VMAP_L2_VMTR, M, 63, 1)
>-
>-REG64(IRS_VMAP_VMR, 0x2c8)
>-    FIELD(IRS_VMAP_VMR, VM_ID, 0, 16)
>-    FIELD(IRS_VMAP_VMR, U, 62, 1)
>-    FIELD(IRS_VMAP_VMR, M, 63, 1)
>-
>-REG64(IRS_VMAP_VISTR, 0x2d0)
>-    FIELD(IRS_VMAP_VISTR, TYPE, 29, 3)
>-    FIELD(IRS_VMAP_VISTR, VM_ID, 32, 16)
>-    FIELD(IRS_VMAP_VISTR, U, 62, 1)
>-    FIELD(IRS_VMAP_VISTR, M, 63, 1)
>-
>-REG64(IRS_VMAP_L2_VISTR, 0x2d8)
>-    FIELD(IRS_VMAP_L2_VISTR, ID, 0, 24)
>-    FIELD(IRS_VMAP_L2_VISTR, TYPE, 29, 3)
>-    FIELD(IRS_VMAP_L2_VISTR, VM_ID, 32, 16)
>-    FIELD(IRS_VMAP_L2_VISTR, M, 63, 1)
>-
>-REG64(IRS_VMAP_VPER, 0x2e0)
>-    FIELD(IRS_VMAP_VPER, VPE_ID, 0, 16)
>-    FIELD(IRS_VMAP_VPER, VM_ID, 32, 16)
>-    FIELD(IRS_VMAP_VPER, M, 63, 1)
>-
>-REG64(IRS_SAVE_VMR, 0x300)
>-    FIELD(IRS_SAVE_VMR, VM_ID, 0, 16)
>-    FIELD(IRS_SAVE_VMR, Q, 62, 1)
>-    FIELD(IRS_SAVE_VMR, S, 63, 1)
>-
>-REG32(IRS_SAVE_VM_STATUSR, 0x308)
>-    FIELD(IRS_SAVE_VM_STATUSR, IDLE, 0, 1)
>-    FIELD(IRS_SAVE_VM_STATUSR, Q, 1, 1)
>-
>-REG32(IRS_MEC_IDR, 0x340)
>-    FIELD(IRS_MEC_IDR, MECIDSIZE, 0, 4)
>-
>-REG32(IRS_MEC_MECID_R, 0x344)
>-    FIELD(IRS_MEC_MECID_R, MECID, 0, 16)
>-
>-REG32(IRS_MPAM_IDR, 0x380)
>-    FIELD(IRS_MPAM_IDR, PARTID_MAX, 0, 16)
>-    FIELD(IRS_MPAM_IDR, PMG_MAX, 16, 8)
>-    FIELD(IRS_MPAM_IDR, HAS_MPAM_SP, 24, 1)
>-
>-REG32(IRS_MPAM_PARTID_R, 0x384)
>-    FIELD(IRS_MPAM_PARTID, PARTID, 0, 16)
>-    FIELD(IRS_MPAM_PARTID, PMG, 16, 8)
>-    FIELD(IRS_MPAM_PARTID, MPAM_SP, 24, 2)
>-    FIELD(IRS_MPAM_PARTID, IDLE, 31, 1)
>-
>-REG64(IRS_SWERR_STATUSR, 0x3c0)
>-    FIELD(IRS_SWERR_STATUSR, V, 0, 1)
>-    FIELD(IRS_SWERR_STATUSR, S0V, 1, 1)
>-    FIELD(IRS_SWERR_STATUSR, S1V, 2, 1)
>-    FIELD(IRS_SWERR_STATUSR, OF, 3, 1)
>-    FIELD(IRS_SWERR_STATUSR, EC, 16, 8)
>-    FIELD(IRS_SWERR_STATUSR, IMP_EC, 24, 8)
>-
>-REG64(IRS_SWERR_SYNDROMER0, 0x3c8)
>-    FIELD(IRS_SWERR_SYNDROMER0, VM_ID, 0, 16)
>-    FIELD(IRS_SWERR_SYNDROMER0, ID, 32, 24)
>-    FIELD(IRS_SWERR_SYNDROMER0, TYPE, 60, 3)
>-    FIELD(IRS_SWERR_SYNDROMER0, VIRTUAL, 63, 1)
>-
>-REG64(IRS_SWERR_SYNDROMER1, 0x3d0)
>-    FIELD(IRS_SWERR_SYNDROMER1, ADDR, 3, 53)
>-
>-REG32(IRS_IDREGS, 0xffd0)
>-REG32(IRS_DEVARCH, 0xffbc)
>-
>-FIELD(L1_ISTE, VALID, 0, 1)
>-FIELD(L1_ISTE, L2_ADDR, 12, 44)
>-
>-FIELD(L2_ISTE, PENDING, 0, 1)
>-FIELD(L2_ISTE, ACTIVE, 1, 1)
>-FIELD(L2_ISTE, HM, 2, 1)
>-FIELD(L2_ISTE, ENABLE, 3, 1)
>-FIELD(L2_ISTE, IRM, 4, 1)
>-FIELD(L2_ISTE, HWU, 9, 2)
>-FIELD(L2_ISTE, PRIORITY, 11, 5)
>-FIELD(L2_ISTE, IAFFID, 16, 16)
>-
>-/*
>- * Format used for gicv5_request_config() return value, which matches
>- * the ICC_ICSR_EL1 bit layout.
>- */
>-FIELD(ICSR, F, 0, 1)
>-FIELD(ICSR, ENABLED, 1, 1)
>-FIELD(ICSR, PENDING, 2, 1)
>-FIELD(ICSR, IRM, 3, 1)
>-FIELD(ICSR, ACTIVE, 4, 1)
>-FIELD(ICSR, HM, 5, 1)
>-FIELD(ICSR, PRIORITY, 11, 5)
>-FIELD(ICSR, IAFFID, 32, 16)
> 
> #define IRS_DEVARCH_VALUE ((0x23b << 21) | (0x1 << 20) | 0x5a19)
> 
>-- 
>2.43.0
>

