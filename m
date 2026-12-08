Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AD3606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En4oDdZM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOyNUEZP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb3Bl-0007qK-QR; Tue, 08 Dec 2026 16:57:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xb3Bh-0007pO-LX
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:57:29 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xb3Be-00011y-KB
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:57:28 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kk4F33325427
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 21:57:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 p67CONLXPNyl4I5ZHk7QXuY8QNxffutVoPL3FMlkn3s=; b=En4oDdZMZXD78W9o
 +tiBkC6cw8e6SUvc9ECRShohm4JztxkKvQAZv4kOpSnP6EAWz4RygR9GPnWiYmKj
 rBPrL/proFM8E1GO2NuFRptu+csynXcwjTp+EVvS/3dH2CMM1zhNei50Mr6OlFCr
 18v27SSEYaWGFEdlfkAngoOxYcgY10MnwntzqVzZdHfu4uE2z0e+4gyXXSLMmEmI
 ZHuqiImAC0Zf+rThGQXdWiDbf494h2Qe3NmdQ9Y8Fpk5hLezO1C8wbtpCRwcr61F
 MbLcQzybQt5ItdNR/3GtnMso52pGyW9oJu+LTQnrifhlP/rq3c4vC0u3z39QZ75+
 fGuOpA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh0ckk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 21:57:23 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-375bac6bd21so422131eec.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 13:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796767042; x=1797371842; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=p67CONLXPNyl4I5ZHk7QXuY8QNxffutVoPL3FMlkn3s=;
 b=NOyNUEZPXSqHHCmBuNWBF2oHHLsVMw0st6y2pR7WY9LwtXhVCG7nLWIPImFD7S1M9O
 2avIt0tViVZGiJweYNHpB8HWLfj4GvmoSPAfobo32gWtxZ1xrzt9nTotjpAnK1n+CRCw
 tymPNuY6caKD3Q+jZEYsQPRNMhjr/dWDW8C/xjIpDU4kbElWU696iqau43Z64JP3EEU+
 UdfGCfqec+gyBF8gn7n+zlQWK3KTW1YIPSe43ux+mn0epliPHG8Q1FutZV41iCPJXmj8
 O2zQ/T5D/8cCirKABvdk+CdNih0wPMRpuV6SFEdascOOQuFGyAQFkmUKV0ZiT7o1Fj/O
 n/2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796767042; x=1797371842;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p67CONLXPNyl4I5ZHk7QXuY8QNxffutVoPL3FMlkn3s=;
 b=ngkx9qhdkC8KZzvMUvOw9GmM0Bk5trBmADUmxC8/qgM3ppKV3+YjSLtdSYYdSaF6R1
 eFktseoSMIe604QW+uQ0Ejz+KbC1M5qx8Snpqs/HrUeTn4j5cu4K6cL9ExQ33I+ANGgg
 H1a3nsW6q+/z6XqveXpeH9lTO4Iy/nKdpmHE/GzndpaFp/VcrFguyi50BcjplcK2xnKp
 DO34bqVC9fZBiCrRg9xVufevEfrsB1svkYv1Ih4tkz0iNIh+p0Cz7x9JweTCZ6BBSuPd
 ihBuF+fJsCN4NoOywK1GeEOknM6gftTQPUYXpP6GotGZIWpPAK4P1sUrFNjJjejhC83u
 eGow==
X-Forwarded-Encrypted: i=1;
 AL+hErGb6U2P21RPHjcAck7gl+rHTu7AyL2ju7wGPTAnu8uYw2BR9OnbjSgm6ueTA0Qs3O2Lv/aGH+ZZMiSE@nongnu.org
X-Gm-Message-State: AB4q+uGD4whX+C5Yt2cnGdnla340qCx7Cvp3Usn7KF41F6PESF2CI7Lx
 cPhTEa90rCtY875XB+VPZ/2YHs8FCK/iRUsCMx3Un0OHtlXNJmjtsBDKClOpIRHbVoWvXeXBtfP
 PeT+TYCc/63iojYSpeEoGIuoXzI1AMZrApZCznTV6q6W0yRYO8BSZIQ2u0Q==
X-Gm-Gg: AZFdTZfFfPhSa9018nPaHY+HRU6e2HOMYPokc0H7Vqn5EKZ1pc5OgShkVSpHVTqAtIw
 4i5O+V+SB3Px1bwn3G8N/AbBAJetj/lSIgvWGSFnoIK6qqgeTvD0hjPQc9Hz3kDepW9/0ChFCX/
 dU8R8ccZlC5lgyuJWEEC06Ca64c/6QGsY0FZL0Rg3eJJQl3eS4Giz8T3ENyXlVRtXFLUFVnjHC7
 dvjp1W91ScxuZ6At/4nT4zd0/tt1qtF/uA2vHdGC40dj0rlTwlv4Zna+i5cL8VCjI9aduNbtHsP
 wvFRaYP+4SrZsJnTsDKNVjg3yqx0oK0CXtHowCWgfJjrKgdLo/gBLqiuKaTkXLaWaDn3xBwhwgm
 dMZuXhkxRZ6lOarTYN4YiY+mcxoTJef+2te0lCYn29FdrmA4szZaCeos/wjT1b00Q7a5erSoy
X-Received: by 2002:a05:693c:880d:10b0:381:5fe2:a079 with SMTP id
 5a478bee46e88-389bc22ce0emr730646eec.1.1796767042317; 
 Tue, 08 Dec 2026 13:57:22 -0800 (PST)
X-Received: by 2002:a05:693c:880d:10b0:381:5fe2:a079 with SMTP id
 5a478bee46e88-389bc22ce0emr730603eec.1.1796767041458; 
 Tue, 08 Dec 2026 13:57:21 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befbcd8esm747060eec.21.2026.12.08.13.57.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:57:21 -0800 (PST)
Date: Tue, 8 Dec 2026 13:57:18 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 01/29] target/arm: Add the MPAM2_EL2 register
Message-ID: <20261208135718.00007068@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-2-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-2-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MCBTYWx0ZWRfX8MZjfemOovyX
 GWcuh4VRZdPwVt0akck9q1wMloN7UNR4Cpjs3u6MwBGNKlepgPfDBxjEOebqM0LLf8NNoTW7/vT
 obkXgXuRTTOmwbPnWOSyOJ0eYZ3+uWPSyFYp9N7JiVt+85Wl4CbwUnbntCkCCMvFugXH+gODpxw
 jIIVzJZ99kSKb/PxTrqwKaLUOI0c+PwzrBc8FaHt9akD8p3uimyZkZPvY0wxw69sdK8XYK1Ug4I
 xT/PoqFFrp/xgzVo+K9yOFXSisrm2ZSoM1lGkm2XxJXDkNdpbzTX8u3E1cHK0z8lfN0DIaQlz/U
 mT8Qj01xdJ4FzycwWwuRloWvg3BZs/Tin75PoINqJG7To3BnOYcdcOaAxoh/k4n8Fo1Rs1T4iQd
 fe7ZiXR6CwCu2BmFpKqiEl9a2LzPkwu8vCt0esNdR3f5pFxEjuJzViS0XZEOKzwvH8ZofIxyWRn
 Trg/ps9Qe0+ItW9TCaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MCBTYWx0ZWRfX4lRMZXTT8rWd
 /DCAaIfOT45JPdePE3W7FXVAo1eTWi6xC1uQ8rbRq4tExnf6lkKlCmuo/4hhOSHF5gJYkh2BYCl
 YwFEvDwITUm2DcyrZoqhan7Gdicfa6Y=
X-Proofpoint-GUID: isyOyQrYIEaggUdIt9HIqMKSVTsbFd6i
X-Proofpoint-ORIG-GUID: isyOyQrYIEaggUdIt9HIqMKSVTsbFd6i
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b187d43 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=sdnBOlqOpzqvkfJk0UsA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080080
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:57:45 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> FEAT_MPAM's EL2 register is missing.  The MPAM enable path
> unconditionally clears MPAM2_EL2, so an EL2 owner that enables MPAM takes
> an UNDEFINED exception.
> 
> Register it as a normal EL2 read/write register backed by CPU state.
> 
> The model implements MPAM v1.1 without the MPAM virtualization
> option, so:
> - MPAMIDR_EL1.HAS_HCR reads 0, MPAMHCR_EL2 and the MPAMVPM<n>_EL2
>   registers therefore do not exist, and a direct access to MPAMHCR_EL2
>   is UNDEFINED.
> - HAS_ALTSP is 0 because the alternative PARTID spaces are not
>   modelled, so the ALTSP_* fields are RES0.
> 
> MPAMEN resets to 1 because the modelled firmware has enabled MPAM:
> no firmware in the virt machine programs it, and the enable path only
> probes for MPAM after it finds MPAMEN set.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Looks good to me.  Only question I'd have is where pople prefer
the callbacks to be in the file.  No idea if there is some ordering
I'm missing or it is fine where you have them.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
> v2:
> - Drop ARM_CP_ALIAS and give the registers explicit reset values.
> - Do not add MPAMHCR_EL2, the model does not implement MPAM
>   virtualization, so HAS_HCR is 0 and the register must be UNDEFINED.
> - ALTSP_* is RES0 (HAS_ALTSP is 0, MPAM v1.1).
> - Reset MPAMEN to 1 to model firmware that has enabled MPAM.
> ---
>  target/arm/cpu-features.h | 10 ++++++++++
>  target/arm/cpu.h          |  2 ++
>  target/arm/helper.c       | 26 ++++++++++++++++++++++++++
>  3 files changed, 38 insertions(+)
> 
> diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
> index b0edec2837..05780c2dcf 100644
> --- a/target/arm/cpu-features.h
> +++ b/target/arm/cpu-features.h
> @@ -459,6 +459,16 @@ FIELD(DBGDEVID, DOUBLELOCK, 20, 4)
>  FIELD(DBGDEVID, AUXREGS, 24, 4)
>  FIELD(DBGDEVID, CIDMASK, 28, 4)
>  
> +FIELD(MPAM2_EL2, MPAMEN, 63, 1)
> +FIELD(MPAM2_EL2, TIDR, 58, 1)
> +FIELD(MPAM2_EL2, EnMPAMSM, 50, 1)
> +FIELD(MPAM2_EL2, TRAPMPAM0EL1, 49, 1)
> +FIELD(MPAM2_EL2, TRAPMPAM1EL1, 48, 1)
> +FIELD(MPAM2_EL2, PMG_D, 40, 8)
> +FIELD(MPAM2_EL2, PMG_I, 32, 8)
> +FIELD(MPAM2_EL2, PARTID_D, 16, 16)
> +FIELD(MPAM2_EL2, PARTID_I, 0, 16)
> +
>  FIELD(DBGDEVID1, PCSROFFSET, 0, 4)
>  
>  FIELD(MVFR0, SIMDREG, 0, 4)
> diff --git a/target/arm/cpu.h b/target/arm/cpu.h
> index b2f393f501..b485ae5150 100644
> --- a/target/arm/cpu.h
> +++ b/target/arm/cpu.h
> @@ -759,6 +759,8 @@ typedef struct CPUArchState {
>      struct CPUBreakpoint *cpu_breakpoint[16];
>      struct CPUWatchpoint *cpu_watchpoint[16];
>  
> +    uint64_t mpam2_el2;
> +
>      /* Optional fault info across tlb lookup. */
>      ARMMMUFaultInfo *tlb_fi;
>  
> diff --git a/target/arm/helper.c b/target/arm/helper.c
> index f413b15eb7..259637b552 100644
> --- a/target/arm/helper.c
> +++ b/target/arm/helper.c
> @@ -6552,6 +6552,26 @@ static const ARMCPRegInfo fgwte3_reginfo[] = {
>      },
>  };
>  
> +/*
> + * The emulated PE implements MPAM v1.1 (ID_AA64PFR0_EL1.MPAM == 1 and
> + * ID_AA64PFR1_EL1.MPAM_FRAC == 1).  The alternative PARTID spaces and
> + * MPAM3_EL3 are not implemented (no RME, no EL3 in this model), so
> + * MPAMIDR_EL1 reports HAS_ALTSP and HAS_FORCE_NS as zero and those
> + * fields are RES0.
> + */
> +#define MPAM2_EL2_VALID_MASK \
> +    (R_MPAM2_EL2_MPAMEN_MASK | \
> +     R_MPAM2_EL2_EnMPAMSM_MASK | \
> +     R_MPAM2_EL2_TRAPMPAM0EL1_MASK | R_MPAM2_EL2_TRAPMPAM1EL1_MASK | \
> +     R_MPAM2_EL2_PMG_D_MASK | R_MPAM2_EL2_PMG_I_MASK | \
> +     R_MPAM2_EL2_PARTID_D_MASK | R_MPAM2_EL2_PARTID_I_MASK)
> +
> +static void mpam2_el2_write(CPUARMState *env, const ARMCPRegInfo *ri,
> +                            uint64_t value)
> +{
> +    raw_write(env, ri, value & MPAM2_EL2_VALID_MASK);
> +}
> +
>  void register_cp_regs_for_features(ARMCPU *cpu)
>  {
>      /* Register all the coprocessor registers based on feature bits */
> @@ -6925,6 +6945,12 @@ void register_cp_regs_for_features(ARMCPU *cpu)
>                .access = PL1_R, .type = ARM_CP_CONST,
>                .accessfn = access_tid3,
>                .resetvalue = cpu->isar.mvfr0 },
> +            { .name = "MPAM2_EL2", .state = ARM_CP_STATE_AA64,
> +              .opc0 = 3, .opc1 = 4, .crn = 0xa, .crm = 5, .opc2 = 0,
> +              .access = PL2_RW,
> +              .fieldoffset = offsetof(CPUARMState, mpam2_el2),
> +              .resetvalue = R_MPAM2_EL2_MPAMEN_MASK,
> +              .writefn = mpam2_el2_write, .raw_writefn = raw_write },
>              { .name = "MVFR1_EL1", .state = ARM_CP_STATE_AA64,
>                .opc0 = 3, .opc1 = 0, .crn = 0, .crm = 3, .opc2 = 1,
>                .access = PL1_R, .type = ARM_CP_CONST,


