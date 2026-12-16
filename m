Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B16606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H6uVx4Zr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8gRooEa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyJ6-0006It-US; Wed, 16 Dec 2026 18:21:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyJ5-0006Ib-6r
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:21:11 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyJ2-00073p-JR
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:21:10 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6qfH1411352
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:21:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4LYQ5tqIrcydFJtvXvP/N6AyXAU4kMWsiykwMmu7xEM=; b=H6uVx4ZrpQ9XIcJZ
 HRZJk7ywKX4luio5v8id7BkyGJ1ZnuJqnpc0JbC/67nGSD9zS0S+i7eMAm5rN+v/
 3kqwUsxwVpcYVDcYUXT5QVykiMSO0Aw5uc6sh/WEFBH/l1kAMSxCrjc5ERA2BCge
 bxdAM7OqPAcFKEVypCMYtG4hMMZ+MpyVtays7H1YAXLhDwuEqR/JGTKpjhzL1BA8
 kAJaM/GImYUG8qvHtR3Qd8Eb4ONnmQl9ALvzKyn9UC5x1plMeNd1eEulCPAqwRML
 ZzEq19jLqzwpLv8Z3NZIg/CyucrKv8uSLduUpMdpUyGwxQ34q1L5olZmAIg163vG
 yWvcgw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0kank-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:21:07 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3869865a304so241073eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463266; x=1798068066; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4LYQ5tqIrcydFJtvXvP/N6AyXAU4kMWsiykwMmu7xEM=;
 b=B8gRooEaaOhrDgJqlsuWOczDxZOQf9ltQX/Z2ZeVeLK5+OELHuXZ1ga5E1CbQ2AZWE
 FCrkZq8y9Bb+hjAzq+kVRO5rJeYFIun9zxA8xmJslj0P/Io0FkQ7Q4fvMQkEhEPSU5pq
 AvxIhZKYZ2ZOJxTwbJDP13UfTMeUk4kbbu1ip04hfhpbJ00yYX5EIEBc6X+/cMgXD9Ys
 JseZqJ85SQMpm3bTnHDhkc3o6Q2x9GRgVHTZcPbS6A6iwH3bzfSi45SH4C3XLMkIZoqA
 hj3YnqACLxIWYjKY6mbVpQPximozTXygIDOU0gpOrG/qmUxh4FefxDFBwykJlYiOW6wB
 +9+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463266; x=1798068066;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4LYQ5tqIrcydFJtvXvP/N6AyXAU4kMWsiykwMmu7xEM=;
 b=d+cuTj8v53c0+FXPcqOgxLfa4kWnQEc7DhtdmStj5dHMi8XegIXPZJGWkOa02CcymB
 wWaeygknKvEEoiOlyNSQfn0xaH949fZFoDDp1wsQkx7xz1zKnf5h3YlB7ceHUb1Le9xO
 RROFZzvx/FGVc5McMMxTxpyLAs9ZYJkmxg2iCcrk2P22GFBE4+0xadOlQ74dIkL/wO2J
 10IyEvrB4xG/ScoVp+heLvJ7GkltArafXn6NikJc/FcNYpDroG0hyOQbtZ6DEEQt671w
 gTLw1WK9+VFUHnadOjAM9P19cjxogMdv0Kwr0ZF7opKGN5qonPZBI13zeFiDR2TMbn84
 dk/w==
X-Forwarded-Encrypted: i=1;
 AL+hErGuO9PEoaTqvgcUpqFfTq8zWKVlTLmd2aC1qr1HWUWpySD6WtrZlZhFeb33wNJwcFRQ3I5N2BoL6BFn@nongnu.org
X-Gm-Message-State: AB4q+uEDk9eG8qkPK2iOXtpSysXNJb1Wg7YcGVsWnNnDWxksFsp+o0HE
 VcGpkJOlA+DmXv22LB5EbKkwGULV9wt9Q4ZS1WSKE0sIisjtVyEJAh5QgYcmrPLgp5VOnQIeKw1
 CN4Klkkdj6eWduohC8eFaf+X9kq4StGdX4rSeRfIUQWFyce1KLx3hT3my0g==
X-Gm-Gg: AZFdTZcuqPaCeBlOiQ+U0FUsl7c0XZl9kS7FHP0esXsp05UNdkuhe/NWIJAdrZ7HKR8
 rnQjorSfZTRSTBWmgm/GY51WqU3PS0A1akba+AYh5dWyQF56oM2yUPynkLI7+6CZRoD2JCfmAGl
 OyitvqWF2QkTqIGJyz9QC9kvWxYLnS4+f99A8S7emTFK2n5gtQYj/01++HknkEP7YoHAs8rBiQi
 TVxCb//OefFcSWICFRKk9vCAaTl0JZDrnZHFTRBto8n9dWTrhfBbK7EilzMUD29dvWp7cMtI8c/
 KBc09pityTquOQDUt1w/SZn7zk2RiyfdC7RRzaMfxZBT7nzrrOw78uyf1dzbh5Iw+rIiIgYlMFc
 qSPWFJr9U4j9a0XwUcMsK/7W6xz/MQNa0WKeKiCyTvQUafu2g8dXLDpHuZgN2yyqOU5LOSPThN3
 AEZt+f6omQDDgKfLjrYYIxHYnb49TeQJHlj0e4VQDcdyLMnJohx603AQ==
X-Received: by 2002:a05:7300:e42f:b0:386:9d4b:9403 with SMTP id
 5a478bee46e88-38a5769b4aamr5436612eec.19.1797463265974; 
 Wed, 16 Dec 2026 15:21:05 -0800 (PST)
X-Received: by 2002:a05:7300:e42f:b0:386:9d4b:9403 with SMTP id
 5a478bee46e88-38a5769b4aamr5436575eec.19.1797463265455; 
 Wed, 16 Dec 2026 15:21:05 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9fa2sm17471915eec.9.2026.12.16.15.21.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:21:05 -0800 (PST)
Message-ID: <b41cf215-6508-4c8e-aa84-43fdc3388666@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:21:03 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/20] ppc: make CPUArchState and KVM code
 compile-once (single binary prep)
To: Utkarsh Verma <uverma@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, Nicholas Piggin
 <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216220106.1475167-1-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 2GnqOwwduf4y4y6DXpcWlUNpS3dzesyE
X-Proofpoint-GUID: 2GnqOwwduf4y4y6DXpcWlUNpS3dzesyE
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b231ce3 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=2gFpX_1kAXhhUkFdCeUA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfXzEwZc/rjqfXw
 SDNbKK0eVrK8puJZXnaaZ3TgfoW/nyDAg2KJkF4C7holJCBPWZGXmB/7qzkgjQYx6ElGNo0VPRj
 2Gh2aMdXx9Wsxlr/XmDDj4F25Cp84r8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX0BJ8rFTCYQlg
 JrYYTrZ6pKLFMIkmh7bpY0qXU1Bw/g5QMAEr+ai6q1ecTZk764RKCWfEqD3OTCuJSO3LbelgnbW
 y8DTSzn44f3vXmsnuBNAORqhcd8iXUB6cKxYUz4qKkrTWhTglcHmBGafMhCsniCysewM/F8sv7A
 DWVdTUjvOyR50qoAXOobp4qFHFT6bO/3v28rRIbNJ/g7Fk4n7zMtDHCn64DXlDj3mZfOtC1KOg+
 pCpwjZoTtmVRwXgA5T0hb55ego8GgC+6u5SCveuw4gArnYjdTenzOiUTrLDjrQVxh9IWt2X3o8V
 G9Tmdb6Kt0pXYoz9fMBQ5lhZPk4+VCRhAwmntY+9Up1MG2H/cX5j/wQtsgAmAAHi9hdJFP2qwa6
 RzUHVKuSHOzMNihnxrfye8ATVQ9CR/RFGFHmN9Qc+4f+1mg/8e1ZXnJh4rGamqI2M2JjIfI93MB
 Er4C+KlInWQ87Nx2PTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160093
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 2:00 PM, Utkarsh Verma wrote:
> This patch series is the initial work for supporting a qemu single binary for
> PowerPC architecture.
>

Thanks for joining this effort!

> In this patch series:
> - Use a single QOM CPU type name for both the ppc and ppc64 binaries.
> - Make the CPUArchState struct same for the 32-bit and 64-bit ppc QEMU binaries,
>   by removing the TARGET_PPC64 and CONFIG_KVM guards and converting the fields
>   from target_ulong to uint64_t.
> - Convert VMSTATE_UINTTL* to new custom VMSTATE_TL* helpers, so that the
>   migration format stays the same for 32-bit and 64-bit ppc guests.
> - Fix the uint64_t conversion on big-endian hosts for CPUArchState fields.
> - Fix the logging format by converting TARGET_FMT_lx to PRIx64.
> - Remove all the CONFIG_KVM usages from the ppc C source files, by creating a
>   new kvm-stub.c file in which the KVM prototypes are declared unconditionally,
>   and by moving the other KVM functions and inline asm into kvm.c.
> 
> Patches 9-20 convert CPUArchState fields from target_ulong to uint64_t.
> On ppc32, the translator still accesses these fields as 32-bit values, so the
> upper 32 bits can hold stale data if C code stores a sign-extended or wider
> value (e.g. a negative constant). I fixed the cases I found (pegasos hypercalls,
> KVM register reads via kvm_ppc_tl()), but I have not verified every use of the
> converted fields, so there may be more. Will thoroughly verify it in later
> versions, but first wanted to get some feedback on the current approach.
> 
> Note: I shall be on vacation till year end, so please expect a delayed response.
>

Same here.

> Utkarsh Verma (20):
>   target/ppc/cpu-qom: use single QOM CPU type name
>   target/ppc/cpu: make CPUArchState field target independent
>   target/ppc/cpu: pick PPC_ELF_MACHINE at run time
>   target/ppc: add kvm-stub.c file for non-KVM stubs
>   hw/ppc/pef: move KVM SVM code into kvm.c/kvm-stub.c
>   target/ppc/cpu: Register "host" CPU core type dynamically at runtime
>   ppc: Replace remaining CONFIG_KVM checks with kvm_enabled()
>   target/ppc/kvm: set SPR ONE_REG ids from a table in kvm.c
>   target/ppc: Change size of gpr and gprh to uint64_t
>   target/ppc: Change size of tgpr and tm_gpr to uint64_t
>   target/ppc: Change size of nip, lr, ctr and cfar to uint64_t
>   target/ppc: Change size of xer, so, ov, ca, ov32 and ca32 to uint64_t
>   target/ppc: Change size of reserve* fields in CPUArchState to uint64_t
>   target/ppc: Change size of msr fields in CPUArchState to uint64_t
>   target/ppc: Change size of spr and ppc_spr_t default_value to uint64_t
>   target/ppc: Change size of segment registers, BATs and TLB entries
>   target/ppc: Change size of exception vector related fields to uint64_t
>   target/ppc: Change size of bhrb fields to uint64_t
>   target/ppc: Change size of fpscr to uint64_t
>   target/ppc: Drop target_ulong from the vmstate unused-field
> 
>  hw/ppc/e500.c            |   6 -
>  hw/ppc/pef.c             |  54 +-----
>  hw/ppc/pegasos.c         |  13 +-
>  hw/ppc/ppce500_spin.c    |   2 -
>  hw/ppc/spapr_cpu_core.c  |  10 +-
>  target/ppc/cpu-qom.h     |   4 -
>  target/ppc/cpu.h         | 106 +++++------
>  target/ppc/cpu_init.c    | 207 ++++++++++++---------
>  target/ppc/excp_helper.c |  14 +-
>  target/ppc/helper_regs.c |  10 +-
>  target/ppc/int_helper.c  |   6 +-
>  target/ppc/internal.h    |   2 +-
>  target/ppc/kvm-stub.c    | 385 ++++++++++++++++++++++++++++++++++++++
>  target/ppc/kvm.c         | 218 +++++++++++++++++++---
>  target/ppc/kvm_ppc.h     | 389 ++-------------------------------------
>  target/ppc/machine.c     | 100 +++++++---
>  target/ppc/meson.build   |   2 +-
>  target/ppc/misc_helper.c |   4 +-
>  target/ppc/mmu-booke.c   |   2 +-
>  target/ppc/mmu-hash32.c  |   8 +-
>  target/ppc/mmu-radix64.c |   4 +-
>  target/ppc/mmu_common.c  |  30 ++-
>  target/ppc/mmu_helper.c  |  18 +-
>  target/ppc/spr_common.h  |  20 +-
>  target/ppc/translate.c   |  86 +++++----
>  25 files changed, 949 insertions(+), 751 deletions(-)
>  create mode 100644 target/ppc/kvm-stub.c
> 

All build configs and tests pass:
https://github.com/p-b-o/qemu-ci/actions/runs/49918066317/job/153849231663

Tested-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Regards,
Pierrick

