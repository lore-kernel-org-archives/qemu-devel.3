Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F8C606A327
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=vjx6rEy7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrsi-0000CI-Lb; Wed, 16 Dec 2026 11:29:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrsg-0000AK-OZ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:29:30 -0500
Received: from mr-2005d-snip6-1.eps.apple.com ([2a01:b747:3000:206::22]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrsd-0004Ut-Ru
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:29:30 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPS id
 CE7B71802BDB; Wed, 16 Dec 2026 16:29:24 +0000 (UTC)
X-ICL-RepId: 01a27faf-e91c-719b-b1ff-a643bae4c3ad
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438566; x=1828974566;
 bh=zvqhoYy7ZgKBm/SJqkJBnHJ8sxhhBVP9ReNbC8SZOKk=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=vjx6rEy7uFF/YP3v/GfKYYCJtZ5MYfmc3S33Li64+KetR7rI7CroABhiSrfkKKfc6Fqr2XAwlvJXm99Rrq0OzrfwSsmZaSEzkwz7QUtKLsrUUhxORI2Pce5Ml0683GmoBPoft9+dsTtanL4jUrsBKe0LjxgDjT0p4ShPIl8yTsfVHiTHQOtsMAN0mNmQF4fcI+iBjFWNCzR0iKh5rOdxLg40CgaC7eTnrTx8qf5z55sPgUhwY2gsTNNTADGYBVIhaaOpD86Uu3IymTc5mO6vONoCUdYUsjhwwEQsXgQynzWLX0K1Xarqby+G4NL7N6GL1+n6WgugHG3o6TKeImv6TQ==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPSA id
 A5DD218000AE; Wed, 16 Dec 2026 16:29:21 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 02/31] target/arm: Add support for MPAM CPU registers
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-3-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:29:09 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2502340F-BC96-450B-BC7E-EC8ACBAFC0B6@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-3-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX0sf3WjidlG1K
 ShTBlhTk0Ip7t2iZ/RN5N/RsEY0eTafIbhf+wXIRC8ElsYDGxWoxXh+r8WQGoiUKhhIL6O84DOz
 zuRIgSy80tat8Y0WnqEKiblvNnmJuw5bKNXqp4GNMbBExCmRgrHtVDTLX/HRyaUScpXyI/takhy
 6DJYX8SLDJAXgUeOtSlFM5RGsAa46dAPjYQIUZbb4EvhEojtD6TWwpWQfQPHi2InaQ0ScYBFRcp
 avbTmSgwBdq+GyCpFz9y1NZ81vRg+TxzAQwTmgPVevvJOVhCNZaW4Fqwgew3MlZzG3BAXuANyyV
 2xCnGg0IODAXULl+xV3/ILnZrk7v6mhPZ1X7Po8y81hhCjlYjcNEOWXkM9R2Xw=
X-Authority-Info-Out: v=2.4 cv=fuNJ914f c=1 sm=1 tr=0 ts=6b22bc66
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22 a=sDovXfaXSf7fhjjRrxC9:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=ahk918Zlbku3wx6wIMIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: ETaSvkY54bqcP_site5o1pTSRaoh3rQR
X-Proofpoint-ORIG-GUID: ETaSvkY54bqcP_site5o1pTSRaoh3rQR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXwCaWz4VjjtBL
 InkOM+nYZQ5axra9k3vn2qWH0UiLTe4B/7jTqukM0m6wFfR4XXA99ocYLU6gOAV848AyjzC4/Rx
 CFVi8dPBhWno9PIyM0imCdHxR8nbbnE=
X-JNJ: AAAAAAABkvKgKrEGqF4CazwfrUDry8knUUhV4F6KgeMQl/WBshi63+VsuFVykCSGL5tbZ/
 Pyr/s3XYBjMJJlrnt4RvDnob1NJnVubU3iVdnG9p6SgRul+0E1MN8T8FmOWE++CJfUr1P3
 1o0KWGO2yANlwdZRo1B7o5OA/ski1/jdnhh3GPCKbjkEJEZklx3vOpZx64aR96iR/NcdwV
 bQOZ1KKhjZtpaTIA1xSqAMa7Q4HHNlXWzht3rsLcXk1PUj/5bfPdSSpEyaUPwEmWjAzL74
 obrJO+HD0WKNuACVkKlb1+pSWyHbepz1I55zhSP42YrSMEODPvavl8xt9KncWLOZqXKLV6
 NncV64kIiITFMjrV3abee/HjZ6cJTpg2TpCU2kP9vdmbFU1VlDe3JnbVYrWPF8cFV8A3/z
 fPSf//DRWtCi9tWUb2LtGG5af95zRpW4LQGYTq0x01/NVDCFgNijvfR5w/yZrnlBa149ar
 dcSkXweIcOtABMKlFym6LPRt4C0jKIthpZyIRSg7OY7IXUdhgY6bEoZrsXMPxZLua8toWO
 BACzdQTsPnjUa1SEM9vhr3C18yL2qkkz21kbqThIQYuu7Lzt6I3OsNzR2LFTYXHOy270GL
 JgEGqrFyN35GyeRlooLIOYOygB90JYskas49bMcthrzvUFRPWLUT8muGyAg281TfQwPBe5
 Z2IugoxM+g8BhTXqk29aY6BMQC1XNdUJnDY4tfDeZyV8jf8V2kCBfd++fEAH/fYGMsmczT
 iQ/QmgsrjwovG//1bgTfvezT4qp1CBbeWSIk0ptYRMcS43uQnhDno/N+a7gyLaAK61oAU/
 ZUXR8TPfAUOVZUpIL2e0ZWObx00INPkL0ujo80ayNrzmgxgkHUMcv9/7mWa2MyfLlXZREx
 nOzfMXoPHCmlGFPMXJP74sE8TQP9nCuOyotZmTpaOmKk7D99UNdn0WkyVvzCgmFLQ52iQY
 U9dMx9f93NZAdSbzDwVTlqA/81tDCY/L4gUIKfFaOipiRFdB9hDfB5ILuL6MwgZ8bJ/ggT
 9Z3ydiTTLzss0XyffpTi7UVy4d0NIvWaA5a4Z72aHKYZ9V421cmU96J+5WKCBA9fLvm+Qk
 Dat8K5bBvuuxNzyLN57XsUDdcFS63klspRPHqQGZ29doopkC8IXJ8OwugC67h7Ng0Wc1KV
 DX8IGKQssj1Ig2SI05LOKDC9tIearSFWkh6FquVT8u0Xysg5YT/iO+MD8OmQR815BK3wDK
 wgKWezPDZ0mnAgugwtg2kc7VMTmyinQ8MVvlfATKuzNRg8VAqqEcBVA6lKICQB/0w7YyMj
 iiq22V2T+hMqJEyh3iaWkmHozJQ5djAOt7jz+FF1Jsd0GyZwBSmfMPg8dqhmCQ0sdP/1g4
 /lyWCmhmXT3PgBPkmUrtd98hgA2I0XsQ7NGaMhOEVKM+LfkrVLvwK+NKCGFy2r9/ROOqVy
 ytIPUdz7dVMDTWoaxSGoEA59cVNc8kq/7K0UJxOCHjSXnPYIRIAAcSVpG8b7rRe4UaD9Xt
 +XGuoV0uu1QEoYLM1thph1pJ0jwcW7Vj83KoTvk1B4nnZFBOyJjzbV1DVdFMkfo/UayeNl
 YGvtphf5GtXZTrwi6cvmqk1Q==
Received-SPF: pass client-ip=2a01:b747:3000:206::22;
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
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Add the MPAM system registers for TCG: MPAMIDR_EL1 (RO) reporting 64
> PARTIDs and 4 PMGs, and MPAM0_EL1/MPAM1_EL1.
>=20
> MPAM1_EL1.MPAMEN is the read-only copy of MPAM2_EL2.MPAMEN when EL2 is
> implemented and EL3 is not, so an EL2 owner controls whether MPAM
> is enabled for EL1. A write to MPAM1_EL1.MPAMEN does not change it.
>=20
> Advertise FEAT_MPAM via ID_AA64PFR0.MPAM, and MPAM v1.1 via
> ID_AA64PFR1.MPAM_frac, for TCG CPUs.
>=20
> It is common to support MPAM on CPU cores, but not in the rest of the
> system, so there is little disadvantage in always enabling these.

Hmm=E2=80=A6

>=20
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
> v3:
> - Move MPAMIDR_EL1, MPAM0_EL1 and MPAM1_EL1 from v8_idregs[] into
>  define_mpam_el1_regs(), and register them only when the CPU has
>  FEAT_MPAM.
> v2:
> - MPAMIDR_EL1.HAS_TIDR is 1, so MPAM2_EL2.TIDR traps MPAMIDR_EL1 reads
>  from EL1 to EL2; HAS_HCR stays 0 because the model does not
>  implement MPAM virtualization.
> - Report MPAM v1.1 via ID_AA64PFR1.MPAM_frac.
> - MPAM1_EL1.MPAMEN is a read-only copy of MPAM2_EL2.MPAMEN when EL2 is
>  implemented.
> - Drop ARM_CP_ALIAS and give explicit reset values.
> ---
> target/arm/cpu-features.h |  17 ++++++
> target/arm/cpu.c          |  25 ++++++++-
> target/arm/cpu.h          |   5 ++
> target/arm/helper.c       | 109 ++++++++++++++++++++++++++++++++++++--
> 4 files changed, 149 insertions(+), 7 deletions(-)
>=20
> diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
> index 9c53464051..fb8fa600ae 100644
> --- a/target/arm/cpu-features.h
> +++ b/target/arm/cpu-features.h
> @@ -469,6 +469,23 @@ FIELD(MPAM2_EL2, PMG_I, 32, 8)
> FIELD(MPAM2_EL2, PARTID_D, 16, 16)
> FIELD(MPAM2_EL2, PARTID_I, 0, 16)
>=20
> +FIELD(MPAMIDR, PARTID_MAX, 0, 16)
> +FIELD(MPAMIDR, HAS_HCR, 17, 1)
> +FIELD(MPAMIDR, VPMR_MAX, 18, 3)
> +FIELD(MPAMIDR, PMG_MAX, 32, 8)
> +FIELD(MPAMIDR, HAS_ALTSP, 57, 1)
> +FIELD(MPAMIDR, HAS_TIDR, 58, 1)
> +FIELD(MPAMIDR, SP4, 59, 1)
> +FIELD(MPAMIDR, HAS_FORCE_NS, 60, 1)
> +FIELD(MPAMIDR, HAS_SDEFLT, 61, 1)
> +FIELD(MPAM0_EL1, PARTID_D, 16, 16)
> +FIELD(MPAM0_EL1, PMG_D, 40, 8)
> +FIELD(MPAM1_EL1, PARTID_D, 16, 16)
> +FIELD(MPAM1_EL1, PMG_D, 40, 8)
> +FIELD(MPAM1_EL1, PARTID_I, 0, 16)
> +FIELD(MPAM1_EL1, PMG_I, 32, 8)
> +FIELD(MPAM1_EL1, MPAMEN, 63, 1)
> +
> FIELD(DBGDEVID1, PCSROFFSET, 0, 4)
>=20
> FIELD(MVFR0, SIMDREG, 0, 4)
> diff --git a/target/arm/cpu.c b/target/arm/cpu.c
> index dde03ffdd6..31a96c33d7 100644
> --- a/target/arm/cpu.c
> +++ b/target/arm/cpu.c
> @@ -1329,6 +1329,9 @@ static const Property arm_cpu_has_el2_property =3D=

> static const Property arm_cpu_has_el3_property =3D
>             DEFINE_PROP_BOOL("has_el3", ARMCPU, has_el3, true);
>=20
> +static const Property arm_cpu_has_mpam_property =3D
> +            DEFINE_PROP_BOOL("has_mpam", ARMCPU, has_mpam, false);
> +
> static const Property arm_cpu_has_gcie_property =3D
>             DEFINE_PROP_BOOL("has_gcie", ARMCPU, has_gcie, false);
> #endif
> @@ -1623,6 +1626,10 @@ static void arm_cpu_post_init(Object *obj)
>     if (arm_feature(&cpu->env, ARM_FEATURE_EL2)) {
>         qdev_property_add_static(DEVICE(obj), =
&arm_cpu_has_el2_property);
>     }
> +
> +    if (arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
> +        qdev_property_add_static(DEVICE(obj), =
&arm_cpu_has_mpam_property);
> +    }
> #endif
>=20
>     if (arm_feature(&cpu->env, ARM_FEATURE_PMU)) {
> @@ -2342,8 +2349,22 @@ static void arm_cpu_realizefn(DeviceState *dev, =
Error **errp)
>         /* FEAT_AMU (Activity Monitors Extension) */
>         FIELD_DP64_IDREG(isar, ID_AA64PFR0, AMU, 0);
>         FIELD_DP32_IDREG(isar, ID_PFR0, AMU, 0);
> -        /* FEAT_MPAM (Memory Partitioning and Monitoring Extension) =
*/
> -        FIELD_DP64_IDREG(isar, ID_AA64PFR0, MPAM, 0);
> +        /*
> +         * FEAT_MPAM (Memory Partitioning and Monitoring Extension).
> +         * Only advertise it when the machine actually provides the =
MSCs:
> +         * named CPU models must not gain the feature implicitly.
> +         */
> +        if (cpu->has_mpam) {
> +            /* MPAM v1.1: major 1, minor 1. */
> +            FIELD_DP64_IDREG(isar, ID_AA64PFR0, MPAM, 1);
> +            FIELD_DP64_IDREG(isar, ID_AA64PFR1, MPAM_FRAC, 1);
> +            cpu->isar.mpamidr_el1 =3D
> +                FIELD_DP64(cpu->isar.mpamidr_el1, MPAMIDR, =
PARTID_MAX, 63);
> +            cpu->isar.mpamidr_el1 =3D
> +                FIELD_DP64(cpu->isar.mpamidr_el1, MPAMIDR, PMG_MAX, =
3);
> +            cpu->isar.mpamidr_el1 =3D
> +                FIELD_DP64(cpu->isar.mpamidr_el1, MPAMIDR, HAS_TIDR, =
1);
> +        }
>     }
>=20
>     /* MPU can be configured out of a PMSA CPU either by setting =
has-mpu
> diff --git a/target/arm/cpu.h b/target/arm/cpu.h
> index b485ae5150..c8b883b1dd 100644
> --- a/target/arm/cpu.h
> +++ b/target/arm/cpu.h
> @@ -759,6 +759,8 @@ typedef struct CPUArchState {
>     struct CPUBreakpoint *cpu_breakpoint[16];
>     struct CPUWatchpoint *cpu_watchpoint[16];
>=20
> +    uint64_t mpam0_el1;
> +    uint64_t mpam1_el1;
>     uint64_t mpam2_el2;
>=20
>     /* Optional fault info across tlb lookup. */
> @@ -1024,6 +1026,8 @@ struct ArchCPU {
>     bool has_el2;
>     /* CPU has security extension */
>     bool has_el3;
> +    /* CPU advertises FEAT_MPAM (machine must also provide the MSCs) =
*/
> +    bool has_mpam;
>     /* CPU has PMU (Performance Monitor Unit) */
>     bool has_pmu;
>     /* CPU has VFP */
> @@ -1128,6 +1132,7 @@ struct ArchCPU {
>         uint32_t dbgdevid;
>         uint32_t dbgdevid1;
>         uint64_t reset_pmcr_el0;
> +        uint64_t mpamidr_el1;
>         uint64_t idregs[NUM_ID_IDX];
>     } isar;
>     uint32_t reset_fpsid;
> diff --git a/target/arm/helper.c b/target/arm/helper.c
> index b52eaf5da3..86564dc812 100644
> --- a/target/arm/helper.c
> +++ b/target/arm/helper.c
> @@ -6554,13 +6554,14 @@ static const ARMCPRegInfo fgwte3_reginfo[] =3D =
{
>=20
> /*
>  * The emulated PE implements MPAM v1.1 (ID_AA64PFR0_EL1.MPAM =3D=3D 1 =
and
> - * ID_AA64PFR1_EL1.MPAM_FRAC =3D=3D 1).  The alternative PARTID =
spaces and
> - * MPAM3_EL3 are not implemented (no RME, no EL3 in this model), so
> - * MPAMIDR_EL1 reports HAS_ALTSP and HAS_FORCE_NS as zero and those
> - * fields are RES0.
> + * ID_AA64PFR1_EL1.MPAM_FRAC =3D=3D 1).  MPAM2_EL2.TIDR is =
implemented and
> + * traps MPAMIDR_EL1 reads from EL1 to EL2 (D24.12.3).  The =
alternative
> + * PARTID spaces and MPAM3_EL3 are not implemented (no RME, no EL3 in
> + * this model), so MPAMIDR_EL1 reports HAS_ALTSP and HAS_FORCE_NS as
> + * zero and those fields are RES0.
>  */
> #define MPAM2_EL2_VALID_MASK \
> -    (R_MPAM2_EL2_MPAMEN_MASK | \
> +    (R_MPAM2_EL2_MPAMEN_MASK | R_MPAM2_EL2_TIDR_MASK | \
>      R_MPAM2_EL2_EnMPAMSM_MASK | \
>      R_MPAM2_EL2_TRAPMPAM0EL1_MASK | R_MPAM2_EL2_TRAPMPAM1EL1_MASK | \
>      R_MPAM2_EL2_PMG_D_MASK | R_MPAM2_EL2_PMG_I_MASK | \
> @@ -6581,6 +6582,103 @@ static const ARMCPRegInfo mpam2_el2_reginfo =3D =
{
>     .writefn =3D mpam2_el2_write, .raw_writefn =3D raw_write,
> };
>=20
> +#define MPAM0_EL1_VALID_MASK \
> +    (R_MPAM0_EL1_PARTID_D_MASK | R_MPAM0_EL1_PMG_D_MASK)
> +
> +#define MPAM1_EL1_VALID_MASK \
> +    (R_MPAM1_EL1_MPAMEN_MASK | R_MPAM1_EL1_PARTID_D_MASK | \
> +     R_MPAM1_EL1_PMG_D_MASK | R_MPAM1_EL1_PARTID_I_MASK | \
> +     R_MPAM1_EL1_PMG_I_MASK)
> +
> +static void mpam0_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
> +                            uint64_t value)
> +{
> +    raw_write(env, ri, value & MPAM0_EL1_VALID_MASK);
> +}
> +
> +/*
> + * D24.12.2: when EL2 is implemented and EL3 is not, MPAM1_EL1 bit =
[63] is
> + * architecturally mapped to MPAM2_EL2[63] and is read-only, reading
> + * MPAM2_EL2.MPAMEN. MPAM2_EL2.MPAMEN is the writable MPAM enable =
control
> + * in that case (D21.1.6).
> + */
> +static uint64_t mpam1_el1_read(CPUARMState *env, const ARMCPRegInfo =
*ri)
> +{
> +    uint64_t value =3D env->mpam1_el1;
> +
> +    if (arm_feature(env, ARM_FEATURE_EL2)) {
> +        value =3D deposit64(value, 63, 1, extract64(env->mpam2_el2, =
63, 1));
> +    }
> +    return value;
> +}
> +
> +static void mpam1_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
> +                            uint64_t value)
> +{
> +    if (arm_feature(env, ARM_FEATURE_EL2)) {
> +        value =3D deposit64(value, 63, 1, extract64(env->mpam2_el2, =
63, 1));
> +    }
> +    raw_write(env, ri, value & MPAM1_EL1_VALID_MASK);
> +}
> +
> +static CPAccessResult access_mpamidr(CPUARMState *env,
> +                                      const ARMCPRegInfo *ri, bool =
isread)
> +{
> +    /* MPAM2_EL2.TIDR: traps MPAMIDR_EL1 reads from EL1 to EL2. */
> +    if (arm_current_el(env) < 2 && arm_is_el2_enabled(env) &&
> +        (env->mpam2_el2 & R_MPAM2_EL2_TIDR_MASK)) {
> +        return CP_ACCESS_TRAP_EL2;
> +    }
> +    return CP_ACCESS_OK;
> +}
> +
> +static CPAccessResult access_mpam1(CPUARMState *env,
> +                                   const ARMCPRegInfo *ri, bool =
isread)
> +{
> +    if (arm_current_el(env) < 2 && arm_is_el2_enabled(env) &&
> +        (env->mpam2_el2 & R_MPAM2_EL2_TRAPMPAM1EL1_MASK)) {
> +        return CP_ACCESS_TRAP_EL2;
> +    }
> +    return CP_ACCESS_OK;
> +}
> +
> +static CPAccessResult access_mpam0(CPUARMState *env,
> +                                   const ARMCPRegInfo *ri, bool =
isread)
> +{
> +    if (arm_current_el(env) < 2 && arm_is_el2_enabled(env) &&
> +        (env->mpam2_el2 & R_MPAM2_EL2_TRAPMPAM0EL1_MASK)) {

Checking for MPAM enablement too for these is important I think=20

> +        return CP_ACCESS_TRAP_EL2;
> +    }
> +    return CP_ACCESS_OK;
> +}
> +
> +static void define_mpam_el1_regs(ARMCPU *cpu)
> +{
> +    ARMCPRegInfo mpam_el1_reginfo[] =3D {
> +        { .name =3D "MPAMIDR_EL1", .state =3D ARM_CP_STATE_AA64,
> +          .opc0 =3D 3, .opc1 =3D 0, .crn =3D 0xa, .crm =3D 4, .opc2 =3D=
 4,
> +          .access =3D PL1_R, .type =3D ARM_CP_CONST,
> +          .accessfn =3D access_mpamidr,

What does check if MPAM is disabled? To trap on access to those.

> +          .resetvalue =3D cpu->isar.mpamidr_el1 },
> +        { .name =3D "MPAM0_EL1", .state =3D ARM_CP_STATE_AA64,
> +          .opc0 =3D 3, .opc1 =3D 0, .crn =3D 0xa, .crm =3D 5, .opc2 =3D=
 1,
> +          .access =3D PL1_RW, .accessfn =3D access_mpam0,
> +          .fieldoffset =3D offsetof(CPUARMState, mpam0_el1),
> +          .resetvalue =3D 0,
> +          .writefn =3D mpam0_el1_write, .raw_writefn =3D raw_write },
> +        { .name =3D "MPAM1_EL1", .state =3D ARM_CP_STATE_AA64,
> +          .opc0 =3D 3, .opc1 =3D 0, .crn =3D 0xa, .crm =3D 5, .opc2 =3D=
 0,
> +          .access =3D PL1_RW, .accessfn =3D access_mpam1,
> +          .fieldoffset =3D offsetof(CPUARMState, mpam1_el1),
> +          .resetvalue =3D R_MPAM1_EL1_MPAMEN_MASK,
> +          .readfn =3D mpam1_el1_read,
> +          .writefn =3D mpam1_el1_write, .raw_writefn =3D raw_write },
> +    };
> +
> +    define_arm_cp_regs(cpu, mpam_el1_reginfo);
> +}
> +
> +
> void register_cp_regs_for_features(ARMCPU *cpu)
> {
>     /* Register all the coprocessor registers based on feature bits */
> @@ -7809,6 +7907,7 @@ void register_cp_regs_for_features(ARMCPU *cpu)
>=20
>     if (cpu_isar_feature(aa64_mpam, cpu)) {
>         define_one_arm_cp_reg(cpu, &mpam2_el2_reginfo);
> +        define_mpam_el1_regs(cpu);
>     }
>=20
>     if (cpu_isar_feature(aa64_sme, cpu)) {
> --=20
> 2.34.1
>=20
>=20


