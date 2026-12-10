Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AEA606A32D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PHYe5YVx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWo/SE1D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbgtZ-0008L7-TA; Thu, 10 Dec 2026 11:21:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbgtY-0008KH-5m
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:21:24 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbgtW-0001Zq-7I
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:21:23 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BADQQMh3178555
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:21:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 y90+hX+phu13h81cl1/RHlsMftGK4QJTYu6akhO1pZA=; b=PHYe5YVx3AVNULog
 AU4t3vh59fsWRilfQXdxprX+WizQFarbkos3v7slUWReIKO2GXF2Ts7ik6UwYIYV
 cdze+HBUYkdqlmsUo2YGgirJSAIffxxdVXd0jBUVs73Y2tOeEXpiw0A2yrHF3ZqS
 VCq7kcdVmEcwsiJmEYU9sl+jakS4w0Te56xcWDJn1yRohOVQFh/MyATQp72l+vai
 bg0i38Qb7phc3qrgXovsC985+lHiE6NWbfT/T++/IW0cQ83vkRH/Pew+Dka1gGlW
 zin/8uHLqMhSICkWXtJ4OPxLOKEGeG9cBULB5HW5yBI8zl8oPAjfJRioqnEiIXLp
 p628Jg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8j7ej-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:21:20 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d2c7428eb2so9753137.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 08:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796919679; x=1797524479; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=y90+hX+phu13h81cl1/RHlsMftGK4QJTYu6akhO1pZA=;
 b=PWo/SE1D3AT3RlVHNEpv2V3XkHt0IUdkdCH41xMhEciZB7ljt9Qqy/jw9PoYwNeUcl
 ihomoz9uPHrgSjDPHnAQg9NyVuuMx9JT6gX3fLPrbjoEwb6HLxkAvlK1J16/P6FWT2yB
 hKhTvEaxpAgXGaqtHIZJmFHCHvAK1ACViPnkCphXIPR83v1i2e+MmbqzTfhvRBllgzWh
 UiASKmaWm5+A3k5vrHZHX0Oov8yWWGihwBsXDBVLQUPX1LFZpM7QTrTSDrtx0+XvpRZS
 vNS+upKZX7kLiFdPm0Uay2gUstsOvtzJvIxHbSlhV+aO1Vj0fsJznuSxpfKmqU9d/HFj
 KjZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919679; x=1797524479;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y90+hX+phu13h81cl1/RHlsMftGK4QJTYu6akhO1pZA=;
 b=ztFf082NeoLiHrzdWyreGAgY3XM6rVcYX+YACbrUmwd2mfduPWavUslK0DiSyi1zw4
 wovyvBZwHvMRVKm+2PxsydMSzU9BrM5hWFWXPiOh5+fyrSSrvpsKDqjUDVl3eypnozqV
 xaMxxzCBSEgbCt4LeHxe9nNVNvnc1FSbkWRHHKvqIG5CnmDh8+BNLIo3R+1Y8vT8bjE0
 IcwvBLXJn/liinyXkjnkRWE1rT5RW3PzOtgSEdy89hAYCsMe9RD0c4kdgI3ZDKhWDCGI
 IXnH+ZpuxaC35NtVUf0me4npLzJwkPkgaBc5St/9rz4PwmpmE7tO9lPoNPfSYNVnWMvb
 ZEdA==
X-Forwarded-Encrypted: i=1;
 AL+hErH5xRstAtCCllmQRlKQAVfJQH/SQXKCDdeOqM6MpwJsw14qp3oXu4F6epARHeKMWJtUEqgV7YQ1EG6z@nongnu.org
X-Gm-Message-State: AB4q+uHSH/fv51M6QhIy2C9RFBW3L+26jWtrp4fQUa6EKMQ2O0XpIp+/
 th4b9CFrX1OJ/LzWORURgdnUwvQ4/Q3fMreGDzNuaxGF+QKYylgqFFUYnzhRdY3hSyTzzSkZALv
 MEdW7moJlCf050ZTrK9wEXCCCLDiUTEiALR1/ydcLkv3lzNcCfgsX6WeCIA==
X-Gm-Gg: AZFdTZev3w7xql1SeiWieQ1VWXWRv+lTtKfnc++RtYJ1xFSqNEr0loLl6Q9T/Kvxw+k
 mPoBOXWDKz3Bc/uHyVy/2o6Y6+FDPTH+NPez3V1r/FE4T8XYzXG+y5zn1XpUzG2Lj9u2+MNxoNo
 85nwn1vX/IHAQ7MczfyxvRNv5nzlQWsu1QUaBftZuUyEUMeByQuBuwy/D2twgg70TLn+iOv26+v
 A9r9cZIgnQzAGOK+SdKT2XgBC/hP9ZxPdO19VnQmwCIOh1j1A9wcOvvCxzNuVd14ZDL9EP5/w/Y
 IuWFe5j6bDlm+giCIqY+KXxMlLoV/n9lIBx4V0OsGFfTlyOupHPhp/QBIBHV+prWDt4CYhNUz3X
 JU/IeQzayFWHKntGF/8e8hlJfBuw7vTY26cMNHfJ2DDRHkeg61yEqWYklKmLjUjhDonhwxtY1UR
 gPLYfOdGady1D0wX36cA==
X-Received: by 2002:a05:6102:4429:b0:7d2:754c:23e7 with SMTP id
 ada2fe7eead31-7db4904fa6bmr4000845137.35.1796919679396; 
 Thu, 10 Dec 2026 08:21:19 -0800 (PST)
X-Received: by 2002:a05:6102:4429:b0:7d2:754c:23e7 with SMTP id
 ada2fe7eead31-7db4904fa6bmr4000735137.35.1796919678619; 
 Thu, 10 Dec 2026 08:21:18 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a02567esm70006825e9.9.2026.12.10.08.21.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 08:21:17 -0800 (PST)
Message-ID: <7d907d82-3e6c-4b66-8cf1-dfb163207132@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:21:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Alistair <alistair@alistair23.me>,
 Gary Zancanelli <gzancane@qti.qualcomm.com>, qemu-devel@nongnu.org
Cc: "Fea.Wang" <fea.wang@sifive.com>, qemu-riscv@nongnu.org,
 Gary Zancanelli <quic_gzancane@quicinc.com>, Jay Chang
 <jay.chang@sifive.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Frank Chang <frank.chang@sifive.com>, Jim Shu <jim.shu@sifive.com>,
 brian.cain@oss.qualcomm.com, Mark Burton <mburton@qti.qualcomm.com>,
 Max Chou <max.chou@sifive.com>
References: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
 <ae751facd905203b610202ed5d094126f2a52ec2.camel@alistair23.me>
 <2e5f3134-e55a-4f9a-a046-b2cfc5cf39fb@oss.qualcomm.com>
 <2c3dc872-6926-49c8-b9ee-92d412ef1b07@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <2c3dc872-6926-49c8-b9ee-92d412ef1b07@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ad180 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pFyQfRViAAAA:8 a=COk6AnOGAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8
 a=6A_38apj2m1bhSMS5woA:9 a=PRpDppDLrCsA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22 a=oJz5jJLG1JtSoe7EL652:22
 a=TjNXssC_j7lpFel5tvFf:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-GUID: uFKVz3cCogsFbH_GQ6He8WpCJaMSwcTQ
X-Proofpoint-ORIG-GUID: uFKVz3cCogsFbH_GQ6He8WpCJaMSwcTQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX15ZBW3WbZ+Et
 Zbp6Y+Lx3Tx0ekdLDB+OjIbUxSPMdZ0UtxV/SM8xziHsQDhAHUHWPGqeaCrShe9MVbrGLl+OTnq
 5SV8FoEBhT159oEcokFl1AMA81qfnSbTTIeIOwy2OY5vtFYWOzh76SQ3NgWbxHRmfk8goItJvtB
 VxzrhyVRC+AMJvJ3R/bpRm1vjrLr0+oC/inoGoBKtL435JntIwU1jaNeqGDyEXMefouAYzTWYeB
 GjIuZVjWMLMBCmpNgGgD9woPa/ei8IrezaU5sGlJdmMMyPDfQEZ1Ot3cjDrAyXrHn/0Q2Lx1TFr
 cEofzytJzM1zwM0OiWao/fdPcs6ISIaM8emz8dlMF0dTadYFHcS9q/OIjwhXemXRupedId1Xr4h
 qUbwpcTTSlpGKtv7vbcTRojye0pVDLKoAAirg5i2dXkax0r1ifoB50PxiKJjt/vmpEhE8yxwDJx
 HLe4fsePxmB2m15BFpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX4EivqO2ER05+
 cbj9CJnC1odgp5UaAidOVbAsVDnaGC+TpLTVB6UAwf4/hqhUrTjQ7DSBo50RIKvN/yh5vBjT9fC
 FkfzvZDP4G1gCIowGAfSTBbTi1tS8wA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

On 10/12/26 17:10, Pierrick Bouvier wrote:
> On 12/10/26 1:08 AM, Philippe Mathieu-Daudé wrote:
>> On 10/12/26 04:42, Alistair wrote:
>>> On Wed, 2026-12-02 at 21:33 +0000, Pierrick Bouvier wrote:
>>>> From: Gary Zancanelli <quic_gzancane@quicinc.com>
>>>>
>>>> See https://www.sifive.com/cores/automotive-s7-ad for more details.
>>
>> "Double, Single, and Half-precision floating point" is detailed,
>> shouldn't misa_ext have RVF / RVD bits enabled? Or is FP optional?
>>
> 
> The list of extensions comes from SiFive QEMU fork we have access to - I 
> guess they know what this cpu supports.

Great, it will be easy to confirm then.

The rationale for my comments is I expect (and hope) more patches to be
contributed and want this to be well done / welcomed. I don't think I'm
raising the bar too high.

> 
>>>>
>>>> We are using this cpu internally at Qualcomm. After a conversation
>>>> with
>>>> SiFive folks, we publish this in case it might interest upstream.
>>
>> Hmm. This description doesn't add valuable info in git history.
>> Besides, RISC-V 'profile' has another meaning. Read nicer as:
>>
>> ---
>> target/riscv: Add SiFive S7-AD CPU model
>>
>> Add the 'sifive-s7-ad' vendor CPU: RV64IMAC with S and U modes
>> (privileged spec 1.12), Zba, Zbb, Zkt, Zihintpause, Sscofpmf, 8 PMP
>> regions and no paged virtual memory (satp Bare mode only).
>>
>> See https://www.sifive.com/cores/automotive-s7-ad for more details.
>> ---
>>
>>     ¯\_(ツ)_/¯
>>
>>>>
>>>> Acked-by: Alistair Francis <alistair.francis@wdc.com>
>>>> Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
>>>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>
>> Having a SiFive Acked-by could settle the floating point question,
>> but my 2 cents.
>>
>>>
>>> Thanks!
>>>
>>> Applied to riscv-to-apply.next
>>>
>>> Alistair
>>>
>>>> ---
>>>>    target/riscv/cpu-qom.h |  1 +
>>>>    target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>>>>    2 files changed, 25 insertions(+)
>>>>
>>>> diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
>>>> index 61234842e3c..0aa38544094 100644
>>>> --- a/target/riscv/cpu-qom.h
>>>> +++ b/target/riscv/cpu-qom.h
>>>> @@ -49,6 +49,7 @@
>>>>    #define TYPE_RISCV_CPU_SIFIVE_E31       RISCV_CPU_TYPE_NAME("sifive-
>>>> e31")
>>>>    #define TYPE_RISCV_CPU_SIFIVE_E34       RISCV_CPU_TYPE_NAME("sifive-
>>>> e34")
>>>>    #define TYPE_RISCV_CPU_SIFIVE_E51       RISCV_CPU_TYPE_NAME("sifive-
>>>> e51")
>>>> +#define TYPE_RISCV_CPU_SIFIVE_S7_AD     RISCV_CPU_TYPE_NAME("sifive-
>>>> s7-ad")
>>>>    #define TYPE_RISCV_CPU_SIFIVE_U         RISCV_CPU_TYPE_NAME("sifive-
>>>> u")
>>>>    #define TYPE_RISCV_CPU_SIFIVE_U34       RISCV_CPU_TYPE_NAME("sifive-
>>>> u34")
>>>>    #define TYPE_RISCV_CPU_SIFIVE_U54       RISCV_CPU_TYPE_NAME("sifive-
>>>> u54")
>>>> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
>>>> index 15c27f4ce46..87b15692326 100644
>>>> --- a/target/riscv/cpu.c
>>>> +++ b/target/riscv/cpu.c
>>>> @@ -3608,6 +3608,30 @@ static const TypeInfo riscv_cpu_type_infos[] =
>>>> {
>>>>            .misa_mxl_max = MXL_RV64
>>>>        ),
>>>> +    DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_S7_AD,
>>>> TYPE_RISCV_VENDOR_CPU,
>>>> +        .misa_mxl_max = MXL_RV64,
>>>> +        .misa_ext = RVI | RVM | RVA | RVC | RVS | RVU,
>>>> +        .priv_spec = PRIV_VERSION_1_12_0,
>>>> +
>>>> +        .cfg.mmu = true,
>>>> +        .cfg.ext_zifencei = true,
>>>> +        .cfg.ext_zicsr = true,
>>>> +        .cfg.pmp = true,
>>>> +        .cfg.pmp_regions = 8,
>>>> +        .cfg.ext_zihintpause = true,
>>>> +        .cfg.ext_zba = true,
>>>> +        .cfg.ext_zbb = true,
>>>> +        .cfg.ext_zkt = true,
>>>> +        .cfg.ext_sscofpmf = true,
>>>> +        .cfg.ext_svadu = false,
>>>> +        .cfg.pmu_mask = MAKE_64BIT_MASK(3, 29),
>>>> +        .cfg.max_satp_mode = VM_1_10_MBARE,
>>>> +
>>>> +        .cfg.mvendorid = 0x489,
>>>> +        .cfg.marchid = UINT64_C(0x8000000000000d07),
>>>> +        .cfg.mimpid = UINT64_C(0x0a231123),
>>>> +    ),
>>>> +
>>>>        DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_U54,
>>>> TYPE_RISCV_CPU_SIFIVE_U,
>>>>            .misa_mxl_max = MXL_RV64,
>>>>        ),
>>>
>>
> 
> 


