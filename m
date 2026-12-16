Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E7D606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=Ik+r4dJq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrxD-0004Dd-54; Wed, 16 Dec 2026 11:34:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrwi-00042f-46
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:33:45 -0500
Received: from mr-2004g-snip6-11.eps.apple.com ([2a01:b747:3000:203::47]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrwf-0000lJ-Hd
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:33:39 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-4 (Postfix) with ESMTPS id
 6306F1800195; Wed, 16 Dec 2026 16:33:33 +0000 (UTC)
X-ICL-RepId: 01a27fb3-b4c8-75ad-8792-d0cb1e50b94f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438814; x=1828974814;
 bh=CdJZEpwJEzLLccbswprCGsR4wqEOxPagJCO+ZznStp0=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=Ik+r4dJqozYtYAhRKXeEmuxYLx0BuXefxjsPhcIRv6PeXdF4xAdx6qJc/zbmG8PQPzPZJi1OMZF0vh477NrC8Q7d+5l/SxI0JOoKif70dUo4m8mF7GbpG9PJ/X5NzCz/O1zuhA7fhN6IT93/+8BmJweLmKgB5Tc/F82ZjNO6re+ziXgHPZLaPp3v8vnV7bNa8H0tSLZR/jfnOhwPI8xQ5DXx6+0asUIAYweQBDq0TkAjrir0WaweW9tvnBwGOjra+gjHYstqlBM2BZkMMi07Sn4i+kz3JC7MKH68Pw4O//FFycFRs3S3NHN3IMpw6s8iNjsxrj4UnF6bMbE7izXXFQ==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-4 (Postfix) with ESMTPSA id
 B35BC180099E; Wed, 16 Dec 2026 16:33:30 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 03/31] target/arm: Add MPAMSM_EL1 register
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-4-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:33:20 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <E85B627D-2F9E-4620-8F6F-086442278F5F@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-4-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX2NUE37dGNcRo
 kDQbV5JQAYV9hhKBm91Ans/I96qXaR4CvoS5zNH+Uqw/+SSPG9uvQaSH7hOkV5q/HuRZr+CcWEs
 dSp3jNhr8LUgDx2/uMGYZRBK0h+QcwI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXwJqpkR9vODbk
 fOrdK1Q0XR0crVU1pVGshv1Ag7a/tA6LKKSfQg8DCPYHwAfutAX99oejlsb3kJNLq0x1IszKfd5
 k/Z/61G7IuTNbC4Yfq6xqGm6gqgalfI/2DlhNic2pEVcYosVfrz/qeajaLFcDBX4Yo30RZReXgg
 iUfTjA8+hLazCAOldcHB3Ed7kyN4zKUkx9fD9OXzOLDtqPF9Xt9fodMwMwj3zBPLFXEm8/N9hqP
 QVNMYA+YJSj3be2wKu7TXwHcGCvsm6pOAAhfwPwO2XkaFbcof+cjmZozZYN5CydbDfCppGBYQSv
 G2tihqZbsf6QdN6cb1qvSTOOkCBeqQ/CpqJmDWYqqerSqJXlhR07Qys3G80bnU=
X-Proofpoint-GUID: h7v74KHJW4-OWOolAH3VKZN-sT7Kbi32
X-Authority-Info-Out: v=2.4 cv=cY9HPXDM c=1 sm=1 tr=0 ts=6b22bd5d
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22 a=u51xplLbJFFac7_6oUtg:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FTNsC72UyitmdYMtgigA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: h7v74KHJW4-OWOolAH3VKZN-sT7Kbi32
X-JNJ: AAAAAAABx5ByB3r9yKy5IQj0bi3iuRlxClV7qJHU8n0AJEbKeUyuLEtx1nlBr5LZpV/jwf
 r4aKq3viS/n8GTG+dfNCOWvKXZTKXBP77Q6+MGsH4xUHOGGg7j0UOgikmqXkoxbZCQW71Z
 oEawzz0wQkqdKJKRj2VDcV4VsJoTcEgCb3oRPhP/akKQIczvOtTwUyxLA/F0h6eBpFBeJQ
 oL2jZ01qtZSJEnnUfume3LxZQxVxtfJnUWvRSBMUAZ2FQHMaiUXlioEEjT0qqwdHXy52m1
 Vov4cgQ0AGZGcbK9d21/bufYytAD3TsYCx51nhFRqTCJ97d66cjsyjbmIDgkNKYF/6+/D4
 KUNWksCH0fwgqTRLjHRxrHwg5l/VPyt7Z9t5DDclYfgs0tfI7hBKwK6ioo/4yrVCJpTKo3
 r+lA6fX2We6OTkqc+fCCYfmlEpuJxQjO/mPzaiLfJastCvEFU4PnMHbJsK421FTXpiX9B4
 3IlR7Tl+aopugsIPOBZ2SC/E4ocpx5UU7Dxea1yIIAzYQEarMwF66JITrZ1nX8wVkfss2P
 tZDJzet/NTYLRMgxRaVAG0Dg0XZbDsRuUlXxxa1VMLLoXFC4jLBt4QCeWn7Z+ZpcIAmu29
 v8z2W6Dt3Q+oi58qTCY7QLV0BO9zRC7tLhlKG14Ss+fbBwMb5A0GEhYqSe/dEnhRA0xZDf
 4wIz4ETGyjJneqTKyyWpVkFE+AucnvBJhyIXL4JdkJNdJrVRVZAFdxXL1ojUskRjb8+Liy
 9rTIZcK7rZkEgn/S2W0e3vTMm/r24722sBcurEtF0E+tdZTmJgSsPKCD1+cn0EKHZHuqvh
 npSvK6geupftYQg/rbMxYurNSpUDzU1uO2LOoQUtyE4D0cy0J0A6wJB9fw2ibbW9I8XtRk
 WABsYb29Y1Keb2tx7Bk+iOOQxXpOQF/y0qq71OJG65kOE=
Received-SPF: pass client-ip=2a01:b747:3000:203::47;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.mr.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16. Dec 2026, at 08:28, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> 
> FEAT_MPAM_SMS's MPAMSM_EL1 was missing.  The MPAM enable path writes
> the register unconditionally when SME is present, so enabling MPAM
> takes an UNDEFINED instruction.  Register it backed by CPU state like
> the other MPAM registers.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> ---
> v3:
> - Register MPAMSM_EL1 only when both FEAT_SME and FEAT_MPAM are
>  present.
> v2:
> - Drop ARM_CP_ALIAS and mask the RES0 bits on write (Jonathan).
> - Only expose MPAMSM_EL1 when FEAT_SME is present; trap access unless
>  MPAM2_EL2.EnMPAMSM is set (Jonathan).
> ---
> target/arm/cpu-features.h |  2 ++
> target/arm/cpu.h          |  1 +
> target/arm/helper.c       | 32 ++++++++++++++++++++++++++++++++
> 3 files changed, 35 insertions(+)
> 
> diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
> index fb8fa600ae..85a720463e 100644
> --- a/target/arm/cpu-features.h
> +++ b/target/arm/cpu-features.h
> @@ -485,6 +485,8 @@ FIELD(MPAM1_EL1, PMG_D, 40, 8)
> FIELD(MPAM1_EL1, PARTID_I, 0, 16)
> FIELD(MPAM1_EL1, PMG_I, 32, 8)
> FIELD(MPAM1_EL1, MPAMEN, 63, 1)
> +FIELD(MPAMSM_EL1, PARTID_D, 16, 16)
> +FIELD(MPAMSM_EL1, PMG_D, 40, 8)
> 
> FIELD(DBGDEVID1, PCSROFFSET, 0, 4)
> 
> diff --git a/target/arm/cpu.h b/target/arm/cpu.h
> index c8b883b1dd..5c66a58986 100644
> --- a/target/arm/cpu.h
> +++ b/target/arm/cpu.h
> @@ -762,6 +762,7 @@ typedef struct CPUArchState {
>     uint64_t mpam0_el1;
>     uint64_t mpam1_el1;
>     uint64_t mpam2_el2;
> +    uint64_t mpamsm_el1;
> 
>     /* Optional fault info across tlb lookup. */
>     ARMMMUFaultInfo *tlb_fi;
> diff --git a/target/arm/helper.c b/target/arm/helper.c
> index 86564dc812..0f6a1ed2a9 100644
> --- a/target/arm/helper.c
> +++ b/target/arm/helper.c
> @@ -6679,6 +6679,35 @@ static void define_mpam_el1_regs(ARMCPU *cpu)
> }
> 
> 
> +#define MPAMSM_EL1_VALID_MASK \
> +    (R_MPAMSM_EL1_PARTID_D_MASK | R_MPAMSM_EL1_PMG_D_MASK)
> +
> +static void mpamsm_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
> +                             uint64_t value)
> +{
> +    raw_write(env, ri, value & MPAMSM_EL1_VALID_MASK);
> +}
> +
> +static CPAccessResult access_mpamsm(CPUARMState *env,
> +                                    const ARMCPRegInfo *ri, bool isread)
> +{
> +    if (arm_current_el(env) < 2 && arm_is_el2_enabled(env) &&
> +        !(env->mpam2_el2 & R_MPAM2_EL2_EnMPAMSM_MASK)) {
> +        return CP_ACCESS_TRAP_EL2;
> +    }
> +    return CP_ACCESS_OK;
> +}
> +
> +static const ARMCPRegInfo mpamsm_el1_reginfo = {
> +    .name = "MPAMSM_EL1", .state = ARM_CP_STATE_AA64,
> +    .opc0 = 3, .opc1 = 0, .crn = 0xa, .crm = 5, .opc2 = 3,
> +    .access = PL1_RW,
> +    .accessfn = access_mpamsm,
> +    .fieldoffset = offsetof(CPUARMState, mpamsm_el1),
> +    .resetvalue = 0,
> +    .writefn = mpamsm_el1_write, .raw_writefn = raw_write,
> +};
> +
> void register_cp_regs_for_features(ARMCPU *cpu)
> {
>     /* Register all the coprocessor registers based on feature bits */
> @@ -7912,6 +7941,9 @@ void register_cp_regs_for_features(ARMCPU *cpu)
> 
>     if (cpu_isar_feature(aa64_sme, cpu)) {
>         define_arm_cp_regs(cpu, sme_reginfo);
> +        if (cpu_isar_feature(aa64_mpam, cpu)) {
> +            define_one_arm_cp_reg(cpu, &mpamsm_el1_reginfo);
> +        }
>     }
>     if (cpu_isar_feature(aa64_pauth, cpu)) {
>         define_arm_cp_regs(cpu, pauth_reginfo);
> -- 
> 2.34.1
> 
> 


