Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF605606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knvityid;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYORWEhw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfdre-0007rM-0v; Mon, 21 Dec 2026 08:55:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdrC-0007eo-3y
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 08:55:19 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdqh-0005QX-AH
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 08:54:50 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUtXo1885938
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 13:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Iunxdt3AyjwxdAwXYtZxkFF1gF3mHADOKkCQ+dxFLmQ=; b=knvityidalQRCgfq
 cRY8XfoqB0BZ5aeYTxGb1fKoezQGVHko7oz8ON3rhrnY64JDu29OCW1Z0YZQN0XT
 OuPod6yCdMGScWIvDupO/2wBjCWFyiN75sEQqc7DHHeuFNUfEk9xmCcpEkaUcq3k
 NAIQTuHkJ4QG47oVhn7VxhYhWZx81z5ZxJCbtgMbD9xo75zvbSUFphNAtljvp+B4
 MScdr63M6tGb2GZLnJR6XhzIVNJ0OgOxEQ38Qmoous9JPaCAVkzFcScvMSK76282
 6NRld0VTH7W0HzopaJpOibBYDLc1ZFjmCu+eZnbEy3Ocbv3WBrt6JV0KeUv2Xqj/
 WbrDMQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgwt6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 13:54:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95370f75f10so229929985a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 05:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797861282; x=1798466082; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Iunxdt3AyjwxdAwXYtZxkFF1gF3mHADOKkCQ+dxFLmQ=;
 b=fYORWEhwbyQFepD9nl15e3qX8QbOMe+c8lI9OMFXTOicfAK94jWo1jFVICCVYKlEiK
 FsR4NPqzbHVAMlCvcSQx4Fn/BYoOGtdNjvvkOl4kUREwwmQV8Ek4AubAqpRv3GeKHhV7
 JHoFG33foch8AeXhrLiv+i3168M8+LmVgPmrEPAANz07DzgIpof09I2ukbRf/rXvlX9E
 Hgj/TYDUPf7vtcSMjgklHBPm5L/xGKkBklZ6wZxpvyrtlqnaG2EK+XrescnIrfx4JTiI
 xwuVM3Sjft98vhAcuRpcR7LFj1oiUFwRK/cHi2Ke8jH2xmIkSg9pUR9wWgepoV7mApaj
 k6+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797861282; x=1798466082;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Iunxdt3AyjwxdAwXYtZxkFF1gF3mHADOKkCQ+dxFLmQ=;
 b=ppBE8EHTGbCmjMsS6X3zsq9Jd+ih8Kbbb4LsfrVNWEv0TjXBrf+xHB+G0mS1EkCO7f
 rbnF1DxpsUjdlDXFisx4QHbvEowztDHwugKSWC+fQFKq7woE236rSNCvleZ4fkZFWMvJ
 keNbFCasaN1UeYItTg4rSMUR1JVD+F7xe9UOyA7LZ41wCGVrdJ3t1H2jHtBLDi0JbueW
 EpPah3M6rU+BpVUehya38/QM26/cKJFPXN0xuvfRmhJ7HTrXYnWBedyQW641L5CzEp4d
 6Q8NjG0OEzC3ECuNArUez1EiiS4tN0OKmL4kKrWN95pf5lYWwvDoY9hKtLbeAXGg8MST
 iBcg==
X-Forwarded-Encrypted: i=1;
 AL+hErE8bEpZ0gvI64Tw5gs8pBJh49jtWorhIPYXFDseDW/j8xGBzfsRqJDe4ktg+1HstyxSo+YQe7lInXZ+@nongnu.org
X-Gm-Message-State: AB4q+uENAizsT+zJivUY75kOmftsiFIiYyYQ/wA2iShRaF9uxnUmC3qw
 85seYkFp9/3PtY6etNmhAAqRUnN1UrAvc1PKk//Di+/hmv8s8OJtNzj18vE/xPAxTMuoAPQWvrf
 y1dWfgtCE5bFwIe3X/qlMVZ0dTsaFyci4pQCpxljuB2hg8T5WSP0vELVpoA==
X-Gm-Gg: AZFdTZcYGsHUl5FB9d35LvdWHqISf1FtEO0eY1PTFrAwRBdtoaw4YzNLHJBpoFGIpWo
 NKpmYGcVmW1SihPgT5r2b9OvLYtRtxrgUYCLm3CIcNyOKDNg3KcycRBNK2mu9AU6RayIZvFa1TT
 6w9VaVxRhPwsbMpPG5WtdxdwwUR7a7LED5PL759PHNsT04Mmu0+dnJKXnGolcTtSGZOdTLnLaql
 WGHiy9feQmnzzQPLNkzLAnxIkWir8TNM3YD7o3Lw5eH8f0sXYdY0peu/keUT1gWytaSgU7096Wh
 6QM2d8EAPOC+thrJYrvmb5MRWsAFalwA3RY2ys/uK4XLlYRjrzgeWJnBXdaboadQC+wtWbSAhS2
 CQ+n/lPeGAgpU4R9Yn8Pe3WXabd76z1cF4hWNTPNF0LEiVrOqbAiHg7TuODyYYMWTk0ySVmMvaU
 y67QqOpw3MRIBSB/Io4g==
X-Received: by 2002:a05:620a:461f:b0:955:3a35:63c9 with SMTP id
 af79cd13be357-9553a3565c0mr192173385a.29.1797861281654; 
 Mon, 21 Dec 2026 05:54:41 -0800 (PST)
X-Received: by 2002:a05:620a:461f:b0:955:3a35:63c9 with SMTP id
 af79cd13be357-9553a3565c0mr192168685a.29.1797861281108; 
 Mon, 21 Dec 2026 05:54:41 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-9526c2bca86sm484319285a.14.2026.12.21.05.54.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:54:40 -0800 (PST)
Message-ID: <5a913113-6a14-4370-884c-63c2d2906d5a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:54:37 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 3/4] tests/qtest: Add tests for the SpacemiT K1
 machine
To: Chunyao Li <2799485837@qq.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
 <tencent_1165328C7A2CF0B7EB81240E73D957F12405@qq.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <tencent_1165328C7A2CF0B7EB81240E73D957F12405@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b292fa2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bDN84i_9AAAA:8 a=dZbOZ2KzAAAA:8 a=EUspDBNiAAAA:8 a=lwkrIyHaAYOR2SLaFCUA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=J2PsDwZO0S0EpbpLmD-j:22
X-Proofpoint-ORIG-GUID: IvLsdPwtuQBuH6Mu59tnvKqMz8Tn6CTH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX4W6ajpuFasc6
 GJGfxUS65sQUgi+ZXxj3g2Z/7OhVUZd04JowIcO6JDKzf/DXtNtmUzmGZwIeL+yksHk0B5cuSZ4
 /D9XkoIx+mFoDp4D0zT7VYXCAjo47JP8OCY2SVLaftGZXkaVnYpdxy3s6wvIeyPM5a2y1xFG5HI
 jDaxWbrp1U77cZxLaM5d84qt0hjvzTJoN9WCog67He/j15xoZGDwxigoNJkxV1Wc+oug/AA5Y7f
 c+FMaMMl4b4CVFCXsP7F6J4jELAD5vzeHKQAajN20ssCl+1IsqppHGiH7XDsAuI32p/azOF3lVH
 UY7vI2M2ZShtdeQRZtCVcyQFKj5Yfq1A/WRBYQBJxImRpV+pQLmgO7jBB3TxPOhQIPhH5Uy7GDl
 3GlViX70Ww2+4Df+zdcqu7IYwH8wQaNhdIEPNHlJRsOMMVkxfOiXEnWPvYmd3qQmpDjVlgBOJb/
 uZhWApN426f/RE/f7Cg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX5F2n/KV5F0J3
 m1SmLA18OjwQ8JnC1FimfgWUybWQFLpd4FjcmZYCZLQ1eApH1ezTetoYpbpNimjWr6jw2NrpZQt
 dlMN3tT4Ut55hLXxnw6s/Q1Pu5FEOgY=
X-Proofpoint-GUID: IvLsdPwtuQBuH6Mu59tnvKqMz8Tn6CTH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 5:15 AM, Chunyao Li wrote:
> Add six qtests covering CPU topology, memory layout, UART
> register access and interrupt outputs from the ACLINT and PLIC.
> 
> Verify the device tree passed to the guest and the handling
> of invalid configurations.
> 
> Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Chunyao Li <2799485837@qq.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/qtest/meson.build        |   3 +
>   tests/qtest/spacemit-k1-test.c | 462 +++++++++++++++++++++++++++++++++
>   2 files changed, 465 insertions(+)
>   create mode 100644 tests/qtest/spacemit-k1-test.c
> 
> diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
> index 6e2938d..481f8b5 100644
> --- a/tests/qtest/meson.build
> +++ b/tests/qtest/meson.build
> @@ -320,6 +320,8 @@ qtests_riscv32 = \
>     (config_all_devices.has_key('CONFIG_SIFIVE_E_AON') ? ['sifive-e-aon-watchdog-test'] : [])
>   
>   qtests_riscv64 = ['riscv-csr-test'] + \
> +  (config_all_devices.has_key('CONFIG_SPACEMIT_K1') ?
> +   ['spacemit-k1-test'] : []) + \
>     (unpack_edk2_blobs ? ['bios-tables-test'] : []) + \
>     (config_all_devices.has_key('CONFIG_IOMMU_TESTDEV') and
>      config_all_devices.has_key('CONFIG_RISCV_IOMMU') ?
> @@ -446,6 +448,7 @@ qtests = {
>     'pnv-xive2-test': files('pnv-xive2-common.c', 'pnv-xive2-flush-sync.c',
>                             'pnv-xive2-nvpg_bar.c'),
>     'qos-test': [chardev, io, qos_test_ss.apply({}).sources()],
> +  'spacemit-k1-test': [fdt],
>     'tpm-crb-swtpm-test': [io, tpmemu_files],
>     'tpm-crb-test': [io, tpmemu_files],
>     'tpm-tis-swtpm-test': [io, tpmemu_files, 'tpm-tis-util.c'],
> diff --git a/tests/qtest/spacemit-k1-test.c b/tests/qtest/spacemit-k1-test.c
> new file mode 100644
> index 0000000..5cd272f
> --- /dev/null
> +++ b/tests/qtest/spacemit-k1-test.c
> @@ -0,0 +1,462 @@
> +/*
> + * QTest for the SpacemiT MusePi Pro machine
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include <glib/gstdio.h>
> +#include <libfdt.h>
> +#include "libqtest.h"
> +#include "qobject/qdict.h"
> +#include "qobject/qlist.h"
> +
> +#define K1_NUM_HARTS              8
> +#define K1_HARTS_PER_CLUSTER      4
> +#define K1_TIMEBASE_FREQ          24000000
> +#define K1_FDT_MAX_SIZE           (64 * 1024)
> +
> +#define K1_LOW_RAM_SIZE           UINT64_C(0x80000000)
> +#define K1_HIGH_RAM_BASE          UINT64_C(0x100000000)
> +#define K1_HIGH_RAM_SIZE          UINT64_C(0x180000000)
> +#define K1_FDT_ADDR               UINT64_C(0x7fe00000)
> +#define K1_SRAM_BASE              UINT64_C(0xc0800000)
> +#define K1_SRAM_SIZE              UINT64_C(0x40000)
> +#define K1_UART0_BASE             UINT64_C(0xd4017000)
> +#define K1_PLIC_BASE              UINT64_C(0xe0000000)
> +#define K1_CLINT_BASE             UINT64_C(0xe4000000)
> +#define K1_UART0_IRQ              42
> +
> +#define UART_RBR                  0x00
> +#define UART_IER                  0x04
> +#define UART_LSR                  0x14
> +#define UART_LSR_DR               0x01
> +#define UART_LSR_EMPTY            0x60
> +
> +#define PLIC_PRIORITY(irq)        (4 * (irq))
> +#define PLIC_ENABLE_M0            0x2000
> +#define PLIC_CONTEXT_M0           0x200000
> +#define PLIC_CLAIM                0x04
> +#define ACLINT_MTIME              0xbff8
> +
> +typedef enum K1FdtFault {
> +    K1_FDT_OK,
> +    K1_FDT_BAD_COMPATIBLE,
> +    K1_FDT_BAD_CPU_REG,
> +    K1_FDT_EXTRA_CPU,
> +} K1FdtFault;
> +
> +static int k1_add_node(void *fdt, const char *parent, const char *name)
> +{
> +    int parent_offset = fdt_path_offset(fdt, parent);
> +    int node;
> +
> +    g_assert_cmpint(parent_offset, >=, 0);
> +    node = fdt_add_subnode(fdt, parent_offset, name);
> +    g_assert_cmpint(node, >=, 0);
> +    return node;
> +}
> +
> +static void k1_set_reg(void *fdt, int node, uint64_t base, uint64_t size)
> +{
> +    const fdt32_t reg[] = {
> +        cpu_to_fdt32(base >> 32), cpu_to_fdt32((uint32_t)base),
> +        cpu_to_fdt32(size >> 32), cpu_to_fdt32((uint32_t)size),
> +    };
> +
> +    g_assert_cmpint(fdt_setprop(fdt, node, "reg", reg, sizeof(reg)), ==, 0);
> +}
> +
> +static char *k1_create_fdt(K1FdtFault fault)
> +{
> +    static const char board_compatible[] =
> +        "spacemit,musepi-pro\0spacemit,k1";
> +    static const char cpu_compatible[] = "riscv";
> +    static const char plic_compatible[] =
> +        "spacemit,k1-plic\0sifive,plic-1.0.0";
> +    static const char clint_compatible[] =
> +        "spacemit,k1-clint\0sifive,clint0";
> +    static const char uart_compatible[] =
> +        "ns16550a";
> +    g_autofree uint8_t *fdt = g_malloc0(K1_FDT_MAX_SIZE);
> +    g_autoptr(GError) error = NULL;
> +    char *path = NULL;
> +    int node;
> +    int fd;
> +
> +    g_assert_cmpint(fdt_create_empty_tree(fdt, K1_FDT_MAX_SIZE), ==, 0);
> +    g_assert_cmpint(fdt_setprop(fdt, 0, "compatible",
> +                                fault != K1_FDT_BAD_COMPATIBLE ?
> +                                board_compatible :
> +                                "spacemit,k1",
> +                                fault != K1_FDT_BAD_COMPATIBLE ?
> +                                sizeof(board_compatible) :
> +                                sizeof("spacemit,k1")), ==, 0);
> +    g_assert_cmpint(fdt_setprop_u32(fdt, 0, "#address-cells", 2), ==, 0);
> +    g_assert_cmpint(fdt_setprop_u32(fdt, 0, "#size-cells", 2), ==, 0);
> +
> +    node = k1_add_node(fdt, "/", "cpus");
> +    g_assert_cmpint(fdt_setprop_u32(fdt, node, "timebase-frequency",
> +                                    K1_TIMEBASE_FREQ), ==, 0);
> +    for (unsigned int hartid = 0; hartid < K1_NUM_HARTS; hartid++) {
> +        g_autofree char *name = g_strdup_printf("cpu@%x", hartid);
> +
> +        node = k1_add_node(fdt, "/cpus", name);
> +        g_assert_cmpint(fdt_setprop(fdt, node, "compatible", cpu_compatible,
> +                                    sizeof(cpu_compatible)), ==, 0);
> +        g_assert_cmpint(fdt_setprop_string(fdt, node, "device_type",
> +                                            "cpu"), ==, 0);
> +        g_assert_cmpint(fdt_setprop_u32(fdt, node, "reg",
> +                                        fault == K1_FDT_BAD_CPU_REG &&
> +                                        hartid == 0 ? 8 : hartid), ==, 0);
> +    }
> +    if (fault == K1_FDT_EXTRA_CPU) {
> +        node = k1_add_node(fdt, "/cpus", "cpu@8");
> +        g_assert_cmpint(fdt_setprop_string(fdt, node, "device_type",
> +                                            "cpu"), ==, 0);
> +        g_assert_cmpint(fdt_setprop_u32(fdt, node, "reg", 8), ==, 0);
> +    }
> +
> +    node = k1_add_node(fdt, "/", "memory@0");
> +    g_assert_cmpint(fdt_setprop_string(fdt, node, "device_type", "memory"),
> +                    ==, 0);
> +    k1_set_reg(fdt, node, 0, 1ULL << 30);
> +
> +    node = k1_add_node(fdt, "/", "soc");
> +    g_assert_cmpint(fdt_setprop_string(fdt, node, "compatible",
> +                                        "simple-bus"), ==, 0);
> +
> +    node = k1_add_node(fdt, "/soc", "interrupt-controller@e0000000");
> +    g_assert_cmpint(fdt_setprop(fdt, node, "compatible", plic_compatible,
> +                                sizeof(plic_compatible)), ==, 0);
> +    k1_set_reg(fdt, node, K1_PLIC_BASE, 0x4000000);
> +    g_assert_cmpint(fdt_setprop_u32(fdt, node, "riscv,ndev", 159), ==, 0);
> +
> +    node = k1_add_node(fdt, "/soc", "timer@e4000000");
> +    g_assert_cmpint(fdt_setprop(fdt, node, "compatible", clint_compatible,
> +                                sizeof(clint_compatible)), ==, 0);
> +    k1_set_reg(fdt, node, K1_CLINT_BASE, 0x10000);
> +
> +    /* A compatible UART appears before UART0; lookup must use the path. */
> +    node = k1_add_node(fdt, "/soc", "serial@d4017100");
> +    g_assert_cmpint(fdt_setprop(fdt, node, "compatible", uart_compatible,
> +                                sizeof(uart_compatible)), ==, 0);
> +    k1_set_reg(fdt, node, K1_UART0_BASE + 0x100, 0x100);
> +
> +    node = k1_add_node(fdt, "/soc", "dma-bus");
> +    g_assert_cmpint(fdt_setprop_string(fdt, node, "compatible",
> +                                        "simple-bus"), ==, 0);
> +    g_assert_cmpint(fdt_setprop(fdt, node, "ranges", NULL, 0), ==, 0);
> +
> +    node = k1_add_node(fdt, "/soc/dma-bus", "serial@d4017000");
> +    g_assert_cmpint(fdt_setprop(fdt, node, "compatible", uart_compatible,
> +                                sizeof(uart_compatible)), ==, 0);
> +    k1_set_reg(fdt, node, K1_UART0_BASE, 0x100);
> +    g_assert_cmpint(fdt_setprop_u32(fdt, node, "interrupts",
> +                                    K1_UART0_IRQ), ==, 0);
> +    g_assert_cmpint(fdt_setprop_u32(fdt, node, "reg-shift", 2), ==, 0);
> +    g_assert_cmpint(fdt_setprop_u32(fdt, node, "reg-io-width", 4), ==, 0);
> +    g_assert_cmpint(fdt_setprop_u32(fdt, node, "clock-frequency", 1843200),
> +                    ==, 0);
> +    g_assert_cmpint(fdt_setprop_string(fdt, node, "status", "okay"), ==, 0);
> +
> +    g_assert_cmpint(fdt_pack(fdt), ==, 0);
> +    fd = g_file_open_tmp("spacemit-k1-dtb-XXXXXX", &path, &error);
> +    g_assert_no_error(error);
> +    g_assert_cmpint(fd, >=, 0);
> +    close(fd);
> +    g_assert_true(g_file_set_contents(path, (const char *)fdt,
> +                                      fdt_totalsize(fdt), &error));
> +    g_assert_no_error(error);
> +    return path;
> +}
> +
> +static QTestState *k1_qtest_init(void)
> +{
> +    return qtest_init("-machine musepi-pro -bios none -display none "
> +                      "-nodefaults");
> +}
> +
> +static char *k1_unattached_device_path(QTestState *qts, const char *type)
> +{
> +    g_autoptr(QDict) response = qtest_qmp(qts,
> +        "{ 'execute': 'qom-list',"
> +        "  'arguments': { 'path': '/machine/unattached' } }");
> +    g_autofree char *child_type = g_strdup_printf("child<%s>", type);
> +    QList *properties = qdict_get_qlist(response, "return");
> +    QListEntry *entry;
> +    char *path = NULL;
> +
> +    QLIST_FOREACH_ENTRY(properties, entry) {
> +        QDict *property = qobject_to(QDict, entry->value);
> +
> +        if (g_str_equal(qdict_get_str(property, "type"), child_type)) {
> +            g_assert_null(path);
> +            path = g_strdup_printf("/machine/unattached/%s",
> +                                   qdict_get_str(property, "name"));
> +        }
> +    }
> +    g_assert_nonnull(path);
> +    return path;
> +}
> +
> +static void test_topology(void)
> +{
> +    QTestState *qts = k1_qtest_init();
> +    QDict *response = qtest_qmp(qts, "{ 'execute': 'query-cpus-fast' }");
> +    QList *cpus = qdict_get_qlist(response, "return");
> +    QListEntry *entry;
> +    bool seen[K1_NUM_HARTS] = { false };
> +
> +    g_assert_nonnull(cpus);
> +    g_assert_cmpuint(qlist_size(cpus), ==, K1_NUM_HARTS);
> +    QLIST_FOREACH_ENTRY(cpus, entry) {
> +        QDict *cpu = qobject_to(QDict, entry->value);
> +        unsigned int index = qdict_get_int(cpu, "cpu-index");
> +        g_autofree char *path = NULL;
> +
> +        g_assert_cmpuint(index, <, K1_NUM_HARTS);
> +        g_assert_false(seen[index]);
> +        seen[index] = true;
> +        path = g_strdup_printf("/machine/soc/cluster%u/cpus/harts[%u]",
> +                               index / K1_HARTS_PER_CLUSTER,
> +                               index % K1_HARTS_PER_CLUSTER);
> +        g_assert_cmpstr(qdict_get_str(cpu, "qom-path"), ==, path);
> +    }
> +    for (unsigned int i = 0; i < K1_NUM_HARTS; i++) {
> +        g_assert_true(seen[i]);
> +    }
> +    qobject_unref(response);
> +    qtest_quit(qts);
> +}
> +
> +static void test_memory_and_uart(void)
> +{
> +    QTestState *qts = k1_qtest_init();
> +
> +    qtest_writeq(qts, K1_LOW_RAM_SIZE - 8, UINT64_C(0x123456789abcdef0));
> +    qtest_writeq(qts, K1_HIGH_RAM_BASE + K1_HIGH_RAM_SIZE - 8,
> +                 UINT64_C(0xfedcba9876543210));
> +    g_assert_cmphex(qtest_readq(qts, K1_LOW_RAM_SIZE - 8), ==,
> +                    UINT64_C(0x123456789abcdef0));
> +    g_assert_cmphex(qtest_readq(qts, K1_HIGH_RAM_BASE + K1_HIGH_RAM_SIZE - 8),
> +                    ==, UINT64_C(0xfedcba9876543210));
> +    g_assert_cmphex(qtest_readl(qts, K1_SRAM_BASE), ==, 0x00000297);
> +    qtest_writel(qts, K1_SRAM_BASE + K1_SRAM_SIZE - 4, 0x5a5a5a5a);
> +    g_assert_cmphex(qtest_readl(qts, K1_SRAM_BASE + K1_SRAM_SIZE - 4), ==,
> +                    0x5a5a5a5a);
> +    g_assert_cmphex(qtest_readl(qts, K1_UART0_BASE + UART_LSR), ==,
> +                    UART_LSR_EMPTY);
> +    qtest_writel(qts, K1_UART0_BASE + UART_IER, 1);
> +    g_assert_cmphex(qtest_readl(qts, K1_UART0_BASE + UART_IER), ==, 1);
> +    qtest_quit(qts);
> +}
> +
> +static void test_aclint(void)
> +{
> +    QTestState *qts = k1_qtest_init();
> +    g_autofree char *swi_path = k1_unattached_device_path(qts,
> +                                                          "riscv.aclint.swi");
> +    uint64_t before = qtest_readq(qts, K1_CLINT_BASE + ACLINT_MTIME);
> +
> +    qtest_irq_intercept_out(qts, swi_path);
> +    qtest_clock_step(qts, 1000000);
> +    g_assert_cmpuint(qtest_readq(qts, K1_CLINT_BASE + ACLINT_MTIME) - before,
> +                     ==, K1_TIMEBASE_FREQ / 1000);
> +    qtest_writel(qts, K1_CLINT_BASE + 4 * 7, 1);
> +    g_assert_true(qtest_get_irq(qts, 7));
> +    g_assert_false(qtest_get_irq(qts, 0));
> +    qtest_writel(qts, K1_CLINT_BASE + 4 * 7, 0);
> +    g_assert_false(qtest_get_irq(qts, 7));
> +    qtest_quit(qts);
> +}
> +
> +static void test_uart_plic(void)
> +{
> +    const uint32_t irq_mask = 1U << (K1_UART0_IRQ % 32);
> +    int serial_fd;
> +    QTestState *qts = qtest_init_with_serial(
> +        "-machine musepi-pro -bios none -display none -nodefaults",
> +        &serial_fd);
> +    g_autofree char *plic_path = k1_unattached_device_path(qts,
> +                                                          "riscv.sifive.plic");
> +    bool received = false;
> +
> +    qtest_irq_intercept_out(qts, plic_path);
> +    qtest_writel(qts, K1_PLIC_BASE + PLIC_PRIORITY(K1_UART0_IRQ), 3);
> +    g_assert_cmphex(qtest_readl(qts, K1_PLIC_BASE +
> +                                PLIC_PRIORITY(K1_UART0_IRQ)), ==, 3);
> +    /* qtest does not realize the ISA, so the PLIC has M contexts only. */
> +    qtest_writel(qts, K1_PLIC_BASE + PLIC_ENABLE_M0 +
> +                       4 * (K1_UART0_IRQ / 32), irq_mask);
> +    g_assert_cmphex(qtest_readl(qts, K1_PLIC_BASE + PLIC_ENABLE_M0 +
> +                                4 * (K1_UART0_IRQ / 32)), ==, irq_mask);
> +    qtest_writel(qts, K1_PLIC_BASE + PLIC_CONTEXT_M0, 0);
> +    qtest_writel(qts, K1_UART0_BASE + UART_IER, 1);
> +    g_assert_cmpint(send(serial_fd, "K", 1, 0), ==, 1);
> +    for (unsigned int i = 0; i < 10000; i++) {
> +        if (qtest_readl(qts, K1_UART0_BASE + UART_LSR) & UART_LSR_DR) {
> +            received = true;
> +            break;
> +        }
> +        g_usleep(100);
> +    }
> +    g_assert_true(received);
> +    /* PLIC exports supervisor lines first, then machine lines. */
> +    g_assert_true(qtest_get_irq(qts, K1_NUM_HARTS));
> +    g_assert_cmphex(qtest_readl(qts, K1_UART0_BASE + UART_RBR), ==, 'K');
> +    g_assert_cmphex(qtest_readl(qts, K1_PLIC_BASE + PLIC_CONTEXT_M0 +
> +                                PLIC_CLAIM), ==, K1_UART0_IRQ);
> +    qtest_writel(qts, K1_PLIC_BASE + PLIC_CONTEXT_M0 + PLIC_CLAIM,
> +                 K1_UART0_IRQ);
> +    g_assert_false(qtest_get_irq(qts, K1_NUM_HARTS));
> +
> +    close(serial_fd);
> +    qtest_quit(qts);
> +}
> +
> +static void test_fdt_adaptation(void)
> +{
> +    g_autofree char *path = k1_create_fdt(K1_FDT_OK);
> +    QTestState *qts = qtest_initf(
> +        "-machine musepi-pro -bios none -display none -nodefaults -dtb %s",
> +        path);
> +    struct fdt_header header;
> +    g_autofree void *fdt = NULL;
> +    const fdt32_t *reg;
> +    const char *value;
> +    int node, len;
> +    uint32_t size;
> +
> +    qtest_memread(qts, K1_FDT_ADDR, &header, sizeof(header));
> +    size = fdt_totalsize(&header);
> +    g_assert_cmpuint(size, <=, K1_FDT_MAX_SIZE);
> +    fdt = g_malloc(size);
> +    qtest_memread(qts, K1_FDT_ADDR, fdt, size);
> +    g_assert_cmpint(fdt_check_header(fdt), ==, 0);
> +    g_assert_cmpint(fdt_node_check_compatible(fdt, 0,
> +                                              "spacemit,musepi-pro"), ==, 0);
> +
> +    for (unsigned int hartid = 0; hartid < K1_NUM_HARTS; hartid++) {
> +        g_autofree char *name = g_strdup_printf("/cpus/cpu@%x", hartid);
> +
> +        node = fdt_path_offset(fdt, name);
> +        g_assert_cmpint(node, >=, 0);
> +        g_assert_cmpint(fdt_node_check_compatible(fdt, node, "riscv"), ==,
> +                        0);
> +        g_assert_cmpint(fdt_node_check_compatible(fdt, node,
> +                                                  "spacemit,x60"), !=, 0);
> +        value = fdt_getprop(fdt, node, "riscv,isa", &len);
> +        g_assert_nonnull(value);
> +        g_assert_true(g_str_has_prefix(value, "rv64"));
> +        g_assert_null(fdt_getprop(fdt, node, "clocks", NULL));
> +        g_assert_null(fdt_getprop(fdt, node, "cpu-supply", NULL));
> +        g_assert_null(fdt_getprop(fdt, node, "operating-points-v2", NULL));
> +    }
> +
> +    node = fdt_path_offset(fdt, "/memory@0");
> +    g_assert_cmpint(node, >=, 0);
> +    reg = fdt_getprop(fdt, node, "reg", &len);
> +    g_assert_nonnull(reg);
> +    g_assert_cmpint(len, ==, 8 * sizeof(*reg));
> +    g_assert_cmphex(fdt32_to_cpu(reg[0]), ==, 0);
> +    g_assert_cmphex(fdt32_to_cpu(reg[1]), ==, 0);
> +    g_assert_cmphex(fdt32_to_cpu(reg[2]), ==, 0);
> +    g_assert_cmphex(fdt32_to_cpu(reg[3]), ==, K1_LOW_RAM_SIZE);
> +    g_assert_cmphex(fdt32_to_cpu(reg[4]), ==, 1);
> +    g_assert_cmphex(fdt32_to_cpu(reg[5]), ==, 0);
> +    g_assert_cmphex(fdt32_to_cpu(reg[6]), ==, 1);
> +    g_assert_cmphex(fdt32_to_cpu(reg[7]), ==, 0x80000000);
> +
> +    node = fdt_path_offset(fdt, "/soc/dma-bus/serial@d4017000");
> +    g_assert_cmpint(node, >=, 0);
> +    g_assert_cmpint(fdt_node_check_compatible(fdt, node, "ns16550a"), ==,
> +                    0);
> +    g_assert_cmpint(fdt_node_check_compatible(fdt, node,
> +                                              "intel,xscale-uart"), !=, 0);
> +    value = fdt_getprop(fdt, node, "status", NULL);
> +    g_assert_cmpstr(value, ==, "okay");
> +    reg = fdt_getprop(fdt, node, "clock-frequency", &len);
> +    g_assert_nonnull(reg);
> +    g_assert_cmpint(len, ==, sizeof(*reg));
> +    g_assert_cmpuint(fdt32_to_cpu(*reg), ==, 1843200);
> +    g_assert_null(fdt_getprop(fdt, node, "clocks", NULL));
> +    g_assert_null(fdt_getprop(fdt, node, "resets", NULL));
> +    g_assert_null(fdt_getprop(fdt, node, "pinctrl-0", NULL));
> +    g_assert_null(fdt_getprop(fdt, node, "pinctrl-names", NULL));
> +
> +    qtest_quit(qts);
> +    g_assert_cmpint(g_unlink(path), ==, 0);
> +}
> +
> +static void k1_assert_invalid(const char *const *argv, const char *message)
> +{
> +    g_autofree char *stderr_buf = NULL;
> +    g_autoptr(GError) error = NULL;
> +    int status;
> +
> +    g_assert_true(g_spawn_sync(NULL, (char **)argv, NULL,
> +                               G_SPAWN_STDOUT_TO_DEV_NULL, NULL, NULL,
> +                               NULL, &stderr_buf, &status, &error));
> +    g_assert_no_error(error);
> +    g_assert_false(g_spawn_check_exit_status(status, NULL));
> +    g_assert_nonnull(strstr(stderr_buf, message));
> +}
> +
> +static void test_invalid_config(void)
> +{
> +    g_autofree char *path = k1_create_fdt(K1_FDT_BAD_COMPATIBLE);
> +    g_autofree char *bad_reg = k1_create_fdt(K1_FDT_BAD_CPU_REG);
> +    g_autofree char *extra_cpu = k1_create_fdt(K1_FDT_EXTRA_CPU);
> +    const char *const invalid_ram[] = {
> +        qtest_qemu_binary(NULL), "-machine", "musepi-pro", "-m", "4G",
> +        "-bios", "none", "-display", "none", "-nodefaults",
> +        "-device", "spacemit-k1-test-invalid", NULL,
> +    };
> +    const char *const invalid_topology[] = {
> +        qtest_qemu_binary(NULL), "-machine", "musepi-pro",
> +        "-smp", "8,clusters=1,cores=8", "-bios", "none",
> +        "-display", "none", "-nodefaults",
> +        "-device", "spacemit-k1-test-invalid", NULL,
> +    };
> +    const char *const invalid_fdt[] = {
> +        qtest_qemu_binary(NULL), "-machine", "musepi-pro",
> +        "-bios", "none", "-dtb", path, "-display", "none",
> +        "-nodefaults", "-device", "spacemit-k1-test-invalid", NULL,
> +    };
> +    const char *const invalid_reg[] = {
> +        qtest_qemu_binary(NULL), "-machine", "musepi-pro",
> +        "-bios", "none", "-dtb", bad_reg, "-display", "none",
> +        "-nodefaults", "-device", "spacemit-k1-test-invalid", NULL,
> +    };
> +    const char *const invalid_extra_cpu[] = {
> +        qtest_qemu_binary(NULL), "-machine", "musepi-pro",
> +        "-bios", "none", "-dtb", extra_cpu, "-display", "none",
> +        "-nodefaults", "-device", "spacemit-k1-test-invalid", NULL,
> +    };
> +
> +    k1_assert_invalid(invalid_ram, "supports 8 GiB or 16 GiB");
> +    k1_assert_invalid(invalid_topology, "requires cpus=8");
> +    k1_assert_invalid(invalid_fdt, "requires a DTB compatible with");
> +    k1_assert_invalid(invalid_reg, "hart 0");
> +    k1_assert_invalid(invalid_extra_cpu, "exactly eight harts");
> +    g_assert_cmpint(g_unlink(path), ==, 0);
> +    g_assert_cmpint(g_unlink(bad_reg), ==, 0);
> +    g_assert_cmpint(g_unlink(extra_cpu), ==, 0);
> +}
> +
> +int main(int argc, char **argv)
> +{
> +    g_test_init(&argc, &argv, NULL);
> +
> +    if (qtest_has_machine("musepi-pro")) {
> +        qtest_add_func("/spacemit-k1/topology", test_topology);
> +        qtest_add_func("/spacemit-k1/memory-uart", test_memory_and_uart);
> +        qtest_add_func("/spacemit-k1/aclint", test_aclint);
> +        qtest_add_func("/spacemit-k1/uart-plic", test_uart_plic);
> +        qtest_add_func("/spacemit-k1/fdt-adaptation", test_fdt_adaptation);
> +        qtest_add_func("/spacemit-k1/invalid-config", test_invalid_config);
> +    }
> +
> +    return g_test_run();
> +}


