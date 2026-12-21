Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486B6606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNwnIiHn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ag9A54l3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfgcq-0005FE-Se; Mon, 21 Dec 2026 11:52:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgco-0005Ao-V6
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:52:39 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgcn-0002v6-0G
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:52:38 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQUhZ3826191
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:52:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /dgr/HBTAp2EKr0oCXyM7HPxaBhx/7uWSerxOJ8TxFI=; b=QNwnIiHnSElT4TVF
 Vo8irI7fVNhD8MT09qXskd0TZYs5RuCdGP/n+GZlqM6QF2LVtf8OTNRw2rqsiCvx
 VdlWRetmGnCwE6hJOaY75m/LnwIaTGMTZToToW6+K2x2qbZFVp2vZnJZLZpblV9C
 apLTK1j0vKQz7b0cID/DVJQ9FdgWBwKWpIHhu/9es2FFoyRDdvrdfNDxWw4M2R2p
 S0vmFX8ZUGz2EBGpKuPE1bV1w/Z1kqRwOym0IwYmGbIQmwLfkLqgoFT8KZ3cxcwJ
 7hY9kVaTB+MUKbrMW42nZJh+U8pn5hrkxt1IgXd5fFWEk5Pirv/JJRlktfGZ84Pw
 8/P5NQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq62prg17-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:52:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-560292e4c75so83469681cf.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 08:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797871954; x=1798476754; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/dgr/HBTAp2EKr0oCXyM7HPxaBhx/7uWSerxOJ8TxFI=;
 b=Ag9A54l3b3rbTwrKz8w+AOnY9VDQtY31U5gZ2tQGTGazMA8yJXpcta/TJ3pBYJG9wf
 Ix6lyFRGN/0jJVhajjwvqo7KlmtcOz8FhidRIr66QrfMNKp7G0MykYovTUqYpGaaKxW4
 PcaJ5wFzv2J2hNUDFVgfoUoYWfiPg4UP0yNuhVQ+OmD9krX4x6q2mO4lPVwuZyaFLIzZ
 5QIhxiM+fmD9/iKhao1olVFGorK4E2nA1VKi4gtC772CQnm9129MAtmJZgZkG3N9bt3v
 auFF/yVOHsPZ4FuvbbZlSY0+bcVHGsu9ocltS8Wrz42qjBtGB8votYT7MHB/OTH+5Sno
 H2ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871954; x=1798476754;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/dgr/HBTAp2EKr0oCXyM7HPxaBhx/7uWSerxOJ8TxFI=;
 b=h/lc+SBKIjcG3hayJC2aKNrd4M23gOIwG35/xLoUoLYeE+IkSEOqRGJciV0ohyeAkZ
 OsZUBKLgWjKyk9376KDaNOW1gzgpT5sMab3jZjV9xRgCSzBIHqt/a9q1uQiLe5xO2cwA
 rVpoocNy1ZW6axvI9l0rEP3hXHMfVemH7VryTGHx93+Gtq0/OMWrvStfTmPi7aZQv+ZA
 ZR9UOETQ2nwlFSdyTH54wzvqH5y7Rhlty2E+5TSp2GMVfYxm6bmaT9ZsM2iBlyghvRi4
 WcIKv0cz2MoPQ++PJSMUyx3K4v2nbhEUlmEdjWxUuJKwU2Av7gUeLc/CIuztV6BIQ0uu
 JXiA==
X-Forwarded-Encrypted: i=1;
 AL+hErEsfw8kPVJ7EwFSBuAS+5ex5MIxBB03Xn0CVt1T+CYZnptwDSTsh0nCu+CCBcE55UgNaIxAbO6piy4C@nongnu.org
X-Gm-Message-State: AB4q+uHDmQLdOkIBzK1Gi7ic9VWWemdGM8C85mOTc2S/KqVG2kmz3dHM
 3Dg2G8gdGTavyS18HitgWPI3K2qF4Rbi5syNBMDa+j61T1f+2mBQZY/XbqHO9D2fhqXQpakMvaj
 SB8fc0A9WB54G7CFuD1OipVQEvXirvvLUl8vNtcoP9Wpks6pF+L4DUd9qEA==
X-Gm-Gg: AZFdTZeQQU/ofcVgBUun63GnUMT3yHsjRt/W8kDWah7CV5h1w7avJ5+Cw2JtLZcfKw7
 aBlc2XOWHoFPTui/cFaNRqRV3MmfhHVlvjyCrqx35AeACdAK/ktdFEIsBSyi2T1v+bqJZlgHkcG
 2k8oy9NHxUmVf9TGRwsrXpwSgQFwGT/uCBxduKsmLKpEHnf2qRDTgz18C2EmwEGcdOQ28hxjoUM
 yHv+I+WmNuS5MP+Jim578Y/szFmAEA8kyUe7bq0ItkY8A2sRXgYkIP+f158YHG98TjJqotH3s6w
 l7qDMEbiOH5/yeGkOSG9jnpuRBHpgNY/NqfteSFPCDfMI4N5ZeJ1Bw9X6tWud7edLDYy92TFpKW
 j7pcIyxGUm78GoBV4bR4vNHMgHKxL3tIVkbhN8MIg+O0U2YI2ATqeWaOyrSILJLsYyH4FGCdupU
 6JktnyY7mSK35UOkqZaw==
X-Received: by 2002:ac8:5f07:0:b0:560:2b42:655e with SMTP id
 d75a77b69052e-5606c48767amr118477341cf.47.1797871954259; 
 Mon, 21 Dec 2026 08:52:34 -0800 (PST)
X-Received: by 2002:ac8:5f07:0:b0:560:2b42:655e with SMTP id
 d75a77b69052e-5606c48767amr118476891cf.47.1797871953677; 
 Mon, 21 Dec 2026 08:52:33 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a63ccb4sm67879511cf.6.2026.12.21.08.52.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 08:52:33 -0800 (PST)
Message-ID: <a758800a-9f95-4f58-9ebc-5d12f8f0b228@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:52:30 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] target/riscv: fix release ordering in Zalasr
 gen_load_acquire
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Tao Tang
 <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
 <20261219-fix-riscv-memory-ordering-20261211-v1-3-f14e5172d1bb@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261219-fix-riscv-memory-ordering-20261211-v1-3-f14e5172d1bb@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OWPY8WTitICfaClQKUiqxyjPb1Lvyy9e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX9QnJ2ef3ekce
 PilKsQ/eU2POrCVGghqIy/vI2gnGYB9QDXsWwSQihrxpmOtQYiFLq0Qd1qLvI06U4st7uq11cNT
 Rt231t65J4ucrJoCu5S4krfRF+9e8sw=
X-Proofpoint-ORIG-GUID: OWPY8WTitICfaClQKUiqxyjPb1Lvyy9e
X-Authority-Analysis: v=2.4 cv=efqo7LEH c=1 sm=1 tr=0 ts=6b295952 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=_DCz4t5mNKEQEMcTGWwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX5Retw7j3rfyQ
 K2f75NCs9bShv5SaT1XFihHYCgcBI5UMvWYLE5p0HiZeI9Y69Z5+W+Cg01qNmXHUpTtNDutisHk
 MHYjcG7FT62J17jSLF6WfmvHKBomYTHxlXHXYz7GSaV693o0cWcq4SqV5/Gh70lT56HrTaWco8I
 w3+iwoP5Hj9NHiDefhvenxP+snRHRhbeBgVFPtr/1kFCn3PZm28aVZreqC3OKaaeaDx/X2a50i3
 1aTB9Wgw4zKsAn791oCgjUZ3RJzVaC2Mqmkl63xJCpK3t7wHapkoVhjbHO2NQ9/NLPcxIFJYh7E
 jV3hLXcF/r2f2ITzEFZsmwHtfVLq9S7Bpc1m2kSkcBJNrW/y0xMFNSMghmuJjp2NXZ/gTQCDfj2
 jQRkQEt0S96gtAOkdVits46hBzg83oAp819JPdo5PmkxgFiILbJyzHSfcUrEsZC4Gika8zZAyrW
 ba5Y9OjjzT33lMZcorg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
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
> The RCsc ordering required by RVWMO Rule 7 was fixed in gen_store_release.

I think it's worth mentioning you're talking about commit 1f19e0dea1 (IIUC).


> But in gen_load_acquire, a release ordering of RVWMO Rule 6
> is needed for .aqrl instructions provided by Zalasr: lb/lh/lw/ld.aqrl.
> Current implementation doesn't provide any memory barrier before the
> .aqrl load instruction.
> 
> Add a memory barrier before the load instruction to satisfy the required
> release ordering.
> 
> Also relax the memory barrier after both .aq and .aqrl loads to
> enforce only the ordering required by acquire semantics (R->R and
> R->W).
> 
> AI-used-for: code
> Signed-off-by: WX Chen <wxchen0913@gmail.com>

Please also add a

Fixes: 26154585c6 ("Add RISCV ZALASR extension")



> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>


>   target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc | 10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> index 28d9b13c55ecf48a6fbb3ba3c7f384b5e978659a..9dec4bcb879d79d5f44b706bbc93ef0cd60efdf1 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzalasr.c.inc
> @@ -22,7 +22,6 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
>   
>       TCGv addr = get_address(ctx, a->rs1, 0);
>       TCGv dest = get_gpr(ctx, a->rd, EXT_NONE);
> -    TCGBar bar = (a->rl) ? TCG_BAR_STRL : 0;
>   
>       /* Check that AQ is set, as this is mandatory */
>       if (!a->aq) {
> @@ -32,11 +31,16 @@ static bool gen_load_acquire(DisasContext *ctx, arg_lb_aqrl *a, MemOp memop)
>       memop |= MO_ALIGN | ctx->mo_endianness;
>       memop |= (ctx->cfg_ptr->ext_zama16b) ? MO_ATOM_WITHIN16 : 0;
>   
> +    /* .aqrl requires release order. */
> +    if (a->rl) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_ST_LD | TCG_BAR_STRL);
> +    }
> +
>       tcg_gen_qemu_ld_tl(dest, addr, ctx->mem_idx, memop);
>       gen_set_gpr(ctx, a->rd, dest);
>   
> -    /* Add a memory barrier implied by AQ (mandatory) and RL (optional) */
> -    tcg_gen_mb(TCG_MO_ALL | TCG_BAR_LDAQ | bar);
> +    /* Both .aq and .aqrl order this load before later loads and stores. */
> +    tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_BAR_LDAQ);
>   
>       return true;
>   }
> 


