Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927C8606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OoGYE3lB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Axy4fVf2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrw4-0005rK-8B; Wed, 02 Dec 2026 16:32:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrve-0005kF-G4
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:31:57 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrvb-0003e7-6F
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:31:52 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LHxBu3508549
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:31:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EuWIOfAJrF0Rr64zKR+0BcE2fTy09Xw5ioPemU50XM4=; b=OoGYE3lBlLXHXpzy
 91gVpoBPwuaqeV2gt7R2UWqOSP+kUCGHo8U/cFknOK3ozivNDuEPhvqW9WMOk7OL
 CnCk/iGYnVIEEGxT3pdVPdfO0Jy7wFHZ045KCwEOTv6Zn2xWkCZBmEygp5LcD+/O
 2Wo5zW9ed7xUuPzvX9b1STTJbxrjZJmfCLgcRWCa4e/GeP76FdmTb5CUFeQg/aNO
 7aR4OU/+MyRr4EfXPWE4Z0eCW/ZsXijaRv/4F++aSOL53BUSfmaK2XuFREZMKD+w
 oCcpK2TCgkKrc0df/WjBVlpWiWgARm4Yj7FR37lWErhpJKyZRwr6ec0owrC6+Yew
 TVdHww==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56jd66-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:31:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386a65fca25so13467610eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796247106; x=1796851906; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EuWIOfAJrF0Rr64zKR+0BcE2fTy09Xw5ioPemU50XM4=;
 b=Axy4fVf2XLtKzQVeFvmb78q42qMgixYmZ4Rl4Z2Rc2QxL/WiRhENyUDEnAZ5K7qRbd
 Tloau14TJF7FfOn++V+jWS6ma77kwP7jXTl1GpLoT69nceFSK/5SoNTH61MTGKFDrufQ
 kQ7yF2dVbaCAkfYprDLfntpzkrmZpuudeJdwF1c4nPSsjh3QpiLPEu4r6aVfO4fQqgqW
 0taEARsoir2sYOS3Tt4bs+YHaGbuHv1GYAuoQzxt5UmbVyK3KK+uYxegsa0BYfW0MWTm
 HwIfVI8bzMKweRvsUO+CzYpnpq9BsgLj3+DXIFmJ8WHW9PaVfrNIFc/k9s2sLCYOIdAM
 mVtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247106; x=1796851906;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EuWIOfAJrF0Rr64zKR+0BcE2fTy09Xw5ioPemU50XM4=;
 b=pGH6qmP+ze2D66mx9IYKMLMWfSEI6IDbl1F+2vJfSVxnUoVOKDCvuiVSsFrPFs8uLS
 Zo/IbJAdjndT8FXKKXuLPQY9vVEtms+PFvo6iPy+J5YVD/gb7LK090S6GtlA/CKoOjpU
 fEI9+tGw3qLfZCg9Y5mT9yT9CKc9I54qwMInLExMBVRKIA1uz7FIoSwBLv18pRO6YK60
 Lu/B4MvMsXh53kEKfgn3GAkCj+ZbdkiRjPVKe8Yx10B4QCFgbpAtGTial6VciOFNyCoi
 uOIHqGI+z8RnKXebB0AcmIJifREXr0ZHjpd9Dh8YM5kiFzt8Ogahh96gsBuOPFRWTur3
 N34g==
X-Forwarded-Encrypted: i=1;
 AL+hErHT8LO5OTT0YRXNpi8+EHRYvvEbFosD4urjF0omN60nVmoMoEXoaITWpn5cNQgpBXPydC0uaHXcyaTu@nongnu.org
X-Gm-Message-State: APuU4Z/brpn0CdAMcMQlBpwOvvYstSos0vFlaLLf8GXznfDE/pFdw7kI
 roSHl2DsVHAe10aifJMc5PrXlFXxltgYmvLsDAcaPyQN7IS/dqFycTFRtIu1KZzpcKoQYgkUN7q
 qI3KrqR6xtR+YDejkODYmoPos2YmDWI4vBv8SvNhuawtS6ecB6ETAY9VL1Q==
X-Gm-Gg: AZFdTZc5FYrOE9aseLAQqTpd921uCMcyko9o+krLvGgPcevNk2ulz/zwaPZzI9xVwYy
 GUB+drQStU+zX5Xnr14SJU0zBh0rWovwToHncVGVEraUA8/YB/YsnoQVIFju8rhRBO9zmRM/fVt
 vhBHoqnyRDccw/FqL7f8RrVd2Y12I6Bl5xKq7PaSc2txXsLKaDBMwUHPL23gDYxh6TI+vawh2uc
 qUqaejnjwGcs+fa5vcYAv1pIyKiWKM5p6SVUl4G47SxsAu5La4oLfWq1NkmVzmrZrchLC8+XRK1
 ymuFQaiQ4iQ8eJ7chyqScyaqKd7oC1OlX+v6+yTujsOwYg2OrDtqNvPgDZkS2iMb+VUkuzllHEO
 NxafLnJTv6yR8YuGikNx1OT7X+epAcR/rE3tNu9xPHZ9yWZ5VoNwAo/tZL2ecQqpjjpE7i2Kdzs
 cIhF6pKLW+u9hqDR6zgHgAh3KfvmcQ2FsojmDPQUl1+w==
X-Received: by 2002:a05:7301:d183:b0:386:a728:6c11 with SMTP id
 5a478bee46e88-386a72872d3mr35409316eec.17.1796247105727; 
 Wed, 02 Dec 2026 13:31:45 -0800 (PST)
X-Received: by 2002:a05:7301:d183:b0:386:a728:6c11 with SMTP id
 5a478bee46e88-386a72872d3mr35409295eec.17.1796247105055; 
 Wed, 02 Dec 2026 13:31:45 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386d605c894sm61009181eec.2.2026.12.02.13.31.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:31:44 -0800 (PST)
Message-ID: <77b643a3-d3b5-4bca-ad0a-fbb2af927034@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:31:43 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/6] scripts/tests: add regen-reference.sh
To: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
References: <20261201113005.394788-1-alex.bennee@linaro.org>
 <20261201113005.394788-3-alex.bennee@linaro.org>
 <7d6acb34-9346-42be-a8e1-0d03fa1bb0e6@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <7d6acb34-9346-42be-a8e1-0d03fa1bb0e6@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX3YevWcBTe6UW
 f3YgJL87+Dhi6sXa7TESRtTbiGlNWCa5ynwFvGTExgqObGzf+g2gdgOE6DQrhzZo7BsIurl2LEc
 o/jI8tFKkaf0yhYzKqEb6jRlZY0DTsPY4NN54M1AVpOUtEBaQWv4Re4padWXaG5ZZnDWqyZSXVB
 FJh78WLK4CHREeGzPq/KuBb/Pb344RJPbwPEufX6BeFUluoShe5WICqw8XK4sEDD/Yy788zo+S2
 6hTyxOe8i7uVX5pVTBvYg1YNVJnM1/MJow9eEVJfi/Kx4h8eV350ZypuMFHSslKdFpYnKh5mO5O
 1vjLo2cFCLXtgisiZVub/W4pSccVlcisjS+nzkmAdQeJWW4N6phD45no8GGnos5rVBDV2zPZnwF
 HF/22LhEWUexg1IgEur9njE9edc49U149ySUQ/LPXh5Y+yiZONbmwMqwzDK/f+TL1cDggPGNawF
 Ysk8eSeOObb3/05wdvQ==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b108e43 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=iIdHrpV-AAAA:8 a=ewe-45fih7vYqkbun88A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=cvBusfyB2V15izCimMoJ:22
 a=z-hGSEnA__v1gb7tMWy-:22
X-Proofpoint-GUID: gUrwU-H266pDk-FDYTpAaLU6TDxZMbsy
X-Proofpoint-ORIG-GUID: gUrwU-H266pDk-FDYTpAaLU6TDxZMbsy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX/2QiyLrE1EfB
 JwAIqwVINS5jECh/idDmFbpO+p/AEy3EMnLhW1DC8vkjOcNYb3jM27g/3pONlYzgwyjPnle7ON7
 KKuGHDC6zFPUV83KTYRFgsw+hN1WeAc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020085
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 1:26 PM, Richard Henderson wrote:
> On 12/1/26 03:30, Alex Bennée wrote:
>> While we should verify references with real hardware we don't have
>> hardware for all cases. Since the meson conversion we've made
>> reference files mandatory so lets include a helper script to make
>> things a bit easier to update.
>>
>> Signed-off-by: Alex Bennée<alex.bennee@linaro.org>
>>
>> ---
>> v2
>>    - moved the refs to the next patch
>> ---
>>   scripts/tests/regen-reference.sh | 87 ++++++++++++++++++++++++++++++++
>>   1 file changed, 87 insertions(+)
>>   create mode 100755 scripts/tests/regen-reference.sh
> 
> I'm not keen on this.
> 
> As you say, ideally we'd *always* use hardware to generate the
> reference.  For some targets that's impractical, but for some it isn't,
> and using this script is just encouraging incorrect behaviour.
> 
> I think we should never use this for hardware present in cfarm.net:
> 
>   x86, aarch64, powerpc, s390x, riscv64, loongarch64
> 
> Most of those aarch64 hosts support arm32 el0, so we can include arm in
> there as well.
> 
> There are Sparc machines, but the non-flaky ones are Solaris, so I'm
> inclined to skip those.
> 
> There is are two mips64, but those are both flaky, so I'm skipping those.
>

That sounds like a reasonable compromise.
A verbose output to the script to mention cfarm for people unfamiliar
with it could help show the right direction also.

> 
> r~
> 

Regards,
Pierrick

