Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C47D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTDPZeA6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IpX9DjUa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xda7C-0005Cf-Mx; Tue, 15 Dec 2026 16:31:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xda78-0005An-Lt
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:31:14 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xda76-00053e-IZ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:31:14 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLHEfX1584033
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FisF1SKqD/g+UqfH1vmL4Cgx96/oVeBy6ndP1BMPBRg=; b=iTDPZeA6HiVb5XRh
 pSJTH/pYuVQ7nJxuAS7kVhhybOtzsnKLq6+S/9Gn7CibWkXDD7qI/hsGTN6Ttywg
 sADn9czbEep+Oa/QIURG12k+Hbrbh/LWX1YPRkOFp02HwuPHotl52GvZBFNBWo4y
 RwO2VxlTePKcO1UvpOXzVTu07g4/hZgpnmgCQsvR5yaAtYNWdYBPLjKmiC9dQeOv
 69J/vfIsTaeBN0dl8WwyTVUKf+S5gHanyTVR/GHODE12Sj9Fv1NYDVrXzjrXds0J
 M4dMnWGuMymvqRVAQgm61S9EsdxnGN8uisMxsCHe6fblg9qR3/khLL7qMHkzGL09
 QAewdA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bguhr9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:30:44 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e0558afebeso1435077b3a.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797370244; x=1797975044; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FisF1SKqD/g+UqfH1vmL4Cgx96/oVeBy6ndP1BMPBRg=;
 b=IpX9DjUaOq4NGb/HIxYRSOWPWiPJX/jvcaNdvIbgoYk9GGtL4hjawDH+a77uSNxU0G
 vK8zNTNzEHM7jh7HLBvoU1briPQVSJyBwJliEyrVlCp7+reTMBo5MrrpDjIX4Qi8tggE
 AkSr7mUjrR72GD7nVppv0D7c/10k4gWhbq5SZ5mzV/Yl9/OSkWV2D1A3AeBRK4we++tL
 mqCDG88xC5FRYhmEEpyMl8HM1mzzJOkiqiac7TmilBfy5yUKqreHTWImfSTHPWoKIk3B
 C6/5FnYfy0CN+5GWy92ewDFtzWBoFurslpxe7+tYboy+fAu+XMzJ6zp1TKKZugT9Auxk
 TfaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797370244; x=1797975044;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FisF1SKqD/g+UqfH1vmL4Cgx96/oVeBy6ndP1BMPBRg=;
 b=sbqRE6zsBO7EI/GO0QDoHwrU9NRAFSks2v0ckdS2itwK76GfQU6gYu9+YmnE1ZlYb6
 bu4MJ+OE1eWKnyL6kLkHczBG2W3/Uon1EfPdwW//nYrksrglSV0wvYwjO5VbB2oILSgN
 VnBNqtGRPDcM03aB5ktjlA+AYhKtYgahAeg2m0uZggddQjv4y6mQzqcpcqUtuub0mDpH
 xCxYart5/SyLRU+oGFJVNBh3mHNPvrHD3uzm/Dhar7/iWnfwtldd8VsR8nqX+eXjKs9y
 4Miq9/R093hhSCVKRxvnUt+nhLGAKQGkwL092FDy2XyrZl8DZfWtmyidPD1fWRYzyPkq
 eizA==
X-Forwarded-Encrypted: i=1;
 AL+hErGKmDexhYsuWfmpxV2/QErAtMqB0s2gdjiGDy09VsX95LX1xTnRmq3vh8y+DzsU5A5Ge08O4i+/WHZL@nongnu.org
X-Gm-Message-State: AB4q+uFnwk4CB/ToXLsjx5OIT03VspTnGdhhUbUSDlkJyd/G4pp1SdWC
 jjvOQnw7Lxg1vFQKaDfPEQpd86TvMVdydC8HFHRvTHRDRwNHW4KwX2wbjJNEC5tODcRV82bOvVn
 GgK2AvoKfSRR6Lullp35UJSgU0FrnObST+x3xJOJqnZOGDMRkrfgRfY9lxg==
X-Gm-Gg: AZFdTZfGiMj8VTrzA7AkhP5R5L54p8H6g+0lvAJGLkvy/WbW+FMrYCkBhs7CKxcSJVU
 6ZZpCMXiJn4ndcFpyOEuVCK1+ubHQ9DPb8lduuzLZgmagLf5Ib7Tbl1kl333W7dsVpUuMcfBZ4a
 VT/dQZ5IVgk+Z4pvzN96a9e6/GuN/5Hyl4HUGLjvsSiV8A6Lt3FKPS1b+tda59dVt0NayPEG4GE
 hpw2kF2inb8VtgIDVKUstlA7YGQdt3t4p15IZvZs4Ve8PWSzysxY/lyYU3i9yxCugICV02PemJk
 PWTAebe9aHkCUWcHbRdfBqDjeh8YSMBFSjMR4/4sf2P17EzMPqGERFca5v35vGg8KcW8+649aKg
 3bIXQOYeuwWM1suvYl9nHyn6mJDartjBmGTm1PeLhsgoCJ4KNMGbxyAF3zUqJA6vunzPTRjdrpo
 Z3UVYIbDaTb778XgkjxXZj+Qhe+Jl26zgc6HwW91RSrIQ=
X-Received: by 2002:a05:6a00:4289:b0:8e1:9dec:a1ce with SMTP id
 d2e1a72fcca58-8f0a3707113mr103818b3a.54.1797370243662; 
 Tue, 15 Dec 2026 13:30:43 -0800 (PST)
X-Received: by 2002:a05:6a00:4289:b0:8e1:9dec:a1ce with SMTP id
 d2e1a72fcca58-8f0a3707113mr103785b3a.54.1797370243113; 
 Tue, 15 Dec 2026 13:30:43 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a6a27acsm3204385b3a.54.2026.12.15.13.30.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 13:30:42 -0800 (PST)
Message-ID: <212fefcd-9a4c-4add-a99b-540ad17d7395@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:30:41 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
To: Alistair <alistair@alistair23.me>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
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
 <95a911013583689211a8d461b988b8131ef371e6.camel@alistair23.me>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <95a911013583689211a8d461b988b8131ef371e6.camel@alistair23.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ERLirnjY3HelhQlCCfKjyUTkWkU8uMjf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX2Ta4nuHvnQJQ
 DDN6BQGfExKQCTBWPCgtQzBPvSHRqu51PetkQg+b4VaITy8Zbg6lcx2q5ctxfAFgPBWnRJflq9S
 O/HvE6ds+qLs2HZEfl/ayp+Qh9E68oI=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21b184 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pFyQfRViAAAA:8 a=COk6AnOGAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8
 a=6A_38apj2m1bhSMS5woA:9 a=PRpDppDLrCsA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=oJz5jJLG1JtSoe7EL652:22
 a=TjNXssC_j7lpFel5tvFf:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX80TWyC1TB1z/
 b5pYq7mWr3jCA1TxXaTiRhbrcDdBTNHd1eA0Prvva40b5Rz9K+hvKcl7S2NCj6R2QZ6ME0HLrR/
 AQT7zGmHt7qIFuYNvEohIBiob6Ak4WE0hm7xXfmHTOHCtWRt/lIhg9L0vX7FG1g52SfQn/lWVT+
 uHVV5YbALTNyJvb9jiEsh9949O5xYOQfLenguszpotCXMG69tSdmh9EFrVqkV77iO27jgUcAw5f
 04FKYHkszG8PluCQdTatQg8cVWI+hyFUfUI/qupxNL+dHQLESrlTMS+TvZR7QjQy0GrP1qRvrpq
 6XthWhc1IoE2fbbFQGPtfh0JGJaJEP6D7WjjQvJ05FCTGDd5mFXwj+TIrlDp5/16g9PWbrtZCxU
 SbHE3i5haTKMGRd4NpsA4FdwxIFxb8quAhFpIX3f0H715Yd+6qaSO58XmSMRfaF+iZ3ZfpwOqqo
 W91iqI3XEnYtsqSaeUQ==
X-Proofpoint-ORIG-GUID: ERLirnjY3HelhQlCCfKjyUTkWkU8uMjf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150085
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/2026 8:06 PM, Alistair wrote:
> On Thu, 2026-12-10 at 09:08 +0100, Philippe Mathieu-Daudé wrote:
>> On 10/12/26 04:42, Alistair wrote:
>>> On Wed, 2026-12-02 at 21:33 +0000, Pierrick Bouvier wrote:
>>>> From: Gary Zancanelli <quic_gzancane@quicinc.com>
>>>>
>>>> See https://www.sifive.com/cores/automotive-s7-ad for more
>>>> details.
>>
>> "Double, Single, and Half-precision floating point" is detailed,
>> shouldn't misa_ext have RVF / RVD bits enabled? Or is FP optional?
>>
>>>>
>>>> We are using this cpu internally at Qualcomm. After a
>>>> conversation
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
>> See https://www.sifive.com/cores/automotive-s7-ad for more details.
>> ---
>>
>>    ¯\_(ツ)_/¯
> 
> Good point, that is cleaner, I have updated the commit message to
> reflect this
>

Thank you Alistair 🙏.

> Alistair
> 
>>
>>>>
>>>> Acked-by: Alistair Francis <alistair.francis@wdc.com>
>>>> Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
>>>> Signed-off-by: Pierrick Bouvier
>>>> <pierrick.bouvier@oss.qualcomm.com>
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
>>>>   target/riscv/cpu-qom.h |  1 +
>>>>   target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>>>>   2 files changed, 25 insertions(+)
>>>>
>>>> diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
>>>> index 61234842e3c..0aa38544094 100644
>>>> --- a/target/riscv/cpu-qom.h
>>>> +++ b/target/riscv/cpu-qom.h
>>>> @@ -49,6 +49,7 @@
>>>>   #define TYPE_RISCV_CPU_SIFIVE_E31      
>>>> RISCV_CPU_TYPE_NAME("sifive-
>>>> e31")
>>>>   #define TYPE_RISCV_CPU_SIFIVE_E34      
>>>> RISCV_CPU_TYPE_NAME("sifive-
>>>> e34")
>>>>   #define TYPE_RISCV_CPU_SIFIVE_E51      
>>>> RISCV_CPU_TYPE_NAME("sifive-
>>>> e51")
>>>> +#define TYPE_RISCV_CPU_SIFIVE_S7_AD    
>>>> RISCV_CPU_TYPE_NAME("sifive-
>>>> s7-ad")
>>>>   #define TYPE_RISCV_CPU_SIFIVE_U        
>>>> RISCV_CPU_TYPE_NAME("sifive-
>>>> u")
>>>>   #define TYPE_RISCV_CPU_SIFIVE_U34      
>>>> RISCV_CPU_TYPE_NAME("sifive-
>>>> u34")
>>>>   #define TYPE_RISCV_CPU_SIFIVE_U54      
>>>> RISCV_CPU_TYPE_NAME("sifive-
>>>> u54")
>>>> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
>>>> index 15c27f4ce46..87b15692326 100644
>>>> --- a/target/riscv/cpu.c
>>>> +++ b/target/riscv/cpu.c
>>>> @@ -3608,6 +3608,30 @@ static const TypeInfo
>>>> riscv_cpu_type_infos[] =
>>>> {
>>>>           .misa_mxl_max = MXL_RV64
>>>>       ),
>>>>   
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
>>>>       DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_U54,
>>>> TYPE_RISCV_CPU_SIFIVE_U,
>>>>           .misa_mxl_max = MXL_RV64,
>>>>       ),
>>>


