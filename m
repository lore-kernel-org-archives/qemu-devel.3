Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2447606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kxafAuS8;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CXPBc4/w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdzEf-0007IY-TY; Wed, 16 Dec 2026 19:20:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdzEd-0007I5-D2
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 19:20:39 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdzEa-0005h3-AA
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 19:20:39 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNuNeK3674179
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 00:20:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 L9Hm3NoLenj4atAfjPpRqSSpAEurERKVFZo7ac6aEqs=; b=kxafAuS87wMUXTO2
 R1UXYNUD1wigOstAfRpakUbWMH6R0vOZD3Wb/azY3LuTLe1XgAaQQxhFVWFfFf3P
 4P5xJyaUE3SzUu3sj56KgvQ+hUjeeIHRRmu0uVt5gefvjc+0c9I/KFpt6pAURlKG
 jlAtyIZPFHL13AeoAdqDldztWGBRlTEqUbkod8+QYpnFa8yUmOfvzmZZDiRsq51T
 LKc674zvnckNWmy2cdYaIKVQt7+UVvS00ISp+RUmxS/z1nhQ69jMAQ9I8U2r4lrB
 IhCGIf16st+C+BOMoh15easDOjdsHIZg7pUAy2yJhhg70Al9zSDmmzUViC0bqDa4
 /QC6IQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn10bt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 00:20:33 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-375bac6bd21so131126eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 16:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797466833; x=1798071633; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=L9Hm3NoLenj4atAfjPpRqSSpAEurERKVFZo7ac6aEqs=;
 b=CXPBc4/wp3tJwbCvWar3/ls+9sIyGOHSXwEHtMNVB6eHL+vUOF4wnk4SBsAaTr3FqG
 cJGb/KJ7/zAPUAqIgpfZQ5y+7khOjteajkf2uq5xYdL/Tpk9lGGa1kjfqz/zQyp5Ssi6
 QdiQgQ9UWbW6fhB92ddX06QO9e6twI/tUyeIoJ/LjLY4Oy23OSPmY2NsOXwrxijnGxLW
 dRB2XEHN3sspa31vSjFYO6h2CfJ/9iBLq3AeEgLEJROQGH20bewdG7q8/z/zuFVffhOQ
 ZuKUv5bDK4YiDRBVS6jCmUdslKqfGLgNBQvTbgaTj8gzi5gzjIOcAUHCWkL0oeRO1Bpt
 a7ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466833; x=1798071633;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L9Hm3NoLenj4atAfjPpRqSSpAEurERKVFZo7ac6aEqs=;
 b=MMf0iKorwJyl14QKshT7bMlJ9AfYyISL/gvUhXpLSna4CsgqRV5Zew8Tt3u+b6vfkA
 52ZJ4VtgFT2Ni6/xADE+fozPdJlPkJucOBIozIpsdHQ+HraTOpv6L7uODtLbmub0sw9U
 Wzn/38pp4uzIqNCmDfD4eKXXf9jV0iRn9ng+XA9W0AXlRf1odCftvdVhiWcEfsidE+b/
 YKPOSLXM49daOLOhi9ZmKVhVBcoHeWtjIsgjfRO/QS4KAso3sUldfTg6xgfMsu978bi1
 vNkqZUDpA4cEbCuFK+IpwtQZWlmhEtGz6YS17ER00zRYxsFYqvW1BGnHiSSEwYpXD2V6
 RPSA==
X-Forwarded-Encrypted: i=1;
 AL+hErGMgP4nmTXmdvMOlZ+BI2IGx9Ln48MIDXBw8yCOCZzZ0/xPjyExjKITtcvQM8xAU2ZjlFTvSR1a5jhZ@nongnu.org
X-Gm-Message-State: AB4q+uF5Tcmdbcn/GjloeFNVGieQNSAUOScQAkbn8WxkWsabKa++KPtp
 G6bydxK5LwqeaBxscZyh8tz2260Ngn1iDpkS/ZgzPMcRzM83yHgpsLRhIc256xmVux6XB7fOwpa
 6jbpixXYILDq06XbPzQHC7uwAPWJkZlZsZikVYtHVUlcIKCW9CGD39OUfiw==
X-Gm-Gg: AZFdTZdFN5nVtvKCYqlK3n5im0m8DHHI69UHvJ2+udERN+jRf1MaQGt7gr3UMvnnZl5
 aJiNZNaqgC+e++7Dys8g3mXluW9lgDI7qf9LrzEZz++FrgYsJRvKBJhayV/8EU8RDLEHh3fQB3h
 WpJ7HELRytalEHaOfrztWxod1RwriRkwLiHCqiaKBsDAKd4K3I+8rz6udw280dUQGiY37BIjPpe
 Ld4BwDFeu0FmOzgXH5RPMW/MXC1QVfGbVLmWdboi1yx7U1X7maHQUzP7J+K1RfopCfUSLvnxvSm
 HaKAGK9V1yRzYrrimhzEri+whkoVPK1WOCaYOsuIPMgkRLWBd0J4ApAkaDCyZsKV4y3oaXmFcr6
 9kNQe+fVs0kIPKTfqeyDAmPuMG7dxRTvvWj4xr6gABOtc3cw6MfZaB7EYDX0Hkn7FXsJXEhgG+v
 cMTFw5R5wXkeJyy0qs2Wk6FvGJXe3S74ujbphzubVYHGzcxhi/gzizFw==
X-Received: by 2002:a05:7301:fc07:b0:38a:37d:d600 with SMTP id
 5a478bee46e88-38a65931d5amr1755834eec.14.1797466833038; 
 Wed, 16 Dec 2026 16:20:33 -0800 (PST)
X-Received: by 2002:a05:7301:fc07:b0:38a:37d:d600 with SMTP id
 5a478bee46e88-38a65931d5amr1755816eec.14.1797466832464; 
 Wed, 16 Dec 2026 16:20:32 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419ca5a3sm14785172eec.4.2026.12.16.16.20.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 16:20:32 -0800 (PST)
Message-ID: <56454bc1-4c9a-463d-8af8-8050930032d1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:20:30 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/20] ppc: make CPUArchState and KVM code
 compile-once (single binary prep)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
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
 <b41cf215-6508-4c8e-aa84-43fdc3388666@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <b41cf215-6508-4c8e-aa84-43fdc3388666@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: SPw9oUSyfnvElPRSL4GdC0s370hETeE9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwMCBTYWx0ZWRfX1oVGpWg1z5JZ
 iYCQUc/GTln8I3Faou+mPF0cmTDLhrVhZJsDofEAfq4FYVD/tD1ihQxYh8S+GeA4cqWlxS3GxKW
 sVXjL5QXMZcLk0+8vfUKTRCD6+kCSJY4VnLxPrBEY65/9aCi5mDSNNQp3kcPhIjfS7nU8KDBNPu
 ZCTPNw3UOJfXZvz43Cmb4gdwN1iIuD1GgVXcY2HQ12O/DqVWkRL+/wstMAoA2Ual3YCfloXTW8p
 B8EVgxY7qAfJ04wTqMB6sw9kxzwwV69ptn84y8tKn8HfYybL0msanPLncTFkQO5P3IdchfaN2uk
 +ENoaJF4hp4lZL4qb9lwfRMmkbB0BY7BGg90waNCN6A9ecIa3EJowFFjXX7zUZAWhfTwWVsvniO
 QsaaPr3RB8bftkXH0uTKj6YBwFaOR8L2fW9onCQcW8S3cvoYzdSNlmymhvgkRAP0PyBPHd2esag
 i86RZ+mi8dDQwJ54OSw==
X-Proofpoint-GUID: SPw9oUSyfnvElPRSL4GdC0s370hETeE9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwMCBTYWx0ZWRfX4QrhBYjYZ6nh
 eVqFrGT1HlO7ixitTX+7Gkyn6ch7wYODx4CiWmdEzvy2ZYOjRk23ivYkXaGR7HOLoa3zgkntolR
 1tfgmXhPbpYJcvYnFTw3NAYzr3m6OSI=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b232ad1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=Xq9ZepIxOnbQ2i57JeQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170000
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 12/16/2026 3:21 PM, Pierrick Bouvier wrote:
> On 12/16/2026 2:00 PM, Utkarsh Verma wrote:
>> This patch series is the initial work for supporting a qemu single binary for
>> PowerPC architecture.
>>
> 
> Thanks for joining this effort!
> 
>> In this patch series:
>> - Use a single QOM CPU type name for both the ppc and ppc64 binaries.
>> - Make the CPUArchState struct same for the 32-bit and 64-bit ppc QEMU binaries,
>>   by removing the TARGET_PPC64 and CONFIG_KVM guards and converting the fields
>>   from target_ulong to uint64_t.
>> - Convert VMSTATE_UINTTL* to new custom VMSTATE_TL* helpers, so that the
>>   migration format stays the same for 32-bit and 64-bit ppc guests.
>> - Fix the uint64_t conversion on big-endian hosts for CPUArchState fields.
>> - Fix the logging format by converting TARGET_FMT_lx to PRIx64.
>> - Remove all the CONFIG_KVM usages from the ppc C source files, by creating a
>>   new kvm-stub.c file in which the KVM prototypes are declared unconditionally,
>>   and by moving the other KVM functions and inline asm into kvm.c.
>>
>> Patches 9-20 convert CPUArchState fields from target_ulong to uint64_t.
>> On ppc32, the translator still accesses these fields as 32-bit values, so the
>> upper 32 bits can hold stale data if C code stores a sign-extended or wider
>> value (e.g. a negative constant). I fixed the cases I found (pegasos hypercalls,
>> KVM register reads via kvm_ppc_tl()), but I have not verified every use of the
>> converted fields, so there may be more. Will thoroughly verify it in later
>> versions, but first wanted to get some feedback on the current approach.
>>
>> Note: I shall be on vacation till year end, so please expect a delayed response.
>>
> 
> Same here.
>

I ran out of time to finish reviewing all the target_ulong, the
beginning looks quite ok.
I'll end that when I'm back.

>> Utkarsh Verma (20):
>>   target/ppc/cpu-qom: use single QOM CPU type name
>>   target/ppc/cpu: make CPUArchState field target independent
>>   target/ppc/cpu: pick PPC_ELF_MACHINE at run time
>>   target/ppc: add kvm-stub.c file for non-KVM stubs
>>   hw/ppc/pef: move KVM SVM code into kvm.c/kvm-stub.c
>>   target/ppc/cpu: Register "host" CPU core type dynamically at runtime
>>   ppc: Replace remaining CONFIG_KVM checks with kvm_enabled()
>>   target/ppc/kvm: set SPR ONE_REG ids from a table in kvm.c
>>   target/ppc: Change size of gpr and gprh to uint64_t
>>   target/ppc: Change size of tgpr and tm_gpr to uint64_t
>>   target/ppc: Change size of nip, lr, ctr and cfar to uint64_t
>>   target/ppc: Change size of xer, so, ov, ca, ov32 and ca32 to uint64_t
>>   target/ppc: Change size of reserve* fields in CPUArchState to uint64_t
>>   target/ppc: Change size of msr fields in CPUArchState to uint64_t
>>   target/ppc: Change size of spr and ppc_spr_t default_value to uint64_t
>>   target/ppc: Change size of segment registers, BATs and TLB entries
>>   target/ppc: Change size of exception vector related fields to uint64_t
>>   target/ppc: Change size of bhrb fields to uint64_t
>>   target/ppc: Change size of fpscr to uint64_t
>>   target/ppc: Drop target_ulong from the vmstate unused-field
>>
>>  hw/ppc/e500.c            |   6 -
>>  hw/ppc/pef.c             |  54 +-----
>>  hw/ppc/pegasos.c         |  13 +-
>>  hw/ppc/ppce500_spin.c    |   2 -
>>  hw/ppc/spapr_cpu_core.c  |  10 +-
>>  target/ppc/cpu-qom.h     |   4 -
>>  target/ppc/cpu.h         | 106 +++++------
>>  target/ppc/cpu_init.c    | 207 ++++++++++++---------
>>  target/ppc/excp_helper.c |  14 +-
>>  target/ppc/helper_regs.c |  10 +-
>>  target/ppc/int_helper.c  |   6 +-
>>  target/ppc/internal.h    |   2 +-
>>  target/ppc/kvm-stub.c    | 385 ++++++++++++++++++++++++++++++++++++++
>>  target/ppc/kvm.c         | 218 +++++++++++++++++++---
>>  target/ppc/kvm_ppc.h     | 389 ++-------------------------------------
>>  target/ppc/machine.c     | 100 +++++++---
>>  target/ppc/meson.build   |   2 +-
>>  target/ppc/misc_helper.c |   4 +-
>>  target/ppc/mmu-booke.c   |   2 +-
>>  target/ppc/mmu-hash32.c  |   8 +-
>>  target/ppc/mmu-radix64.c |   4 +-
>>  target/ppc/mmu_common.c  |  30 ++-
>>  target/ppc/mmu_helper.c  |  18 +-
>>  target/ppc/spr_common.h  |  20 +-
>>  target/ppc/translate.c   |  86 +++++----
>>  25 files changed, 949 insertions(+), 751 deletions(-)
>>  create mode 100644 target/ppc/kvm-stub.c
>>
> 
> All build configs and tests pass:
> https://github.com/p-b-o/qemu-ci/actions/runs/49918066317/job/153849231663
> 
> Tested-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> 
> Regards,
> Pierrick


