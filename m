Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF767606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irZEES2C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TazbEQ+1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfgdm-00067f-Uu; Mon, 21 Dec 2026 11:53:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgdY-0005ry-PW
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:53:26 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgdT-0001Px-Lr
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:53:24 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFRDE13998437
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:53:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZdFnTKfOY1o1jWmD3LwHUSHXZ5Nu1JzQ6GCLqeD6BU8=; b=irZEES2C8Cl/8QtC
 PCNQgVHARzqdK5VVBrNl8IgMj/tuzyCHUQibgUZlRUM7/J2sFPilap1tw1oEk8dT
 9xMWCUQqBce4DE2TroK8rlId46gTfHGUlfjBGMP31H7Chzen07grCiUg//r5XgC5
 nhjZRLQlZ+HOqx2cReIafRA1EZQ0t2i/62HCdoYiHxbnGpQ/f2Uztp4+uD/+ToDs
 rB+CTC1ZcBYr0hAywSaUmeP6lYwaLva+oMNsysWQaLSeF6Ovq7ACrvG/IjZplOSw
 pbSfJXe8dnRB8ZuUqfOA8YWLqB6KgNPVRO7xxo81IXLk5AlJRxLzvRtGpiyuqlDf
 JPXD8Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyh4hw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:53:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9531089004bso77399885a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 08:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797871998; x=1798476798; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZdFnTKfOY1o1jWmD3LwHUSHXZ5Nu1JzQ6GCLqeD6BU8=;
 b=TazbEQ+17Ncc7eTEOYhRDebalBacH7FyoZ3oEoRKvkzGU8z324yhN5C50XOWA/vreh
 Qkr3qcn5lNRj6tPJj7ODFp975w2AFLQZlZdnUKV4XUfxVAfnxfrTnMuJfTdP2kMWM2B8
 oXKmXQEH4d7kwG8RfU3NDtErO+fLwnsto1VHGZ6wEy5ltdFxQZCuA6QTX5+CIYk0Ci2Q
 Q9U1S3HBU9ojqIABCWZ8wJpF2P95oxB5Y95ljBa3E041JBm9MlnJy5rzD5EPEWqx3UjE
 ILw9kGiifcbpHL2DPmU8usD94krrbMB9eQ5yOX2OflkLqnNogtvc4XgWQqQfN4W+op8B
 gs0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871998; x=1798476798;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZdFnTKfOY1o1jWmD3LwHUSHXZ5Nu1JzQ6GCLqeD6BU8=;
 b=Et0C/3a7zoSZEqiMSQPD7T6ELCOtdAM4dmDDIMCgzMNqLXa9veU7JKggF4XaI6jS+H
 730CR2iKRlrQw4MAa7e1vYFrbdykZ6umccW4QLG/1glNWY6Fe9DT5KxfphzrORrSbqzf
 5iLZtfeLTXk39lYnGnq9f3r8/wI3pQfGHbpMAxLqkNoKUkhPa3P5v7dcE9Ma77kT+eft
 zPOacnelBIedmjtZfkIskajrEVLnBhLX1WschCCFNy+NqNyjTj0xUECOvZL0BwM8weLF
 8IBLutsol9/jC6vL7kMe4PNXr/CaGCZQz5I8MNkGohO2584/lSNorUSCZ/LKEJuvZw3q
 2/Eg==
X-Forwarded-Encrypted: i=1;
 AL+hErHy4KW7hihgWP0xZa5hF3t1f5JmRoMq1oPTdIqalutaIm95gtq26KgiLs68EOe7pOVVQvPoVtUNqQsX@nongnu.org
X-Gm-Message-State: AB4q+uF5eI4E6S2E+w10wvljZjZi0jwaOrhdO+Y+hMk9xowLj/paaXnU
 u31TatAsiGA79dM6SpdwFHPlB8BGc2yWkDgMUKYuRpBKhh4hOaBS11OlrobDcBVuGCsHllMoYc0
 iNyIaKd07nUD3QVy35veI9wCen3Uap2EpEHdwDUlivAWRxaLPS46b8yrO0l6f4ntFSw==
X-Gm-Gg: AZFdTZcEQE0lCY8gIxWQtLUTrP00Lj3mZTIa5nSEBKQoTpcdt+8pOGSjdZLA7fI6BWE
 +Tb/hkR8x5fBYv+gf8pt2gzOkiY+0K/JT9vy0IzyUTOlSbh5j6Oo9tU+NWuPNYGuS8U3ax4kP93
 9i8M9ZBzgEF0t9nLzwjFSE405pgIfeNowvcG+7OUx3I4Kt6orNYrnusw4aRNtGrRQ/Sg3JLqBZH
 eXCigmmS+4x4m2dNlh8cStHc4WqrHKjfckfbw34V1TMgv0F+5xwetzWfiel+h/kY+Gsneq5UpRR
 mav/Ndto+IxGQJSmAyqIxu6m1P1jHV6yrGtYbaws1FhloLf84F86jqPXaTw/+HuMejwohZZl5xe
 6hd6/AsjrmADz7pVHJCzkEabTSkvqeqEmhUxfWbjMeKHGFfBiUavnH3sxPw3urTBYtBHXTYLet4
 5Lk9W5kWkQA6WoKjcQSA==
X-Received: by 2002:a05:620a:450b:b0:93e:6481:c8e0 with SMTP id
 af79cd13be357-9559eaf3c03mr109968785a.10.1797871997525; 
 Mon, 21 Dec 2026 08:53:17 -0800 (PST)
X-Received: by 2002:a05:620a:450b:b0:93e:6481:c8e0 with SMTP id
 af79cd13be357-9559eaf3c03mr109964585a.10.1797871997007; 
 Mon, 21 Dec 2026 08:53:17 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dfee9c40sm597967585a.34.2026.12.21.08.53.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 08:53:16 -0800 (PST)
Message-ID: <fecbd4aa-a816-4e14-bbdf-ebcf86afc395@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:53:13 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] tests/tcg/riscv64: test Zalasr load release ordering
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Tao Tang
 <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
 <20261219-fix-riscv-memory-ordering-20261211-v1-5-f14e5172d1bb@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261219-fix-riscv-memory-ordering-20261211-v1-5-f14e5172d1bb@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX4s1JjEcvQ1Ke
 rDAEHRp3JVxuSkZn2SEHhwtX/eRGZOnvoWn4Yvaq9YEj6wy2TlWwQOCMdat3C8xekUJCYNJsOgD
 mESNmJ49GyM7aerVBdbZdfG8UjSyPcA=
X-Proofpoint-GUID: T0z5iBfNTIyrZ0BYIk4aRnBo62PeTiVX
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b29597e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=h-hUOV1qwodXPJ8qngsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX90Nj2Q/+FHMY
 /UuObeDftW9rntcfx8jzTkd7/3E8A9sJxqiyL4PDp2EKAqwQx4R0pIR9mM6gfKwXMqDeSscGCtw
 ZJ1uqf/ow/1c1RuVcftTwSt+XuG2brWJ4cyROYXZYJopkN9i8q/DfQ4yd4wFKwceQGlgANK41AP
 W0J7NEf4W3NPT4JgnHPSRQOTZEldGHJU6RUgM7MqCGkuoORG8SUmIzoP+oM1BoQEItfAJog5kff
 nBNd5zk5QAVnhP2CuwfPyJtSlDGC/Rs91+1sdBftOdu94B5LwI67dAFfkTuK6L2A2zYULnJY61/
 WMZjQWKs4dg1hequzRy8so1Lx35tqRU1ATESIuflln04EQcQlujBMkBvcu7eBcycjakHTc+4AW6
 ZngIIrABElDi0Se/VsrL1qxaZoYY33NmLQr+CwpknUUlqi/GI15+xgO/0+uah2jaWSfs0epuBMw
 JRGPx+d1KcJhgmuhb6A==
X-Proofpoint-ORIG-GUID: T0z5iBfNTIyrZ0BYIk4aRnBo62PeTiVX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041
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



On 12/18/2026 11:27 PM, WX Chen wrote:
> Add tests for zalasr load release ordering, which requires R->R and
> W->R ordering. The corresponding instruction is l{b,h,w,d}.aqrl.
> SB(Store Buffering) for W->R.
> MP(Message Passing) for R->R.
> 
> Run this test on RK3576, Aarch64 Linux 6.1.118, 1000000 iterations.
> Here's the result:
>          Before fix          After fix
> SB      24804 (2.4804%)     0 (0%)
> MP        818 (0.0818%)     0 (0%)
> 
> AI-used-for: tests
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/meson.build   |   4 ++
>   tests/tcg/riscv64/test-zalasr.c | 150 ++++++++++++++++++++++++++++++++++++++++
>   2 files changed, 154 insertions(+)
> 
> diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
> index 0eae651d7b91472c323aecfee3faa58a8e28810e..07e695b9fe2b1485c614a7e04381cab8e174c0c9 100644
> --- a/tests/tcg/riscv64/meson.build
> +++ b/tests/tcg/riscv64/meson.build
> @@ -17,6 +17,10 @@ tests += {
>       'cflags': ['-nostdlib'],
>       'qemu_args': ['-cpu', 'rv64,c=false'],
>     },
> +  'test-zalasr.c': {
> +    'cflags': ['-pthread'],
> +    'qemu_args': ['-cpu', 'rv64,zalasr=true,ztso=false'],
> +  },
>   }
>   
>   tests += {
> diff --git a/tests/tcg/riscv64/test-zalasr.c b/tests/tcg/riscv64/test-zalasr.c
> new file mode 100644
> index 0000000000000000000000000000000000000000..cb0bea89ecf41282a8acad6d9ed2f9d614ed11e0
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-zalasr.c
> @@ -0,0 +1,150 @@
> +/*
> + * Test release ordering of Zalasr loads (RVWMO rule 6).
> + *
> + * Store buffering (W->R): each thread stores 1 to one location and
> + * reads the other with lw.aqrl. Both loads cannot read zero.
> + *
> + * Message passing (R->R): the writer orders its stores to x and y
> + * with fence w,w. If the reader sees y = 1, its subsequent lw.aqrl
> + * must see x = 1.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include <stdio.h>
> +#include <assert.h>
> +#include <stdint.h>
> +#include <pthread.h>
> +#include <sched.h>
> +
> +#define ROUNDS 100000
> +
> +static _Alignas(128) uint32_t x;
> +static _Alignas(128) uint32_t y;
> +
> +static struct {
> +    _Alignas(128) unsigned int seq;
> +    uint32_t value;
> +} peer[2];
> +
> +static unsigned int sb_failures, mp_failures;
> +
> +static void sync_peer(unsigned int thread_id, unsigned int seq)
> +{
> +    unsigned int spins = 0;
> +
> +    __atomic_store_n(&peer[thread_id].seq, seq, __ATOMIC_RELEASE);
> +    while (__atomic_load_n(&peer[1 - thread_id].seq, __ATOMIC_ACQUIRE) < seq) {
> +        /* Let the peer run if both threads share a CPU. */
> +        if (++spins == 256) {
> +            sched_yield();
> +            spins = 0;
> +        }
> +    }
> +}
> +
> +/*
> + * Delay the first access without changing its address. Keep the
> + * address of the following lw.aqrl independent of the multiplies.
> + */
> +static const volatile uintptr_t factor = 1;
> +#define DELAY_ADDR ".rept 8\n\t"                    \
> +                   "mul %[addr], %[addr], %[k]\n\t" \
> +                   ".endr\n\t"
> +
> +static uint32_t sb_access(const uint32_t *src, uint32_t *dst)
> +{
> +    uint32_t value;
> +
> +    /* Encode lw.aqrl %[value], (%[src]) for assemblers without Zalasr. */
> +    asm volatile(DELAY_ADDR
> +                 "sw %[one], 0(%[addr])\n\t"
> +                 ".insn r 0x2f, 2, 0x1b, %[value], %[src], x0"
> +                 : [addr] "+&r" (dst), [value] "=r" (value)
> +                 : [k] "r" (factor), [one] "r" (1), [src] "r" (src)
> +                 : "memory");
> +    return value;
> +}
> +
> +static void mp_read(void)
> +{
> +    uint32_t *addr = &y;
> +    uint32_t r0, r1;
> +
> +    /* The release annotation on lw.aqrl must order the two loads. */
> +    asm volatile(DELAY_ADDR
> +                 "lw %[r0], 0(%[addr])\n\t"
> +                 ".insn r 0x2f, 2, 0x1b, %[r1], %[x], x0"
> +                 : [addr] "+&r" (addr), [r0] "=&r" (r0), [r1] "=r" (r1)
> +                 : [k] "r" (factor), [x] "r" (&x)
> +                 : "memory");
> +
> +    if (r0 == 1 && r1 == 0) {
> +        mp_failures++;
> +    }
> +}
> +
> +static void mp_write(void)
> +{
> +    asm volatile("sw %[one], 0(%[x])\n\t"
> +                 "fence w, w\n\t"
> +                 "sw %[one], 0(%[y])\n\t"
> +                 :
> +                 : [one] "r" (1), [x] "r" (&x), [y] "r" (&y)
> +                 : "memory");
> +}
> +
> +static void *worker(void *arg)
> +{
> +    unsigned int id = (uintptr_t)arg;
> +    unsigned int seq = 0;
> +    uint32_t *src = id ? &x : &y;
> +    uint32_t *dst = id ? &y : &x;
> +
> +    for (int round = 0; round < ROUNDS; ++round) {
> +        *src = 0;
> +        sync_peer(id, ++seq);
> +
> +        peer[id].value = sb_access(src, dst);
> +
> +        sync_peer(id, ++seq);
> +
> +        if (!id && peer[0].value == 0 && peer[1].value == 0) {
> +            sb_failures++;
> +        }
> +    }
> +
> +    for (int round = 0; round < ROUNDS; ++round) {
> +        *src = 0;
> +        sync_peer(id, ++seq);
> +        if (id) {
> +            mp_read();
> +        } else {
> +            mp_write();
> +        }
> +        sync_peer(id, ++seq);
> +    }
> +    return NULL;
> +}
> +
> +int main(void)
> +{
> +    pthread_t thread;
> +    int ret;
> +
> +    ret = pthread_create(&thread, NULL, worker, (void *)1);
> +    assert(ret == 0);
> +    worker(NULL);
> +    ret = pthread_join(thread, NULL);
> +    assert(ret == 0);
> +
> +    if (sb_failures) {
> +        fprintf(stderr, "Zalasr SB: r1=0, r2=0 in %u of %d samples\n",
> +                sb_failures, ROUNDS);
> +    }
> +    if (mp_failures) {
> +        fprintf(stderr, "Zalasr MP: y=1, x=0 in %u of %d samples\n",
> +                mp_failures, ROUNDS);
> +    }
> +    return sb_failures || mp_failures;
> +}
> 


