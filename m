Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1609B606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BNERDkvQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IdOdfL/l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xczYw-0008F8-Kj; Mon, 14 Dec 2026 01:29:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xczYu-0008Ev-2c
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:29:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xczYr-0003tO-To
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:29:27 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3fEql967924
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 06:29:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qgb4y3kR/QAxZ6YnaHGRDdj6IzCxdLIHPEM9GTlim6s=; b=BNERDkvQykUhpcL9
 2d19DGczSXprWwZ8iOjzMcy68aQJvixjaIn4ydv6fq3aUlVXU4TnxI/ozYE7Zdo4
 eVi72G5+L+Ra5fVkbCv83V89P/MXPYJSUHNjAxmlus9M6KjRVMFNQ+R6YubLlB8z
 KnIDk8FXVZ77ak3lhtF+JRa3AHouIe6xLAw0dsMbDIfJJXPXPu5fBaQ/fI4wWBJt
 S6LqQVNYZ1jgT+4bEQZ8gGK2kJTgJNbV6Mf0+Cmt5gY/FQsHg2i7pC4iSpv0GuGX
 IqKyiOyduMqPrgJvmO3bfoiyQT7XUjofipgXH56RTd9ckYwkAyzn1CKG/jMyE6oH
 pwVRdg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvcngk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 06:29:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55c5cbc838aso82920571cf.3
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797229762; x=1797834562; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qgb4y3kR/QAxZ6YnaHGRDdj6IzCxdLIHPEM9GTlim6s=;
 b=IdOdfL/lpYjJxI+KGLlt/K5R8cSvcfE9WhHJ7Eb7WPZgp6uY0B95CSj6we6gfN+9vY
 gVSGpk8y6t1MzhYP5/Qi/k1hTkWVlHii37n3BZr1Ux8ZPK9nnvsu6E4gNhL+UzOpGxTH
 R1Z877ne021bnj4Jqyn0DezMGsktIprEvn77LDGKL76efKYlHOSUWD72JyxUjJPb/SHW
 fi36/TOkJIKzHypIb05EeC2D9ejB7UORn3M7cEZJhWpKII+hEPPYaxecayl9fvq5Sq1p
 GtX7OPYsUWUDwfoP4vQvH853l4KAFTs46o5D1Y4MXiFWH6K9xu5j4xUsp6+D+tlcO6HB
 RIaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229762; x=1797834562;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qgb4y3kR/QAxZ6YnaHGRDdj6IzCxdLIHPEM9GTlim6s=;
 b=ZX89g3UM/qGmNi4U7oejMIaJmnFp6NcS3DfwzTxpG1nl+QDFOHiy2ECwAkf66GpkB2
 gJdIqqzixlX3v4Gy2UdiXxerCg3rkoMTr4qpfYzXE1bavqOu3jwoQCNJremQQKfatzMe
 LWP8Pqav3j23DvIK+SzuKFSv3T6Xdq8NwL6Q+ixwy2vK86GUDpkXo2fz/hXPPYkERobL
 zH1Y+DHDJ0tx461XMqPJ9BCgrP6oaozrcl9oyW5KZMJfZb8yRXXbTtD8cgHElGsL9iBt
 vDk9wHxRWdxpn06F5f11vxYixBkgZnVgt1o7Mam8wpX3jFjIFLdn3QDdi1z6f8meXW0I
 dPMA==
X-Gm-Message-State: APuU4Z9AFjHlyJArId+R05wqDPvzVHw7oSlWHRyOZZzciAgwjBfApDeO
 FSxr964JOhHEu0ilPZqAR8vPte6bysULlEpd0udTO+RcarDSoEKJCBFamTScNU9HOAl/XHz0qKH
 BxHE1ChQsIdxhN+KXiSYDNTMdFci51jqfei5Bow0n1bm4HwL/MLFhp8+uGFUp4242vw==
X-Gm-Gg: AZFdTZf4hkQh98Im6OirfGnQ+8YdODeFxR/1BCTWhNirzLtOWIhcWqmtwdVul2iIxaS
 EGlDV68bSdW+cgKqlnSlCXXAJd625PSUrUzUOcBxKuAzHYc2VWdZLWzxrNvUNKR0RVbF3rHvCNP
 QqBao+7bpgzCSqSgITquyTpa4iPUlWL2Aa1qQ4plb5q4MrABRAOYMpt2vsc2qpiEwcaiS7znErM
 qWiSYiITPJIjyXxVNcZpUX1oDMBxeNaQ/NgOsoQRauHXj+EBOWGJX0glJMxxKBDR2bzKlnhFCzS
 bxQ/qjBVFd/Wbu5EXDKdTzH3s8iiRFQNEIvNXPbtiR5CG44wLmmHfofzJPLZ72asz2dwoFFSWhd
 xebh5uG6vV7X1mg19mFe09IRrGqemtgETzBtHluyY+lvBMVrbTtcZF3KY3TopYGcdsSQincsYMp
 zdHz7K12I/E0PsgV9SiA==
X-Received: by 2002:a05:622a:8412:10b0:560:24a8:e13a with SMTP id
 d75a77b69052e-56024a8e559mr17203291cf.18.1797229762078; 
 Sun, 13 Dec 2026 22:29:22 -0800 (PST)
X-Received: by 2002:a05:622a:8412:10b0:560:24a8:e13a with SMTP id
 d75a77b69052e-56024a8e559mr17203131cf.18.1797229761557; 
 Sun, 13 Dec 2026 22:29:21 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28b118dasm176364675e9.2.2026.12.13.22.29.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 22:29:20 -0800 (PST)
Message-ID: <69eacf85-86d2-41fb-9ac6-3785ee1666ba@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 07:29:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 32/34] hw/riscv: Add support for MIPS Boston-aia board mode
To: qemu-devel@nongnu.org, Djordje Todorovic <Djordje.Todorovic@htecgroup.com>
Cc: alistair23@gmail.com, Chao-ying Fu <cfu@mips.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
References: <20260109065459.19987-1-alistair.francis@wdc.com>
 <20260109065459.19987-33-alistair.francis@wdc.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20260109065459.19987-33-alistair.francis@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX77ml1LwdHidu
 djrWgP3ucNeWN2FKUXMvRSJsmv9iegI2toN+WIBdrCIGdvt1dCygJlR6QBbDULDcSJEP4F7AKNH
 1E6jYC5Jn5q6mBGvKCNipHB5hWJr6A8=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1f8cc3 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=ALku5c8DAAAA:8 a=gPJu0pBYAAAA:8 a=bDdBU3oEAAAA:8
 a=JF9118EUAAAA:8 a=tYzz_SxLUTDFLlPoiUYA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=Skunnq644UPbuD6fT1yj:22 a=AlIIF0cMT2hfDT4axODj:22
 a=DN7SgORnOiO7RqxRx1GC:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-ORIG-GUID: ypCH81DopC-vGPyUOVNtMDNrivIgY3Jh
X-Proofpoint-GUID: ypCH81DopC-vGPyUOVNtMDNrivIgY3Jh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX8ENUxKK2hXgQ
 qYQdSc1fNfHS0ytpc6ny9gJ92rrrSddq7MwL6wzcHmNdKQmdaQ8q1yUadv8/xtupCID3epX+tta
 eT8w397MY41tPLicm5wAQi3ahWILF4zl7Okz7BTADN25lrQmYjNqp1DWIsf5BEQc3w2Y92wma9+
 O7zB+rFIeD2Qdj7qEGc1k7tIUNyq7uEx8Fb2SLybeGMEsccvgcbf7zEpHY7ec8fAMovCFjSSaf+
 Y8fSmZahwfI8gyuughVDOCx1wLSpXGyy1tKyO79Ww5YjCgB413rJKVcuGG2kPbD+np3CZJi7t1J
 8ROVWMSs58Db5wznFzS1tRTzI1SQSalH0jb055lZnq31FDYd1Q5oxevLfQPlHWNLSHRQQJFkBu4
 ZQfuwpvRzs9NmPIYXtugZFTyHSoE9TfnBSvMdBTZYJZOjUjJ9BCn+ZcY7E2z+LNbs+WEUI3QAB6
 fGgmCCX0bds86brWQzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140025
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 9/1/26 07:54, alistair23@gmail.com wrote:
> From: Djordje Todorovic <Djordje.Todorovic@htecgroup.com>
> 
> The board model supports up to 64 harts with MIPS CPS, MIPS GCR,
> MIPS CPC, AIA plic, and AIA clint devices. The model can create
> boot code, if there is no -bios parameter. We can specify -smp x,
> cores=y,thread=z.
> Ex: Use 4 cores and 2 threads with each core to
> have 8 smp cpus as follows.
>    qemu-system-riscv64 -cpu mips-p8700 \
>    -m 2G -M boston-aia \
>    -smp 8,cores=4,threads=2 -kernel fw_payload.bin \
>    -drive file=rootfs.ext2,format=raw -serial stdio
> 
> Signed-off-by: Chao-ying Fu <cfu@mips.com>
> Signed-off-by: Djordje Todorovic <djordje.todorovic@htecgroup.com>
> Acked-by: Daniel Henrique Barboza <dbarboza@ventanamicro.com>
> Acked-by: Alistair Francis <alistair.francis@wdc.com>
> Message-ID: <20260108134128.2218102-11-djordje.todorovic@htecgroup.com>
> Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
> ---
>   docs/system/riscv/mips.rst                  |  20 +
>   docs/system/target-riscv.rst                |   1 +
>   configs/devices/riscv64-softmmu/default.mak |   1 +
>   hw/riscv/boston-aia.c                       | 471 ++++++++++++++++++++
>   hw/riscv/Kconfig                            |   6 +
>   hw/riscv/meson.build                        |   1 +
>   6 files changed, 500 insertions(+)
>   create mode 100644 docs/system/riscv/mips.rst
>   create mode 100644 hw/riscv/boston-aia.c


> +enum boston_plat_reg {
> +    PLAT_FPGA_BUILD     = 0x00,
> +    PLAT_CORE_CL        = 0x04,
> +    PLAT_WRAPPER_CL     = 0x08,
> +    PLAT_SYSCLK_STATUS  = 0x0c,
> +    PLAT_SOFTRST_CTL    = 0x10,
> +#define PLAT_SOFTRST_CTL_SYSRESET       (1 << 4)
> +    PLAT_DDR3_STATUS    = 0x14,
> +#define PLAT_DDR3_STATUS_LOCKED         (1 << 0)
> +#define PLAT_DDR3_STATUS_CALIBRATED     (1 << 2)
> +#define PLAT_DDR3_INTERFACE_RESET       (1 << 3)
> +    PLAT_PCIE_STATUS    = 0x18,
> +#define PLAT_PCIE_STATUS_PCIE0_LOCKED   (1 << 0)
> +#define PLAT_PCIE_STATUS_PCIE1_LOCKED   (1 << 8)
> +#define PLAT_PCIE_STATUS_PCIE2_LOCKED   (1 << 16)
> +    PLAT_FLASH_CTL      = 0x1c,
> +    PLAT_SPARE0         = 0x20,
> +    PLAT_SPARE1         = 0x24,
> +    PLAT_SPARE2         = 0x28,
> +    PLAT_SPARE3         = 0x2c,
> +    PLAT_MMCM_DIV       = 0x30,
> +#define PLAT_MMCM_DIV_CLK0DIV_SHIFT     0
> +#define PLAT_MMCM_DIV_INPUT_SHIFT       8
> +#define PLAT_MMCM_DIV_MUL_SHIFT         16
> +#define PLAT_MMCM_DIV_CLK1DIV_SHIFT     24
> +    PLAT_BUILD_CFG      = 0x34,
> +#define PLAT_BUILD_CFG_IOCU_EN          (1 << 0)
> +#define PLAT_BUILD_CFG_PCIE0_EN         (1 << 1)
> +#define PLAT_BUILD_CFG_PCIE1_EN         (1 << 2)
> +#define PLAT_BUILD_CFG_PCIE2_EN         (1 << 3)
> +    PLAT_DDR_CFG        = 0x38,
> +#define PLAT_DDR_CFG_SIZE               (0xf << 0)
> +#define PLAT_DDR_CFG_MHZ                (0xfff << 4)
> +    PLAT_NOC_PCIE0_ADDR = 0x3c,
> +    PLAT_NOC_PCIE1_ADDR = 0x40,
> +    PLAT_NOC_PCIE2_ADDR = 0x44,
> +    PLAT_SYS_CTL        = 0x48,
> +};
> +
> +static void boston_lcd_event(void *opaque, QEMUChrEvent event)
> +{
> +    BostonState *s = opaque;
> +    if (event == CHR_EVENT_OPENED && !s->lcd_inited) {
> +        qemu_chr_fe_printf(&s->lcd_display, "        ");
> +        s->lcd_inited = true;
> +    }
> +}
> +
> +static uint64_t boston_lcd_read(void *opaque, hwaddr addr,
> +                                unsigned size)
> +{
> +    BostonState *s = opaque;
> +    uint64_t val = 0;
> +
> +    switch (size) {
> +    case 8:
> +        val |= (uint64_t)s->lcd_content[(addr + 7) & 0x7] << 56;
> +        val |= (uint64_t)s->lcd_content[(addr + 6) & 0x7] << 48;
> +        val |= (uint64_t)s->lcd_content[(addr + 5) & 0x7] << 40;
> +        val |= (uint64_t)s->lcd_content[(addr + 4) & 0x7] << 32;
> +        /* fall through */
> +    case 4:
> +        val |= (uint64_t)s->lcd_content[(addr + 3) & 0x7] << 24;
> +        val |= (uint64_t)s->lcd_content[(addr + 2) & 0x7] << 16;
> +        /* fall through */
> +    case 2:
> +        val |= (uint64_t)s->lcd_content[(addr + 1) & 0x7] << 8;
> +        /* fall through */
> +    case 1:
> +        val |= (uint64_t)s->lcd_content[(addr + 0) & 0x7];
> +        break;
> +    }
> +
> +    return val;
> +}
> +
> +static void boston_lcd_write(void *opaque, hwaddr addr,
> +                             uint64_t val, unsigned size)
> +{
> +    BostonState *s = opaque;
> +
> +    switch (size) {
> +    case 8:
> +        s->lcd_content[(addr + 7) & 0x7] = val >> 56;
> +        s->lcd_content[(addr + 6) & 0x7] = val >> 48;
> +        s->lcd_content[(addr + 5) & 0x7] = val >> 40;
> +        s->lcd_content[(addr + 4) & 0x7] = val >> 32;
> +        /* fall through */
> +    case 4:
> +        s->lcd_content[(addr + 3) & 0x7] = val >> 24;
> +        s->lcd_content[(addr + 2) & 0x7] = val >> 16;
> +        /* fall through */
> +    case 2:
> +        s->lcd_content[(addr + 1) & 0x7] = val >> 8;
> +        /* fall through */
> +    case 1:
> +        s->lcd_content[(addr + 0) & 0x7] = val;
> +        break;
> +    }
> +
> +    qemu_chr_fe_printf(&s->lcd_display,
> +                       "\r%-8.8s", s->lcd_content);
> +}
> +
> +static const MemoryRegionOps boston_lcd_ops = {
> +    .read = boston_lcd_read,
> +    .write = boston_lcd_write,
> +    .endianness = DEVICE_LITTLE_ENDIAN,
> +};
> +
> +static uint64_t boston_platreg_read(void *opaque, hwaddr addr,
> +                                    unsigned size)
> +{
> +    BostonState *s = opaque;
> +    uint32_t gic_freq, val;
> +
> +    switch (addr & 0xffff) {
> +    case PLAT_FPGA_BUILD:
> +    case PLAT_CORE_CL:
> +    case PLAT_WRAPPER_CL:
> +        return 0;
> +    case PLAT_DDR3_STATUS:
> +        return PLAT_DDR3_STATUS_LOCKED | PLAT_DDR3_STATUS_CALIBRATED
> +               | PLAT_DDR3_INTERFACE_RESET;
> +    case PLAT_MMCM_DIV:
> +        gic_freq = 25000000 / 1000000;
> +        val = gic_freq << PLAT_MMCM_DIV_INPUT_SHIFT;
> +        val |= 1 << PLAT_MMCM_DIV_MUL_SHIFT;
> +        val |= 1 << PLAT_MMCM_DIV_CLK0DIV_SHIFT;
> +        val |= 1 << PLAT_MMCM_DIV_CLK1DIV_SHIFT;
> +        return val;
> +    case PLAT_BUILD_CFG:
> +        val = PLAT_BUILD_CFG_PCIE0_EN;
> +        val |= PLAT_BUILD_CFG_PCIE1_EN;
> +        val |= PLAT_BUILD_CFG_PCIE2_EN;
> +        return val;
> +    case PLAT_DDR_CFG:
> +        val = s->mach->ram_size / GiB;
> +        assert(!(val & ~PLAT_DDR_CFG_SIZE));
> +        val |= PLAT_DDR_CFG_MHZ;
> +        return val;
> +    default:
> +        qemu_log_mask(LOG_UNIMP, "Read platform register 0x%" HWADDR_PRIx "\n",
> +                      addr & 0xffff);
> +        return 0;
> +    }
> +}
> +
> +static void boston_platreg_write(void *opaque, hwaddr addr,
> +                                 uint64_t val, unsigned size)
> +{
> +    if (size != 4) {
> +        qemu_log_mask(LOG_UNIMP, "%uB platform register write\n", size);
> +        return;
> +    }
> +
> +    switch (addr & 0xffff) {
> +    case PLAT_FPGA_BUILD:
> +    case PLAT_CORE_CL:
> +    case PLAT_WRAPPER_CL:
> +    case PLAT_DDR3_STATUS:
> +    case PLAT_PCIE_STATUS:
> +    case PLAT_MMCM_DIV:
> +    case PLAT_BUILD_CFG:
> +    case PLAT_DDR_CFG:
> +        /* read only */
> +        break;
> +    case PLAT_SOFTRST_CTL:
> +        if (val & PLAT_SOFTRST_CTL_SYSRESET) {
> +            qemu_system_reset_request(SHUTDOWN_CAUSE_GUEST_RESET);
> +        }
> +        break;
> +    default:
> +        qemu_log_mask(LOG_UNIMP, "Write platform register 0x%" HWADDR_PRIx
> +                      " = 0x%" PRIx64 "\n", addr & 0xffff, val);
> +        break;
> +    }
> +}
> +
> +static const MemoryRegionOps boston_platreg_ops = {
> +    .read = boston_platreg_read,
> +    .write = boston_platreg_write,
> +    .endianness = DEVICE_LITTLE_ENDIAN,
> +    .impl = {
> +        .min_access_size = 4,
> +        .max_access_size = 4,
> +    },
> +};

I note this code is duplication of hw/mips/boston.c.

