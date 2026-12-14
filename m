Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B31A606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X9ZqckZ7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cgbM6pq0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd9kr-0003t5-QA; Mon, 14 Dec 2026 12:22:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xd9kp-0003sE-MR
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:22:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xd9kn-0008V9-9i
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 12:22:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797268944;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IXsBihRILZail9ThNdI8bWN8fIkbRB4f+KBn7T0qtZY=;
 b=X9ZqckZ79bGXeQMmdJ1GZK0OsW1HdBj1JPDFZHUqo1WkrjUp2clvUfX7hXcLf4Co1CTPd7
 8hb9jnR38QMPSAK4Blpe+7ilUnsKGMaM/FREdBxy+B0ul1tuaRAxgqSarjLaCXgtsKAme4
 NQEaWVbNMY1Eqc0eYxIAOPXcY6p2r4M=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-287-_GZ4HDU0MLKGCDL2n0iS5A-1; Mon, 14 Dec 2026 17:22:22 +0000
X-MC-Unique: _GZ4HDU0MLKGCDL2n0iS5A-1
X-Mimecast-MFC-AGG-ID: _GZ4HDU0MLKGCDL2n0iS5A_1797268940
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-48fcb657f32so1979088f8f.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 09:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797268940; x=1797873740; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IXsBihRILZail9ThNdI8bWN8fIkbRB4f+KBn7T0qtZY=;
 b=cgbM6pq0edA/6+hhXWPyyk8QfktysPwtPGwohVtCKeuhDamX+j7gBIiDkpNnIRV+FQ
 Q+rGFWyjdI/Pn2JNvtCfVtnR9xP3HbTKAxAByAgwwiwJ3SZgHo/7yRaddGRhmw6n8WXs
 vVpgqjSVZPm7LGwpie64hz8/w6Cyq2pXiAzwZmD7U0u3N8ZjizR+aFE3htGhMzK/hhMX
 DpTql0jlTwCzUCp6+DAscurRx/sH+A2qifIO02K6hY2BBXyoYFF08JT4kjQm5spUxn7F
 UEB5kV2dFr/WM9aWUDag1HVRtF44Phv1US5Xv+3EBAKtQD0l8fww6u8Ce/rur9MLdrVE
 RZ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268940; x=1797873740;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IXsBihRILZail9ThNdI8bWN8fIkbRB4f+KBn7T0qtZY=;
 b=IuWBY1em86fL/nUpJLo9Gj+gicQEd0p4oXDkKWoU4/FVG6hqSpGa4qoBRfkrHTBTro
 4lLUlhG8132dQ4QRmOYptz4dToJ2CiGmy5RPftxad/ZDPMHARKUFJceRYVsF6t7M/6B+
 fgEsVpJBgG5sa/Xv0Xk21IcmWlGrUdv0GNzirFhUkRAkfhKiLHG2ex/u22nl5B1RECr9
 InwJ8O/Hy679lrp/2gUsB4SsqQ/tOQxnzd8XPiPPEjZX5s67yWNM52FnCfgUnWDNdGkW
 tI1SAMngMf65wo4S8/usIUU4qkKOXXemZCvTsEV7vW/UjQxU2T1OMF8JHUIG0U73SJ66
 c/IQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHgBhm8518LkINaWpRvPbCmbbDCGLdhdbgsyN2MyAUNbG2s0bMllhi4vFyvMsFzF71fLkyiPn8WS0ja@nongnu.org
X-Gm-Message-State: AB4q+uFlrCi8jeocU+jzvOrTv42DShRTQlcmIMkl6fpwuZlNnJkr5jR0
 TzK1MJ7S1YEjZyRiLOBwBheuSO8LvAmRBfhYhYhV5StX2CpiVZnvvLyRzlJpnsbmh569kbMrMh7
 nwyP/5pq4vuC3CUxY8Kx5dvGqllQ33Tqyh9urqLgGGPkZDK/NMTWlat5w
X-Gm-Gg: AZFdTZfHHjODf14bGMMhRJRHqwmhzsEnHn3cNNrVbUmR81nByU5+dnsBv6YnQSWGkCj
 pIGABKB8B7js3/4ItRQaRycbMxsuDhHS/ekcXoFaefiocTrNg2zycI6PC3g550OeuB0fgEtZei0
 5VXfNt5eMfdKkp5d0oiIbuNbCu1cDz4xXnbcWr7+my2/EDlDHGXXI/m0kai5QNIhLdss45v5nAf
 mkDSLE8mgwMHA2KcgRg/+QlCTx/fB3kfPzGSuspEvDN6VK/KHPP6DppTyX4f5vlNCQ2L7TT1lrr
 aw9yknTpARKp5pwBK2MEypaxZThF80ng1eKiWB55ZF+lCwBLC4J/8a8FF07jh1CzDhVqS32iRao
 aItbQus7YPquRG4CH3EyvGznJywgo+hrXa/NYV9Dm5kB+XysCszLNry1SVDqsy6iOW4pOxvEAA2
 aTXkQ9s7qU6suu3xFn
X-Received: by 2002:a05:6000:2907:b0:4a3:d1d0:a38a with SMTP id
 ffacd0b85a97d-4e55a8ce702mr12434628f8f.14.1797268939397; 
 Mon, 14 Dec 2026 09:22:19 -0800 (PST)
X-Received: by 2002:a05:6000:2907:b0:4a3:d1d0:a38a with SMTP id
 ffacd0b85a97d-4e55a8ce702mr12434546f8f.14.1797268938846; 
 Mon, 14 Dec 2026 09:22:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c209b4asm11515970f8f.16.2026.12.14.09.22.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 09:22:18 -0800 (PST)
Message-ID: <cadc15bb-a1fe-4e13-9782-c89faa6b1452@redhat.com>
Date: Mon, 14 Dec 2026 18:22:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 05/21] target/arm: let SYSREG_ props drive KVM vCPU
 init features
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-6-khushit.shah@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-6-khushit.shah@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Legacy CPU properties such as pmu, pauth and sve determine which
> feature flags QEMU passes to KVM_ARM_VCPU_INIT. These features are
> enabled in KVM through those init flags, and currently SYSREG_ props
> are only applied to KVM after the vCPU has been created, so they cannot
> affect these flags.
> 
> This is an effort in generalizing SYSREG_ infra as that seems to be the
you can reference "arm/kvm: select an nVHE-only EL2 with SYSREG_ID_AA64MMFR1_EL1_VH"
thread
> future while also helping named CPU models as they struggle with these
> kinds of fields as they really do need to provide a field value and not
> coarse-grained legacy property state.
> 
> To achieve this, before the aarch64 CPU features are finalized, peek
> into the set SYSREG_ props and sync legacy property state to them.
> Hence, if set, SYSREG_ props will take precedence over the legacy props.
> 
> Note, that this is only for -cpu properties and not -machine properties
> (mte, virtualization). Legacy machine properties are still
> authoritative and conflicting SYSREG_ values are rejected in that case.
> 
> Examples with KVM and -cpu host:
>   pmu=on/off,pauth=on/off,sve=on/off
>     -> works same as before
> 
>   pmu=off,SYSREG_ID_AA64DFR0_EL1_PMUVer=1
>     -> PMU is enabled
I don't like much this scenario where we would silently accept antagonist explicitly set settings> 
>   SYSREG_ID_AA64ISAR1_EL1_APA=0,SYSREG_ID_AA64ISAR1_EL1_GPA=0
>     -> pauth is disabled, on a host implementing QARMA5
in that case this looks more acceptable to me as pauth was not explictly set but 'on' by default.
> 
>   SYSREG_ID_AA64PFR0_EL1_SVE=0
>     -> SVE is disabled
> 
> query-cpu-model-expansion now also sets SYSREG_ props before finalize
> for these SYSREG_ props to take effect.

It is important to get a consensus on this design because once we introduce SYSREG props we cannot change their behavior. Peter, what is your preference here?
In case this design is adopted we need to backport it to the prereq series I think.> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  target/arm/arm-qmp-cmds.c |  14 ++++
>  target/arm/cpu.c          |   8 +++
>  target/arm/cpu32-stubs.c  |   5 ++
>  target/arm/cpu64.c        | 139 ++++++++++++++++++++++++++++----------
>  target/arm/internals.h    |   1 +
>  5 files changed, 130 insertions(+), 37 deletions(-)
> 
> diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
> index 313167d7a4..d5b7e9b9f2 100644
> --- a/target/arm/arm-qmp-cmds.c
> +++ b/target/arm/arm-qmp-cmds.c
> @@ -198,6 +198,20 @@ qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
>              }
>          }
>  
> +        /* some SYSREG_ props might also afffect vCPU init flags */
> +        for (const QDictEntry *entry = qdict_first(qdict_in);
> +             entry != NULL; entry = qdict_next(qdict_in, entry)) {
> +            const char *key = qdict_entry_key(entry);
> +
> +            if (!g_str_has_prefix(key, "SYSREG_")) {
> +                continue;
> +            }
> +            if (!object_property_set_qobject(obj, key,
> +                                            qdict_entry_value(entry), &err)) {
> +                break;
> +            }
> +        }
> +
>          if (err) {
>              goto bail_out;
>          }
> diff --git a/target/arm/cpu.c b/target/arm/cpu.c
> index cc1891f945..c5bb8cdb4f 100644
> --- a/target/arm/cpu.c
> +++ b/target/arm/cpu.c
> @@ -1787,6 +1787,14 @@ void arm_cpu_finalize_features(ARMCPU *cpu, Error **errp)
>      Error *local_err = NULL;
>  
>      if (arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
> +        if (kvm_enabled()) {
> +            aarch64_preapply_vcpu_init_sysreg_props(cpu, &local_err);
> +            if (local_err != NULL) {
> +                error_propagate(errp, local_err);
> +                return;
> +            }
> +        }
> +
>          aarch64_cpu_sve_finalize(cpu, &local_err);
>          if (local_err != NULL) {
>              error_propagate(errp, local_err);
> diff --git a/target/arm/cpu32-stubs.c b/target/arm/cpu32-stubs.c
> index d42b1a5d6a..ee5abd34f9 100644
> --- a/target/arm/cpu32-stubs.c
> +++ b/target/arm/cpu32-stubs.c
> @@ -44,3 +44,8 @@ void aarch64_cpu_register_gdb_regs_for_features(ARMCPU *cpu)
>  {
>      g_assert_not_reached();
>  }
> +
> +void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
> +{
> +    g_assert_not_reached();
> +}
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index 245a313e18..f09ad6308c 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -836,13 +836,10 @@ static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
>  }
>  
>  /*
> - * SYSREG properties that are not exposed yet because the fields
> - * are not yet writable and which are known to conflict with legacy
> - * composite options (EL3, MTE, SVE, pauth, ...). In case they get
> - * exposed by the kernel we will mention qemu is not ready to support
> - * them
> + * SYSREG properties that are known to map to vCPU init flags and should be
> + * pre-applied or checked for consistency before vCPU is created.
>   */
> -static const char * const aarch64_sysreg_prop_not_fully_handled[] = {
> +static const char * const aarch64_vcpu_init_sysreg_props[] = {
>      "SYSREG_ID_AA64PFR1_EL1_MTE",
>      "SYSREG_ID_AA64PFR0_EL1_SVE",
>      "SYSREG_ID_AA64ISAR1_EL1_APA",
> @@ -851,19 +848,114 @@ static const char * const aarch64_sysreg_prop_not_fully_handled[] = {
>      "SYSREG_ID_AA64ISAR1_EL1_GPI",
>      "SYSREG_ID_AA64ISAR2_EL1_APA3",
>      "SYSREG_ID_AA64ISAR2_EL1_GPA3",
> +    "SYSREG_ID_AA64DFR0_EL1_PMUVer",
> +    "SYSREG_ID_AA64PFR0_EL1_EL2"
>  };
>  
>  static bool
> -aarch64_sysreg_prop_is_not_fully_handled(const char *prop_name)
> +aarch64_is_vcpu_init_sysreg_prop(const char *prop_name)
>  {
> -    for (int i = 0; i < ARRAY_SIZE(aarch64_sysreg_prop_not_fully_handled); i++) {
> -        if (g_str_equal(prop_name, aarch64_sysreg_prop_not_fully_handled[i])) {
> +    for (int i = 0; i < ARRAY_SIZE(aarch64_vcpu_init_sysreg_props); i++) {
> +        if (g_str_equal(prop_name, aarch64_vcpu_init_sysreg_props[i])) {
>              return true;
>          }
>      }
>      return false;
>  }
>  
> +/**
> + * aarch64_preapply_vcpu_init_sysreg_props:
> + *
> + * Apply and sync SYSREG_* properties which maps to vCPU init flags. With
> + * this, SYSREG_ prop if provided is the authoratative state of cpu
> + * properties (not the machine properties) related to vCPU init flags.
> + * properties that are controlled by the machine are verified for
> + * consistency.
> + *
> + * NOTE: 'aarch64' is not handled here as there is no SYSREG_ prop that
> + * describes the same thing.
> + */
> +void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
Couldn't you reuse the arm_cpu_apply_sysreg_props() function byusing a new accel_set_idreg_field_fn implementation? The code looks quite similar.> +{
> +    gpointer key_ptr, value_ptr;
> +    GHashTableIter iter;
> +
> +    bool pauth_found = false;
> +
> +    g_hash_table_iter_init(&iter, cpu->sysreg_props);
> +
> +    while (g_hash_table_iter_next(&iter, &key_ptr, &value_ptr)) {
> +        uint64_t key = (uint64_t)key_ptr;
> +        uint64_t newfv = (uint64_t)value_ptr;
> +        uint32_t reg_idx = IDREG_FIELD_KEY_TO_REG_IDX(key);
> +        uint8_t lower = IDREG_FIELD_KEY_TO_SHIFT(key);
> +        ARM64SysReg *reg = &arm64_id_regs[reg_idx];
> +        ARM64SysRegField *field = arm_sysreg_get_field(reg, lower);
> +
> +        if (!field) {
> +            error_setg(errp, "SYSREG property key 0x%" PRIx64
> +                       " does not match any field of %s", key, reg->name);
> +            return;
> +        }
> +
> +        g_autofree char *propname =
> +            g_strdup_printf("SYSREG_%s_%s", reg->name, field->name);
> +
> +        if (!aarch64_is_vcpu_init_sysreg_prop(propname)) {
> +            continue;
> +        }
> +
> +        /* no handling for SVE is needed as isar is the referenced state */
This comment is misleading as it gives the impression it applies to next block while I don't think so. It should rather be in the doc comment introducing
the function. Also you can precise that SVE is fully controller by isar.regs settings and not by separate cpu field. 
> +
> +        if (reg_idx == ID_AA64ISAR1_EL1_IDX || reg_idx == ID_AA64ISAR2_EL1_IDX) {
> +            pauth_found = true;
why is the handling postponed until the end. Would be worth a comment.> +        }
> +
> +        if (!strcmp(propname, "SYSREG_ID_AA64DFR0_EL1_PMUVer")) {
> +            cpu->has_pmu = newfv > 0;
> +            if (cpu->has_pmu) {
> +                set_feature(&cpu->env, ARM_FEATURE_PMU);
> +            } else {
> +                unset_feature(&cpu->env, ARM_FEATURE_PMU);
> +            }
again if the prop was explicitly set by the end user it should rather be rejected.> +        }
> +
> +        /* machine controlled, just verify consistency */
> +        if (!strcmp(propname, "SYSREG_ID_AA64PFR1_EL1_MTE")) {
> +            if (!cpu->kvm_mte && newfv > 0) {
> +                error_setg(errp, "%s is non-0 whereas mte is unset", propname);
> +                return;
> +            } else if (cpu->kvm_mte && newfv == 0) {
> +                error_setg(errp, "%s is 0 whereas mte is set", propname);
> +                return;
> +            }
> +        }
> +
> +        /* machine controlled, just verify consistency */
> +        if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL2")) {
> +            if (cpu->has_el2 && newfv == 0) {
> +                error_setg(errp,
> +                           "Inconsistent -machine virtualization=on and %s=0",
> +                           propname);
> +                return;
> +            } else if (!cpu->has_el2 && newfv > 0) {
> +                error_setg(errp,
> +                           "Inconsistent -machine virtualization=off and %s > 0",
> +                           propname);
> +                return;
> +            }
> +        }
> +
> +        cpu->isar.idregs[field->index] =
> +            deposit64(cpu->isar.idregs[field->index],
> +                      field->shift, field->length, newfv);
> +    }
> +
> +    if (pauth_found) {
> +        cpu->prop_pauth = cpu_isar_feature(aa64_pauth, cpu);
> +    }
> +}
> +
>  /**
>   * arm_cpu_validate_sysreg_prop:
>   *
> @@ -877,20 +969,7 @@ bool arm_cpu_validate_sysreg_prop(ARMCPU *cpu, ARM64SysRegField *field,
>      g_autofree char *propname =
>          g_strdup_printf("SYSREG_%s_%s", sysregdesc->name, field->name);
>  
> -    /* virtualization */
> -    if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL2")) {
> -        if (cpu->has_el2 && value == 0) {
> -            error_setg(errp,
> -                       "Inconsistent -machine virtualization=on and %s=0",
> -                       propname);
> -            return false;
> -        } else if (!cpu->has_el2 && value > 0) {
> -            error_setg(errp,
> -                       "Inconsistent -machine virtualization=off and %s > 0",
> -                       propname);
> -            return false;
> -        }
> -    } else if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL3")) {
> +    if (!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL3")) {
>          if (!cpu->has_el3 && value) {
>              error_setg(errp,
>                         "Inconsistent -machine secure=off and %s > 0",
> @@ -903,15 +982,6 @@ bool arm_cpu_validate_sysreg_prop(ARMCPU *cpu, ARM64SysRegField *field,
>                         propname);
>              return false;
>          }
> -    /* PMU */
> -    } else if (!strcmp(propname, "SYSREG_ID_AA64DFR0_EL1_PMUVer")) {
> -        if (cpu->has_pmu && value == 0) {
> -            error_setg(errp, "%s is 0 whereas pmu is set", propname);
> -            return false;
> -        } else if (!cpu->has_pmu && value) {
> -            error_setg(errp, "%s is non null whereas pmu is unset", propname);
> -            return false;
> -        }
>      /* aarch64=off */
>      } else if (!arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
>          if ((!strcmp(propname, "SYSREG_ID_AA64PFR0_EL1_EL0") ||
> @@ -922,11 +992,6 @@ bool arm_cpu_validate_sysreg_prop(ARMCPU *cpu, ARM64SysRegField *field,
>              return false;
>          }
>      }
> -    if (aarch64_sysreg_prop_is_not_fully_handled(propname)) {
> -        error_setg(errp, "%s is now exposed but qemu is not ready to support it",
> -                   propname);
> -        return false;
> -    }
>      return true;
>  }
>  
> diff --git a/target/arm/internals.h b/target/arm/internals.h
> index 033d6d66da..6551e5b6d7 100644
> --- a/target/arm/internals.h
> +++ b/target/arm/internals.h
> @@ -1811,6 +1811,7 @@ int aarch64_gdb_get_tag_ctl_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tag_ctl_reg(CPUState *cs, uint8_t *buf, int reg);
>  int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
> +void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **errp);
Thanks

Eric

