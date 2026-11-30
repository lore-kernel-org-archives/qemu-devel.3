Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C277F606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CmpzCFvz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F1vydntu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXz0o-0001MZ-WF; Mon, 30 Nov 2026 05:53:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xXz0m-0001Jn-Of
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:53:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xXz0k-0002B4-UO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:53:32 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9Ur5C2612611
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:53:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zdLBJNQRz5WLMqMtPpfc3CMH/GYy22bOqZMqCXe+G2c=; b=CmpzCFvzPwBtekmD
 M97SspVlrIxtQpi079n21trff2rJyLtQtb8VTv0WyS6CxkCtIIbYzTX+4Y+XCFz7
 XjYJoq5pAiv+af13iClSIRbp198n7L6EoUR6DQR9/jpKs8q89V6ku2EeG7NJ7JpC
 oladATlKMRuADfPWWrn+di7ROIureTJM02Av1wGLiFVTfSkWlh16k1bk123WgTtb
 KTa1NrHsOmfQRfd0FN+lxm950APkLqSmKcGMfzihSJTpX92HgTiggqPirBj+lrwN
 jN9nqfEZvN9AVn07Mr5GMrropSh8NnfcpzkyeI56E0ofHh+F5fi/3vlSdhnDzsxt
 xfg0fA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qusa5e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:53:27 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55c5cbc838aso222603481cf.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 02:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796036006; x=1796640806; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zdLBJNQRz5WLMqMtPpfc3CMH/GYy22bOqZMqCXe+G2c=;
 b=F1vydntuCXO9t2WUIG7haiqQ4/n1A4uhrwkB1ZbwVq6ELkLzBQ2VpSR9gEtYhEVGn9
 K4zyu89IlUgcAefJCdyldelBqTZ1luJylABH9lZp0wJ4uf/XfeaLfJAaCCybSXXaJsti
 dhSR/cNFia+RNDFk3v+laEELP40VoWzxyjjqa2MiBqJXstxcEVn8Hk8HX+Elc4RCimi3
 6hRc9ByAx/1OD396iT7RYo5H4EKDVDwT2L+Tfo+sFXSiepT5b5p2aiOg8T7fNKxaeSEE
 N873TXHWqLmyOpjXgbUa54EwxdlMa7RDCDs00U+ubHA6a8KpyVivexL1b4qmTfOX7kKa
 lCKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796036006; x=1796640806;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zdLBJNQRz5WLMqMtPpfc3CMH/GYy22bOqZMqCXe+G2c=;
 b=szw5EwKR+3qixiQm4tIXETNt03JC86q2GSa3ulY52lxXV2gMQSAGDb4BrbHkfpxgLD
 PszkoYQ4tMQnbLdQztk7DcxxGQwL66H4BsV38TICjPogUIePCsYk6aF7DKbULJjRvVbz
 g/mPzyZ9SiSHitWyBI1Ue/RA7IwWbAEzon/B7NiYphCB24qFx53X+ZjjaMomva9m/tn/
 Mu5YD4CDBUwfdvJRiWxI7LeyXeSuN7bgQqW7ILlzLXUYv0gKO+axF7Ly/swUGiKr82fS
 p0NfP5+8h7+oCpteM8d39A+/WIZUL8VXJh0oPjpB8Yw+ofHhlf2ReMCSAveLPTDRY89H
 T9eQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFy23WuWkGlRTz2ZhwQ7gTnSjlWf6sIDhi9huZRH2lLWxJ6Ne+M/ED1ckL9v5hamP5RspPzQSXts/My@nongnu.org
X-Gm-Message-State: APuU4Z9+E690fFReHiKSfGbWCkxFyhXBipP+/GzWP8Y1Ntg8BSKXAwOl
 TpnerqBGc+Xnv91lkNRRZT2AaPx6793AHz8PdT09fips4rkLirWnvt9Ec3NNs7LIujl6hUiIFx3
 oY1HxeYCkOC9FjkRjWJvuYXrOk11l4T7xkr+Z3YWymJXM+5fkXvdXZhw86Q==
X-Gm-Gg: AZFdTZdqKRaXgaI553ajIxGJsJVbbWNfwT9u6EIb/jBvUZC2JMR1DgW1erVQ9Zgym6o
 +YmaBvNhc1IMjD5JGpOLK4N1A5Z+StQo1USt7oJML0PeNI8kxEAbHyCyVrQJCW5d6B/iD/lhPuE
 3o6SZmQQytSOlN0GHTzqm/nQhHW7a3AjhOc10djZGmfTynEdRrqFhemY1NCSzf6JuP+Nkj5nXb6
 Alb5qApqJec1MppVtONm7yNb0WdbmvbcaeEvu19g55ywNXC1mZLmwIXASbcGrSmCUdTiwLrsoI8
 cjfwl9wC62swfO5TCPqi7lrjh4WVh7TOhxINe9YSfXEHhnR51WxZD/4HoAN4vvxN7w5LedZBCb/
 h2xzcHVgLzbGXVj8a6QAKNA6B9zo4feckuFVkLNQxw7QMedI1VOU57bkKZSh3gEgCmB8pNqgrWR
 9DNr9Pb5XDZg==
X-Received: by 2002:ac8:5d8a:0:b0:55d:591b:ed78 with SMTP id
 d75a77b69052e-55d76aa704emr607813391cf.55.1796036006047; 
 Mon, 30 Nov 2026 02:53:26 -0800 (PST)
X-Received: by 2002:ac8:5d8a:0:b0:55d:591b:ed78 with SMTP id
 d75a77b69052e-55d76aa704emr607813061cf.55.1796036005503; 
 Mon, 30 Nov 2026 02:53:25 -0800 (PST)
Received: from [192.168.68.105] ([187.101.184.216])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d7882e32dsm282431611cf.13.2026.11.30.02.53.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 02:53:25 -0800 (PST)
Message-ID: <2a28315d-2a39-4e52-9993-852ce3a13ae8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:53:21 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: Fix mnepc alignment for Smrnmi
To: Samarth Sarda <samarthsarda@utexas.edu>, qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, qemu-riscv@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Dana Coates <elladana.coates@gmail.com>,
 Juliet Mathis <julietmathis2004@gmail.com>
References: <20261128191946.5054-1-samarthsarda@utexas.edu>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261128191946.5054-1-samarthsarda@utexas.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2-bGLuBV_oZUlXVjMvVlepwhRZ_RpSTV
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d55a7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=oV8YuB1CG/W4MzZqpn4HVQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=DNZ4LJqvwjYC7R0tHR0A:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfXyuRI0nLFWtcI
 0M0WiB7Ck4XETK7g3vqbdm7ddsLGjKv8Ng/nw/3QcqcX62eNAn6JVUSOX6oxp4f2pAtORyBWv4W
 TYEuKv+4yLBFhdYxre8xu5yHcuzSq7zMK6Htd36TD1cfk/SkimWi3tvmeqSvfyvgy5hHFSV/+Hv
 +iyNBLjsPFQpxU0SCXkzNt4j6U20WhZyCA5PpubyzCnfXhORfDiCQmSEy7pLC4W8zNFSt6w7Wfe
 VpteYw2qd/iuJqdpdKOoZM81IXCRktUuHxMJAQGHPE9FohmKRPQkdX4vMSd4xzcvY43ZcI69Bo6
 XIll2mZAA2KWcB1umrgTbK1k+FNridU936UF9ue33TidMgH38AauZNV0LteK/qwy7jWVb+3nGLc
 IVwdk0d0n2bmtnblG4OlMZfHJ3slfzJwKvUL4ABttqMkHAk3KSbN1Z0IqigFBayAqGQdUXecFr1
 IKSNnavXIBCCJBzBPgw==
X-Proofpoint-ORIG-GUID: 2-bGLuBV_oZUlXVjMvVlepwhRZ_RpSTV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX9PCJKnIoZS55
 oB8vPotib48ztXyGx+A28F4alxngaChxfDTyxDoc8IoyaxKcM+ufDkI3REOe8OnVIsdX4ZluM+0
 qwmLtQkfV8vdbMNs4XPHkKDziL5v/Jc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300043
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/28/2026 4:19 PM, Samarth Sarda wrote:
> When the RISC-V C extension is enabled, instructions may only need
> to be 16-bit aligned. Some RISC-V implementations allow software to
> dynamically enable/disable the extension through misa.C. That means
> IALIGN can change while the CPU is running. When switching between
> IALIGN=16 and IALIGN=32, bit 1 must be preserved when written, even
> when IALIGN=32. However, bit 1 must appear as zero when read under
> IALIGN=32. The same masking applies to the implicit read performed
> by MNRET.
> 
> Bit 1 of mnepc is being cleared permanently when IALIGN=32.
> 
> Our fix preserves bit 1 of mnepc if IALIGN is switchable
> regardless of the current IALIGN value.
> 
> Fixes: 5db557f82bff ("target/riscv: Add Smrnmi CSRs")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4825
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   Changes since v1: Added a Resolves tag in the commit message in
>   place of our incomplete Reported-by tag line
> 
>   target/riscv/tcg/csr.c       | 11 +++++++++--
>   target/riscv/tcg/op_helper.c |  2 +-
>   2 files changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..bd395a129d 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -5752,14 +5752,21 @@ static RISCVException write_mnscratch(CPURISCVState *env, int csrno,
>   static RISCVException read_mnepc(CPURISCVState *env, int csrno,
>                                    target_ulong *val)
>   {
> -    *val = env->mnepc;
> +    *val = env->mnepc & get_xepc_mask(env);
>       return RISCV_EXCP_NONE;
>   }
>   
>   static RISCVException write_mnepc(CPURISCVState *env, int csrno,
>                                     target_ulong val, uintptr_t ra)
>   {
> -    env->mnepc = val;
> +    target_ulong mask = get_xepc_mask(env);
> +
> +    /* Preserve bit 1 when IALIGN can change from 32 to 16. */
> +    if (riscv_cpu_cfg(env)->misa_w && (env->misa_ext_mask & RVC)) {
> +        mask = ~(target_ulong)1;
> +    }
> +
> +    env->mnepc = val & mask;
>       return RISCV_EXCP_NONE;
>   }
>   
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index f9c79fe6b9..001241cea1 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -543,7 +543,7 @@ void HELPER(sdext_ebreak)(CPURISCVState *env, target_ulong pc)
>   
>   target_ulong HELPER(mnret)(CPURISCVState *env)
>   {
> -    target_ulong retpc = env->mnepc;
> +    target_ulong retpc = env->mnepc & get_xepc_mask(env);
>       privilege_mode_t prev_priv = get_field(env->mnstatus, MNSTATUS_MNPP);
>       bool prev_virt;
>       uintptr_t ra = GETPC();


