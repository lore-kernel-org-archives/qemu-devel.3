Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6BF606A689
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NSiwmwgJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZALb-0008UI-Kl; Thu, 03 Dec 2026 12:11:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.auger@redhat.com>)
 id 1xZAKm-0007uc-LJ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:11:08 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eric.auger@redhat.com>)
 id 1xZAKi-0006db-KQ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:11:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796317860;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=RT/6/etW4AC5MVuxzaHCgokvhQ6yjEwxqKuBgvpnnh0=;
 b=NSiwmwgJlyAsrr9wnedF8UJWvixPwBTLsBd4QHB7M753+Z3JuXwGp7fTV7LcpkTdzRBh7l
 9WwXS+9kJ98srBy+G45NPBpfgBk1B/TykqFYVjaCCuJPUuUhmBzZNNRZCP6D9oM4d0hlO4
 APZBCN0FtiRmtZwze/N1pRLWwsf1Yxk=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-610-AWX0NPMtMQuWgI1c5Pbk9w-1; Thu,
 3 Dec 2026 17:10:48 +0000
X-MC-Unique: AWX0NPMtMQuWgI1c5Pbk9w-1
X-Mimecast-MFC-AGG-ID: AWX0NPMtMQuWgI1c5Pbk9w_1796317847
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C339D18B95E5; Thu,  3 Dec 2026 17:10:36 +0000 (UTC)
Received: from eauger-thinkpadp1gen8.rmtfr.csb
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5029B1955F03; Thu,  3 Dec 2026 17:10:32 +0000 (UTC)
From: Eric Auger <eric.auger@redhat.com>
To: eric.auger.pro@gmail.com, eric.auger@redhat.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, shaju.abraham@nutanix.com,
 khushit.shah@nutanix.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, skolothumtho@nvidia.com, philmd@oss.qualcomm.com
Cc: armbru@redhat.com,
	mbawa@redhat.com,
	cohuck@redhat.com
Subject: [PATCH v11 00/20] kvm/arm: Introduce a customizable aarch64 KVM host
 model
Date: Thu,  3 Dec 2026 18:08:49 +0100
Message-ID: <20261203171020.2594683-1-eric.auger@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=eric.auger@redhat.com; helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series enhances the current host KVM model with capability to
set writable ID reg fields.

Since v6.7 kernel, KVM/arm allows the userspace to overwrite the values
of a subset of ID regs. The list of writable fields continues to grow.
The feature ID range is defined as the AArch64 System register space
with op0==3, op1=={0, 1, 3}, CRn==0, CRm=={0-7}, op2=={0-7}.

The end goal is to get more flexibility when migrating guests
between different host hardware. This series is a prerequisite for
aarch64 named vcpu models.

QEMU retrieves the writable ID fields from KVM UAPI and
match them against a generated description of ID regs and their
named fields that stem from AARCHMRS Registers.json file.
Current description is based on latest 2026-03 edition.
The content of the generated files was compared against kernel
linux/arch/arm64/tools/sysreg file. It is not straightforward
to have unit tests for python scripts as there are many cases for
field extraction.

For each writable named field a uint64 property is created
following the "SYSREG_<REG>_<FIELD>" naming convention. REG and
FIELD names are those described in ARM ARM Reference manual.

SYSREG properties are applied at the end of the initialization
chain, after legacy composite options (sve, pauth, ...). They
do not substitute to them because legacy options do more than
just changing the value of ID registers. They may also interact
with KVM to init the vcpu with specific features or set some
VM capabilities. SYSREG properties just affect the corresponding
ID register field. Some checks are performed to make sure their
value is not inconsistent with legacy composite options.

The list of SYSREG properties can be retrieved through the qmp
monitor using query-cpu-model-expansion. They return the current
value for the corresponding field. The qmp command also allows to
test  setting new values. In static mode, they are tested at qemu
level only, against field length, arch enum values if any and
consistency with legacy composite options. With full expansion,
the values are tested against KVM using a scratch vcpu initialized
with the right legacy composite property values.

Connie & Eric

This series can be found at:
https://github.com/eauger/qemu/tree/arm-cpu-model-v11

History:
--------
v10 -> v11:
- rebase on top of v11.2 since some prerequisite patches
  landed there
- cpu->isar.idregs are no more initialized from max scratch
  vcpu and they reflect the values from the vcpu initialized
  with the proper vcpu init features.
- kvm_arm_override_idreg_field replaced by kvm_arm_set_idreg_field
  which takes a vcpu directly and returns the applied value (re-read)
- reordering of getter and setter
- we do not hide non yet writable props that are known to conflict
  with legacy composite options
- removal of writable-only stuff because it does not belong to
  that series and anyway supporting props for non writable fields
  requires other setters

v9 -> v10:
addressed all Khushit's comments/suggestions. Here is the
list of main changes.

- MIDR, REVIDIR, MPIDR storage move (this may be sent as a
  separate prerequisite series)
- rebase on demux register handler that has just landed
  - update the json extractor accordingly
- Generate conditional enum values
- reorganize script patches to have the generated header
  in the same patch which is much easier to maintain
- New macro to encode arch enum value and ValueRanges which
  gives a much more compact header. Also enabled to remove
  check-patch error
- Put a maximum of code in cpu64.c instead of kvm.c to
  pave the way for other acceleration support. Also
  changed the consistency check handling by skipping potential
  new props that are known to collide with legacy composite options
- add writable_only param to pave the way for exposing all fields
  as props
- fixes in the qmp expansion code


Cornelia Huck (3):
  target/arm/kvm: Retrieve writable ID reg map
  arm-qmp-cmds: introspection for ID register props
  arm/cpu-features: Document ID reg properties

Eric Auger (16):
  target/arm/cpu-sysregs.h.inc: Update with automatic generation
  arm/cpu: Add infra to handle generated ID register definitions
  target/arm/cpu-idregs.h.inc: Generate with script
  target/arm/cpu-idregs.h.inc: Generate enum values
  target/arm/cpu-idregs.h.inc: Generate reserved fields
  target/arm/cpu-features.h: Remove SEBEP and TME
  arm/kvm: Sync isar.idregs[] with all writable host ID regs on vcpu
    init
  target/arm/cpu64: Add properties for writable IDReg fields
  target/arm/kvm: Implement SYSREG property getter
  target/arm/cpu64: Introduce arm_cpu_apply_sysreg_props
  target/arm/kvm: Introduce kvm_arm_set_idreg_field helper
  target/arm/kvm: Apply SYSREG props
  target/arm/kvm: Add consistency checking for SYSREG props
  target/arm/kvm: Implement SYSREG property setter
  target/arm/cpu64: Add helper to test SYSREG props against a scratch
    vcpu
  target/arm/kvm: Introduce kvm_arm_create_init_scratch_vcpu()

Shaju Abraham (1):
  target/arm/cpu_idregs: Generate tables for Arm64 ID registers and
    fields

 docs/system/arm/cpu-features.rst              |  111 +-
 target/arm/cpu-features.h                     |    2 -
 target/arm/cpu-idregs.h                       |   78 +
 target/arm/cpu.h                              |    7 +-
 target/arm/kvm_arm.h                          |   22 +-
 target/arm/cpu-idregs.h.inc                   | 1549 +++++++++++++++++
 target/arm/cpu-sysregs.h.inc                  |   10 +
 target/arm/arm-qmp-cmds.c                     |  160 +-
 target/arm/cpu-idregs.c                       |   93 +
 target/arm/cpu.c                              |    5 +-
 target/arm/cpu64.c                            |  324 ++++
 target/arm/kvm-stub.c                         |   16 +
 target/arm/kvm.c                              |  208 ++-
 scripts/aarch64_sysreg_helpers.py             |  118 ++
 .../update-aarch64-cpu-sysreg-properties.py   |  331 ++++
 scripts/update-aarch64-cpu-sysregs-header.py  |   59 +
 target/arm/meson.build                        |    1 +
 target/arm/trace-events                       |    9 +
 18 files changed, 3069 insertions(+), 34 deletions(-)
 create mode 100644 target/arm/cpu-idregs.h
 create mode 100644 target/arm/cpu-idregs.h.inc
 create mode 100644 target/arm/cpu-idregs.c
 create mode 100644 scripts/aarch64_sysreg_helpers.py
 create mode 100644 scripts/update-aarch64-cpu-sysreg-properties.py
 create mode 100755 scripts/update-aarch64-cpu-sysregs-header.py

-- 
2.56.1


