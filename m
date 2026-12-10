Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAD5606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gh2BUssc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BIDfuSdk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbgiv-0005zA-Su; Thu, 10 Dec 2026 11:10:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbgit-0005yd-Gw
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:10:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbgir-0005Va-Gh
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 11:10:23 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAD8sbM3901037
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:10:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DGccPc25dPeVmHrlO7IA0XI+LnKa3VOCUiVOyHwWcEs=; b=gh2BUsscu3qe1dvo
 tbTbaAqNs94qd8MtyLUJc0lxgft9bgZwG0lDXWokEXrTrVNBMUZQRogSchs7j3U6
 yl5llkWNRZFU4/MuWwULiGqsbTFBulbXS+aBsyLpREcrTg/e0NNNzMbZxpU/c1UC
 VwK4oMi4fQKlyC82ZTSc0TUJtKHbdyYThkhrHSJn+lmOZ5UOlRA66PE/t1IkR3vh
 xEQrzRqgrwnuIl5Ibh8/9jYZaVGLRP5fU16cdz88oDsBsXbZfNGYuLamjdsXAD1h
 Q5jOf2h1Pq9pUvgzoWY527I2kmfF06RY/HxLOUxWsyjHzXyu/0DPq//uls1zHDDO
 IsxgHA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjj52r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:10:19 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e0a705db8dso1989968b3a.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 08:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796919018; x=1797523818; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DGccPc25dPeVmHrlO7IA0XI+LnKa3VOCUiVOyHwWcEs=;
 b=BIDfuSdkTO4wunKQA/M3MOQLr+qpk9Pz32Y6E9flUO6tPBf58l79RruU+5D/5WmiWK
 kCEFzcwnPAF00nwnBXWsoFIav94kvfunmubDo0noXGCjg0Sz9i9/PUCQHKdQXRZABPmu
 qJSEdhqsyZn6NaOzM464pCyes+vyOr8FCzohdNFaOgGGvFI630hYD+TvEYXPtpq9XN5X
 WY8GjDXHyfvbimBEE79zyysdpX6cKFJ3xOCr11JoITPMaBOBm4etdTEDg6qmt86qFNzy
 Z4Bk1XKqDrw4BAkTQTSfasMBkPPmHiFdof0hyAoaH3Ip8p0sAbiEl9+8Cw+N1im0fwzK
 82pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919018; x=1797523818;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DGccPc25dPeVmHrlO7IA0XI+LnKa3VOCUiVOyHwWcEs=;
 b=VivWKpu61VTu/nkKymYhlHWM2GsEN4AjVp1IZLMQXTL/aL5OGplOD9hL1HU6Jq9PHw
 2SOWqGmgM6TxLE4bXlfyXqBt8m4ulQ0veBvKAXl/KeTfze9110aril311+1IdPTVeYgF
 KuB3iN7LW2FDqrxuG/WE7GtLRNkzs392oEsokQ5yT227UhXmFEPuPyXthreDEQvJpBeM
 ehr3OPdp7CDijnuWn+rURt2R/tQj8Qz1MvX0At1DAl6KtNDvg41PP9SEL/mci28RBSGv
 whZ41fCFYHUSWy8gQhIbklKDWS1NXRdstzl2gZfef3HAW0mnbUu9I3gcCQ5z52WIR4VP
 50Ig==
X-Forwarded-Encrypted: i=1;
 AL+hErEvIEvWDiQRGYNOaXpC1L8ximrBA0zbRzLiRFb+ii1qzPwbUZNVRLu1IvdR1uVE/VetwQvk1F6uB3Tq@nongnu.org
X-Gm-Message-State: AB4q+uEniAFsEP21XP+XLtsZ4AtjhPmIjm+2V95S8haq4PRCbyROaJLU
 lgystxlKpq5Sme8D9r/7YLTAOZ3pIuoRJo36dj8QGVbn/fu4MU3gN6kuzTnKFqjfF6iqGkNBf9p
 aLv7iTOvGSffozPFE9REaAufhBcVoMBsiQwjrwcGQH2SOeYxo7PlNooZLiA==
X-Gm-Gg: AZFdTZfUU00ASTRXGMFpsS7/InruVZvklaSyPcrG5pTmTaPipOxCA79PwgEQ5SX8s19
 AP4FxI6QNswTPkhyjmTsQZvR+N5DvKqNzjGBq2IH+AbL4i5jplTlGNZcjqYFoj/aD4wYftjgtDX
 3UoD/pHy5BeBnAN/9Bzz6QudW4H0oxzP9sryyvSJmyt/gND3zZPZkRE+16B1qhtKBpNtgIaflB6
 OnvAOd/Yxahd2xyu4WgKnfQG2OAlyrf53yJfJWzVwDotQq04PsJmczTsWKPdOBFpihw3T6Q64eT
 P1VeF/FrmHpbnhEb8rE1f07pJsbcMvidfVU9mNjN04Q2qqKcaybNrQx7xYDxOlFPuzhekDpkDVP
 oUqWRcXuatpC5P22Yg33vDdWdMae92DSfmyhw8C8bXUVVN3Nlsh+WVK5eEfjeZ3z0oidjVbXz8/
 yDmMluk3z0AOpq06yhWuooGR6Qyi1/VQ==
X-Received: by 2002:a05:6a00:f8e:b0:8e0:9bf5:186b with SMTP id
 d2e1a72fcca58-8e7c903ec6bmr35971b3a.56.1796919018275; 
 Thu, 10 Dec 2026 08:10:18 -0800 (PST)
X-Received: by 2002:a05:6a00:f8e:b0:8e0:9bf5:186b with SMTP id
 d2e1a72fcca58-8e7c903ec6bmr35935b3a.56.1796919017766; 
 Thu, 10 Dec 2026 08:10:17 -0800 (PST)
Received: from [192.168.1.169] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fc27ed65sm4192608b3a.37.2026.12.10.08.10.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 08:10:17 -0800 (PST)
Message-ID: <2c3dc872-6926-49c8-b9ee-92d412ef1b07@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:10:16 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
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
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <2e5f3134-e55a-4f9a-a046-b2cfc5cf39fb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Wrw5_Mud3efx7X-Ip8SShUmz4JV6f0TU
X-Proofpoint-ORIG-GUID: Wrw5_Mud3efx7X-Ip8SShUmz4JV6f0TU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX7uSqpBneFAvj
 t0BzqLOQ7R9O26lvUKQa41xUnm7HiUAUuYICC81QbMmLuOscFwEDDoi4VQOgzxBzN5TZN8qrCSC
 v5WQDkYEAorHd0WNE+Gei3jkb8JrcUs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX1KrVRxxYZdQo
 NvXLRtGGly8dfaM6Y1eJnu15WHkYvHmG6K79v+HT26P0A9swKHWkx8+f0e3X3yTXTkY2GlqDqG/
 ccaTC0/8XqbLapqlyagACHuUpRsTDCLo49K0m8yhABB4uFuPFOgAt4Be19eArc5u5vsnlNFpk1J
 X7ECHMGpo9ri7JYtQOizySkpFSkl5MnbWiAnInkz3crjx7AvbPRbjNwX7r2z/07J/Sg9z0y02Tr
 uK7rDFk2i2KeV/ucbbR5GaWO3RyzY1UVCsIyBy0/o4yb7meGRr29RTS5YvgUhes6BR0DXP2VWrm
 XO2VZHtZrb2DIiRVKrjP1m+R4Gr8xGHNDx55zewSxdF6UzWHTRFOfOk9mQ2ChVaDUPyv7Y7OfjC
 skhOuc/9uT8ZhlKQp0K2rxJaq9141KP0OUXD+AZQFd4p3OnKoa7ZdWb4jSonnPmtPZX8z5NSC2M
 h/W2CPoJse+HNLeyi9g==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1aceeb cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pFyQfRViAAAA:8 a=COk6AnOGAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8
 a=kA4xDbzz-OdGgvS8YSwA:9 a=PRpDppDLrCsA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=oJz5jJLG1JtSoe7EL652:22
 a=TjNXssC_j7lpFel5tvFf:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100064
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 1:08 AM, Philippe Mathieu-Daudé wrote:
> On 10/12/26 04:42, Alistair wrote:
>> On Wed, 2026-12-02 at 21:33 +0000, Pierrick Bouvier wrote:
>>> From: Gary Zancanelli <quic_gzancane@quicinc.com>
>>>
>>> See https://www.sifive.com/cores/automotive-s7-ad for more details.
> 
> "Double, Single, and Half-precision floating point" is detailed,
> shouldn't misa_ext have RVF / RVD bits enabled? Or is FP optional?
>

The list of extensions comes from SiFive QEMU fork we have access to - I 
guess they know what this cpu supports.

>>>
>>> We are using this cpu internally at Qualcomm. After a conversation
>>> with
>>> SiFive folks, we publish this in case it might interest upstream.
> 
> Hmm. This description doesn't add valuable info in git history.
> Besides, RISC-V 'profile' has another meaning. Read nicer as:
> 
> ---
> target/riscv: Add SiFive S7-AD CPU model
> 
> Add the 'sifive-s7-ad' vendor CPU: RV64IMAC with S and U modes
> (privileged spec 1.12), Zba, Zbb, Zkt, Zihintpause, Sscofpmf, 8 PMP
> regions and no paged virtual memory (satp Bare mode only).
> 
> See https://www.sifive.com/cores/automotive-s7-ad for more details.
> ---
> 
>     ¯\_(ツ)_/¯
> 
>>>
>>> Acked-by: Alistair Francis <alistair.francis@wdc.com>
>>> Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
>>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> 
> Having a SiFive Acked-by could settle the floating point question,
> but my 2 cents.
> 
>>
>> Thanks!
>>
>> Applied to riscv-to-apply.next
>>
>> Alistair
>>
>>> ---
>>>    target/riscv/cpu-qom.h |  1 +
>>>    target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>>>    2 files changed, 25 insertions(+)
>>>
>>> diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
>>> index 61234842e3c..0aa38544094 100644
>>> --- a/target/riscv/cpu-qom.h
>>> +++ b/target/riscv/cpu-qom.h
>>> @@ -49,6 +49,7 @@
>>>    #define TYPE_RISCV_CPU_SIFIVE_E31       RISCV_CPU_TYPE_NAME("sifive-
>>> e31")
>>>    #define TYPE_RISCV_CPU_SIFIVE_E34       RISCV_CPU_TYPE_NAME("sifive-
>>> e34")
>>>    #define TYPE_RISCV_CPU_SIFIVE_E51       RISCV_CPU_TYPE_NAME("sifive-
>>> e51")
>>> +#define TYPE_RISCV_CPU_SIFIVE_S7_AD     RISCV_CPU_TYPE_NAME("sifive-
>>> s7-ad")
>>>    #define TYPE_RISCV_CPU_SIFIVE_U         RISCV_CPU_TYPE_NAME("sifive-
>>> u")
>>>    #define TYPE_RISCV_CPU_SIFIVE_U34       RISCV_CPU_TYPE_NAME("sifive-
>>> u34")
>>>    #define TYPE_RISCV_CPU_SIFIVE_U54       RISCV_CPU_TYPE_NAME("sifive-
>>> u54")
>>> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
>>> index 15c27f4ce46..87b15692326 100644
>>> --- a/target/riscv/cpu.c
>>> +++ b/target/riscv/cpu.c
>>> @@ -3608,6 +3608,30 @@ static const TypeInfo riscv_cpu_type_infos[] =
>>> {
>>>            .misa_mxl_max = MXL_RV64
>>>        ),
>>>    
>>> +    DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_S7_AD,
>>> TYPE_RISCV_VENDOR_CPU,
>>> +        .misa_mxl_max = MXL_RV64,
>>> +        .misa_ext = RVI | RVM | RVA | RVC | RVS | RVU,
>>> +        .priv_spec = PRIV_VERSION_1_12_0,
>>> +
>>> +        .cfg.mmu = true,
>>> +        .cfg.ext_zifencei = true,
>>> +        .cfg.ext_zicsr = true,
>>> +        .cfg.pmp = true,
>>> +        .cfg.pmp_regions = 8,
>>> +        .cfg.ext_zihintpause = true,
>>> +        .cfg.ext_zba = true,
>>> +        .cfg.ext_zbb = true,
>>> +        .cfg.ext_zkt = true,
>>> +        .cfg.ext_sscofpmf = true,
>>> +        .cfg.ext_svadu = false,
>>> +        .cfg.pmu_mask = MAKE_64BIT_MASK(3, 29),
>>> +        .cfg.max_satp_mode = VM_1_10_MBARE,
>>> +
>>> +        .cfg.mvendorid = 0x489,
>>> +        .cfg.marchid = UINT64_C(0x8000000000000d07),
>>> +        .cfg.mimpid = UINT64_C(0x0a231123),
>>> +    ),
>>> +
>>>        DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_U54,
>>> TYPE_RISCV_CPU_SIFIVE_U,
>>>            .misa_mxl_max = MXL_RV64,
>>>        ),
>>
> 


