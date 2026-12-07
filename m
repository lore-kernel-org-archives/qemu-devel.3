Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC98606A334
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZW4GAIf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AtkVp613
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xah2J-000640-Q1; Mon, 07 Dec 2026 17:18:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xah2H-00063g-V9
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 17:18:17 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xah2F-0004fF-UU
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 17:18:17 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7LDuKI1515660
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 22:18:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 p3ckjue1+/I9E6qk41n7Fam2gSL2IdCleNiRJo1dvVs=; b=EZW4GAIfX0sdyKUZ
 d+LqS/4o9LNad+p3SUsHffMQDXqlGG+rf8E/kJloNHLlKV6al52qqwRSroHRJyoL
 6meec9Q0Dx0GsuD9jfrjUmm2Rc6fQOdSIQDvfyiHDc9Ik0bB0zwjutY8RuFWXOqs
 /mYDyOGeed6jUng3neXEp1rDN2eicN1ZAKDEx8Hw+a67pjEl+jiMPQFpUZpCv/wX
 QAGMH0mOOoL1XiPDk5AKyGAZsLp+DWnXZg4OtULI3EF0K9tbzocm9snZr/zFPwHY
 uUvbs8/vGWEQtbrMsGR6FatJc2cC79lNkGqLNca7UfVaaipbgk20xc2eTjiVmpIm
 faVZGA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm86pv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 22:18:12 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d5f48795so13408823c88.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 14:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796681892; x=1797286692; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=p3ckjue1+/I9E6qk41n7Fam2gSL2IdCleNiRJo1dvVs=;
 b=AtkVp613QBNFwp34S8p0Saj9bgW4VXymaRBnrfcD1TOBbnC7bUww9VU3uBsLNu+b1Y
 w5T5b1ixqqEgLR77+wfqt2tD9v83qrNi1fft7eHsq7hxfDUSMykeD5PlPW23LT7DgIw1
 iBjSNbAoMqj1P0eqy00O8NrYHJx/Q8V8fQmdPA+cuCh9Qb1F5tasofYfPxZEMMZ6mCX5
 M/px6RV7nrDSlVpRMatBX87rNaqexJjfUXeeDtgG02SFuzR/eaHSJ2zSU60liXEiLunF
 4zfBQkyHYIILp1zylhMd/evi6ApqF1TopOxmKsld9PtszePcEGJs1TvLpx94eyRtZ3oj
 G7IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796681892; x=1797286692;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p3ckjue1+/I9E6qk41n7Fam2gSL2IdCleNiRJo1dvVs=;
 b=V+um6kFlTj//ldkDgNcHWnP4iUlR9uV92arYI/bBHFHe7h2LtO+6duHI6LbmOVmJIr
 ASKAxp5uI9v71XdYSsoRZ+RDxYoo9jOPriFXNaPKjRG40dOirsY2pzD8HQAxIipkI1sb
 bDMKyrybHXEffoy9i1pTyXdrLjOpvZF40ivzsY+lRbMovKvhoYJ8i2Z7E5UxTVHHkauu
 ezFIgF6U5eHSGmSNZb0dAPGwEsUw+mYvBzYdalvWttQmJOxcbTEmu18/juoR4ID8COZ9
 aAAo7a/z1HTTGO2t9cI+74bKs5RlQJ0p9Ix1F+1/AtvLOyDHx/EWsonbhFuNSBBxZ+zc
 HFPg==
X-Forwarded-Encrypted: i=1;
 AL+hErHlwtliJycIWQ87JdIzaLP3/SA41jEB+0P0EefP/r+45nJRBrVCtNAcyd+ZAla/StVyiAwBxHbyyrf1@nongnu.org
X-Gm-Message-State: APuU4Z/fC1Z/qU6X5/4/BWcuN+BQbnvhY3GXOCHaU5TDUO03E3/afKHP
 gSI4twS/hOTYVzBVibw8bnX4t5F41lfTPeqBV08kYbYdFWudBcXCkyUH55/+GlhJl3NpUqyiXLh
 euJyDZjvvEBnFpi0f+sd1fuKeiL24GQ1SWQ87xiXz22tj+gdYzVjTPKfMAA==
X-Gm-Gg: AZFdTZdHLOt3niqFVGf41Bk4lpKLk/rJ9peETCyKrH8MMcm03bNnLHysHwfRI41RidR
 IKelbpBekoYlWAF14h+1zKXiR4Y8ErozogTMYUYZQb016un7rReokZzTB+/xJ/llwNWLHhsvlg+
 dkynJlXfQDJloBUgb4LNPOFwABUzuuv52iFgVDatEFiKS0Ham+Na/LzNIKM7HB6VbDlUwGAmskx
 zHv+ljhO7pFQPlRZJbhDU3NKhAqcYBTPJcga2n1kZ3fCQIAErjzu2I9EKTgRtOklZgs13YSS5rU
 NrNsohpbiCBH0TVMGmvSfURLYjEkGkMaE+9iwMz+ENy11qXJWyec3G4nh7ZvcJTtOgMbjonwGrZ
 VHaxmtS/mzzljcQfQ139y84eGdQHLmrgW4XB7R7SfYW/wVDqCt78pFWMRfMnMhzAsxlt62YdCMp
 z1ToatBsFp
X-Received: by 2002:a05:701b:4253:20b0:181:73fc:e53 with SMTP id
 a92af1059eb24-1b5d71254dbmr11802349c88.29.1796681891920; 
 Mon, 07 Dec 2026 14:18:11 -0800 (PST)
X-Received: by 2002:a05:701b:4253:20b0:181:73fc:e53 with SMTP id
 a92af1059eb24-1b5d71254dbmr11802322c88.29.1796681891219; 
 Mon, 07 Dec 2026 14:18:11 -0800 (PST)
Received: from [192.168.68.101] ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm38828346c88.1.2026.12.07.14.18.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 14:18:10 -0800 (PST)
Message-ID: <8e1a3c2a-e604-4ccf-b220-b13419751648@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:18:07 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 34/61] target/riscv/cpu.c: remove cpu->cfg.vlen
To: Alistair Francis <Alistair.Francis@wdc.com>,
 "peter.maydell@linaro.org" <peter.maydell@linaro.org>,
 "alistair23@gmail.com" <alistair23@gmail.com>
Cc: "richard.henderson@linaro.org" <richard.henderson@linaro.org>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
References: <20240209105813.3590056-1-alistair.francis@wdc.com>
 <20240209105813.3590056-35-alistair.francis@wdc.com>
 <CAFEAcA8RFU+1DE80+QfaTUS+AYN9R1SPDEGF2EnkJZ_6hK9FOw@mail.gmail.com>
 <8dab9b449fa17b4fb89015a7f0c39dfe1459b746.camel@wdc.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <8dab9b449fa17b4fb89015a7f0c39dfe1459b746.camel@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b1730a4 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=bDdBU3oEAAAA:8 a=KKAkSRfTAAAA:8 a=JF9118EUAAAA:8
 a=97LVXn32xy8LqZ1M8FwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=DN7SgORnOiO7RqxRx1GC:22 a=cvBusfyB2V15izCimMoJ:22
 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfXzTZR3XoAKZpl
 KpxugIMNiKsN/oG+XjN+UTX+IGDZwaPtVQMsRvvIJRQnXqIVo4UWuK5bZnjNvADwjAk5pTlOZuy
 A+SXb4n/+HAagnCOErQy20pOPEC0DNM=
X-Proofpoint-GUID: vYiT9dN3gzUfvYLZqUqFsweYD-HHFljQ
X-Proofpoint-ORIG-GUID: vYiT9dN3gzUfvYLZqUqFsweYD-HHFljQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfXwMc+Dx/aE0EG
 ZSKBrX83Klt/IzF/JVpv+ZF1+No7CMHtOYxcO45+fTo5zF3RbpR0gkP11UW3QfrBe+qOIXy9SRT
 FT3oQbcl9fppIzc2hIY7HYfntB33O3JVpCH5Md5augTXCeSa1Wmm287MhqhmYzLUdOdV54TIaI1
 MDHMtPSuFjiqtnakq8f6tMU7aOsiqsb2CoxdGAQ58enf+sg6u/ecjFAZ/xrE7VY5yVAotoyyv+g
 1YhJQvzSaEo3NlOOrXGxvTwdNHVp3L1pJLKcgR0+vD58FwIVNW/BgbJZT5E04A1HnVjI/AgX6fv
 lLJHKwKCGW6xEDMjXLFtjatfY7Yqqtq6Gax9YhWoD7eIh0w+yT+xD1fVkKNNzxBC+V2faCjwbQk
 z0iXKbxuviAr/T+xhSs0fYrILEvOJyFpBfXn4zmhMe1SXYSg8s+dyae2CRcZqO4GyJfFbemd5Ad
 OCNPAJVpaPwUR5QENxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070078
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/1/2026 1:47 AM, Alistair Francis wrote:
> On Tue, 2026-11-10 at 12:08 +0000, Peter Maydell wrote:
>> On Fri, 9 Feb 2024 at 11:14, Alistair Francis <alistair23@gmail.com>
>> wrote:
>>>
>>> From: Daniel Henrique Barboza <dbarboza@ventanamicro.com>
>>>
>>> There is no need to keep both 'vlen' and 'vlenb'. All existing code
>>> that requires 'vlen' is retrieving it via 'vlenb << 3'.
>>>
>>> Signed-off-by: Daniel Henrique Barboza <dbarboza@ventanamicro.com>
>>> Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
>>> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
>>> Message-ID: <20240122161107.26737-14-dbarboza@ventanamicro.com>
>>> Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
>>
>> Hi; I was looking at this code while investigating a Coverity
>> issue (CID 1467672) and noticed something a little odd:
> 
> Can you look at this Daniel?

Sorry for the delay (msg was sent to the ventanamicro email that I don't
follow that often anymore).


I'll see what I can do.  Thanks,
Daniel

> 
> Alistair
> 
>>
>>> @@ -1816,22 +1815,21 @@ static void prop_vlen_set(Object *obj,
>>> Visitor *v, const char *name,
>>>           return;
>>>       }
>>
>> This property setter forbids values that aren't a power of 2:
>>      if (!is_power_of_2(value)) {
>>          error_setg(errp, "Vector extension VLEN must be power of 2");
>>          return;
>>      }
>> and that implicitly includes ruling out 0. But...
>>
>>> -    if (value != cpu->cfg.vlen && riscv_cpu_is_vendor(obj)) {
>>> +    if (value != cpu->cfg.vlenb && riscv_cpu_is_vendor(obj)) {
>>>           cpu_set_prop_err(cpu, name, errp);
>>>           error_append_hint(errp, "Current '%s' val: %u\n",
>>> -                          name, cpu->cfg.vlen);
>>> +                          name, cpu->cfg.vlenb << 3);
>>>           return;
>>>       }
>>>
>>>       cpu_option_add_user_setting(name, value);
>>> -    cpu->cfg.vlen = value;
>>>       cpu->cfg.vlenb = value >> 3;
>>
>> ...here we shift the user-provided value right by 3 without checking
>> that it's still non-zero. So the user can pass '2', for example, and
>> get past the validity check and set cfg.vlenb to 0 anyway.
>>
>>> diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-
>>> cpu.c
>>> index b580b83f9a..5618769a00 100644
>>> --- a/target/riscv/tcg/tcg-cpu.c
>>> +++ b/target/riscv/tcg/tcg-cpu.c
>>> @@ -298,7 +298,9 @@ static void
>>> riscv_cpu_validate_misa_mxl(RISCVCPU *cpu, Error **errp)
>>>   static void riscv_cpu_validate_v(CPURISCVState *env,
>>> RISCVCPUConfig *cfg,
>>>                                    Error **errp)
>>>   {
>>> -    if (cfg->vlen > RV_VLEN_MAX || cfg->vlen < 128) {
>>> +    uint32_t vlen = cfg->vlenb << 3;
>>> +
>>> +    if (vlen > RV_VLEN_MAX || vlen < 128) {
>>>           error_setg(errp,
>>>                      "Vector extension implementation only supports
>>> VLEN "
>>>                      "in the range [128, %d]", RV_VLEN_MAX);
>>
>> Here it looks like we will catch the 0 later, but it seems
>> inconsistent
>> to do half the property validity check in the setter function and
>> then half of it later on in realize. Plus the property and its setter
>> are present in the base class, but we only do the realize-time
>> validity
>> checks for TCG.
>>
>> (The Coverity issue is in code that implicitly is relying on
>> cfg->vlenb being non-zero, because it passes it to ctzl() to get
>> a shift count, so vlenb == 0 would be UB. I'm going to mark it
>> a false positive because we do still sanitize vlenb in the
>> TCG realize function.)
>>
>> thanks
>> -- PMM


