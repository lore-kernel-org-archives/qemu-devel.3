Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8B4606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6NXjkYI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B9Vb1SvT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfgPo-0000yv-1f; Mon, 21 Dec 2026 11:39:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgPZ-0000yH-GF
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:38:59 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfgPW-0007MT-58
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:38:57 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQRls624128
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:38:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 diCh+0tjAvI6hcjAiEjc2XnrzcRWqQyC/BcN2593/zY=; b=g6NXjkYIHyvKZdGY
 dRjDLlWU/Tb4GWQiiYCDOD16mqJvmfzhumB5ohsQlB+8uzdYKDsx8hdS4+6+xqBH
 PVf3VZ/HaU3F7ltmB5j9IE60S41etekur/aHYfDmS02IuozVMRFW6cfJhdXyzGJg
 LljADiEunzWq3OeAvInO6kbp8yt8WZ32zyIGqGFxWUy4d9SwdQGS0BsX8OL/Iqvj
 VXcQ2jh6ggNdKpu/xA2XG1uMNonY+6L8LJ1s6WOf4bVSF9wPe/bzF4AnCIER7HWa
 eGWm+YOHrlQOWqICymGfZSFFbDV5HViRyrWaaHVmijrjE+ROd1dgs1/gUSbaFwkN
 ykEqxA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aj2q9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:38:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9547fb7cacbso183225985a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 08:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797871132; x=1798475932; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=diCh+0tjAvI6hcjAiEjc2XnrzcRWqQyC/BcN2593/zY=;
 b=B9Vb1SvTP3z1ib5G6awFzstLvxlojkfAJb94IaZBoNi/bYcmzqTlGDAe1kIltQvPv2
 XQhvbzNjtybNQ2YgMjQ72/oY0nXoVBRcnw54oqzJEUQMXtvpm/g8L3NbEWA7HTOISgxS
 TUIDTaIRXJAeXodJ5VnSJ5bbq2KSzeFQIj2HxWphIl3+gUQYmvLgD7lsbNPLfzqOrZlq
 kGh64i8lLEmC/GiQYd+mbx75H+owAyNVMh9M96cseE4YobsgcGnLNkaSaRUsFO6O3mO8
 T7YSle+D6IT730s58skGiWWt4rLYIGMI0HPOTcpEiq0O0hwIn+aD+7qfxc84af8exQkn
 E7IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871132; x=1798475932;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=diCh+0tjAvI6hcjAiEjc2XnrzcRWqQyC/BcN2593/zY=;
 b=Mhf4wKNxNjPMexqQYlxnfGagFE3TC7baFti7ldPyrsFkR7YTPwhGEWC705LD5UzamI
 xlkOC/jhBSiNkInCt78c8yV9zRRzJJ+bmdI505BG9V5PGl55JjET1npsbcxq408wCqYk
 XrAJbO05yivBJaQttOOqOOS1mPl7CR2HrZ4A4rktLw0L4W7Jevq2e2gZdA97CW/JMA/s
 qjOAvtyt4wKaXtqBnCIGKtMbKFrHskIYy3p5ow3y5BCXBa0xYJKVkqgoVlFVicm/+6F0
 CJ8lXILytH76nr8KKzkQNO9SIJvdr52C7uAwwikIApsGS5b67JcQSsBHXQiPNXtOtmBx
 qYaw==
X-Forwarded-Encrypted: i=1;
 AL+hErF3PkqqwL2Xwyy9/l5h4+sA5vYF9A02ZI365I08DUB4D/A+/nBenJeRV51X4sXq4eiYUHnkeUhjhXyZ@nongnu.org
X-Gm-Message-State: AB4q+uHCyK0/Sp+eDwyOBeFGQxgsJsq8CvRAcdoARFhxAnWBIBRcGXWW
 24e3FiIh22c/OQ12S/JpYhpUFZz0LBOiYpiH3IGjSqqyGhIr2XKvZHp9kBInbRR+zE5CLKNl6r4
 rjJW8UCVywH3Lh5delGEFG9y+RxWaRpTyqugP9sHWPHfdZf2kCreitDg4/Q==
X-Gm-Gg: AZFdTZemEq6snCwao6su27+buB6f7H73uEX9cMtufwxU7H3q1mosjehYLR4l/WjWKzm
 sDWqFo7HIQqFJ+bZFXpngd5Kez559NDeNIkA0IqwQ3t+0JfmnF1K4SzcxXSijgZpU8kcO8qhp+a
 ZHbyOb/ydg2xt/d0W2HQDWtLg3YF8T0d6ChCjFCZ0Zuv5aU+mMxmSR8n1Nc084xD3uMtHA7+KrP
 vGXjMFIsmJyhy7LjflLnf2Reta99B3tYDUDxvriRgajYXpIGw4vYHb5ygwWkR0Gusc7d6Wocs00
 C7pfzKfswV811OfbI7WQum3CONuePLaakzLGdRvyjpd/XxW6QdbOmENQSUQix9+2pmu6STIwQw2
 SJxtWzsmx5yGvYiyuSMprf/2a8+OpsVn/IsAuKZ6OBB3QXoKmTdkbIS2cyTencsD9x9WHe6dyvb
 rbB1Jd9+kT9x7bx8cEyw==
X-Received: by 2002:a05:620a:a98f:10b0:949:3ea1:3021 with SMTP id
 af79cd13be357-951de86cb27mr1055269885a.68.1797871131805; 
 Mon, 21 Dec 2026 08:38:51 -0800 (PST)
X-Received: by 2002:a05:620a:a98f:10b0:949:3ea1:3021 with SMTP id
 af79cd13be357-951de86cb27mr1055265785a.68.1797871131173; 
 Mon, 21 Dec 2026 08:38:51 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95409e1bb06sm271145485a.36.2026.12.21.08.38.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 08:38:50 -0800 (PST)
Message-ID: <009a199f-5ab6-4eec-8a38-bd95c6ae87dd@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:38:48 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/riscv: Fixed byte order in unit-stride vector
 accesses
To: Chandragupt Sharma <chandragupt.jsr@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Max Chou <max.chou@sifive.com>
References: <20261219192910.369663-1-chandragupt.jsr@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261219192910.369663-1-chandragupt.jsr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX374zy0JLypAB
 vMw9mgDCsBdPzZoQT/d8LE481SAhCC3iSm7UVM3TQ4U0bjIE0mGw3vN/dE4lk0QJ0GO9uEoBsCd
 vmMnctlcnalDLkD3rqFHH7J1hmEFKUY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX2jI2vfZrf2hZ
 yc0WorkXyEIcwmQh1WOQd2KOq762LXcMb0WCFJMljfXlT5msJhMrmmab+H4n3ZdWAFA3au5PVvg
 e7ahUF32rufGA/7Y+VDxC582/q8+2iafGIGSn7BAgMntuPMLF2aeI+2PEWcSIigMk4hqDIsY9GM
 HbBluHKwiw6+OldZ25jkMnTJKHf0TUk3CVFE6rfnSmejJVgnYOB5Wpyr2crtIIixI4hd0yxXY7S
 H7lSWIvUHJKrh01xvwyVIKvdXglI4BEUASJd/WafIiuRF/IU2QAKkMQjcifp3iSDQOXHZtd16GW
 Pce8tJWRdTHAs4XBCyIFRcV4PikyObx6i0t2mgolrR5bEzIEgetlAXuf4TlTccD8JWCaDlDidpP
 8YuE2jATfg1Hgkl3Hl4cIPZqg1kKApFY05Qzda1w94G3BBnpNafkqauevEwBfJSZpcYrCbYNYNa
 rlAjxDS6LErKHuxLo5Q==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29561c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=wUHgSIAFMZ_OG-W6Q3gA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 6C5d9CMULTAQXK58K3KTAqzt0B-YOlSh
X-Proofpoint-ORIG-GUID: 6C5d9CMULTAQXK58K3KTAqzt0B-YOlSh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210040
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/19/2026 4:29 PM, Chandragupt Sharma wrote:
> The direct RAM path used little-endian accessors even when the guest
> used big-endian data. This reversed the bytes in multibyte vector
> loads and stores.
> 
> Selected the guest byte order before the element loop and kept the
> direct RAM path. Used plain MO_8 for single-byte accesses.
> 
> Added an RV64 regression test that checked the loaded value and the
> stored bytes independently.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5144
> AI-used-for: tests
> Signed-off-by: Chandragupt Sharma <chandragupt.jsr@gmail.com>
> ---

LGTM but it would be nice is someone more acquainted with the vector code could
take a look.


Max, can you please take a look?  Thanks,

Daniel

>   target/riscv/tcg/vector_helper.c        | 108 +++++++++++++++---------
>   tests/tcg/riscv64/system/meson.build    |   4 +
>   tests/tcg/riscv64/test-rvv-endianness.S |  52 ++++++++++++
>   3 files changed, 122 insertions(+), 42 deletions(-)
>   create mode 100644 tests/tcg/riscv64/test-rvv-endianness.S
> 
> diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
> index 917a48b5..beec7620 100644
> --- a/target/riscv/tcg/vector_helper.c
> +++ b/target/riscv/tcg/vector_helper.c
> @@ -214,7 +214,8 @@ static inline MemOpIdx vext_make_memop_idx(CPURISCVState *env, size_t size)
>   /* elements operations for load and store */
>   typedef void vext_ldst_elem_fn_tlb(CPURISCVState *env, abi_ptr addr,
>                                      uint32_t idx, void *vd, uintptr_t retaddr);
> -typedef void vext_ldst_elem_fn_host(void *vd, uint32_t idx, void *host);
> +typedef void VextLdStElemHostFn(void *vd, uint32_t idx, void *host,
> +                               MemOp endian);
>   
>   #define GEN_VEXT_TLB_LD_ELEM(NAME, ETYPE, H, LDSUF)         \
>   static inline QEMU_ALWAYS_INLINE                            \
> @@ -226,12 +227,16 @@ void NAME##_tlb(CPURISCVState *env, abi_ptr addr,           \
>       *cur = cpu_##LDSUF##_mmu(env, addr, oi, retaddr);       \
>   }                                                           \
>   
> -#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H, LDSUF)        \
> +#define GEN_VEXT_HOST_LD_ELEM(NAME, ETYPE, H)               \
>   static inline QEMU_ALWAYS_INLINE                            \
> -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> +                 MemOp endian)                              \
>   {                                                           \
> -    ETYPE *cur = ((ETYPE *)vd + H(idx));                    \
> -    *cur = (ETYPE)LDSUF##_p(host);                          \
> +    ETYPE *cur = (ETYPE *)vd + H(idx);                      \
> +    MemOp mop = sizeof(ETYPE) == 1 ? MO_8 :                 \
> +                size_memop(sizeof(ETYPE)) | endian;         \
> +                                                            \
> +    *cur = ldm_p(host, mop);                                \
>   }
>   
>   GEN_VEXT_TLB_LD_ELEM(lde_b, uint8_t,  H1, ldb)
> @@ -239,10 +244,10 @@ GEN_VEXT_TLB_LD_ELEM(lde_h, uint16_t, H2, ldw)
>   GEN_VEXT_TLB_LD_ELEM(lde_w, uint32_t, H4, ldl)
>   GEN_VEXT_TLB_LD_ELEM(lde_d, uint64_t, H8, ldq)
>   
> -GEN_VEXT_HOST_LD_ELEM(lde_b, uint8_t,  H1, ldub)
> -GEN_VEXT_HOST_LD_ELEM(lde_h, uint16_t, H2, lduw_le)
> -GEN_VEXT_HOST_LD_ELEM(lde_w, uint32_t, H4, ldl_le)
> -GEN_VEXT_HOST_LD_ELEM(lde_d, uint64_t, H8, ldq_le)
> +GEN_VEXT_HOST_LD_ELEM(lde_b, uint8_t,  H1)
> +GEN_VEXT_HOST_LD_ELEM(lde_h, uint16_t, H2)
> +GEN_VEXT_HOST_LD_ELEM(lde_w, uint32_t, H4)
> +GEN_VEXT_HOST_LD_ELEM(lde_d, uint64_t, H8)
>   
>   #define GEN_VEXT_TLB_ST_ELEM(NAME, ETYPE, H, STSUF)         \
>   static inline QEMU_ALWAYS_INLINE                            \
> @@ -254,12 +259,16 @@ void NAME##_tlb(CPURISCVState *env, abi_ptr addr,           \
>       cpu_##STSUF##_mmu(env, addr, data, oi, retaddr);        \
>   }                                                           \
>   
> -#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H, STSUF)        \
> +#define GEN_VEXT_HOST_ST_ELEM(NAME, ETYPE, H)               \
>   static inline QEMU_ALWAYS_INLINE                            \
> -void NAME##_host(void *vd, uint32_t idx, void *host)        \
> +void NAME##_host(void *vd, uint32_t idx, void *host,        \
> +                 MemOp endian)                              \
>   {                                                           \
> -    ETYPE data = *((ETYPE *)vd + H(idx));                   \
> -    STSUF##_p(host, data);                                  \
> +    ETYPE data = ((ETYPE *)vd)[H(idx)];                     \
> +    MemOp mop = sizeof(ETYPE) == 1 ? MO_8 :                 \
> +                size_memop(sizeof(ETYPE)) | endian;         \
> +                                                            \
> +    stm_p(host, mop, data);                                 \
>   }
>   
>   GEN_VEXT_TLB_ST_ELEM(ste_b, uint8_t,  H1, stb)
> @@ -267,10 +276,10 @@ GEN_VEXT_TLB_ST_ELEM(ste_h, uint16_t, H2, stw)
>   GEN_VEXT_TLB_ST_ELEM(ste_w, uint32_t, H4, stl)
>   GEN_VEXT_TLB_ST_ELEM(ste_d, uint64_t, H8, stq)
>   
> -GEN_VEXT_HOST_ST_ELEM(ste_b, uint8_t,  H1, stb)
> -GEN_VEXT_HOST_ST_ELEM(ste_h, uint16_t, H2, stw_le)
> -GEN_VEXT_HOST_ST_ELEM(ste_w, uint32_t, H4, stl_le)
> -GEN_VEXT_HOST_ST_ELEM(ste_d, uint64_t, H8, stq_le)
> +GEN_VEXT_HOST_ST_ELEM(ste_b, uint8_t,  H1)
> +GEN_VEXT_HOST_ST_ELEM(ste_h, uint16_t, H2)
> +GEN_VEXT_HOST_ST_ELEM(ste_w, uint32_t, H4)
> +GEN_VEXT_HOST_ST_ELEM(ste_d, uint64_t, H8)
>   
>   static inline QEMU_ALWAYS_INLINE void
>   vext_continuous_ldst_tlb(CPURISCVState *env, vext_ldst_elem_fn_tlb *ldst_tlb,
> @@ -285,13 +294,13 @@ vext_continuous_ldst_tlb(CPURISCVState *env, vext_ldst_elem_fn_tlb *ldst_tlb,
>   }
>   
>   static inline QEMU_ALWAYS_INLINE void
> -vext_continuous_ldst_host(CPURISCVState *env, vext_ldst_elem_fn_host *ldst_host,
> +vext_continuous_ldst_host(CPURISCVState *env, VextLdStElemHostFn *ldst_host,
>                           void *vd, uint32_t evl, uint32_t reg_start, void *host,
> -                        uint32_t esz, bool is_load)
> +                        uint32_t esz, bool is_load, MemOp endian)
>   {
>       if (HOST_BIG_ENDIAN) {
>           for (; reg_start < evl; reg_start++, host += esz) {
> -            ldst_host(vd, reg_start, host);
> +            ldst_host(vd, reg_start, host, endian);
>           }
>       } else {
>           if (esz == 1) {
> @@ -305,7 +314,7 @@ vext_continuous_ldst_host(CPURISCVState *env, vext_ldst_elem_fn_host *ldst_host,
>               }
>           } else {
>               for (; reg_start < evl; reg_start++, host += esz) {
> -                ldst_host(vd, reg_start, host);
> +                ldst_host(vd, reg_start, host, endian);
>               }
>           }
>       }
> @@ -399,13 +408,33 @@ GEN_VEXT_ST_STRIDE(vsse64_v, int64_t, ste_d_tlb)
>    * unit-stride: access elements stored contiguously in memory
>    */
>   
> +static inline QEMU_ALWAYS_INLINE void
> +vext_page_ldst_host(CPURISCVState *env, void *vd, void *host, uint32_t evl,
> +                    uint32_t nf, uint32_t max_elems, uint32_t esz,
> +                    bool is_load, VextLdStElemHostFn *ldst_host,
> +                    MemOp endian)
> +{
> +    if (nf == 1) {
> +        vext_continuous_ldst_host(env, ldst_host, vd, evl, env->vstart,
> +                                  host, esz, is_load, endian);
> +    } else {
> +        for (uint32_t i = env->vstart; i < evl; ++i) {
> +            for (uint32_t k = 0; k < nf; ++k) {
> +                ldst_host(vd, i + k * max_elems, host, endian);
> +                host += esz;
> +            }
> +        }
> +    }
> +}
> +
>   /* unmasked unit-stride load and store operation */
>   static inline QEMU_ALWAYS_INLINE void
>   vext_page_ldst_us(CPURISCVState *env, void *vd, target_ulong addr,
>                     uint32_t elems, uint32_t nf, uint32_t max_elems,
>                     uint32_t log2_esz, bool is_load, int mmu_index,
>                     vext_ldst_elem_fn_tlb *ldst_tlb,
> -                  vext_ldst_elem_fn_host *ldst_host, uintptr_t ra)
> +                  VextLdStElemHostFn *ldst_host, uintptr_t ra,
> +                  bool element_endian)
>   {
>       void *host;
>       int i, k, flags;
> @@ -434,18 +463,13 @@ vext_page_ldst_us(CPURISCVState *env, void *vd, target_ulong addr,
>        * Otherwise, we will fall back to the slow TLB-path.
>        */
>       if (flags == 0 && (riscv_cpu_cfg(env)->ext_zicclsm || !misaligned)) {
> -        if (nf == 1) {
> -            vext_continuous_ldst_host(env, ldst_host, vd, evl, env->vstart,
> -                                      host, esz, is_load);
> +        /* Use a constant byte order in the element loop. */
> +        if (element_endian && log2_esz && mo_endian_env(env) == MO_BE) {
> +            vext_page_ldst_host(env, vd, host, evl, nf, max_elems, esz,
> +                                is_load, ldst_host, MO_BE);
>           } else {
> -            for (i = env->vstart; i < evl; ++i) {
> -                k = 0;
> -                while (k < nf) {
> -                    ldst_host(vd, i + k * max_elems, host);
> -                    host += esz;
> -                    k++;
> -                }
> -            }
> +            vext_page_ldst_host(env, vd, host, evl, nf, max_elems, esz,
> +                                is_load, ldst_host, MO_LE);
>           }
>           env->vstart += elems;
>       } else {
> @@ -470,7 +494,7 @@ vext_page_ldst_us(CPURISCVState *env, void *vd, target_ulong addr,
>   static inline QEMU_ALWAYS_INLINE void
>   vext_ldst_us(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
>                vext_ldst_elem_fn_tlb *ldst_tlb,
> -             vext_ldst_elem_fn_host *ldst_host, uint32_t log2_esz,
> +             VextLdStElemHostFn *ldst_host, uint32_t log2_esz,
>                uint32_t evl, uintptr_t ra, bool is_load)
>   {
>       uint32_t k;
> @@ -511,7 +535,7 @@ vext_ldst_us(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
>       /* Load/store elements in the first page */
>       if (likely(elems)) {
>           vext_page_ldst_us(env, vd, addr, elems, nf, max_elems, log2_esz,
> -                          is_load, mmu_index, ldst_tlb, ldst_host, ra);
> +                          is_load, mmu_index, ldst_tlb, ldst_host, ra, true);
>       }
>   
>       /* Load/store elements in the second page */
> @@ -532,7 +556,7 @@ vext_ldst_us(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
>   
>           /* Load/store elements in the second page */
>           vext_page_ldst_us(env, vd, addr, elems, nf, max_elems, log2_esz,
> -                          is_load, mmu_index, ldst_tlb, ldst_host, ra);
> +                          is_load, mmu_index, ldst_tlb, ldst_host, ra, true);
>       }
>   
>       env->vstart = 0;
> @@ -719,7 +743,7 @@ GEN_VEXT_ST_INDEX(vsxei64_64_v, int64_t, idx_d, ste_d_tlb)
>   static inline void
>   vext_ldff(void *vd, void *v0, target_ulong base, CPURISCVState *env,
>             uint32_t desc, vext_ldst_elem_fn_tlb *ldst_tlb,
> -          vext_ldst_elem_fn_host *ldst_host, uint32_t log2_esz, uintptr_t ra)
> +          VextLdStElemHostFn *ldst_host, uint32_t log2_esz, uintptr_t ra)
>   {
>       uint32_t i, k, vl = 0, load_vl;
>       uint32_t nf = vext_nf(desc);
> @@ -800,7 +824,7 @@ ProbeSuccess:
>                   elems = MIN(elems, load_vl - env->vstart);
>                   vext_page_ldst_us(env, vd, addr, elems, nf, max_elems,
>                                     log2_esz, true, mmu_index, ldst_tlb,
> -                                  ldst_host, ra);
> +                                  ldst_host, ra, true);
>               }
>   
>               /* Load/store elements in the second page */
> @@ -822,7 +846,7 @@ ProbeSuccess:
>                   /* Load/store elements in the second page */
>                   vext_page_ldst_us(env, vd, addr, elems, nf, max_elems,
>                                     log2_esz, true, mmu_index, ldst_tlb,
> -                                  ldst_host, ra);
> +                                  ldst_host, ra, true);
>               }
>           } else {
>               for (i = env->vstart; i < load_vl; i++) {
> @@ -880,7 +904,7 @@ GEN_VEXT_LDFF(vle64ff_v, int64_t, lde_d_tlb, lde_d_host)
>   static inline QEMU_ALWAYS_INLINE void
>   vext_ldst_whole(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
>                   vext_ldst_elem_fn_tlb *ldst_tlb,
> -                vext_ldst_elem_fn_host *ldst_host, uint32_t log2_esz,
> +                VextLdStElemHostFn *ldst_host, uint32_t log2_esz,
>                   uintptr_t ra, bool is_load)
>   {
>       target_ulong page_split, elems, addr;
> @@ -903,7 +927,7 @@ vext_ldst_whole(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
>       /* Load/store elements in the first page */
>       if (likely(elems)) {
>           vext_page_ldst_us(env, vd, addr, elems, 1, max_elems, log2_esz,
> -                          is_load, mmu_index, ldst_tlb, ldst_host, ra);
> +                          is_load, mmu_index, ldst_tlb, ldst_host, ra, false);
>       }
>   
>       /* Load/store elements in the second page */
> @@ -921,7 +945,7 @@ vext_ldst_whole(void *vd, target_ulong base, CPURISCVState *env, uint32_t desc,
>   
>           /* Load/store elements in the second page */
>           vext_page_ldst_us(env, vd, addr, elems, 1, max_elems, log2_esz,
> -                          is_load, mmu_index, ldst_tlb, ldst_host, ra);
> +                          is_load, mmu_index, ldst_tlb, ldst_host, ra, false);
>       }
>   
>       env->vstart = 0;
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index 9edab1fd..52d630ea 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -57,6 +57,10 @@ tests += {
>     'test-vle32ff.S': {
>       'cflags': cflags + ['-march=rv64gcv'],
>       'qemu_args': ['-cpu', 'rv64,v=true', qemu_args],
> +  },
> +  'test-rvv-endianness.S': {
> +    'cflags': cflags + ['-march=rv64gcv'],
> +    'qemu_args': ['-cpu', 'rv64,v=true,big-endian=true', qemu_args],
>     }
>   }
>   
> diff --git a/tests/tcg/riscv64/test-rvv-endianness.S b/tests/tcg/riscv64/test-rvv-endianness.S
> new file mode 100644
> index 00000000..c9180921
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-rvv-endianness.S
> @@ -0,0 +1,52 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +
> +	.option	norvc
> +	.option	norelax
> +
> +	.text
> +	.globl	_start
> +_start:
> +	li	t0, (1 << 9)	/* Set mstatus.VS to Initial. */
> +	csrs	mstatus, t0
> +	vsetivli zero, 1, e32, m1, ta, ma
> +	li	a0, 0
> +
> +	/* Check the numeric value loaded from a known byte sequence. */
> +	lla	t0, input
> +	li	t1, 0x61626380
> +	vle32.v	v1, (t0)
> +	vmv.x.s	t2, v1
> +	beq	t1, t2, 1f
> +	ori	a0, a0, 1
> +
> +1:
> +	/* Store a value independent of the preceding load. */
> +	lla	t0, output
> +	li	t1, 0x01020304
> +	vmv.v.x	v1, t1
> +	vse32.v	v1, (t0)
> +	lwu	t2, 0(t0)
> +	beq	t1, t2, 2f
> +	ori	a0, a0, 2
> +
> +2:
> +	/* The virt test finisher expects little-endian values. */
> +	li	t1, 0x55550000	/* FINISHER_PASS */
> +	beqz	a0, 3f
> +	li	t1, 0x33330000	/* FINISHER_FAIL */
> +	slli	a0, a0, 8
> +	or	t1, t1, a0
> +3:
> +	li	t0, 0x100000
> +	sw	t1, 0(t0)
> +	j	.
> +
> +	.section .rodata
> +	.balign	4
> +input:
> +	.byte	0x61, 0x62, 0x63, 0x80
> +
> +	.bss
> +	.balign	4
> +output:
> +	.space	4


