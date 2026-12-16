Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDCF606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e+axKgE9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=So/K1ZPM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtkW-00022P-3u; Wed, 16 Dec 2026 13:29:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtkT-00022D-Ud
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:29:09 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtkR-0002gU-KT
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:29:09 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGForuH2893603
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:29:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 E3m3tAeZgVpMWXh0xo1mDz0brxKiOn97WhjpKjrm21M=; b=e+axKgE9z3Xt+sjf
 F0+65GkuHUlWWV4bPwhgRlyLz7t0L5YNFHnArkMH5BxVRlsnVXGgtbNWg5ra0d9u
 R8S61n7F4+9KYAOKFZYsKfKZDFvW+pwDL4TC6XUiDFDG45vO6fS+mHO8hbfWTykQ
 VgLcb0Zbvj6xwPdZvvWsytr9O5OzEcgqDuywD2DJ9HS3pnKjQrD5srIu+Dd2ezdn
 xU3u2nDGs451kz1Xgubi+QxtvQYsaIoqHM1PdashTlWOJFiMh2fdi6ecQMm7cpP7
 LC8qQKzcafaWCfAIi256MthR8hZH+rMrHGhCTtKJCXSI/hm4IS/mMlFl/oeT6PEW
 jslXdA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cs3k0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:29:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38a489564e1so1852060eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797445745; x=1798050545; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=E3m3tAeZgVpMWXh0xo1mDz0brxKiOn97WhjpKjrm21M=;
 b=So/K1ZPMMhmsLR0p/mpSl+xL0Tn/LRdlZv5TEHrL4U/Ui4I/Yqkbq9a7gAU22oRXPe
 kepfgaQSiflzBfpukonjI+uZ3iaGokyAdOXZ0NO1ltMOH6TeLiZY0YDDCHuW0mAeGXDZ
 dF3SoVCPWGsWVIRJWJClIrGy3ERKOjN62YI0M66RY00ZynW+HUcC8+/sR5JTUUviz7Z7
 DtwaNB2c4wRDHeeLFQF9oOHLOkdLz6e/ryrfWIR19hu/+sEmaLjYd6ZBVn8li6YVIvli
 VJDD8AX+5NC9ZIXcYq+VkVt9qMpBxujMP3PDwPkQisOqbPD1Se00n4KfT6AlpunNSDXT
 nrOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445745; x=1798050545;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E3m3tAeZgVpMWXh0xo1mDz0brxKiOn97WhjpKjrm21M=;
 b=1iXexr858p+vF9L6W8VvTcZyyHtpOqgfdva3GjRH71V66GFnSlYZMVwqRvKS+Vs2vf
 bPiFXKFnEarYgNWgKgDAy5808SIjcYVr1VbOQOngZUAm21CnDdujnu2lfeN3n0hJScOm
 8nYIAiU1UZpLmgH+X9txQ7eao6kTFUpR0E0L4Ef0x+2WB3VLIHbJhmnHmsLu2+31KoqX
 MCo5BfKgayU4cAxeP8vO/HkR4ofIe0dKVSROHYNDCpu5anuJQELKj7mHIfwH02B6F7AZ
 s7HShRpTkrKjr9FVe/tnnU6wfvQIhzO2MCMSM3HlVKl9/yWF7kD+8bwqatkRfLCfHgkQ
 +7Dg==
X-Forwarded-Encrypted: i=1;
 AL+hErH32yXaC0e/cUSljAGvIzxwHMmIDLH3cJX6Z6DmByRLVaVypit08RApcKB+63CXO9MFL5LbT+vXppsq@nongnu.org
X-Gm-Message-State: AB4q+uE1vbMa3N+QZY2sD3BKAFjr5EA/YaND1mxTmIIdH/Cz/m608eD1
 7E60/bJrEW5wXbi9L/5yQ8EhWTCMizDomSwZVvQh5VW5YfHZxp2XMiYvhrYVZNaxjXkz5zdHZqk
 ILzsgeZkJojCtC9Y2Wzofv9Jwa6Bd+e2z97Y1U1agk1gh7qIRHMe8rQ8xAg==
X-Gm-Gg: AZFdTZcIFTgGNxqANaSD7xOPtpziBJrFnfLOh/Rt3tHNUAmCDTtFW/MvMzu4RNGZtbR
 3UpiRYIqFZWgSLHEhKvqnO7LSV5+oS9M+Wfz1AXOefK4w2HVf+d3rruu2sw3xTJsuIG6yHUr9VQ
 8Zq/ROYMpxzxOTQV9nqT1z2BQptK+yDULeKw0RgV/Ue7d2FmmctU/lqM43/1JMDmpI3g2Fbu3cY
 uCJGJwYx48VEs/BIu87xuwQC5f6s3VGPHO93KDr8VTHlVGVn5Q4m4Rq2CaVuxxsgINqOfUuwSIJ
 EOyBgkolYBjiHQfWCxTcfriBoRLsjJaLmhb7Hdu8RA/5mRXkyJMRCGHS72I9kygn5DxRkAJsf+Y
 0uWrG3oWJJKuCZKW3eVKoaSu5UKoL37d1pKn31IIljYrxX9sOAg4BgO22zKPVnR51xgx6RIvP00
 71povib8cBjBVe1uk2QZnnNY41CJ8x0iRi8jXVYeefPZeoSn85k4PayA==
X-Received: by 2002:a05:7301:10cb:b0:38a:5399:166e with SMTP id
 5a478bee46e88-38a577bc6c6mr3621629eec.24.1797445744737; 
 Wed, 16 Dec 2026 10:29:04 -0800 (PST)
X-Received: by 2002:a05:7301:10cb:b0:38a:5399:166e with SMTP id
 5a478bee46e88-38a577bc6c6mr3621584eec.24.1797445744077; 
 Wed, 16 Dec 2026 10:29:04 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a60b81sm15121082eec.22.2026.12.16.10.29.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 10:29:03 -0800 (PST)
Message-ID: <d6e58b79-df2e-449a-aa62-0b99a789a1af@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:29:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/49] hw: resolve QOM type conflicts in multi-target
 builds
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216154249.1633998-1-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22d871 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=jjo3djGoYkQTYV-geuMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX93XLeZV80kTf
 H7q+GLeEJplyyzayUZGW8syKiodJ41fDNgzzncIQBTpJPfX5VOAuJpRf+NbloIp9++yZzalJ2L7
 o4zfLSaUIH1ul8i5OA0nHDlnZDPJBGc=
X-Proofpoint-ORIG-GUID: Jt6g5bzLGyvQBpcDobD1opx9-xlsqPqd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX3jfPDwyGzwlb
 QUGr5UiXWWpF+uKRhxRM2vndXF7t/KtkFlPQbc1XlbORdTn+lx7FNBibiQLHoSMpmZQOboUKXA0
 gucmsaWMncuP2OezjnhEFf+98tJVjp01upw72voquNZ9OE9A/WldJdKWlOxg3We4C+1hXIUo5oQ
 //E8JoMyBIu+qj50tYsI+9H/F4pRwqMH0XUfqHAa051PZsGh8VrpIpkNpY3SnezCm8fbA/3D8CG
 Rj8VU2UMvQzNLOAwKs4POLB2cs0GytRtpUW08F8LjASK0jBYj7ibbhXs/xLqrIL7K4+dH79h06S
 SN6p1ngr+HmINI2ZBMi1D/r0ayBUq7rq6DTkMkWNNyhtZuMS3zAR5kX4hsYoYbnAzvP012k/OIE
 iekAU9Q/+uhikrLIVtKdUgGvQqqDC16BthZEwzZN+IA2iMNTxwL+N76P116TGGKFBMZfuttDNld
 TdrGrTMVTmkR2wtd2hw==
X-Proofpoint-GUID: Jt6g5bzLGyvQBpcDobD1opx9-xlsqPqd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 7:42 AM, Daniel P. Berrangé wrote:
> When building a multi-target binary, QOM types from multiple targets
> will be linked together. QOM types are required to have unique names
> when registered, so linking multiple targets in turn requires QOM type
> names to be unique across the QEMU codebase.
> 
> Global QOM type name uniqueness is a desirable property for QEMU
> regardless of multi-target work, so that QEMU presents a non-ambiguous
> object model to applications regardless of context.
> 
> In a multi-target binary, it is desirable to applications are able to
> introspect all types linked into QEMU, when launching with '-machine
> none'. Dynamic filtering of registered classes at runtime, to resolving
> QOM naming conflicts is undesirable, as it requires introspection
> to be repeated for each available target in order to discover the full
> set of available types in a binary.
> 
> Introspection is a fairly heavy weight process due to QEMU's vast size,
> so enabling introspection to be done once only for all targets will be a
> very significant benefit for management applications with a multi-target
> binary.
> 
> The glaring problem is that our historical design has led to multiple
> targets all providing a 'virt' machine type, which leads to multiple QOM
> types call 'virt-machine' which are all different.
> 
> Having a common short name "virt" is a useful characteristic for users,
> but this does not imply we need to use that as the basis for primary QOM
> typename. It is sufficient to have an alias called 'virt'.
> 
> In terms of implementation there are two core pieces
> 
>  * An 'Aliased' interface which can be implemented by QOM types which
>    want to support type aliases.
> 
>  * A 'TargetSpecific' interface which can be implemented by QOM types
>    which want to declare  they can only be used with a subset of targets.
> 
> With those foundational pieces
> 
>  * Machine implements Aliased and TargetSpecific
> 
>  * query-machines reports multiple aliases and declared supported
>    targets per machine for introspection
> 
>  * All the 'virt' machines are renamed to $target-virt, and aliases
>    added for the shorter 'virt' names to retain compatibility and
>    convenience when a target is selected
> 
>  * All the machines which have 'is_available' set now report their
>    targets via the TargetSpecific  interface
> 
>  * Creating machines validates declared targets from TargetSpecific
> 
> An apparent design mistake in TYPE_ACCEL_CPU is resolved which allows
> removal of the is_available hooks from target specific CPU impls, which
> were working around the bug.
> 
> The original proposed patches to unconditionally register some object
> properties is pulled in.
> 
> Overall this brings us closer to having a single unified object model
> across all targets, without having to make runtime variations of what
> is exposed/reported by a given QOM class name.
> 
> Changes in v3:
> 
>  * Use interfaces to declare "loadparm" support and
>    virtio-mem "legacy-guests" support
>  * Remove multiplexed QEMU_ARCH_nnn constants in favour
>    of a QEMU_ARCH() macro
>  * Fix mistaken arch name in loongach machine aliases
> 
> Changes in v2:
> 
>  * query-machines always reports the 'targets' field even
>    in single-target binaries
>  * Use a machine class property to check validity of 'loadparm'
>    in devices
>  * Use a machine class property to check validity of
>    'unplugged-inaccessible' in virtio-mem
>  * Drop mistakenly included iotests patch
>  * Use uint64_t for targets field in machine class
>  * Document that 'aliases[0]' always matches 'alias' in
>    MachineInfo
>  * Improve phrasing of QAPI docs per Markus' recommendation
> 
> Daniel P. Berrangé (45):
>   qom: define a TargetSpecific interface
>   qom: define an Aliased interface
>   hw: tweak approach to setting alias in machine macros
>   hw/core: implement TYPE_ALIASED interface in machines
>   qapi: report multiple aliases in MachineInfo
>   system: report multiple machine aliases in help output
>   system: increase space for machine name in '-machine help'
>   system: resolve multiple aliases when creating machines
>   qapi: deprecate 'alias' field in MachineInfo
>   hw/arm: convert machines to use AliasedClass interface
>   hw/avr: convert machines to use AliasedClass interface
>   hw/hexagon: convert machines to use AliasedClass interface
>   hw/i386: convert machines to use AliasedClass interface
>   hw/loongarch: convert machines to use AliasedClass interface
>   hw/m68k: convert machines to use AliasedClass interface
>   hw/ppc: convert machines to use AliasedClass interface
>   hw/s390x: convert machines to use AliasedClass interface
>   include/hw: convert machine docs to use AliasedClass interface
>   hw: drop 'alias' field from MachineClass
>   hw/arm: rename the 'virt' machines to 'arm-virt'
>   hw/riscv: rename the 'virt' machines to 'riscv-virt'
>   hw/hexagon: rename the 'virt' machine to 'hexagon-virt'
>   hw/loongarch: rename the 'virt' machine to 'loongarch-virt'
>   hw/m68k: rename the 'virt' machine to 'm68k-virt'
>   hw/or1k: rename the 'virt' machine to 'or1k-virt'
>   hw/xtensa: rename the 'virt' machine to 'xtensa-virt'
>   system: stop sorting machine names based on 'family'
>   system: put machine aliases in alphbetical order
>   system: filter machine type list if a target is selected
>   hw/core: filter machine type list if a target is selected
>   system: filter machines based on target during creation
>   hw/core: implement TYPE_TARGET_SPECIFIC for machine
>   qapi: report target compatibility for machine types
>   include: remove QEMU_ARCH_nnn constants
>   hw/arm: declare arm machine targets
>   hw/hexagon: declare hexagon machine target
>   hw/m68k: declare m68k machine target
>   hw/or1k: declare or1k machine target
>   hw/riscv: declare riscv machine target
>   accel: make TYPE_ACCEL_CPU name target independent
>   Revert "multi-target: restrict whpx-accel-*-cpu to matching target"
>   Revert "target/riscv/kvm: restrict kvm-accel-riscv-cpu to riscv
>     targets"
>   qom: drop the 'is_available' callback from TypeInfo
>   hw/s390x: define an interface for declaring "loadparam" support
>   hw/virtio/virtio-mem: unconditionally expose 'unplugged-inaccessible'
> 
> Pierrick Bouvier (1):
>   Revert "target/riscv/tcg: restrict tcg-accel-riscv-cpu to riscv
>     targets"
> 
> Yonggang Luo (3):
>   target-info: add target_mask_selected()
>   hw/pci: unconditionally expose the 'loadparm' property
>   hw/scsi: unconditionally expose the 'loadparm' property
> 
>  accel/accel-common.c             |   3 +-
>  accel/whpx/whpx-common.c         |   8 --
>  docs/about/deprecated.rst        |   5 +
>  hmp-commands-info.hx             |  16 ++--
>  hmp-commands.hx                  |   6 +-
>  hw/arm/aspeed_ast27x0-fc.c       |   5 +-
>  hw/arm/aspeed_ast27x0_evb.c      |  14 ++-
>  hw/arm/raspi.c                   |  11 ++-
>  hw/arm/raspi4b.c                 |   6 +-
>  hw/arm/virt.c                    |  42 +++++++--
>  hw/arm/xlnx-versal-virt.c        |   7 +-
>  hw/avr/arduino.c                 |  30 +++++-
>  hw/core/machine-qmp-cmds.c       |  47 +++++++++-
>  hw/core/machine.c                |   5 +
>  hw/hexagon/hexagon_dsp.c         |   7 +-
>  hw/hexagon/virt.c                |  11 ++-
>  hw/i386/pc_piix.c                |  25 ++++-
>  hw/i386/pc_q35.c                 |  20 +++-
>  hw/i386/x86.c                    |   2 +
>  hw/loongarch/virt.c              |  39 ++++++--
>  hw/m68k/virt.c                   |  46 +++++++---
>  hw/or1k/virt.c                   |  14 ++-
>  hw/pci/pci.c                     |  19 ++--
>  hw/ppc/pnv.c                     |   7 +-
>  hw/ppc/spapr.c                   |  31 ++++---
>  hw/riscv/virt.c                  |  13 ++-
>  hw/s390x/load-parm.c             |  23 +++++
>  hw/s390x/meson.build             |   2 +
>  hw/s390x/s390-virtio-ccw.c       |  26 ++++--
>  hw/scsi/scsi-disk.c              |  20 ++--
>  hw/virtio/virtio-mem.c           |  37 ++++----
>  hw/xtensa/virt.c                 |   9 +-
>  include/accel/accel-cpu-target.h |   3 +-
>  include/accel/accel-cpu.h        |   2 +
>  include/hw/arm/virt.h            |   2 +-
>  include/hw/core/boards.h         |  29 ++++--
>  include/hw/hexagon/virt.h        |   2 +-
>  include/hw/i386/pc.h             |   5 +-
>  include/hw/loongarch/virt.h      |   2 +-
>  include/hw/riscv/virt.h          |   2 +-
>  include/hw/s390x/load-parm.h     |  12 +++
>  include/hw/virtio/virtio-mem.h   |   2 +
>  include/qemu/base-arch-defs.h    |  37 +-------
>  include/qemu/target-info-init.h  |  15 ++-
>  include/qemu/target-info.h       |   9 ++
>  include/qom/object.h             |   3 -
>  include/qom/object_interfaces.h  | 152 +++++++++++++++++++++++++++++++
>  monitor/monitor-hmp-internal.h   |   2 +-
>  qapi/machine.json                |  14 ++-
>  qemu-options.hx                  |  34 +++----
>  qom/object.c                     |   4 -
>  qom/object_interfaces.c          |  88 ++++++++++++++++++
>  rust/qom/src/qom.rs              |   1 -
>  stubs/meson.build                |   1 +
>  stubs/target-mask-selected.c     |  13 +++
>  system/qdev-monitor.c            |  29 +++---
>  system/vl.c                      | 115 ++++++++++++-----------
>  target-info-def.c                |   3 +
>  target-info-qom.c                |  10 ++
>  target/riscv/kvm/kvm-cpu.c       |   2 -
>  target/riscv/tcg/tcg-cpu.c       |   1 -
>  61 files changed, 858 insertions(+), 292 deletions(-)
>  create mode 100644 hw/s390x/load-parm.c
>  create mode 100644 include/hw/s390x/load-parm.h
>  create mode 100644 stubs/target-mask-selected.c
> 

Thanks for this new update Daniel.

Out of the nit but important detail on QEMU_ARCH(X), for which I would
like to insist, the rest looks good and ready. I'll be off until 2027.
In case you post a v4 switching to QEMU_ARCH_, feel free to assume a
reviewed-by on the rest from me and pull this.

Have a good end of the year,
Pierrick

