Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D440606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSdhNOQ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViMJR2A2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZBcW-0002Ra-Qr; Thu, 03 Dec 2026 13:33:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZBcT-0002QC-Ug
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 13:33:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZBcR-0008Oj-CP
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 13:33:25 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3ILW5N523472
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 18:33:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oHz7nTTzK2s8XYWVx3+RolfQ8FPZRZYiK8k+sXjlLfk=; b=TSdhNOQ1RWfrxz97
 930Mys/FJ4TQVcx/z1OApFmYuiF347a8sDH3YWhdG+tpycV+DWXvDZqepc+bVrNh
 bb8AVwYng1+NFU4m72LPgpnfrBIpRf7BIY6pCF11zJaZSjetsN7ULVKSZ3m4fmlN
 eq7ouG2RvAUa3RzHHZXVSJBSxIMQBAa/RZGHD3gp3oQ2sK4jNeEOKcCESmRa42JA
 R5dZPZtihcUtGtGVticxdllFu2pgI2bmxNe6vdDonk8t/+a3P6GF69GWwisUUoiG
 aXYPitHgTLOjvcg7ZZpAdlHmEQoMZ/dsTHld/FazMKFCefr+yiIT+USHiqNt88Dx
 WWEscA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c9aw2g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 18:33:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b44bcdb096so91307a91.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 10:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796322801; x=1796927601; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oHz7nTTzK2s8XYWVx3+RolfQ8FPZRZYiK8k+sXjlLfk=;
 b=ViMJR2A2SPCwEDGmnb/r+9QDDbIfBIHaCcZdXmnT5CLHFrjKvpeDZKHkP3rZP+Jh5S
 9/BD7/xH7jrHBvHS0aOrRK9JSrFJ2sLJ58OIUOyNGtSn4VYRAajK+PSfXftO53TyHhW+
 SetZO6crRjhe8VHXISj6VU/0KrK6Z5PtnwwcqpqfggxkGN4GfwfVPHiuJ46yM8gjP9tD
 Xyd3Nju5kyTYdeml0mnAB66n3KBloZbn+G9jjQLzl0Y+T9ltNMeCAGOULsVHgmINhJii
 izulHPgz9Ug4mxySlAS5ePiIxrnTajPUktRyjWM1MAEoHZ44rtrOgjqMspTn0UzDr/XH
 Dotg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796322801; x=1796927601;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oHz7nTTzK2s8XYWVx3+RolfQ8FPZRZYiK8k+sXjlLfk=;
 b=XUjhZTt9UCe6UftqgmD2nlnIrme3vFW4Ry0fODbdHycEjWvr/yUjmWcYuZpVXaFBZs
 kVvWHcFXPvCR23FfE9wMo/RkjCBlWlW99XOt+5Lx0qOyaoduzkAiEke2NrMS0O2k9u9q
 o3AG2vw56svxKaXzMnX65evZhkppzXOMBBU2HLcN5fUAhFHAhRGDlkwZxezzpLFKlaAr
 zd9guBH++FCaddJvksndI0qpiBnz9kRwBDHZ1SwiyuiKtTDPIRvLyrv5JPrk24JSAkRR
 mJHybaycoCp7LYU6JS3xwjNo/Cv4DqxSagLSIkgW4Ja2fpZJdR76Sf7qkE07LgQ0XBYh
 X9uQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGRJNPoGvs/h+2rw/jgMPkGBSv4jFPgox8/4VofJMShEmZ7souF6YE52gx9GaU8lCPcpedg5ZVZOAnq@nongnu.org
X-Gm-Message-State: APuU4Z+y+FacL1ULbJtrC126IhoIkIKeFZ9wRRnJGBnUTPPI40Tz0IkP
 csAih91/6AslBnagUUTS8qBKCGOE8LDL0IcoZyVcvWaFQ5byS52Ts5hsTKsgFUx+j5pAHSh23z5
 CcPMdlQosUfeslPz0pcp2XxoEgTRLLnPr6l78YgENmh4Cu9fNHeNeEshpeg==
X-Gm-Gg: AZFdTZeolp5LGDlLu6+lBAZ304Oe/wgJe7K/9C30wlEyDxhVw+aDw4CQFHwHJ4UfjKK
 +4xbeaH+A7d0WaS2rsGbhhER5lBEFQboMJ79ce8e1L7K9uHdoiFZQ4UlR1XcngZYdC/bGuidkI1
 7gJKy8rjjSnh30zPzfase6HbtWgnOc5ItyedAxE0ElnXltkDmypfe7wWAHBpIW7Vh3k2k5aFg9/
 3v2idyynbZ2vMaBU832wXal1sNAqUU8Zzzy5xKfomqv+JfiXW95S6hGwaexKXfYQfSeEErGUA/G
 ypJoqPEHJv3bCYsURRpAj8G7QI5E8owGkY20gc/1NPoeXwc5suwpsrHlrHlG28flPPp+B1dGHJV
 MnnwHiGeATMcL7Knjm+ESiG/aa42OUbCMyFKZUOuqs4gSxGTsix1mkLy5G2HMLZBD2OaLyfv2mx
 mQu7eh3ck=
X-Received: by 2002:a17:90b:3f0f:b0:3b4:1b37:ac89 with SMTP id
 98e67ed59e1d1-3b41c8ff71dmr63703876a91.34.1796322800557; 
 Thu, 03 Dec 2026 10:33:20 -0800 (PST)
X-Received: by 2002:a17:90b:3f0f:b0:3b4:1b37:ac89 with SMTP id
 98e67ed59e1d1-3b41c8ff71dmr63703840a91.34.1796322799929; 
 Thu, 03 Dec 2026 10:33:19 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e74esm5566722a91.6.2026.12.03.10.33.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 10:33:19 -0800 (PST)
Message-ID: <40ca6015-c1ea-4e83-8bea-cf4c5911f5c0@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:33:15 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] tests/tcg/riscv64: Add nested-PTE-read access-fault
 regression
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261126075350.13022-1-zhiwei_liu@linux.alibaba.com>
 <20261126075350.13022-3-zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126075350.13022-3-zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b11b5f1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=SRrdq9N9AAAA:8 a=K_Jj9v531VHe1_jctVIA:9 a=wek6cj1fPxVbWzS9:21
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: th9GV18D3Qst9R7lYbEoufSZhTW-at8l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MyBTYWx0ZWRfX21Glod6Y8rlp
 q5k9wSBIbTmEes9G+EydIBn4IqASZGmW64VYHcAQ17K36VFANjJvoMyWpxw/4lc2wmsED6Mgf7j
 Wa/kfCulbruosLTU3Iu7dhF+BcsnTEsLidk64OsWlgskCjofvIp4zdlFUpnq1wA7vKZq6tTEagI
 I3od0SWxynk/kD135gVwxB54fOWd7FRCMgbTTuh3w93O8SBs7X1FlXj5ww6P+2jJr/Pb46MuvdL
 ECbFRU+TRM4hPePhkB6XVlFLXi1rg07gFBkV/zBRJ0lgtfT/XB2wfr/let1ZRAAWDlUW8Zu+a4P
 v6/jhAUz6PTNocCz7ysxdUAJNr8V91aJ1Rov/le//GRNNgXB2NYKoauyky+iYLYRUENDndJPbj9
 62YcNBKS/oMdTJYCBeN4PYj925FxdPZnC+KAd1D6Wq3z9sUYQt3mCLJWacvsY0VFhoHA1J67pyo
 KhvpZ/j2hn44GUAU28A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MyBTYWx0ZWRfX2VZqAiQDeowj
 QUt8e43g4dZ2PKdowJ1Rk3wL1FF//+5FZn3iigwwWw+VEV2A7hKoGKaRfqjrH12TDWZQLzuOAUH
 U4kj9Um706n7QmbcVCr2fDQMtPTB8mY=
X-Proofpoint-GUID: th9GV18D3Qst9R7lYbEoufSZhTW-at8l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zhiwei!

On 11/26/2026 4:53 AM, LIU Zhiwei wrote:
> Add an H-extension regression test for the preceding VS PTE read fix.
> 
> While translating a guest virtual address, the VS-stage walker may need
> to read a PTE. Reading that PTE requires a G-stage translation. A PMP
> or PMA failure during this recursive walk must raise an access fault
> for the original fetch, load or store. It must not become a guest-page
> fault.
> 
> The test builds a small bare-metal setup and checks both outcomes:
> 
> - PMP/PMA failures during nested PTE reads report the original
>    access-fault type.
> - Genuine G-stage translation failures report guest-page faults.
> 
> For access faults, also check that mtval holds the original virtual
> address and mtval2 is zero.
> 
> Before the fix, the first PMP case incorrectly reported a guest-page
> fault and the test exited with failure code 2.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> AI-used-for: tests
> ---
>   tests/tcg/riscv64/system/meson.build         |   7 +
>   tests/tcg/riscv64/test-gstage-access-fault.S | 225 +++++++++++++++++++
>   2 files changed, 232 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-gstage-access-fault.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index 3c8b018d9e..645bc8576f 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -16,6 +16,13 @@ qemu_args = ['-M', 'virt',
>   
>   setup = {'cflags': cflags, 'qemu_args': qemu_args}
>   
> +tests += {
> +  'test-gstage-access-fault.S': {
> +    'cflags': cflags + ['-march=rv64ima_zicsr'],
> +    'qemu_args': ['-cpu', 'rv64,h=true,svade=false,svadu=false', qemu_args],
> +  },
> +}

I'm afraid this won't build.  At least in my machine:

$ make -C build -j 16 check
make: Entering directory '/local/mnt/workspace/qemu/build'
[1/90] Generating tests/tcg/riscv64-softmmu-test-gstage-access-fault.test with a custom command
FAILED: tests/tcg/riscv64-softmmu-test-gstage-access-fault.test
/usr/bin/riscv64-linux-gnu-gcc ../tests/tcg/riscv64/test-gstage-access-fault.S -o tests/tcg/riscv64-softmmu-test-gstage-access-fault.test -static -MMD -MF tests/tcg/riscv64-softmmu-test-gstage-access-fault.d -Wall -Werror -O0 -g -fno-strict-aliasing -fno-stack-protector -nostdlib -ffreestanding -Wa,--noexecstack -Wl,-T ../tests/tcg/riscv64/system/../semihost.ld -march=rv64ima_zicsr
cc1: error: requested ABI requires ‘-march’ to subsume the ‘D’ extension


I think the .S test requires RVD.  Adding 'G' to 'march' fixes it for me:

-    'cflags': cflags + ['-march=rv64ima_zicsr'],
+    'cflags': cflags + ['-march=rv64g_zicsr'],


Thanks,
Daniel


> +
>   tests += {
>     'doubletrap.S': setup + {'plugin_test': {'plugin': 'discons'}},
>     'interruptedmemory.S': setup + {'plugin_test': {'plugin': 'discons'}},
> diff --git a/tests/tcg/riscv64/test-gstage-access-fault.S b/tests/tcg/riscv64/test-gstage-access-fault.S
> new file mode 100644
> index 0000000000..61a0957270
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-gstage-access-fault.S
> @@ -0,0 +1,225 @@
> +/*
> + * Distinguish physical access faults from G-stage page faults.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +/*
> + * Nested-PTE-read test flow (virt with the H extension):
> + *
> + * 1. Set up the test environment.
> + *    Install an M-mode trap handler and disable delegation so every
> + *    exception is observed in M-mode. The handler records mcause in s1
> + *    and returns to the per-case continuation in s2. A failed CHECK
> + *    exits through semihosting with a unique code; success exits zero.
> + *
> + * 2. Create working VS-stage and G-stage mappings.
> + *    Build Sv39 VS tables mapping guest virtual address 0x4000 to guest
> + *    physical address 0x8000. Build Sv39x4 G-stage tables mapping the VS
> + *    page-table pages and final data page into RAM. Pre-set leaf A/D
> + *    bits so these read cases do not enter A/D write-back handling.
> + *    First verify that a normal load from 0x4000 succeeds.
> + *
> + * 3. Check PMP failures during nested PTE reads.
> + *    TRY_DATA uses MPRV/MPV for guest loads and stores. TRY_FETCH uses
> + *    mret to enter VS-mode and fetch from the same virtual address.
> + *    Deny reads of the G-stage root page, G_ROOT, with PMP. A load,
> + *    store and fetch must report access-fault causes 5, 7 and 1,
> + *    respectively. CHECK also requires mtval == 0x4000 and mtval2 == 0.
> + *    As a control, deny reads of the translated VS leaf PTE page and
> + *    require the guest load to report the same load access fault.
> + *
> + * 4. Check genuine G-stage translation failures.
> + *    Restore PMP access, then invalidate the G-stage mapping of the VS
> + *    root page. Require guest-page-fault causes 21, 23 and 20 for load,
> + *    store and fetch. Restore the mapping afterward. WRITE_PTE issues
> + *    HFENCE.VVMA and HFENCE.GVMA so stale translations cannot hide the
> + *    page-table changes.
> + *
> + * 5. Check PMA failures during nested PTE reads.
> + *    Point hgatp at the unmapped physical root address 0x90000000 and
> + *    repeat the load, store and fetch checks. The recursive walk must
> + *    return TRANSLATE_PMA_FAIL for the inaccessible physical PTE read,
> + *    rather than a normal G-stage mapping failure. Require the original
> + *    access-fault causes and the same mtval/mtval2 checks as in step 3.
> + *
> + * 6. Verify recovery.
> + *    Restore valid VS-stage and G-stage translation state, then confirm
> + *    that a normal load succeeds again before exiting with zero.
> + *    Keep the shared helpers and failure-code layout suitable for later
> + *    A/D-update and direct G-stage test extensions.
> + */
> +
> +        .option norvc
> +        .equ MPRV, (1 << 17)
> +        .equ MPV, (1 << 39)
> +        .equ MPP_S, (1 << 11)
> +        .equ MPP_M, (3 << 11)
> +        .equ VS_ROOT, 0x80400000
> +        .equ VS_L1, 0x80401000
> +        .equ VS_L0, 0x80402000
> +        .equ G_ROOT, 0x80404000
> +        .equ G_L1, 0x80408000
> +        .equ G_L0, 0x80409000
> +        .equ DATA, 0x80500000
> +
> +        .macro PMP_ALL
> +        csrw pmpcfg0, zero
> +        li t0, -1
> +        csrw pmpaddr0, t0
> +        li t0, 0x1f
> +        csrw pmpcfg0, t0
> +        .endm
> +
> +        /* A higher-priority 4 KiB region, with a catch-all RWX region. */
> +        .macro PMP_PAGE address, permissions
> +        csrw pmpcfg0, zero
> +        li t0, ((\address >> 2) | 0x1ff)
> +        csrw pmpaddr0, t0
> +        li t0, -1
> +        csrw pmpaddr1, t0
> +        li t0, (0x1f00 | 0x18 | \permissions)
> +        csrw pmpcfg0, t0
> +        .endm
> +
> +        .macro WRITE_PTE address, value
> +        li t0, \address
> +        li t1, \value
> +        sd t1, 0(t0)
> +        /* HFENCE.VVMA and HFENCE.GVMA for VS- and G-stage changes. */
> +        .insn r 0x73, 0, 0x11, x0, x0, x0
> +        .insn r 0x73, 0, 0x31, x0, x0, x0
> +        .endm
> +
> +        /* The original faulting address is always GVA 0x4000. */
> +        .macro CHECK cause, code
> +        li a0, \code
> +        li t0, \cause
> +        bne s1, t0, fail
> +        .if \cause != 0
> +        csrr t0, mtval
> +        li t1, 0x4000
> +        bne t0, t1, fail
> +        .endif
> +        .if (\cause == 1) || (\cause == 5) || (\cause == 7)
> +        csrr t0, mtval2
> +        bnez t0, fail
> +        .endif
> +        .endm
> +
> +        .macro TRY_DATA store, cause, code
> +        li s1, 0
> +        lla s2, .Lresume\@
> +        li a3, 0x4000
> +        li t0, MPP_M
> +        csrc mstatus, t0
> +        li t0, MPP_S | MPRV | MPV
> +        csrs mstatus, t0
> +        .if \store
> +        sw zero, 0(a3)
> +        .else
> +        lw t4, 0(a3)
> +        .endif
> +.Lresume\@:
> +        li t0, MPRV | MPV
> +        csrc mstatus, t0
> +        CHECK \cause, \code
> +        .endm
> +
> +        .macro TRY_FETCH cause, code
> +        li s1, 0
> +        lla s2, .Lresume\@
> +        li t0, MPP_M | MPRV | MPV
> +        csrc mstatus, t0
> +        li t0, MPP_S | MPV
> +        csrs mstatus, t0
> +        li t0, 0x4000
> +        csrw mepc, t0
> +        mret
> +.Lresume\@:
> +        CHECK \cause, \code
> +        .endm
> +
> +        .text
> +        .global _start
> +_start:
> +        lla t0, trap
> +        csrw mtvec, t0
> +        csrw medeleg, zero
> +        PMP_ALL
> +
> +        /* VS Sv39 maps VA 0x4000 to GPA 0x8000, using guest PPNs 4/5/6. */
> +        WRITE_PTE VS_ROOT, 0x1401
> +        WRITE_PTE VS_L1, 0x1801
> +        WRITE_PTE (VS_L0 + 0x20), 0x20cf
> +
> +        /* Sv39x4 maps the three VS page tables and the final data page. */
> +        WRITE_PTE G_ROOT, (((G_L1 >> 12) << 10) | 1)
> +        WRITE_PTE G_L1, (((G_L0 >> 12) << 10) | 1)
> +        WRITE_PTE (G_L0 + 0x20), (((VS_ROOT >> 12) << 10) | 0xdf)
> +        WRITE_PTE (G_L0 + 0x28), (((VS_L1 >> 12) << 10) | 0xdf)
> +        WRITE_PTE (G_L0 + 0x30), (((VS_L0 >> 12) << 10) | 0xdf)
> +        WRITE_PTE (G_L0 + 0x40), (((DATA >> 12) << 10) | 0xdf)
> +        li t0, 0x8000000000000004
> +        csrw vsatp, t0
> +        li t0, (0x8000000000000000 | (G_ROOT >> 12))
> +        csrw hgatp, t0
> +        TRY_DATA 0, 0, 1
> +
> +        /* PMP denial while recursively reading a G-stage PTE. */
> +        PMP_PAGE G_ROOT, 0
> +        TRY_DATA 0, 5, 2
> +        TRY_DATA 1, 7, 3
> +        TRY_FETCH 1, 4
> +
> +        /* A denial of the translated VS PTE is also an access fault. */
> +        PMP_PAGE VS_L0, 0
> +        TRY_DATA 0, 5, 5
> +        PMP_ALL
> +
> +        /* A genuine G-stage mapping failure must remain a guest-page fault. */
> +        WRITE_PTE (G_L0 + 0x20), 0
> +        TRY_DATA 0, 21, 6
> +        TRY_DATA 1, 23, 7
> +        TRY_FETCH 20, 8
> +        WRITE_PTE (G_L0 + 0x20), (((VS_ROOT >> 12) << 10) | 0xdf)
> +
> +        /* An unmapped physical G-stage root produces PMA access faults. */
> +        li t0, 0x8000000000090000
> +        csrw hgatp, t0
> +        TRY_DATA 0, 5, 12
> +        TRY_DATA 1, 7, 13
> +        TRY_FETCH 1, 14
> +
> +        li t0, 0x8000000000000004
> +        csrw vsatp, t0
> +        li t0, (0x8000000000000000 | (G_ROOT >> 12))
> +        csrw hgatp, t0
> +        TRY_DATA 0, 0, 16
> +        li a0, 0
> +fail:
> +        lla a1, semiargs
> +        li t0, 0x20026
> +        sd t0, 0(a1)
> +        sd a0, 8(a1)
> +        li a0, 0x20
> +        .balign 16
> +        slli zero, zero, 0x1f
> +        ebreak
> +        srai zero, zero, 0x7
> +        j .
> +
> +        .balign 4
> +trap:
> +        csrr s1, mcause
> +        csrw mepc, s2
> +        li t0, MPP_M | MPRV | MPV
> +        csrc mstatus, t0
> +        li t0, MPP_M
> +        csrs mstatus, t0
> +        mret
> +
> +        .data
> +        .balign 8
> +semiargs:
> +        .space 16


