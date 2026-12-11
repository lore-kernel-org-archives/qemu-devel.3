Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8BA606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UyucKAoF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Da4EgpG4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvDU-00034H-62; Fri, 11 Dec 2026 02:38:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbvDS-00033P-8I
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 02:38:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbvDP-0004Mn-Iz
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 02:38:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796974730;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=FPsyFXABx65np28RrOa9987R33+eZ42vn2L+gTLCQ3U=;
 b=UyucKAoF8jEo64G3yKrGe19tYzbVkru9eZzZfjx5NmA+aMHGr81McZKgmuBgyY101L/09M
 C1qRIBCBvl1YeH+wA/5omNhaAaGMKlGFXZRC0KBy+xWSRR5uKcBvT7unqdjzAr8WnlWynJ
 CWDWDmhshxJlh9xm+v06RObcXY2pims=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-463-LlVOS8Q0P3Sd0x8aWNPA1Q-1; Fri, 11 Dec 2026 07:38:48 +0000
X-MC-Unique: LlVOS8Q0P3Sd0x8aWNPA1Q-1
X-Mimecast-MFC-AGG-ID: LlVOS8Q0P3Sd0x8aWNPA1Q_1796974727
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4a589b28bddso372241f8f.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 23:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796974727; x=1797579527; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FPsyFXABx65np28RrOa9987R33+eZ42vn2L+gTLCQ3U=;
 b=Da4EgpG4d0dcMPk7d4L5UfM/1w7lZarG1CGgtjbINfzGRZM/I+3PwOxY8LRQNZCr/1
 cJ5VGzD5Bidy0QJCugY4/qRhMO0YDdWcecfC+C5vChd1SIbcofhQonaDbb78IMPyjkwl
 AAGsOhqIux52C4wuvRPBgc2L3XtCdXkM9Powl/V7L8jG8bxqHzlhN62oMRiIxHYcWxhl
 /XmDwREz2hCpbqm4ea/NDTYmuCrdfX/VwHvXxRp3YLl6wdSjvRO63lEppguOVzpDAL5I
 z9okEnRlmMFNcYhqFXT1UE3zydmWQgdwChxfl0sySxAH+YooRowbu7ALtEjdBZIp+LaE
 HiQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796974727; x=1797579527;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FPsyFXABx65np28RrOa9987R33+eZ42vn2L+gTLCQ3U=;
 b=laIN+CK7ASqAia3h1dSRRiIhk8YyLYrYBzWIB0418XG4b3e4iTs5/BaDyI7ThEOSIc
 adPx1DwKDyFgw70nPui/6ucgTV8MP8/Cma7GEh/xJ0YWEblu1jxfcOtz7Ds9Of+iVF4R
 oOeAafoBL0KBfIj52M4VSsVAS8tD+F2xciXPcFr+iwwwa8Nv2tfLs6OsaqQuIOvHUNC/
 lo4x9vdGhE27iWbz8wnczX3jRLJbUWqlhGcTVBWH0dgeUAarF/WsFYrVMS+a5u++FUMf
 ULInxbHp7oQDLNrC5GbuqEU0hQtiLGNSkmGMl46zk04h9uTvqYRY6hgBpWHv32sNO5Ol
 W39A==
X-Forwarded-Encrypted: i=1;
 AL+hErFFlqJ6G4ikEFoWWWMLV2bwQPDTRInQ2qcMR4U+5NLjjUTlCCwp+soGU7BX3EraMcIYFeyWn6S2B2LT@nongnu.org
X-Gm-Message-State: APuU4Z+c+EBs98KJPoGXRm63UCPpKF/CUlrZmV24IJMjSm1RsphBweC8
 Hk0mRZb7k3cy3fLw/xl+3muLtX+BHw6okQESyW5Z5hR3XUDR+SbBPUwOyOpWpIwGoh97xBqMsIb
 ziR3kCuMrbu1Kt4UzPlj+tGU87i6z2G1uKXgDPcNz/oVL+kF2ynR7jbJK
X-Gm-Gg: AZFdTZcdKCyD1L5wCP7IWTVhkhZz8ICCIDPln0Z8C9Lz57oQYSKZ/DyWLroN9oa2i77
 WwWIXOhTdo56tWjWH6d1mW414j7N9ZWPIy8mhnh+FC7uFG+bBvU44DJ1yNNbpcoPWqI4g6V3uwV
 QhZ5aoZMfkpEaoU1vvBjJvpdPE2IDNrC+mX8C5BLfpI/SF0qr3QRUsiY873xUaGW3e0kVN5PYta
 Ocdn+RoKag23Kln4QSOcKJPZQ5/dkkbv59RvYu18J/ZHcDNgw4Uug5uVFBEy1ix/Gvx/31p+yuH
 fw+reHWyG948beaaHc9fsZ7O+GZH97UCBYot9o+NGGxtgTSOz55Pn5l5LApdZ0GYMBQyF7tnuE/
 zbathIGint4JVN/8xG7aC84n/tj383BDnhtf1elm0qcPMyW/bkkdGtJ1iHGqroz2/8ofFfiNdSy
 XWRZqekoKzi8G+/KZh
X-Received: by 2002:a05:600c:6215:b0:4bb:7e4e:de53 with SMTP id
 5b1f17b1804b1-4bc27b6b4a6mr33715875e9.12.1796974726993; 
 Thu, 10 Dec 2026 23:38:46 -0800 (PST)
X-Received: by 2002:a05:600c:6215:b0:4bb:7e4e:de53 with SMTP id
 5b1f17b1804b1-4bc27b6b4a6mr33715555e9.12.1796974726602; 
 Thu, 10 Dec 2026 23:38:46 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a774f7dsm28323075e9.3.2026.12.10.23.38.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 23:38:45 -0800 (PST)
Message-ID: <cef8980c-f62e-43a1-8493-3fee17266b4a@redhat.com>
Date: Fri, 11 Dec 2026 08:38:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 01/20] target/arm/cpu-sysregs.h.inc: Update with
 automatic generation
To: Khushit Shah <khushit.shah@nutanix.com>, Eric Auger <eric.auger@redhat.com>
Cc: "eric.auger.pro@gmail.com" <eric.auger.pro@gmail.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 Shaju Abraham <shaju.abraham@nutanix.com>,
 "richard.henderson@linaro.org" <richard.henderson@linaro.org>,
 "pbonzini@redhat.com" <pbonzini@redhat.com>,
 "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "philmd@oss.qualcomm.com" <philmd@oss.qualcomm.com>,
 "armbru@redhat.com" <armbru@redhat.com>, "mbawa@redhat.com"
 <mbawa@redhat.com>, "cohuck@redhat.com" <cohuck@redhat.com>
References: <20261203171020.2594683-1-eric.auger@redhat.com>
 <20261203171020.2594683-2-eric.auger@redhat.com>
 <B7FB5756-29F2-4E14-AEEF-AFC5ABE8152F@nutanix.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <B7FB5756-29F2-4E14-AEEF-AFC5ABE8152F@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/10/26 1:58 PM, Khushit Shah wrote:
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
>> Introduce scripts/update-aarch64-cpu-sysregs-header.py that takes
>> as input the Registers.json file delivered in the AARCHMRS Features
>> Model downloadable from the Arm Developer A-Profile Architecture
>> Exploration Tools page:
>> https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__developer.arm.c=
om_Architectures_A-2DProfile-2520Architecture-23Downloads&d=3DDwIDAg&c=3D=
s883GpUCOChKOHiocYtGcg&r=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86yrVmSMkBp0&m=3D=
Pb1buqzLwoj1HbJTnE0gWc13m9MdiRBjZpSf21JQzKFjbcnzxeiJkv8-r3QKT5oZ&s=3DcryD=
VRrWxLopMJmm4rNfH5SMLNv4Yg66dTFXHIte8S0&e=3D=20
>>
>> and outputs the list of ID regs in target/arm/cpu-sysregs.h.inc
>> under the form of DEF(<name>, <op0>, <op1>, <crn>, <crm>, <op2>) or
>> DEF_MUX(<name>, <op0>, <op1>, <crn>, <crm>, <op2>, <length>)
>>
>> We only care about IDregs with opcodes satisfying:
>> op0 =3D 3, op1 =3D {0,1,3}, crn =3D 0, crm within [0, 7], op2 within [=
0, 7]
>>
>> As we plan to reuse get_opcode() and extract_idregs_from_registers_jso=
n()
>> functions in another script, put them in a separate module.
>>
>> Update target/arm/cpu-sysregs.h.inc with the script.
>>
>> Signed-off-by: Eric Auger <eric.auger@redhat.com>
>> Signed-off-by: Cornelia Huck <cohuck@redhat.com>
>>
>> ---
>>
>> v9 -> v10:
>> - squashed 3 patches: main script, module and generated file
>> - improve the comment related to skipped registers. Move is_demux in
>>  the loop. Fix indent.
>> - sort by reg name inside the helper
>> - add support for DEMUX register
>> ---
>> target/arm/cpu-sysregs.h.inc                 |  10 ++
>> scripts/aarch64_sysreg_helpers.py            | 118 +++++++++++++++++++=

>> scripts/update-aarch64-cpu-sysregs-header.py |  59 ++++++++++
>> 3 files changed, 187 insertions(+)
>> create mode 100644 scripts/aarch64_sysreg_helpers.py
>> create mode 100755 scripts/update-aarch64-cpu-sysregs-header.py
>>
>> diff --git a/target/arm/cpu-sysregs.h.inc b/target/arm/cpu-sysregs.h.i=
nc
>> index f148f6f565..c15ce8fc7e 100644
>> --- a/target/arm/cpu-sysregs.h.inc
>> +++ b/target/arm/cpu-sysregs.h.inc
>> @@ -1,12 +1,21 @@
>> /* SPDX-License-Identifier: GPL-2.0-or-later */
>> +
>> +/* This file is autogenerated by scripts/update-aarch64-cpu-sysregs-h=
eader.py */
>> +/* DEF(<name>, <op0>, <op1>, <crn>, <crm>, <op2>) */
>> +/* DEF_MUX(<name>, <op0>, <op1>, <crn>, <crm>, <op2>, <length>) */
>> +
>> +DEF(AIDR_EL1, 3, 1, 0, 0, 7)
>> +DEF_MUX(CCSIDR2_EL1, 3, 1, 0, 0, 2, 16)
>=20
> Hi Eric,
>=20
> Should It be mentioned in comments (or commit message) that what does i=
t
> imply when a new register is added to cpu-sysregs.h.inc file?
>=20
> FWIU, they are not directly guest readable (TCG), and probably requires=

> more code to support them properly? For example (CCSIDR2_EL1), requires=

> whole DEMUX handling?
Indeed I can explain in the commit msg where and for what purpose those m=
acros are extended>=20
>> DEF_MUX(CCSIDR_EL1, 3, 1, 0, 0, 0, 16)
>> DEF(CLIDR_EL1, 3, 1, 0, 0, 1)
>> DEF(CTR_EL0, 3, 3, 0, 0, 1)
>> DEF(DCZID_EL0, 3, 3, 0, 0, 7)
>> +DEF(GMID_EL1, 3, 1, 0, 0, 4)
>> DEF(ID_AA64AFR0_EL1, 3, 0, 0, 5, 4)
>> DEF(ID_AA64AFR1_EL1, 3, 0, 0, 5, 5)
>> DEF(ID_AA64DFR0_EL1, 3, 0, 0, 5, 0)
>> DEF(ID_AA64DFR1_EL1, 3, 0, 0, 5, 1)
>> +DEF(ID_AA64DFR2_EL1, 3, 0, 0, 5, 2)
>> DEF(ID_AA64FPFR0_EL1, 3, 0, 0, 4, 7)
>> DEF(ID_AA64ISAR0_EL1, 3, 0, 0, 6, 0)
>> DEF(ID_AA64ISAR1_EL1, 3, 0, 0, 6, 1)
>> @@ -47,3 +56,4 @@ DEF(MVFR0_EL1, 3, 0, 0, 3, 0)
>> DEF(MVFR1_EL1, 3, 0, 0, 3, 1)
>> DEF(MVFR2_EL1, 3, 0, 0, 3, 2)
>> DEF(REVIDR_EL1, 3, 0, 0, 0, 6)
>> +DEF(SMIDR_EL1, 3, 1, 0, 0, 6)
>> diff --git a/scripts/aarch64_sysreg_helpers.py b/scripts/aarch64_sysre=
g_helpers.py
>> new file mode 100644
>> index 0000000000..53ca0eecbf
>> --- /dev/null
>> +++ b/scripts/aarch64_sysreg_helpers.py
>> @@ -0,0 +1,118 @@
>> +#!/usr/bin/env python3
>> +
>> +# Helpers used in aarch64 sysreg definition generation
>> +#
>> +# Copyright (C) 2026 Red Hat, Inc.
>> +#
>> +# Authors: Eric Auger <eric.auger@redhat.com>
>> +#
>> +# SPDX-License-Identifier: GPL-2.0-or-later
>> +
>> +import json
>> +import os
>> +
>> +# Some regs have op code values like 000x, 001x. skip them explicitly=

>> +# as they are not needed anyway. Also, although VMPIDR_EL2 and VPIDR_=
EL2
>> +# have opcodes outside of the ID reg scope, they have MPIDR_EL1/MIDR_=
EL1
>> +# accessors because if EL2 is not implemented, reads of those registe=
r
>> +# return the value of MPIDR_EL1/MIDR_EL1. Skip them too.
>> +
>> +skiplist =3D ['ALLINT', 'PM', 'S1_', 'S3_', 'SVCR', 'VMPIDR_EL2', 'VP=
IDR_EL2']
>> +
>> +# return a tuple containing whether a register is a demux register an=
d if yes
>> +# we also output its length. Currently we only handle CCSIDR.
>> +
> Nit: blank line
>> +def get_demux_register_info(r):
>> +    name =3D r.get('name', '')
>> +    if not isinstance(r, dict):
>> +        return False, 0
>> +
>> +    if name.startswith("CCSIDR"):
>> +        return True, 16
>> +
>> +    return False, 0
>> +
>> +# returns the int value of a given @opcode for a reg @encoding
>> +def get_opcode(encoding, opcode):
>> +    fvalue =3D encoding.get(opcode)
>> +    if fvalue:
>> +        value =3D fvalue.get('value')
>> +        if isinstance(value, str):
>> +            value =3D value.strip("'")
>> +            value =3D int(value, 2)
>> +            return value
>> +    return -1
>> +
>> +def extract_idregs_from_registers_json(filename):
>> +    """
>> +    Load a Registers.json file and extract all ID registers into
>> +    idregs[] dictionary whose key is the name of the register and
>> +    the value a string containing the opcodes.
>> +
>> +    Args:
>> +        filename (str): The path to the Registers.json
>> +    returns:
>> +        idregs: list of ID regs and their encoding
>> +    """
>> +    if not os.path.exists(filename):
>> +        print(f"Error: {filename} could not be found!")
>> +        return {}
>> +
>> +    try:
>> +        with open(filename, 'r') as f:
>> +            register_data =3D json.load(f)
>> +
> Nit: blank Line
>> +    except json.JSONDecodeError:
>> +        print(f"Could not decode json from '{filename}'!")
>> +        return {}
>> +    except Exception as e:
>> +        print(f"Unexpected error while reading {filename}: {e}")
>> +        return {}
>> +
>> +    registers =3D [
>> +        r for r in register_data
>> +        if isinstance(r, dict)
>> +        and r.get('_type') =3D=3D 'Register'
>> +    ]
>> +
>> +    idregs =3D {}
>> +
>> +    for register in registers:
>> +        reg_name =3D register.get('name')
>> +
>> +        is_skipped =3D any(term in (reg_name or "").upper() for term =
in skiplist)
>> +
>> +        if reg_name and not is_skipped:
>> +            accessors =3D register.get('accessors', [])
>> +
>> +            for accessor in accessors:
>> +                type =3D accessor.get('_type')
>> +                if type in ['Accessors.SystemAccessor']:
>> +                    encoding_list =3D accessor.get('encoding')
>> +
>> +                    if isinstance(encoding_list, list) and encoding_l=
ist and \
>> +                       isinstance(encoding_list[0], dict):
>> +                        encoding_wrapper =3D encoding_list[0]
>> +                        encoding_source =3D encoding_wrapper.get('enc=
odings', \
>> +                                                               encodi=
ng_wrapper)
>> +
>> +                        if isinstance(encoding_source, dict):
>> +                            op0 =3D get_opcode(encoding_source, 'op0'=
)
>> +                            op1 =3D get_opcode(encoding_source, 'op1'=
)
>> +                            op2 =3D get_opcode(encoding_source, 'op2'=
)
>> +                            crn =3D get_opcode(encoding_source, 'CRn'=
)
>> +                            crm =3D get_opcode(encoding_source, 'CRm'=
)
>> +                            encoding_str=3Df"{op0} {op1} {crn} {crm} =
{op2}"
>> +
>> +                            # ID regs are assumed within this scope
>> +                            if op0 =3D=3D 3 and op1 in (0, 1, 3) and =
\
>> +                               crn =3D=3D 0 and (0 <=3D crm <=3D 7) a=
nd (0 <=3D op2 <=3D 7):
>> +                                is_demux, demux_length =3D get_demux_=
register_info(register)
>> +                                idregs[reg_name] =3D {
>> +                                        "encoding": encoding_str,
>> +                                        "is_demux": is_demux,
>> +                                        "demux_length": demux_length
>> +                                }
>> +
> I will suggest early continues instead of nested ifs.
sure I can revisit that

Thanks

Eric>=20
>> +    # sort by register name
>> +    return dict(sorted(idregs.items()))
>> diff --git a/scripts/update-aarch64-cpu-sysregs-header.py b/scripts/up=
date-aarch64-cpu-sysregs-header.py
>> new file mode 100755
>> index 0000000000..669314384b
>> --- /dev/null
>> +++ b/scripts/update-aarch64-cpu-sysregs-header.py
>> @@ -0,0 +1,59 @@
>> +#!/usr/bin/env python3
>> +
>> +# This script takes as input the Registers.json file delivered in
>> +# the AARCHMRS Features Model downloadable from the Arm Developer
>> +# A-Profile Architecture Exploration Tools page:
>> +# https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__developer.ar=
m.com_Architectures_A-2DProfile-2520Architecture-23Downloads&d=3DDwIDAg&c=
=3Ds883GpUCOChKOHiocYtGcg&r=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86yrVmSMkBp0=
&m=3DPb1buqzLwoj1HbJTnE0gWc13m9MdiRBjZpSf21JQzKFjbcnzxeiJkv8-r3QKT5oZ&s=3D=
cryDVRrWxLopMJmm4rNfH5SMLNv4Yg66dTFXHIte8S0&e=3D=20
>> +# and outputs the list of ID regs in target/arm/cpu-sysregs.h.inc
>> +# under the form of DEF(<name>, <op0>, <op1>, <crn>, <crm>, <op2>) or=

>> +# DEF_MUX(<name>, <op0>, <op1>, <crn>, <crm>, <op2>, <length>)
>> +#
>> +# Copyright (C) 2027 Red Hat, Inc.
>> +#
>> +# Authors: Eric Auger <eric.auger@redhat.com>
>> +#
>> +# SPDX-License-Identifier: GPL-2.0-or-later
>> +
>> +import json
>> +import os
>> +import sys
>> +
>> +from aarch64_sysreg_helpers import extract_idregs_from_registers_json=

>> +
>> +if __name__ =3D=3D "__main__":
>> +    if len(sys.argv) < 2:
>> +        print("Usage: python scripts/update-aarch64-cpu-sysregs-heade=
r.py "
>> +              "<path_to_registers_json>")
>> +        sys.exit(1)
>> +    else:
>> +        json_file_path =3D sys.argv[1]
>> +
>> +    extracted_registers =3D extract_idregs_from_registers_json(json_f=
ile_path)
>> +
>> +    if extracted_registers:
>> +        idregs =3D extracted_registers.items()
>> +
>> +        # format lines as DEF(<name>, <op0>, <op1>, <crn>, <crm>, <op=
2>)
>> +        final_output =3D ""
>> +        for reg_name, info in idregs:
>> +            reformatted_encoding =3D info["encoding"].replace(" ", ",=
 ")
>> +            is_demux =3D info.get("is_demux", False)
>> +            demux_length =3D info.get("demux_length", 0)
>> +
>> +            if is_demux:
>> +                final_output +=3D (
>> +                    f"DEF_MUX({reg_name}, {reformatted_encoding}, "
>> +                    f"{demux_length})\n"
>> +                )
>> +            else:
>> +                final_output +=3D f"DEF({reg_name}, {reformatted_enco=
ding})\n"
>> +
>> +        with open("target/arm/cpu-sysregs.h.inc", 'w') as f:
>> +            f.write("/* SPDX-License-Identifier: GPL-2.0-or-later */\=
n\n")
>> +            f.write("/* This file is autogenerated by ")
>> +            f.write("scripts/update-aarch64-cpu-sysregs-header.py */\=
n")
>> +            f.write("/* DEF(<name>, <op0>, <op1>, <crn>, <crm>, <op2>=
) */\n")
>> +            f.write("/* DEF_MUX(<name>, <op0>, <op1>, <crn>, <crm>, <=
op2>, "
>> +                    "<length>) */\n\n")
>> +            f.write(final_output)
>> +        print("updated target/arm/cpu-sysregs.h.inc")
>> --=20
>> 2.56.1
>>
>=20
> Otherwise the patch looks good to me.
>=20
> Thanks,
> Khushit


