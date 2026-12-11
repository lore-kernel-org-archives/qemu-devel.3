Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3CB606A329
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZWoIZMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AEm3/NFL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4bk-0007Id-Ec; Fri, 11 Dec 2026 12:40:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4bJ-0006ru-Ib
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:40:14 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc4bG-0007AO-SX
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:40:09 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuet51221749
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:40:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /zRJkBS1pbYlNI1x3DLchA9SBhQHy4ntroTfsUEEt5g=; b=kZWoIZMBgwxOH1A/
 E0bmyM7QpOtHJaPChThtDLVdno8JA/bDlaazerQa0n+IPMT1fUgbYdlBHzA4dQ5x
 h8O0Xt5BzBT9hONOBU54vfEWSQ7NIsxJXgvch6CAjKkDK9EhD4rAs+OQpU8nSTt4
 CC1BSllw10FU6kdG26M60Sgm9BuzEeEeI4MuqqwQazxMFlo0XXG4MN9vXTF5GbMr
 2x4WOoRYAETSCJdd7aCazs9GWdPUfPqCFhm6hoUSyQz/ZrPaP5XVtuEM9iYDkLea
 l8vJBnYwHcj6zmwdR8yG40afoL4r398cf1B87Y8mNFvaowUD+nrjmJzBFfDz1YGi
 An2OXw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8jj0x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:40:05 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923d6121736so24217326d6.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797010804; x=1797615604; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/zRJkBS1pbYlNI1x3DLchA9SBhQHy4ntroTfsUEEt5g=;
 b=AEm3/NFLLOXe8hn2DoiLTP6SWyshYmQYdFHQI/Cjn+29mpjYYmM3soY0muFAp3By1d
 cL615rmIXMGp8tVUU/sI8Xh/LcpB+WMn72WOyBkpwArUi6Iz36Wrj83deL4TzgkOIu5g
 zT64l2oEurDRIoqPmkpGwFLaBsPAhn18GHBnGKu9m52eCDWsd0hb1YhBUmMcjqHxfULv
 zgniWHW+v+zy35B0R711mBs9kb58p6dpsebIX02Q2KUIw4Z1M/ErtpYd+28xqyqZn3BV
 UtUwobIwz3yVbfAm1y6n28vXgTKmCT99IJMAbcXnTSD+7FVb0ISEFTRvG0S5y1Ou4YIw
 tnvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010804; x=1797615604;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/zRJkBS1pbYlNI1x3DLchA9SBhQHy4ntroTfsUEEt5g=;
 b=SBvOmas9UF13LWlZnQW+5uO5t2yi8ZXtnf0WU8Oo44fU9U+JN+k843oJTN84t2tAPx
 E3KY8/csmB4j4LRnso8sKz396vr8dVZYvuwBjcfAeXDAUiuOkP6m55b5sFLHYIFb4Uft
 vWfZjxk+T3Rd/e7tZvcXF4bxZ+QgInIc0U79sm7fJqwxnVvBbhO7g7HHWj0SD3Fp9KlW
 hO9cG3vy72hzyUVmjV+jaQgxkv2K8iVnoVctyUFB7CigWJlfMadJhGn1XxT1nfEuaMYn
 /i/qWT+KXhKOvp+PUsFo5TLab+FLJBeJW/Gi2cTmc3NpZV2rc6JvcoC+RTSf9oyNEUag
 GXVw==
X-Forwarded-Encrypted: i=1;
 AL+hErEj7CqvgyVoFqY1hX62Mgi1Gf2YT41DdWSenZWjKrAqKe+QJjLeGgW/VIVIfzHXVo8bg20mJhX/9QLz@nongnu.org
X-Gm-Message-State: APuU4Z8H6aLTMJroY3UIsRCmE6jfNUwiYO5hfBdFsIdUECrhYnxtP2qn
 NyabziHdQaS3pKfNPQOzXOaZU53pkHsEjbDYIKtd2kZxZepPQLPgvw5TXjz9juAMTN5CAx0qDhK
 1roJd0WXldhrPusQNXSH+5NphiHXDIpgL+s9+Qj+DhCc4J8RTCF/oEJ6nmg==
X-Gm-Gg: AZFdTZewnOgxSjjxS626geCHlcSp0WyyTaVaA02rf9vX6Fjp1EQT6bqRSfO6Jnqqukx
 2GdNNMqBjBIW2ev6KgcgSIyYNvO2r+f6wuS+f7G+VE40CZ3oqSHqRgLx6VxgA7ir+MBf2JmXBE+
 ZGzUuS8lleGrJG5J0L9Ujec6mTLBXR2+ksRdECFIfm3RhxJrg6ATTSqNhsIh6mXiodPy+cHdv/P
 GRVMOfZS+Q/IMR2pewJfH5kbYnOMWRp1maTw3c7GvYBbmqFKm5FSl3PxKH6bsajFJRM4PJqnY2P
 xeQeYyk70o4DBJs8T4HJCDFiDSm6tkrmp5scufuNPMbza/zmIvqU60eBC7XKwN3ciVCGoX/WvYL
 gEYLrCD9hqZMsdcLHHdXrHMUa1RYJxxPi9/7zYGz3WK0dBSQ63uuHa81G5kpwlvl4SvJALdfkrZ
 08Pwst9uPDVA==
X-Received: by 2002:a05:620a:28c7:b0:949:f895:1845 with SMTP id
 af79cd13be357-94ae6e3cf6dmr520823485a.74.1797010803979; 
 Fri, 11 Dec 2026 09:40:03 -0800 (PST)
X-Received: by 2002:a05:620a:28c7:b0:949:f895:1845 with SMTP id
 af79cd13be357-94ae6e3cf6dmr520816185a.74.1797010803258; 
 Fri, 11 Dec 2026 09:40:03 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae4c01c7bsm282643985a.23.2026.12.11.09.40.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:40:02 -0800 (PST)
Message-ID: <2f420d29-9d08-47b4-9460-abe80f9684bc@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:39:59 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/4] target/riscv: [ms]cause tcg tests for x-rv128
To: frederic.petrot@univ-grenoble-alpes.fr, qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, peter.maydell@linaro.org, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
References: <20261203192759.470258-1-frederic.petrot@univ-grenoble-alpes.fr>
 <20261203192759.470258-5-frederic.petrot@univ-grenoble-alpes.fr>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203192759.470258-5-frederic.petrot@univ-grenoble-alpes.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX9bc/YIrci+WU
 R4UspFkGlnaX5p2ACIJWmBmrfaXll4JDdjPRvKzP+h6/hbtQju7JmKZ0dzxuWbvQ0j/kLQqTSz9
 hk4Tqqz97H+YXIspTYf7fKgFnG1oRW0BwKQbqPGu/54SnS1HAyyCIwsyCAiXp3F2lhZVBRUuWQ1
 z8e37r6Z3IYM8ayaoqR5r+h5p5FlLmlRbL++jx1FyAGbdavK1pC41NkJ3cq+6IBKYwdaozKXor0
 Tcp7sMXRXvc2sqOPtCYkU8Id6MeCieE5w7AGNMxYumfZT5l9Mtc6geJ22mjV2w803oogqzSvvOp
 ei3vZsKDHYGmc2Ghwrouo8NXnv5gnGphH/7wXs/Ap+3sste1ow4BxympINMVhKbbB3aW+kScbEe
 QDAFDyGFdXKjw2nVhhF3OBv4xzwOja5psopmCFI0zpq9asMBbWcSD8NXrhgmGwZM76LU1ilBQvn
 TRx64uzv8ncVvsYu6ag==
X-Proofpoint-ORIG-GUID: _YBaGfeg2Vgv3Mjg6NTpFzM5u1U4Ubwz
X-Proofpoint-GUID: _YBaGfeg2Vgv3Mjg6NTpFzM5u1U4Ubwz
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c3575 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=h7KggpOSDvJNWUNNbP4A:9 a=exOxqXt-cvd56-kP:21
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX/svrpHxxifD9
 sYq09ae0rKWV0kEUSW3LtIE6KV4SX5lqDBsTCUqM1zQyC7uejbQZZg0+RcNN5BylIUfkfK6M7IS
 70qkimeeYewyXVcyEW9L8uogHUR0qr8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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



On 12/3/2026 4:27 PM, frederic.petrot@univ-grenoble-alpes.fr wrote:
> From: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> 
> Add tcg tests for the rv128 mcause and scause registers.
> This mainly checks the behavior of the read and write instructions,
> as other exceptions (at least in s-mode) are catched by the
> semihosting mechanism.
> 
> Signed-off-by: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/system/meson.build  |  14 ++++
>   tests/tcg/riscv64/test-rv128-mcause.S | 101 ++++++++++++++++++++++++++
>   tests/tcg/riscv64/test-rv128-scause.S |  94 ++++++++++++++++++++++++
>   3 files changed, 209 insertions(+)
>   create mode 100644 tests/tcg/riscv64/test-rv128-mcause.S
>   create mode 100644 tests/tcg/riscv64/test-rv128-scause.S
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index 9edab1fd7a..e267fb25ab 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -53,6 +53,20 @@ tests += {
>     }
>   }
>   
> +tests += {
> +  'test-rv128-mcause.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'x-rv128', qemu_args],
> +  }
> +}
> +
> +tests += {
> +  'test-rv128-scause.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'x-rv128', qemu_args],
> +  }
> +}
> +
>   tests += {
>     'test-vle32ff.S': {
>       'cflags': cflags + ['-march=rv64gcv'],
> diff --git a/tests/tcg/riscv64/test-rv128-mcause.S b/tests/tcg/riscv64/test-rv128-mcause.S
> new file mode 100644
> index 0000000000..5dd7b543e1
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-rv128-mcause.S
> @@ -0,0 +1,101 @@
> +/*
> + * Test rv128 mcause update and access
> + * Author: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#define slli(rd, rs1, imm) .insn i  0b0010011, 0b001, rd, rs1, imm & 0b1111111
> +#define srli(rd, rs1, imm) .insn i  0b0010011, 0b101, rd, rs1, imm & 0b1111111
> +
> +    .option norvc
> +
> +    .text
> +    .globl _start
> +_start:
> +    csrr    s0, misa
> +    srli    (s1, s0, 126)
> +    li      s0, 3
> +    bne     s1, s0, fail
> +
> +    # Check UXL and SXL are set to RV128 too
> +    csrr    s0, mstatus
> +    srli    (s1, s0, 32)
> +    andi    s1, s1, 0xf
> +    li      s0, 0xf
> +    bne     s1, s0, fail
> +
> +    # Write some values in mcause (wlrl)
> +    # 13 is valid for both interruptions and exceptions
> +    li      s0, 13
> +    csrw    mcause, s0
> +    csrr    s1, mcause
> +    bne     s1, s0, fail
> +
> +    li      s1, 1
> +    slli    (s1, s1, 127)
> +    or      s1, s1, s0
> +    csrw    mcause, s1
> +    csrr    s0, mcause
> +    bne     s1, s0, fail
> +
> +    # Write an illegal value, but as for the 32/64-bit versions,
> +    # we keep it as it is
> +    li      s1, -1
> +    csrw    mcause, s1
> +    csrr    s0, mcause
> +    bne     s1, s0, fail
> +
> +    # Set the trap vector
> +    la       s0, tvecall
> +    csrw     mtvec, s0
> +    # Do an ecall to make sure mcause is properly set
> +    ecall
> +    # Set the trap vector
> +    la       s0, tvbreak
> +    csrw     mtvec, s0
> +    # Do an ecall to make sure mcause is properly set
> +    ebreak
> +    li      a0, 0
> +    j       _exit
> +
> +    # mtvec bit 1:0 indicate mode, 00 is Direct, what
> +    # we want in this simple test
> +    .align 4
> +tvecall:
> +    csrr    s0, mcause
> +    li      s1, 11 # ecall from m-mode
> +    bne     s1, s0, fail
> +    csrr    s0, mepc
> +    addi    s0, s0, 4
> +    csrw    mepc, s0
> +    mret
> +
> +    .align 4
> +tvbreak:
> +    csrr    s0, mcause
> +    li      s1, 3 # break
> +    bne     s1, s0, fail
> +    csrr    s0, mepc
> +    addi    s0, s0, 4
> +    csrw    mepc, s0
> +    mret
> +fail:
> +    li      a0, 1
> +_exit:
> +    lla     a1, semiargs
> +    li      t0, 0x20026 # ADP_Stopped_ApplicationExit
> +    sd      t0, 0(a1)
> +    sd      a0, 8(a1)
> +    li      a0, 0x20    # TARGET_SYS_EXIT_EXTENDED
> +
> +    # Semihosting call sequence
> +    .balign 16
> +    slli   zero, zero, 0x1f
> +    ebreak
> +    srai   zero, zero, 0x7
> +    j      .
> +
> +    .data
> +    .balign 16
> +semiargs:
> +    .space  16
> diff --git a/tests/tcg/riscv64/test-rv128-scause.S b/tests/tcg/riscv64/test-rv128-scause.S
> new file mode 100644
> index 0000000000..823bdbac81
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-rv128-scause.S
> @@ -0,0 +1,94 @@
> +/*
> + * Test rv128 mcause update and access
> + * Author: Frédéric Pétrot <frederic.petrot@univ-grenoble-alpes.fr>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#define slli(rd, rs1, imm) .insn i  0b0010011, 0b001, rd, rs1, imm & 0b1111111
> +#define srli(rd, rs1, imm) .insn i  0b0010011, 0b101, rd, rs1, imm & 0b1111111
> +
> +    .option norvc
> +
> +    .text
> +    .globl _start
> +_start:
> +    # Check RV128 is running
> +    csrr    s0, misa
> +    srli    (s1, s0, 126)
> +    li      s0, 3
> +    bne     s1, s0, fail
> +
> +    # Minimal pmp settings
> +#define PMP_NAPOT 0x18
> +#define PMP_R     0x01
> +#define PMP_W     0x02
> +#define PMP_X     0x04
> +
> +    li       s0, -1
> +    csrw     pmpaddr0, s0
> +    li       s0, PMP_NAPOT | PMP_R | PMP_W | PMP_X
> +    csrw     pmpcfg0, s0
> +
> +    # Set MPP to supervisor
> +    csrr    s0, mstatus
> +    li      s1, ~0x1800 // mask
> +    and     s1, s1, s0
> +    li      s0, 0x0800  // supervisor
> +    or      s1, s1, s0
> +    csrw    mstatus, s1
> +    # Change to supervisor mode
> +    la      s0, 1f
> +    csrw    mepc, s0
> +    mret
> +1:
> +    # Check UXL is set to RV128
> +    csrr    s0, sstatus
> +    srli    (s1, s0, 32)
> +    andi    s1, s1, 0xf
> +    li      s0, 0x3
> +    bne     s1, s0, fail
> +
> +    # Write some values in scause (wlrl)
> +    # 13 is valid for both interruptions and exceptions
> +    li      s0, 13
> +    csrw    scause, s0
> +    csrr    s1, scause
> +    bne     s1, s0, fail
> +
> +    li      s1, 1
> +    slli    (s1, s1, 127)
> +    or      s1, s1, s0
> +    csrw    scause, s1
> +    csrr    s0, scause
> +    bne     s1, s0, fail
> +
> +    # Write an illegal value, but as for the 32/64-bit versions,
> +    # we keep it as it is
> +    li      s1, -1
> +    csrw    scause, s1
> +    csrr    s0, scause
> +    bne     s1, s0, fail
> +
> +    li      a0, 0
> +    j       _exit
> +
> +fail:
> +    li      a0, 1
> +_exit:
> +    lla     a1, semiargs
> +    li      t0, 0x20026 # ADP_Stopped_ApplicationExit
> +    sd      t0, 0(a1)
> +    sd      a0, 8(a1)
> +    li      a0, 0x20    # TARGET_SYS_EXIT_EXTENDED
> +
> +    # Semihosting call sequence
> +    .balign 16
> +    slli   zero, zero, 0x1f
> +    ebreak
> +    srai   zero, zero, 0x7
> +    j      .
> +
> +    .data
> +    .balign 16
> +semiargs:
> +    .space  16


