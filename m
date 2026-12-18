Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D788B606A6A2
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lut1AGSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TotmkZ0u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXVd-0003VC-2Z; Fri, 18 Dec 2026 07:56:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeXVZ-0003Uj-Kn
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:56:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeXVW-00062Q-Td
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:56:25 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfoW02454361
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 12:56:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 whugPHBjGsmoT+6Y/3zEGorDjqTBfA7P+TgECNjqzMw=; b=lut1AGSgiKYptn3E
 4MymtpcULFRpLijpzDTzeRb097lWgdu7LFdvlHtb+CTURcedcxsUmUmdftB3p51q
 gjA40eeJHJdfJClLX/r3cSMHBEcFXUffpzt2W7qmscRnZ0vTEjDTeqm+gpdgKQCB
 yu22M2DMxqzwiAcJNL14lmK6Vn53CDIqBPggmFFfah4vX6TakBlgCvbQZRJc9xDe
 xDnHbhLrdeOKyarGs2HcEJnYtoJXj4C5bDjBPs3/KbctncUa6/+7VLLhbErROhB3
 LRkk/8U1Rdo1vc2A6iUClvH6+m41WNVDSkm8dYTnBhZq0ZPbveZzoJzw4/ewa+JM
 r/3SPA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1kqv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 12:56:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94cf0da7f56so453619385a.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 04:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797598580; x=1798203380; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=whugPHBjGsmoT+6Y/3zEGorDjqTBfA7P+TgECNjqzMw=;
 b=TotmkZ0ujHIFXyetHRWjnmuS+x8mzRsMtymZ514DN/70E1EgxpAAehjI01AHnAV7Rs
 ECf38gpcYHPvSDmjvSWhMAvDSdPfvKOfaYJU1QBPNzk0XyGJ9fZrkz69C7helloxi1Sk
 y72OAyy3VpzTRzezRDzdzyWDL+z+OYFMSr9o22HSgNzD7zsVf2Yxuq3H1kLOWZVkGnAY
 e3vC7V5onP1rceUyc4CVFBI2bGvm9vRiFSTHbRwRKWnR2Q33iaOOpC8YV3VUfM4/pust
 /lajr23l09Gx8Qv6S+mcwwn+mFEO1tpiQmJSqUIxRxxEJCzu6WrWYhOcYlWW+BZMQYpt
 E37w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797598580; x=1798203380;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=whugPHBjGsmoT+6Y/3zEGorDjqTBfA7P+TgECNjqzMw=;
 b=Vk2J0nspynbCCo/Ym0D6k0tKGXRRRncxkiqr2opxmBBBT12blkLMC2hVOoxp/j9LZ7
 N9D7czGOPwQphADq5AoDuuS2dUp0nuOwhShGExk3eqt1FqgJN+DlsZHGluzWBpfv7XxY
 vctkKkjHW/j9IWVE4xP5t/k9cDnHkmT0WZd1dqjcUM0hVTgnCFq+ifp+RfbOxkdW9xEb
 UpPlSkk7w0yOz9Ee8s81rsjqn2wR7+k/r3qyoGugf8KEQ2gzDcSvxt9cno+dHywL4zb5
 y7t6XgZpgO9Zf43OUkatjyv1/u/lwBQnzFybztU/Lq8irGLz/e+Z8bkhB/1Eqp8SKiwl
 X1Mw==
X-Forwarded-Encrypted: i=1;
 AL+hErFK34xYDaE33wyNF8a0yMtUzAioifi0Bq2FS8rPNaxtNCjlOasdYNEm1TKQGww09QRm2mdSNNEjH78E@nongnu.org
X-Gm-Message-State: AB4q+uGDWK4hxx5s1TTX/RldSwcuN7j8oIPPjYUdQoMTS7rE5YwFpgP5
 SgfWgx772aCZ6AkI7obkJx1KGQ4gZjdJBdsmiWdmdRbGwdrAE0Cul9fiyrwQqgLOn7o37sDUNFp
 CxAjdzPysguHUeu1idM1WGRJvvnDtgdgu405gczGLIhzL99QM5cKP2WmaTw==
X-Gm-Gg: AZFdTZcqWDnWjE/LWkGwiae4FMI/L2HfI8u7flAE+JXscH9UZVlTqpLkLBdlQ2CCb1z
 EINy6swPgX2B6dzuXbmx43j9VnQikG1OBfnxyVLOBX2RTcNK6FeNKTKRJeFsixMjOSzT96fAKMy
 DpdgAq9odPhofhJVW8IlcEqsGf07fdETgPe4km9MU50TjpVczU35yLnUtIRjMoGHGYBycYZciz5
 GqT7cd2dhJepLAf4XUwXKt+S55PDi54TQ0nMqf5zDuMtrZOKkHZ0f+gz25Rz0uXH/EWcSaQ0XTx
 eXXVCU91if1txO1QeE3XI6Ot7UC35kvYX8tL5mnxYdV7FVZEzUK2sXgSbLQAJbMlfVgRwXKKZUS
 w5808zRqY6BDdjRVOeSM9hsQtyEsJ5cyycaXKjWTlCmQaUZSUWfT9GaLCXDWx3pcWPmbUzpTezw
 KGOJ/ckwFFW7YZ1DdR332aeH5j91HgCV0NEOx20cO567HHRRrrdDI=
X-Received: by 2002:a05:620a:2556:b0:94c:e893:69f4 with SMTP id
 af79cd13be357-9504d70bb26mr410506585a.35.1797598580501; 
 Fri, 18 Dec 2026 04:56:20 -0800 (PST)
X-Received: by 2002:a05:620a:2556:b0:94c:e893:69f4 with SMTP id
 af79cd13be357-9504d70bb26mr410502285a.35.1797598579986; 
 Fri, 18 Dec 2026 04:56:19 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df7249asm660678785a.11.2026.12.18.04.56.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 04:56:19 -0800 (PST)
Message-ID: <178894b8-dfa5-4ed9-b584-bfe91501227d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:56:16 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/3] target/riscv: add tlb_flush_page helper, use for
 sfence.vma with vaddr operand
To: Trevor Gamblin <tgamblin@baylibre.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
References: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
 <20261216-riscv_tlb_page_flush-v4-3-4b5ace4c4658@baylibre.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216-riscv_tlb_page_flush-v4-3-4b5ace4c4658@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: VyNLSo2mGxuC97QLG4WU_CRaj7swyG7u
X-Proofpoint-ORIG-GUID: VyNLSo2mGxuC97QLG4WU_CRaj7swyG7u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX6eZA3OChqQpB
 uSNBdC/qOid53GGlKxKYevF0lFEgV9I1U7f+lyulv5wZ2BUJkPH9DAEJwfngYEn5/Nericgx1Yx
 +lp7THcWq3ssYkES7feTy3cFuWOWspJzk+6qNLea183mEA7V+2mq0JPT5F517Gr5sD0TNTE1U27
 28Tg2LN6INdBuMPJ8yEyD2nqM7U+C1sekSStc22m7cWpyq7pMdEFd/x8oOAGXIi7qYXD8n20R2G
 nznk10a44nu2Wa/77rKk5QG2u5CEs5FxDiuberRMEwLulgT+Z20revqskiNCNX79QRr6yWBg7bx
 /sU/MP/3FE3rZy4z6jT49blr9x9BBiaUwUeq8fxrHoH6HGfmTXs6dHm4nCEL1DZuqTXtnR4Emug
 A/5w/3z0uXz4mt8KvwFCxfvz75ddB2Lk3ZijDmOwWX6Wjgz9e+/Y4fHIHkxK/IqZoU6lAh3jFB9
 cor1YmnLQen6QrnhWYQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX51+IIY4rPDY3
 LiGFYzNyMoIZVYRf3++o+/UmfenpXUI0PkzHI85tYaAlVyR6fsvBpfxh89f5b5HrUKelJ7/n/0v
 Ug1v9KZEsT3VZsr16fxzr5gYgCN3FCU=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b252d75 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=HwFc7jivAAAA:8 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8 a=STz_Lbr6N4F9OWh2UCgA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=kr7TZk85JJIQSqC0cl8G:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180051
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 5:44 PM, Trevor Gamblin wrote:
> sfence.vma unconditionally called the tlb_flush helper, regardless of
> the rs1 (vaddr) and rs2 (asid) operands, forcing a page-table walk on
> the next access. Create a page-level helper counterpart called
> tlb_flush_page, and use it whenever rs1 != x0, falling back to
> the existing full flush for rs1 == x0. This makes RISC-V behaviour more
> similar to ARM's equivalent (tlbi_aa64_vae1_write), which already does
> tlb_flush_page_bits_by_mmuidx() instead of a full flush.
> 
> Pass get_gpr(ctx, a->rs1, EXT_ZERO) to gen_helper_tlb_flush_page(),
> truncating rs1 to the current XLEN (and zero-extending in RV32 mode).
> Otherwise, the raw register value can carry garbage above XLEN and never
> match the address the TLB entry was actually filled under, so the flush
> silently misses and a stale mapping survives. Using get_address() would
> apply pointer masking, and the pointer-masking chapter of the privileged
> spec[1] states that pointer masking is not applied to SFENCE.*.
> 
> [1]: https://docs.riscv.org/reference/isa/v20260120/priv/zpm.html
> 
> Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/helper.h                              | 1 +
>   target/riscv/tcg/insn_trans/trans_privileged.c.inc | 6 +++++-
>   target/riscv/tcg/op_helper.c                       | 6 ++++++
>   3 files changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/target/riscv/helper.h b/target/riscv/helper.h
> index 1cffcad580..0fb082dfe0 100644
> --- a/target/riscv/helper.h
> +++ b/target/riscv/helper.h
> @@ -138,6 +138,7 @@ DEF_HELPER_1(ctr_clear, void, env)
>   DEF_HELPER_1(wfi, void, env)
>   DEF_HELPER_1(wrs_nto, void, env)
>   DEF_HELPER_1(tlb_flush, void, env)
> +DEF_HELPER_2(tlb_flush_page, void, env, tl)
>   DEF_HELPER_1(tlb_flush_all, void, env)
>   DEF_HELPER_4(ctr_add_entry, void, env, tl, tl, tl)
>   /* Native Debug */
> diff --git a/target/riscv/tcg/insn_trans/trans_privileged.c.inc b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
> index e22df6fbe7..20f9e99a47 100644
> --- a/target/riscv/tcg/insn_trans/trans_privileged.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
> @@ -180,7 +180,11 @@ static bool trans_sfence_vma(DisasContext *ctx, arg_sfence_vma *a)
>   {
>   #ifndef CONFIG_USER_ONLY
>       decode_save_opc(ctx, 0);
> -    gen_helper_tlb_flush(tcg_env);
> +    if (a->rs1 == 0) {
> +        gen_helper_tlb_flush(tcg_env);
> +    } else {
> +        gen_helper_tlb_flush_page(tcg_env, get_gpr(ctx, a->rs1, EXT_ZERO));
> +    }
>       return true;
>   #endif
>       return false;
> diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
> index 43192969d4..ba9042c682 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -679,6 +679,12 @@ void HELPER(tlb_flush)(CPURISCVState *env)
>       tlb_flush(cs);
>   }
>   
> +void HELPER(tlb_flush_page)(CPURISCVState *env, target_ulong addr)
> +{
> +    check_sfence_vma(env, GETPC());
> +    tlb_flush_page(env_cpu(env), addr);
> +}
> +
>   void HELPER(tlb_flush_all)(CPURISCVState *env)
>   {
>       CPUState *cs = env_cpu(env);
> 


