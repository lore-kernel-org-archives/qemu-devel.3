Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08836606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fs/dTkZz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MorunChN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfeXt-0002Pi-Ql; Mon, 21 Dec 2026 09:39:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xfeWp-0002MV-7K
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:38:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xfeWl-0001cp-Jv
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:38:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797863891;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8qLCORP1SJgoj8yi/Q+zo9FRZbS+MpUkP/bNhb6ts8E=;
 b=fs/dTkZzaPoy14HQ5O1Mc5nDv21b4MZhG7h0/DryNoMoKeOOxva7dEFj/aje/ikTu+rMNf
 Qi7DYXAF6vWaCPfT30aFevDXpa30gXCkVe0hSDR+3FNYDgj2VaKR/RBb8A0+s0hOqBSKeg
 NboYU4lLgxCX0RFH7zck0mF16dAa8QE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-580-q7NA68wFONu87_jO-iEP4A-1; Mon, 21 Dec 2026 14:38:09 +0000
X-MC-Unique: q7NA68wFONu87_jO-iEP4A-1
X-Mimecast-MFC-AGG-ID: q7NA68wFONu87_jO-iEP4A_1797863888
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4994d67d0e3so34316885e9.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797863888; x=1798468688; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8qLCORP1SJgoj8yi/Q+zo9FRZbS+MpUkP/bNhb6ts8E=;
 b=MorunChNhbp7eE5VL5yta3keNDapzH4hvzHzXnDng7D2EMchTpcMKlBT/6dVkEvREk
 orkrWTIJQFEZBrvMNnQSCG3TCc/mL1n35oqe2Cx1ualp98BJ5FwtIOvC7pwtN+pPsLI2
 Mi5dNovgH7/SRSzcg2sFGcVY91UN3Io3a0tNRY5YyS2IKZnRrGLDhCYcwwlgShumogqx
 WXPRJib7FFLy0zK+nBtzTgT8nrcWsFTJ4s8b4zaavTgLkHViKatZ7MSmTOvEHKdIGbUf
 1XFKmRdd7Gxqp4MvmOi3H7jI2XivyuzH+OdCdytGKgriq/xPqGW3Y6KQtpwEcr1LlaYM
 Bsyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797863888; x=1798468688;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8qLCORP1SJgoj8yi/Q+zo9FRZbS+MpUkP/bNhb6ts8E=;
 b=2x09/HkGdKtibPp4HWM8/q9Qop+lDR0D93+eETfM4U9XAuhyIprgnYsiOylmentxI1
 c0W4t0i5J5t4aykZREu5UdQh5W0GD1wzTjQ+nETTQeyOQY0kRTBKhVE5ILy8Ro+KBMNp
 DwgIs0AfkEQB0Fwt/WwZwuJNzT6ZhcYtoqyAGZDnEPfp+kHwOV+9D3zVzJF84Ih47G51
 xOwwhEfPJMG7BIMH8RINzSYqvbLbJrMYB35ll4jqSGjhKl+t9+59nSH6pkPsdvnUSaT0
 Eyvbn1P4Yx2tHaozf8dbvAOfnHMShNC1zGidavmuzWUKJd798ZRFYs7vKmRHgaIqGsWS
 XWiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF+BydouqZtrtpY4WJVIgHPL6c40NzvqZ9xayKRURacl24VubMTEluDWDoVZQHD5VyhKhCnvm62jXTV@nongnu.org
X-Gm-Message-State: AB4q+uF2Oq5sLPp5EEUUDqBYlJKUVbL4HLKj2iqXKsPRy7HG8REZC72u
 LVazybGtN50yb17X3HM94Y0sNTlU4Z7Vc2LiQ0KcSv6OzLr4Lfh+1ximKdmYXYA1zQBw+ehStM5
 4Q1Y3jGfiFT5h0eWyFPu+ry6A0hmbsAUhjyiey1C+OBxdpSkdDDi0Iu1i
X-Gm-Gg: AZFdTZfRmYpKhIg+WcAcj98YBTDr0waHRW/tZBrFyjXOybatHKA/IcxydGtScRWLkZA
 57hbycjQxL9YybQFoc4D0Bkd+aBqywrTkt3XAHyoNJLv42Sqw9MnEDmLdnpb4oNGqM+AXMm34gs
 6BV97LrrtvfNrRRbh6/G7R/4G7RcjOiOdAFnd1LORhk1rAKaX5+yuYHtP/KnELSRnB6/OQJQ7DU
 /DBLipw2MFYIQmHW6MSKmwoq26vh7sDnUE5F/7Vh3ySJ5WtQXCzH6X7yLDBiUX8+RmyO/vEukSr
 JT0ZSnQRdiTGP9e94lmj7zzzQDRCgwMJ9k366h5FiD4BLt5Nb/DCO0QOm2OCktmgLF96Kds+buc
 dRduVaNUdnvdyvl9qo102BRoxGM2mRTVl9mZnFbfBDHAsI5YvPPdbwBsYs8CQ1eSP7lF9nSyvqV
 ofM31sdctkpE7nwkxhsIq0oV2e2A==
X-Received: by 2002:a05:600c:4f47:b0:4bd:c852:6e2e with SMTP id
 5b1f17b1804b1-4bdc8526f88mr30364015e9.21.1797863887725; 
 Mon, 21 Dec 2026 06:38:07 -0800 (PST)
X-Received: by 2002:a05:600c:4f47:b0:4bd:c852:6e2e with SMTP id
 5b1f17b1804b1-4bdc8526f88mr30363465e9.21.1797863887152; 
 Mon, 21 Dec 2026 06:38:07 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm219984185e9.6.2026.12.21.06.38.06
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:38:06 -0800 (PST)
Message-ID: <45cf5f3e-7203-4bcc-a512-b8631b43749f@redhat.com>
Date: Mon, 21 Dec 2026 15:38:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 00/20] kvm/arm: Introduce a customizable aarch64 KVM
 host model
To: Khushit Shah <khushit.shah@nutanix.com>,
 Eric Auger <eric.auger@redhat.com>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>
Cc: "eric.auger.pro@gmail.com" <eric.auger.pro@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 Shaju Abraham <shaju.abraham@nutanix.com>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>,
 "armbru@redhat.com" <armbru@redhat.com>, "mbawa@redhat.com"
 <mbawa@redhat.com>, "cohuck@redhat.com" <cohuck@redhat.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <1AC3E9C1-279F-404A-8282-A23D5A13B4B0@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <1AC3E9C1-279F-404A-8282-A23D5A13B4B0@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/21/26 11:51 AM, Khushit Shah wrote:
>=20
>=20
>> On 3 Dec 2026, at 10:38=E2=80=AFPM, Eric Auger <eric.auger@redhat.com>=
 wrote:
>>
>> !-------------------------------------------------------------------|
>>  CAUTION: External Email
>>
>> |-------------------------------------------------------------------!
>>
>> This series enhances the current host KVM model with capability to
>> set writable ID reg fields.
>>
>> Since v6.7 kernel, KVM/arm allows the userspace to overwrite the value=
s
>> of a subset of ID regs. The list of writable fields continues to grow.=

>> The feature ID range is defined as the AArch64 System register space
>> with op0=3D=3D3, op1=3D=3D{0, 1, 3}, CRn=3D=3D0, CRm=3D=3D{0-7}, op2=3D=
=3D{0-7}.
>>
>> The end goal is to get more flexibility when migrating guests
>> between different host hardware. This series is a prerequisite for
>> aarch64 named vcpu models.
>>
>> QEMU retrieves the writable ID fields from KVM UAPI and
>> match them against a generated description of ID regs and their
>> named fields that stem from AARCHMRS Registers.json file.
>> Current description is based on latest 2026-03 edition.
>> The content of the generated files was compared against kernel
>> linux/arch/arm64/tools/sysreg file. It is not straightforward
>> to have unit tests for python scripts as there are many cases for
>> field extraction.
>>
>> For each writable named field a uint64 property is created
>> following the "SYSREG_<REG>_<FIELD>" naming convention. REG and
>> FIELD names are those described in ARM ARM Reference manual.
>>
>=20
> Hi,
>=20
> I would like to start a discussion on whether we should introduce only
> writable properties, or both writable and non-writable properties.
>=20
> I believe properties for all fields should be exposed, for the
> following reasons:
>=20
> - These properties give us the host-exposed values for those fields,
>   which is required for the end goal of this series (which I assume is
>   to enable migration across similar hosts, such as across kernel
>   versions). Without verifying the complete ID register view exposed
>   to the guest, I am not sure how that can be accomplished.
wrt that argument, the question is do we want people to migrate between d=
ifferent HW with the host model or do we encourage them to use named vcpu=
 models instead?
Some background:=20

Enhancing the host model with SYSREG capabilities was motivated by bringi=
ng an infrastructure to tweak what is tweakable and understand what is tw=
eakable.=20
Historically we have had a lot of pain understanding what was blocking wh=
en migrating between different hosts. Then we added useful traces about b=
locking idregs and with latest qemu you now have the list of blocking reg=
s and this series brings the capability to understand whether they are tw=
eakable and overwrite them.=20

Effectively it does not allow to read all IDREG values and I understand t=
his is a problem for getting the full picture, which is currently targete=
d by the named vcpu models.

Personally I am fine with both solutions but I would like to collect othe=
r feedbacks before adding more bits in this series which already lacks re=
views.

If we expose all IDREG fields, then we need to incorporate your "[RFC PAT=
CH v5 19/21] qmp: add query-cpu-props-info command" in this series becaus=
e we must provide a way to understand what is writable (currently this is=
 achieved by exposing only what is writable). =20

At the moment I counted 410 writable ID reg fields versus 449 in total.=20
> - For named CPU models, we need properties for all fields to define
>   the full ID register view. It would be inconsistent to expose these
>   properties for named CPU models but not for the host model.
Well I don't know whether it is inconsistent. Those are different models.=
 Nevertheless I checked on x86 and it seems named vcpu models and x86 hos=
t do have the same props which goes in favour of unification> - No extra =
verification effort is needed, as KVM will reject any
>   unsupported value anyway.
> - Some fields are not writable, but their values are determined by
>   vCPU init flags (sve, pauth, ...). Not exposing these fields would
>   require separate non-SYSREG properties for each of them.
agreed. But that's again another feature we add the prereq series and I w=
ould like to collect more reviews/opinions about it because it makes the =
coexistence of both legacy composite options and SYSREG props more comple=
x and besides you I did not receive much feedback about the preferred str=
ategy.

Peter, Richard, any opinion?

Thanks

Eric>=20
> I=E2=80=99d love to hear your thoughts on this.
>=20
> Thanks,
> Khushit
>=20
>> SYSREG properties are applied at the end of the initialization
>> chain, after legacy composite options (sve, pauth, ...). They
>> do not substitute to them because legacy options do more than
>> just changing the value of ID registers. They may also interact
>> with KVM to init the vcpu with specific features or set some
>> VM capabilities. SYSREG properties just affect the corresponding
>> ID register field. Some checks are performed to make sure their
>> value is not inconsistent with legacy composite options.
>>
>> The list of SYSREG properties can be retrieved through the qmp
>> monitor using query-cpu-model-expansion. They return the current
>> value for the corresponding field. The qmp command also allows to
>> test  setting new values. In static mode, they are tested at qemu
>> level only, against field length, arch enum values if any and
>> consistency with legacy composite options. With full expansion,
>> the values are tested against KVM using a scratch vcpu initialized
>> with the right legacy composite property values.
>>
>> Connie & Eric
>>
>> This series can be found at:
>> https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__github.com_eaug=
er_qemu_tree_arm-2Dcpu-2Dmodel-2Dv11&d=3DDwIDAg&c=3Ds883GpUCOChKOHiocYtGc=
g&r=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86yrVmSMkBp0&m=3DvKZgRGCE9pPJYwhPBrJ=
8Wj96Jrd4ElwIB6JGO1u-Tt4fPazug2k1wRG--qilGM2r&s=3Ds7njRZYpMxKdCzJNHMqfW6x=
HjDoo5VgerStpDb1f6CQ&e=3D=20
>>
>> History:
>> --------
>> v10 -> v11:
>> - rebase on top of v11.2 since some prerequisite patches
>>  landed there
>> - cpu->isar.idregs are no more initialized from max scratch
>>  vcpu and they reflect the values from the vcpu initialized
>>  with the proper vcpu init features.
>> - kvm_arm_override_idreg_field replaced by kvm_arm_set_idreg_field
>>  which takes a vcpu directly and returns the applied value (re-read)
>> - reordering of getter and setter
>> - we do not hide non yet writable props that are known to conflict
>>  with legacy composite options
>> - removal of writable-only stuff because it does not belong to
>>  that series and anyway supporting props for non writable fields
>>  requires other setters
>>
>> v9 -> v10:
>> addressed all Khushit's comments/suggestions. Here is the
>> list of main changes.
>>
>> - MIDR, REVIDIR, MPIDR storage move (this may be sent as a
>>  separate prerequisite series)
>> - rebase on demux register handler that has just landed
>>  - update the json extractor accordingly
>> - Generate conditional enum values
>> - reorganize script patches to have the generated header
>>  in the same patch which is much easier to maintain
>> - New macro to encode arch enum value and ValueRanges which
>>  gives a much more compact header. Also enabled to remove
>>  check-patch error
>> - Put a maximum of code in cpu64.c instead of kvm.c to
>>  pave the way for other acceleration support. Also
>>  changed the consistency check handling by skipping potential
>>  new props that are known to collide with legacy composite options
>> - add writable_only param to pave the way for exposing all fields
>>  as props
>> - fixes in the qmp expansion code
>>
>>
>> Cornelia Huck (3):
>>  target/arm/kvm: Retrieve writable ID reg map
>>  arm-qmp-cmds: introspection for ID register props
>>  arm/cpu-features: Document ID reg properties
>>
>> Eric Auger (16):
>>  target/arm/cpu-sysregs.h.inc: Update with automatic generation
>>  arm/cpu: Add infra to handle generated ID register definitions
>>  target/arm/cpu-idregs.h.inc: Generate with script
>>  target/arm/cpu-idregs.h.inc: Generate enum values
>>  target/arm/cpu-idregs.h.inc: Generate reserved fields
>>  target/arm/cpu-features.h: Remove SEBEP and TME
>>  arm/kvm: Sync isar.idregs[] with all writable host ID regs on vcpu
>>    init
>>  target/arm/cpu64: Add properties for writable IDReg fields
>>  target/arm/kvm: Implement SYSREG property getter
>>  target/arm/cpu64: Introduce arm_cpu_apply_sysreg_props
>>  target/arm/kvm: Introduce kvm_arm_set_idreg_field helper
>>  target/arm/kvm: Apply SYSREG props
>>  target/arm/kvm: Add consistency checking for SYSREG props
>>  target/arm/kvm: Implement SYSREG property setter
>>  target/arm/cpu64: Add helper to test SYSREG props against a scratch
>>    vcpu
>>  target/arm/kvm: Introduce kvm_arm_create_init_scratch_vcpu()
>>
>> Shaju Abraham (1):
>>  target/arm/cpu_idregs: Generate tables for Arm64 ID registers and
>>    fields
>>
>> docs/system/arm/cpu-features.rst              |  111 +-
>> target/arm/cpu-features.h                     |    2 -
>> target/arm/cpu-idregs.h                       |   78 +
>> target/arm/cpu.h                              |    7 +-
>> target/arm/kvm_arm.h                          |   22 +-
>> target/arm/cpu-idregs.h.inc                   | 1549 +++++++++++++++++=

>> target/arm/cpu-sysregs.h.inc                  |   10 +
>> target/arm/arm-qmp-cmds.c                     |  160 +-
>> target/arm/cpu-idregs.c                       |   93 +
>> target/arm/cpu.c                              |    5 +-
>> target/arm/cpu64.c                            |  324 ++++
>> target/arm/kvm-stub.c                         |   16 +
>> target/arm/kvm.c                              |  208 ++-
>> scripts/aarch64_sysreg_helpers.py             |  118 ++
>> .../update-aarch64-cpu-sysreg-properties.py   |  331 ++++
>> scripts/update-aarch64-cpu-sysregs-header.py  |   59 +
>> target/arm/meson.build                        |    1 +
>> target/arm/trace-events                       |    9 +
>> 18 files changed, 3069 insertions(+), 34 deletions(-)
>> create mode 100644 target/arm/cpu-idregs.h
>> create mode 100644 target/arm/cpu-idregs.h.inc
>> create mode 100644 target/arm/cpu-idregs.c
>> create mode 100644 scripts/aarch64_sysreg_helpers.py
>> create mode 100644 scripts/update-aarch64-cpu-sysreg-properties.py
>> create mode 100755 scripts/update-aarch64-cpu-sysregs-header.py
>>
>> --=20
>> 2.56.1
>>
>=20


