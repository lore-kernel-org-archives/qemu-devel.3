Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B2E606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAIEsT/e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXvfY-00022Y-14; Mon, 30 Nov 2026 02:19:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xXvfT-00020i-8C
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:19:20 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xXvfR-0005Fg-8J
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:19:18 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-33fb4680717so1578610eec.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 23:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796023154; x=1796627954; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ufDt1yml8sMjjX2HfG2Wfh0D/D6vKscEKKOoGvhQq5I=;
 b=CAIEsT/eYzTtSB+IzOnXz4OQI0ebtQtBLtd/sXcaKEy5BlTvOk5I0alao31G7b8fR3
 QyiQYF3EBK42nWNZ9NybOYaXLEXvgIfRRJi60ZMxWpiaj9XP0G0fk4yk0t/ZVkH+cbNa
 KHaHWhsWiqKsnogZWqXBdSVHz49gpGPDyc9Q8yGSWrWT294zvc72ovgGmv2iccmQcEMm
 9YEC1qjgS7TNSuwhZE8tUXrZQu7QknjTZSr+VPxBqxlG176KYvdEgsrvAKKa6rjr5r1W
 vexv2NWDzbuLCjqjloqPO8zkSUSlp0utsYfDhm89nAjdnb1Xj1FnQ8qoVNRkisCMIJkX
 6jqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796023154; x=1796627954;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ufDt1yml8sMjjX2HfG2Wfh0D/D6vKscEKKOoGvhQq5I=;
 b=TfEOkKviSeJOEb7lUU1ivDYbCtQttLOggkEx7ZDqocID4tAQ1drOirXbmx8qcutrfO
 hh61VNc4viGhpbohJUgPf5zQ1NVuQRulD27A8jz6oC7MGScKjyfJ2p1TBuBprUbw/zqZ
 Xkx7jhwwuY2nYhSMHPvu7EzPXVe+DcIm0MvC5VwIb0AJOFpV5k7aLTQ2FMvnQmdaISb4
 2ho2Eh0BDQF0EhG5jTOpxoh+M0rdOSQV222XjXxGDydZmNbiT0tgP77DS+1sG5jzl6Sv
 f2vlOELyK1M9PvKyYsax5i4dxCh3xEW1XL7RBbPl93I/YHkzbIst4Pq4ABxSG7J0vjo8
 nwnA==
X-Gm-Message-State: APuU4Z/ZjfHR+5U/CjkJT/IXvngcHhj6oBWLqicBGQdPJeSAyE6GdU9c
 ICwRMqcMzAcUuBoGoZ7tggkZaWPzS8zEHYD9BW8ap/BKVrCK2MKhcO0ofPJgog==
X-Gm-Gg: AZFdTZc8dOOkwRZFoCYd0ii4SqVbO0tNC7bUqhXILkv8po9Kf6D9TqRIS2Fq+/QPi60
 7dL41t2pP/4kiaSImTWbMd+32aPFdhwB2Bi9tsoCUaPfk5NSSN65Y5GYYWV3uigQVLR7RXkZN39
 p2lzWFD5aTnwyWDvjlz5SRD5/NyNfZQFLOcwVxeQ0aAQ0XZJHizpe2JZ5Nn1Jb6laRikTOFOZ+9
 8gbxSlyHbehjYbvu5VXxwqP4kWRdQQYpDjIk4TEPbd1T8UqfvU+EeLz1cgqb+5uzYSbAUfXtNXv
 AhcfvvZG3ilOwCWXzgl7hHAnaPu5oew/KcvlTxq1nTqToZChs1Jh472yQTF9G4QEB1rx2yOMe2I
 BGzTqEsCIAVWLizHLMiV6AX1AF5bcol6yE9XE8kxEtuM+qciKeQhOgSOuAbtB2hrFDbgeRHL0kh
 KlMPrm/Bk8ruTufxDgnbvvYZQ9GJL/B5ATsAZZSP5PtefiF+xTbQC7eS/RHhgVuictWEFjEyHsf
 tP0YebNjSBq9KyRa0BkhgcDezR4TtAjNLbg37lE7bVAfWuAtFLGGTJu7CGBf5thC3wDpP/9Xu1a
 rv8y5r9VyHsZAZpZ2gRGDmP4R9v6cCX3++j/D9Chf0MBvk6kSPkTwrDKVisPBg==
X-Received: by 2002:a05:693c:6205:b0:386:a498:3ab1 with SMTP id
 5a478bee46e88-386a4983cc5mr30824300eec.25.1796023154210; 
 Sun, 29 Nov 2026 23:19:14 -0800 (PST)
Received: from [127.0.1.1] ([211.226.54.223]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567abb870sm81196660eec.25.2026.11.29.23.19.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 23:19:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/9] hw/ufs: Add Spacemit K3 UFS controller
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: qemu-devel@nongnu.org
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com, j-young.choi@samsung.com
In-Reply-To: <20261129-spacemit_k3-v2-2-462c078463e9@oss.tenstorrent.com>
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-2-462c078463e9@oss.tenstorrent.com>
Date: Mon, 30 Nov 2026 16:18:57 +0900
Message-Id: <179602313736.28605.4808025196407480869.b4-review@b4>
X-Mailer: b4 0.17-dev
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-dy1-x1333.google.com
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

> Implement a UFS controller for Spacemit K3 that is built on top of the
> existing sysbus-ufs controller. The K3 has a standard UFS controller
> with a vendor region with PHY registers overlayed at 0x1b00 within the
> sysbus-ufs device's standard register region.
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>  MAINTAINERS              |   1 +
>  hw/ufs/meson.build       |   1 +
>  hw/ufs/spacemit_k3_ufs.c | 109 +++++++++++++++++++++++++++++++++++++++++++++++
>  hw/ufs/spacemit_k3_ufs.h |  27 ++++++++++++
>  hw/ufs/trace-events      |   4 ++
>  5 files changed, 142 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index a9dbb39815..89e40885a0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1858,6 +1858,7 @@ Spacemit Machines
>  M: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
>  L: qemu-riscv@nongnu.org
>  S: Supported
> +F: hw/ufs/spacemit_*.c
>  F: target/riscv/tcg/spacemit_csr.c
>  
>  Tenstorrent Machines
> diff --git a/hw/ufs/meson.build b/hw/ufs/meson.build
> index a84627b96a..a8ba27fe16 100644
> --- a/hw/ufs/meson.build
> +++ b/hw/ufs/meson.build
> @@ -1,3 +1,4 @@
>  system_ss.add(when: 'CONFIG_UFS', if_true: files('ufs.c', 'lu.c'))
>  system_ss.add(when: 'CONFIG_UFS_PCI', if_true: files('ufs-pci.c'))
>  system_ss.add(when: 'CONFIG_UFS_SYSBUS', if_true: files('ufs-sysbus.c'))
> +system_ss.add(when: 'CONFIG_SPACEMIT', if_true: files('spacemit_k3_ufs.c'))
> diff --git a/hw/ufs/spacemit_k3_ufs.c b/hw/ufs/spacemit_k3_ufs.c
> new file mode 100644
> index 0000000000..03a631e45f
> --- /dev/null
> +++ b/hw/ufs/spacemit_k3_ufs.c
> @@ -0,0 +1,109 @@
> +/*
> + * Spacemit K3 UFS Controller
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * Copyright 2026 Anirudh Srinivasan
> + */
> +
> +#include "qemu/osdep.h"
> +#include "hw/core/sysbus.h"
> +#include "qom/object.h"
> +#include "qemu/module.h"
> +#include "hw/ufs/spacemit_k3_ufs.h"
> +#include "system/memory.h"
> +#include "trace.h"
> +
> +#define K3_UFS_VENDOR_BASE 0x1b00
> +#define K3_UFS_VENDOR_SIZE 0x500
> +
> +#define K3_UFS_TOTAL_SIZE 0x2000
> +
> +#define K3_UFS_MPHY_PU_PLL_LOCK BIT(31)
> +
> +#define K3_UFS_MPHY_PU_CTRL 0x4
> +
> +static uint64_t spacemit_k3_ufs_vendor_read(void *opaque, hwaddr addr,
> +                                              unsigned size)
> +{
> +    uint32_t ret = 0;
> +
> +    switch (addr) {
> +    case K3_UFS_MPHY_PU_CTRL:
> +        ret = K3_UFS_MPHY_PU_PLL_LOCK;
> +        break;
> +    }
> +
> +    trace_spacemit_k3_ufs_vendor_read(addr, size, ret);
> +    return ret;
> +}
> +
> +static void spacemit_k3_ufs_vendor_write(void *opaque, hwaddr addr,
> +                                           uint64_t value, unsigned size)
> +{
> +    trace_spacemit_k3_ufs_vendor_write(addr, size, value);
> +}
> +
> +static const MemoryRegionOps spacemit_k3_ufs_vendor_ops = {
> +    .read = spacemit_k3_ufs_vendor_read,
> +    .write = spacemit_k3_ufs_vendor_write,
> +    .endianness = DEVICE_LITTLE_ENDIAN,
> +    .impl = {
> +            .min_access_size = 4,
> +            .max_access_size = 4,
> +        },
> +};
> +
> +static void spacemit_k3_ufs_realize(DeviceState *dev, Error **errp)
> +{
> +    SpacemitK3UFSState *s = SPACEMIT_K3_UFS(dev);
> +    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
> +    SysBusDevice *ufs_sbd = SYS_BUS_DEVICE(&s->ufs);
> +
> +    memory_region_init(&s->container, OBJECT(s), "k3.ufs",
> +                       K3_UFS_VENDOR_BASE + K3_UFS_VENDOR_SIZE);
> +    sysbus_init_mmio(sbd, &s->container);
> +
> +    sysbus_realize(ufs_sbd, errp);
> +    memory_region_add_subregion(&s->container, 0,
> +                                sysbus_mmio_get_region(ufs_sbd, 0));

Please check the return value of sysbus_realize().

-- 
Jeuk Kim <jeuk20.kim@samsung.com>

