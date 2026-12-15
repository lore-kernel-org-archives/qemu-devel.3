Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E8D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfEhKLXX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OKlgNUH/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdOc0-0008OP-Qx; Tue, 15 Dec 2026 04:14:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdObz-0008MG-G9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:14:19 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdObx-0008A9-F9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:14:19 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF973wn2932279
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 09:14:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 W4aemn/wvMltwySYPCBCfsyDVbmntbLkaUeJRYYDbLw=; b=YfEhKLXXLLgbJZD4
 Y8RtTVTeIlVsK+z4Hrtb/DgbvqRIH/e4jX0kOeaaTorEKXWTD/rvl279pLJ4PAmI
 X3ThakLAp6YeKUmegxBlB6q+35g0YN0Ni7wJQpg4jgDldv/m/sG1WqmwS7RHrrxU
 GdoFc/d37oWyKHT/meBHu3UPKeKpDJ/GaJIsOkVjGE8B1Tu0u9didC/rVCc/CCoW
 5MIvM6DQsw7z4n7W/EXINKO/BhTVhFjIECGhdn6vvXnn5/pOh9OLIdzXhOYJ+J0r
 o1eNSmxJarPsYUmePfgGSxRfSYf6ySuU02V7MoEACuKTekk6v3BIzcR2EIrp3JQo
 UlKE6w==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd519t8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 09:14:13 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921dd642509so12264136d6.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 01:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797326053; x=1797930853; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=W4aemn/wvMltwySYPCBCfsyDVbmntbLkaUeJRYYDbLw=;
 b=OKlgNUH/5FrHXpt/hql5BXPXw9JwFwTvf85AUtmbHBWKH6OtBmMaJoIOHhHda4gDF6
 1Me2wBWbwj822m0EX9jfVZnGG1seyq1WJ/mSPyi7pGMYnpGIR2TJkm+hgm02kBJAkvG/
 FiKY1aDBOY90Q4sR2V7TJyZqSL1TsKaDtVof+hPEm7PVG6aqfEAiUlcdncb7P+ENP10v
 yC8bK/GT0F3Zug4VufGRrRfiS03cDNIun1pK15MgfzWwU4qwelG0xjQwqaaViDOc95zk
 iur5WihWBgigSREM2HIGUI2STHPpXA1fmUomCzBp4A/bXsOq8c44f79PMO6Wy+dqhVWm
 /HXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797326053; x=1797930853;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W4aemn/wvMltwySYPCBCfsyDVbmntbLkaUeJRYYDbLw=;
 b=iG5k/smoXKZNFn8dduumZ6Ta1VZd7KlJKEl4uEBV+qdVYmv7ubO1Ba1ffnlHYXX1Yq
 RoN3EApNfel8dOAk4j5cT5mUzE+DZPxkH69/lHf1OUopsX+pdrYZqdo9DcnYvJSvB6DZ
 yFkSFxjOw4rkPlrT2UXKXsr3Tf2qHz0Uif8KRlvT0MI9FIZfZg6T3mphh1zW3/O+/fio
 ptbBi+Fr5UE8QdURDt9GqaEOhVHIlbKEheLJHC5Gt0segEGsWxGEB2U4kO9F8LLR+kgU
 d3TvxUAKr7dbpjT7OSz/HBZ7G2W9tuR/Xp8K8S4++kfGN/KiHgU9o12HmUiTxGj9UOhE
 T2+g==
X-Forwarded-Encrypted: i=1;
 AL+hErG2/lGnWcVZSfiulXShLS7Op7wjekHE3DkGInaOb2+d3fl5CDV4cv4CneQqHlDilulmRbpODNqmRs3k@nongnu.org
X-Gm-Message-State: AB4q+uFs6C8DZ+OqS0veLD5BpkooYSeT43OXmWTwMJ4i63EVipwZExn/
 /f7gfzF2pLB7UxRb3/mMr+XwW58S5BCB8yKzI2B6z6KXwWi3OzbItZkz6PjOmit0sGOAigQlDjN
 6wBK3PSlxmFqTAfQLUJ3BfTT0SehzFUOOY/DApvdI4OKHQSQjV1DWveAhvg==
X-Gm-Gg: AZFdTZeIMGFsVWe+V01BNkIr15a0cF7OOIXi72wnBoOz+sSPPrG1jIKUdzrB6hUfF0t
 z9isUh8GT1Em6DDoKQLSBI8q2fCYVLXXl7BB9KpkK+HoIR6yC9NWcNztpjYt1ZvEusT7vNoEMtl
 LDIkiQClXGNYhOOB7Pwbh3pAx4+/p9QqeqzR9b0pfLd5IN9oTyN3opbrLKDxdmDuuxpDyv+bvQM
 xiz3QynVOXdzuSPOQFwqdNg/5oHD5WN9GZhSpfoxV3QCn0+mXpuczHLI3lZ8TcH6Y/Xbocr0o7j
 96KaSnIsUHvmg2srsBuqVlJ78P/TkoyCT4AGZxguYxwxyNChRwuvsoUP0tUfzSJPdxTIbQudM25
 jhy0ti6MS5wjhsHIDyv+e0MvxBBCWD4SaprTXKPBeWrZ96vGYTXgZYpe+j7sbeAtDklWC+3RKT4
 U/9hOB07pl2CPTNEcGl2S8ZIaODiPgysNXIMCFHPCM
X-Received: by 2002:a05:6214:5285:b0:923:e1fb:9557 with SMTP id
 6a1803df08f44-923fc186aabmr176638496d6.40.1797326053147; 
 Tue, 15 Dec 2026 01:14:13 -0800 (PST)
X-Received: by 2002:a05:6214:5285:b0:923:e1fb:9557 with SMTP id
 6a1803df08f44-923fc186aabmr176638156d6.40.1797326052498; 
 Tue, 15 Dec 2026 01:14:12 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9242b0175dfsm1134886d6.25.2026.12.15.01.14.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:14:11 -0800 (PST)
Message-ID: <5206e3ee-2b48-4fd2-abb3-bcb2096a6ebc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 06:14:08 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/6] target/riscv: Keep the guest fault address zero
 for G-stage PMA errors
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <f8341da73a9783c88c6788642f48d1c858b46f73.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <bafa103d-13ca-4117-9206-b96eaca1669d@oss.qualcomm.com>
 <ad7a95d9-0915-4534-832f-5cbb67b2b82f@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ad7a95d9-0915-4534-832f-5cbb67b2b82f@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2104e5 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=SRrdq9N9AAAA:8 a=2bWNzTFmjRc1dKP7qmYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX9So1apS2CXVN
 qKZvY/1ZZhEmWki9Mhm7aF9ix8osPGmo8yfmeDWKjfLWp6xjSABUD5U6SNc9VrSo/4rCn8JBuhF
 HV1rkg6qHUTjdoIazsiBQcWgy2quOSlf749EE80seMqbSQBl0PnkAt3JNOX+Rf/AmW07+iqNGWs
 5qhCXjQjFRS90X70RY8JVXpnVfuuOkjMANA5oG+Q+B0SGw8/AoqYPLphURwoVJ3H7YBbitHIsDR
 XRq6fS6VXNyIaiDQ6FuZeqTxrdfHG7OM1vCKupfXeaGNOBvWK4duygkkx6YK1Wov3rdWH7oagBr
 UIVgCG9m0wxOCRCssvbC+TLk4UZDV/r9wf6oVTjzE+cpo+Hx0ZJvw5tuF/1LSs+KWTenK8yvsfd
 SbhUvA49Y+6aLybP3jbNFrmT3LaI1KDs9l1IFHXRRyV2SAkpwHUxBvIKDUFz32pUzzg+/nRe87K
 YbKlx/AN5v1n08zZsNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX04u8nuQ63M+X
 zdgqpEciJy01f9CjpMdezwuCBxbrvuNG2r5MwmNljHyps2WPuyEYl+wTcfF3zQQEXR0hQRzwatw
 JMA5sQblozltFCDLPy6iU33qxMyB7KM=
X-Proofpoint-ORIG-GUID: KRKACSGLxmO3o9EdeWHobWcVWvgTdF1P
X-Proofpoint-GUID: KRKACSGLxmO3o9EdeWHobWcVWvgTdF1P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/2026 10:27 PM, LIU Zhiwei wrote:
> 
> On 12/12/26 5:03 AM, Daniel Henrique Barboza wrote:
>>
>>
>> On 12/11/2026 12:56 PM, LIU Zhiwei wrote:
>>> In the direct G-stage path, a failed physical PTE read returns
>>> TRANSLATE_PMA_FAIL. TLB fill already classifies it as an access fault.
>>> However, the code that fills guest_phys_fault_addr excludes only
>>> TRANSLATE_PMP_FAIL. It therefore records a guest-physical address for
>>> a PMA access fault. The trap receives the right cause but an incorrect
>>> nonzero htval or mtval2, suggesting a guest-page-fault address.
>>>
>>> Commit 8e090ecfa9e5 ("target/riscv/cpu_helper.c: add PMA access fault")
>>> added the PMA result and access-fault classification. The direct
>>> G-stage fault-address condition was not updated to match it.
>>>
>>> Use is_physical_access_fault() in that condition so PMP and PMA errors
>>> both skip the guest address assignment. TLB fill clears the field on
>>> entry, so skipping the assignment leaves it zero through trap delivery.
>>> Real G-stage translation failures still record their guest address.
>>> The PMA detection rules and access-fault cause selection do not change.
>>>
>>> The next commit tests this branch with VS-stage translation set to Bare
>>> and an inaccessible G-stage root. This bypasses the recursive VS PTE
>>> paths and isolates the fault-address problem from the earlier fixes.
>>>
>>> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
>>> ---
>>
>> As we discussed in this patch:
>>
>> [PATCH 06/12] target/riscv: do not set guest_phys_addr_fault outside of get_physical_address()
> 
> I want to confirm it once again here that this patch is still a good fix.

After our discussions in that other patch I sent, yes.  We should go ahead.

Thanks,
Daniel

> 
> Zhiwei
> 
>>
>> This 'else' clause is, in my opinion, bogus. env->guest_phys_fault_addr should be
>> set by the get_physical_address() call that precedes it, and we should not touch it
>> in this 'else' path.  I ended up removing the whole 'else' path in the end.
>>
>> With that change accepted we won't need this path because the problem would be
>> solved.  But I would keep patch 6/6 as an additional testcase.
>>
>>
>> Thanks,
>> Daniel
>>
>>
>>
>>>   target/riscv/tcg/cpu_helper.c | 2 +-
>>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
>>> index 548879ee6a..0755582402 100644
>>> --- a/target/riscv/tcg/cpu_helper.c
>>> +++ b/target/riscv/tcg/cpu_helper.c
>>> @@ -1854,7 +1854,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>>>                    * level exception
>>>                    */
>>>                   first_stage_error = false;
>>> -                if (ret != TRANSLATE_PMP_FAIL) {
>>> +                if (!is_physical_access_fault(ret)) {
>>>                       env->guest_phys_fault_addr = (im_address |
>>>                                                     (address &
>>> (TARGET_PAGE_SIZE - 1))) >> 2;
>>


