Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80537606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMyoXEG3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a3XylReS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAJy-0007SC-AC; Thu, 03 Dec 2026 12:10:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAJu-0007Od-Gx
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:10:12 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAJs-0000rb-6A
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:10:10 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmMGU1101111
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:10:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jyQA/ygE2ThiKUj2HnsjGEfFU+13Xxvp6xpKgWlhvz4=; b=QMyoXEG3JWzhLW+m
 WQk55l9pe1F80fhRiU1GvV8SQHO7vVIS3xkfe5gbJ768YZnSmYo27bBrjqd1Ph0j
 sZGoDvMtHG7TpsFo+ZOnHzUfv1sbOL0hbcmWmn/bZ8rDIjeNePAcdOG5l8qN6laQ
 m7SA7379s4ngRBBJjlbJ7C5q3X0dw2fJNKxxaXmPjW6RSYQe/IReEsJRqLrqravu
 70i9v6sICdqNJxHESRxqIOfdV/GWk65gWx13Y8y8oU1vA6f4zbT+YZZaXxsD6+TW
 Oy2qmS8a4qwW7utl9Y89j7pQCNjnriUXGQmdrLE+O4DgMw56+YfzyNXP2641DC6b
 /8jbpg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqjv9x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:10:06 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b3a74ee77fso33726a91.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796317806; x=1796922606; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jyQA/ygE2ThiKUj2HnsjGEfFU+13Xxvp6xpKgWlhvz4=;
 b=a3XylReSAb42MKkdXiLTwhTY5n/rOEJtsTGgre7TC18P9kCy+17MdTl15xFEgFDg6q
 rQ+MRL1HRW02eb3iFb4lvmzlHJ5wTMypRN1tD5Hp3GmQWAyxOFvKJcoXsLf3c8cTuKDD
 b83+5L2qu8HZZU6sw0jZ8a4EUmbxPJOBI9kyCLcpQKC+Omk5+h6m5Is+YGFmsNOqcdyh
 B+FnpWJs3YLQKbj7kCnA2Ysj/Ib3kq/oZ/kH3h5RK1NNdEo4TWaqhNVFO+qHLzXUROLG
 7qVL+0JEONnB1c9sGrGy+Nj7dxqWWhSZA0olVwXtKUNG+9/oaLgZjt3SDwGvQ+4F0aMF
 FqwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796317806; x=1796922606;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jyQA/ygE2ThiKUj2HnsjGEfFU+13Xxvp6xpKgWlhvz4=;
 b=1MzexlJVOJB1suQXhFlgA2LwNtCK1mEujIblZyJvehtG9c/Tk1lNSzxv+HIHT9Iwf0
 RadaEgUmh0g8AET+UI+8T0+Hr76E71PoHIPME/tcbTPK+RwFozN5bjIAm9Vf7bJ7Wz2+
 4a9Sd1boXmQ5fgcTwt0qrTOGVCg3Sq6xmicY3e8goKI0GBSJiV12bfzNF/sVN7Lb28M3
 LhcU3wgEUUDlQjA54r8Z3A3EQIFj+Dg+KeMRYZazko7EgdCmojqRAC/skU8b1TeHCpgF
 dqhqRvOtmlu/0+4Yrj/xhoAhpSR8d21bCn7KKcD8Gg+vLZJ52G1kXKAA5HPlFb1NPUMe
 uplw==
X-Forwarded-Encrypted: i=1;
 AL+hErF87kOrt30B+ni8DwFgPsJmuGYMguha7rTKkIVlATox24nEZFqHBpBE3VQfsfQ3mUR7LWzfGAUAzYrE@nongnu.org
X-Gm-Message-State: APuU4Z9n8uvkAuRI00FFMaFTS5GAhk8Cep+vVTOj1462uRAYCQ85KeXr
 DNamFDfNKga/TCCsq95aUFC1nT/C+6kgPzTsxCGcEGg/mu0/qcx+VF3RiPRyTNWhzx6WsPgoILy
 p4KSIWE5e9LUiAXLEs9IBhfW3ubyLIsMUkJOKwfDzphUlaohzKq9liGjWrA==
X-Gm-Gg: AZFdTZdJzqai+SKiPpqzIHOHVI2J9bKeNNdn/iSO5yTHXJq/+sQvVHrPKq9rgwKU/a4
 fvN2d57+P+rjEyKZ29WpHpcyFmzu34dv63DT5lgUGt6kTVW/s4DgBYtSEA6YrY4OLUy3qIMAcsY
 +hOw7RDwR3Tm9822mo4fKeJCcvtVuycCEFm++VuN2zSBqfzx8KfDksHNcoa9TVe4PgSadpIj3OY
 S9yfPWUUBmsygvWLKdipWYjXK3vBG3STGMCNzmwPj7w+TUhr95DZp3EWaHOm7UO+OlDGC3Yj9s8
 ObahPylZnaNZWhvKjTRuOlWMRAB41pbzEyCuJJIs/a4oaJAonj5jJmgeCDd47cdcP39XSIIcIGL
 RISkPBlYQDtx0JFWgpVX1qDdwzEK70s/RxmqVHIp+7Q+Kfn+QZ40Gi8kVpHh8+pDXZqwIssQA70
 8KUrQnW4o=
X-Received: by 2002:a17:90b:134e:b0:3b0:a7e7:68f5 with SMTP id
 98e67ed59e1d1-3b41c7b638bmr38989306a91.7.1796317805569; 
 Thu, 03 Dec 2026 09:10:05 -0800 (PST)
X-Received: by 2002:a17:90b:134e:b0:3b0:a7e7:68f5 with SMTP id
 98e67ed59e1d1-3b41c7b638bmr38989280a91.7.1796317805060; 
 Thu, 03 Dec 2026 09:10:05 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7649efbsm5146650a91.3.2026.12.03.09.09.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:10:04 -0800 (PST)
Message-ID: <e5b6bbc7-e60e-4a92-92e3-a9ae4a01686b@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:09:58 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 2/7] tests/tcg/riscv64: add test for the srmcfg CSR
To: Drew Fustini <fustini@kernel.org>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>,
 Anup Patel <anup.patel@oss.qualcomm.com>, Weiwei Li <liwei1518@gmail.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicolas Pitre <npitre@baylibre.com>,
 =?UTF-8?Q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>,
 Atish Patra <atish.patra@linux.dev>,
 =?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
 yunhui cui <cuiyunhui@bytedance.com>,
 Chen Pei <cp0613@linux.alibaba.com>, guo.wenjia23@zte.com.cn,
 liu.qingtao2@zte.com.cn
References: <20261124-riscv-ssqosid-cbqri-v9-0-73b961a3f1d9@kernel.org>
 <20261124-riscv-ssqosid-cbqri-v9-2-73b961a3f1d9@kernel.org>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261124-riscv-ssqosid-cbqri-v9-2-73b961a3f1d9@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfX2QeHWdsk50Ar
 sXsEyhzpy1JHD3FqtNVz3FdmDzwpG+CGvKJ4Mgn9oB201S8O7uRaJN4nPdHJioDdt1zUs3uSEDD
 DlFauMF0kqVzvPifo2mx0J/WFFWQSD+ACWmiq/29IaV1lOiVHWKD8P5fXd8Urdpi8tO9/Tt5nCG
 RUZEEHuQW8sjZyYNS6kmK+4AGAItFKeer9EEL6VEhppkk7R4xXgJf/oJqGeapSHoEnhlP+9e/ra
 k7BRXOpHjjFIxfGoeVV0UiiYfgafUkNIOG2LgICHHb6fy/oyQzronkMrS5leL/aGAxr1ibzs0B+
 aEWrs8BYfdeDXh0FqrnwpGaRRXcaLMjJfY5SXsw2Jt0XqQydHNv/pusT96VDWYObWS5eBMd74kM
 IrhAGfBup/gUhIy55sfRzw02fmy2I5eH+lqgfmC64OrNDjiUY5OOdX0m4jOSscxKSqxRXcj5Rhg
 hqIMyu2nWZV+/6TQBrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfXxP/LJzpnFozH
 7c8sxgHnbdwggPEfC6Li5F3II2KRjTnHKzm4C6RXYfQDLV5R62uwiGs7eUHt4d1Cm9fPyI9QwhS
 f9sdQH71PIRbOAnLaMhSxXEpVu9AyZQ=
X-Proofpoint-GUID: DzluPQs45WYkmB-y5se2YF5zSJy4WIIt
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11a26e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Fwt3XX7YnrNpkAK947IA:9
 a=4j26voFAm2dZfj22:21 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: DzluPQs45WYkmB-y5se2YF5zSJy4WIIt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030068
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



On 11/24/2026 4:47 PM, Drew Fustini wrote:
> Check that only the RCID and MCID fields of srmcfg are writable and
> that an S-mode access to srmcfg raises an illegal instruction exception
> unless mstateen0.SRMCFG is set. Also check that a VS-mode access raises
> a virtual instruction exception when mstateen0.SRMCFG is set and an
> illegal instruction exception when it is clear.
> 
> Signed-off-by: Drew Fustini <fustini@kernel.org>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   tests/tcg/riscv64/system/meson.build |   1 +
>   tests/tcg/riscv64/test-srmcfg.S      | 210 +++++++++++++++++++++++++++++++++++
>   2 files changed, 211 insertions(+)
> 
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index cdd2e99d22a3..12f972ccab74 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -26,6 +26,7 @@ tests += {
>     'test-minstret-ecall.S': setup + {'qemu_args': ['-icount', 'shift=1', qemu_args]},
>     'test-minstret-wfi.S': setup + {'qemu_args': ['-icount', 'shift=1', qemu_args]},
>     'test-misa-w.S': setup + {'qemu_args': ['-cpu', 'rv64,x-misa-w=true,c=true,v=true', qemu_args]},
> +  'test-srmcfg.S': setup + {'qemu_args': ['-cpu', 'rv64,ssqosid=true,smstateen=true', qemu_args]},
>     'test-zvabd.S': setup + {'qemu_args': ['-cpu', 'rv64,v=true,vlen=256,x-zvabd=true', qemu_args]},
>     'test-vsepc-masking.S': setup + {
>       'test_name': 'test-vsepc-masking-c',
> diff --git a/tests/tcg/riscv64/test-srmcfg.S b/tests/tcg/riscv64/test-srmcfg.S
> new file mode 100644
> index 000000000000..a1c956c0b977
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-srmcfg.S
> @@ -0,0 +1,210 @@
> +/*
> + * RISC-V Ssqosid srmcfg CSR test: check the WARL fields of srmcfg, that
> + * mstateen0.SRMCFG is writable, and that an S-mode access to srmcfg
> + * raises an illegal instruction exception while mstateen0.SRMCFG is
> + * clear and succeeds once it is set. A VS-mode access raises a virtual
> + * instruction exception while mstateen0.SRMCFG is set and an illegal
> + * instruction exception while it is clear.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +.equ CSR_SRMCFG,		0x181
> +.equ CSR_MSTATEEN0,		0x30c
> +.equ SRMCFG_RCID_MCID,		0x0FFF0FFF
> +.equ MSTATEEN0_SRMCFG,		(1 << 55)
> +.equ MSTATUS_MPP,		0x1800
> +.equ MSTATUS_MPP_S,		0x0800
> +.equ MSTATUS_MPV,		(1 << 39)
> +.equ CAUSE_ILLEGAL_INST,	2
> +.equ CAUSE_ECALL_S,		9
> +.equ CAUSE_ECALL_VS,		10
> +.equ CAUSE_VIRT_INST,		22
> +.equ PMPCFG_NAPOT_RWX,		0x1f
> +.equ SRMCFG_TEST_VALUE,		0x00550033	/* MCID 0x55, RCID 0x33 */
> +
> +	.option norvc
> +	.text
> +
> +	.global _start
> +
> +_start:
> +	la	t0, trap_handler
> +	csrw	mtvec, t0
> +
> +	/* Let S-mode access all of memory. */
> +	li	t0, -1
> +	csrw	pmpaddr0, t0
> +	li	t0, PMPCFG_NAPOT_RWX
> +	csrw	pmpcfg0, t0
> +
> +	/* Only the RCID and MCID fields of srmcfg are writable. */
> +	li	t0, -1
> +	csrw	CSR_SRMCFG, t0
> +	csrr	t1, CSR_SRMCFG
> +	li	t2, SRMCFG_RCID_MCID
> +	bne	t1, t2, _fail
> +
> +	/* mstateen0.SRMCFG must not be read-only zero. */
> +	li	t0, MSTATEEN0_SRMCFG
> +	csrw	CSR_MSTATEEN0, t0
> +	csrr	t1, CSR_MSTATEEN0
> +	and	t1, t1, t0
> +	beqz	t1, _fail
> +
> +	/*
> +	 * With mstateen0.SRMCFG clear an S-mode access to srmcfg must raise
> +	 * an illegal instruction exception.
> +	 */
> +	csrw	CSR_MSTATEEN0, zero
> +	la	t0, smode_access_blocked
> +	jal	enter_smode
> +	la	t0, trap_mcause
> +	ld	t1, 0(t0)
> +	li	t2, CAUSE_ILLEGAL_INST
> +	bne	t1, t2, _fail
> +
> +	/*
> +	 * With mstateen0.SRMCFG set an S-mode write to srmcfg must not trap
> +	 * and must read back.
> +	 */
> +	li	t0, MSTATEEN0_SRMCFG
> +	csrw	CSR_MSTATEEN0, t0
> +	la	t0, trap_mcause
> +	sd	zero, 0(t0)
> +	la	t0, smode_access_allowed
> +	jal	enter_smode
> +	la	t0, trap_mcause
> +	ld	t1, 0(t0)
> +	bnez	t1, _fail
> +	la	t0, smode_value
> +	ld	t1, 0(t0)
> +	li	t2, SRMCFG_TEST_VALUE
> +	bne	t1, t2, _fail
> +
> +	/*
> +	 * With mstateen0.SRMCFG set a VS-mode access to srmcfg must raise a
> +	 * virtual instruction exception.
> +	 */
> +	la	t0, smode_access_blocked
> +	jal	enter_vsmode
> +	la	t0, trap_mcause
> +	ld	t1, 0(t0)
> +	li	t2, CAUSE_VIRT_INST
> +	bne	t1, t2, _fail
> +
> +	/*
> +	 * With mstateen0.SRMCFG clear the same VS-mode access must raise an
> +	 * illegal instruction exception.
> +	 */
> +	csrw	CSR_MSTATEEN0, zero
> +	la	t0, smode_access_blocked
> +	jal	enter_vsmode
> +	la	t0, trap_mcause
> +	ld	t1, 0(t0)
> +	li	t2, CAUSE_ILLEGAL_INST
> +	bne	t1, t2, _fail
> +
> +	li	a0, 0
> +	j	_exit
> +
> +_fail:
> +	li	a0, 1
> +
> +/* Exit through the semihosting SYS_EXIT_EXTENDED call with a0 as the code. */
> +_exit:
> +	la	a1, semiargs
> +	li	t0, 0x20026	/* ADP_Stopped_ApplicationExit */
> +	sd	t0, 0(a1)
> +	sd	a0, 8(a1)
> +	li	a0, 0x20	/* TARGET_SYS_EXIT_EXTENDED */
> +	.balign	16
> +	slli	zero, zero, 0x1f
> +	ebreak
> +	srai	zero, zero, 0x7
> +	j	.
> +
> +/*
> + * Run the code at t0 in S-mode. That code ends with an ecall, which the
> + * trap handler turns into a return to M-mode at the instruction after
> + * the ecall, so the S-mode code returns to our caller with ra intact.
> + */
> +enter_smode:
> +	li	t1, MSTATUS_MPP
> +	csrc	mstatus, t1
> +	li	t1, MSTATUS_MPP_S
> +	csrs	mstatus, t1
> +	csrw	mepc, t0
> +	mret
> +
> +/* Same as enter_smode, with mstatus.MPV set so that mret enters VS-mode. */
> +enter_vsmode:
> +	li	t1, MSTATUS_MPP
> +	csrc	mstatus, t1
> +	li	t1, MSTATUS_MPP_S | MSTATUS_MPV
> +	csrs	mstatus, t1
> +	csrw	mepc, t0
> +	mret
> +
> +/* The csrr is expected to trap. The handler skips it and the nop. */
> +smode_access_blocked:
> +	csrr	t1, CSR_SRMCFG
> +	nop
> +	ecall
> +	ret
> +
> +smode_access_allowed:
> +	li	t1, SRMCFG_TEST_VALUE
> +	csrw	CSR_SRMCFG, t1
> +	csrr	t1, CSR_SRMCFG
> +	la	t2, smode_value
> +	sd	t1, 0(t2)
> +	ecall
> +	ret
> +
> +	.balign	4
> +trap_handler:
> +	csrr	t4, mcause
> +	li	t5, CAUSE_ECALL_S
> +	beq	t4, t5, 1f
> +	li	t5, CAUSE_ECALL_VS
> +	beq	t4, t5, 1f
> +	li	t5, CAUSE_ILLEGAL_INST
> +	beq	t4, t5, 3f
> +	li	t5, CAUSE_VIRT_INST
> +	bne	t4, t5, 2f
> +
> +3:
> +	/* Record the cause and skip the trapping insn and the one after it. */
> +	la	t5, trap_mcause
> +	sd	t4, 0(t5)
> +	csrr	t4, mepc
> +	addi	t4, t4, 8
> +	csrw	mepc, t4
> +	mret
> +
> +2:
> +	/* Any other trap is a failure: exit from M-mode. */
> +	li	t5, MSTATUS_MPP
> +	csrs	mstatus, t5
> +	la	t4, _fail
> +	csrw	mepc, t4
> +	mret
> +
> +1:
> +	/* ecall from S or VS-mode: return to M-mode after the ecall. */
> +	li	t5, MSTATUS_MPP
> +	csrs	mstatus, t5
> +	csrr	t4, mepc
> +	addi	t4, t4, 4
> +	csrw	mepc, t4
> +	mret
> +
> +	.data
> +	.balign	8
> +semiargs:
> +	.space	16
> +trap_mcause:
> +	.space	8
> +smode_value:
> +	.space	8
> 


