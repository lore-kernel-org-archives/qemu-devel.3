Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444E7606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d8/8u10n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FNbeNJSq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xabjb-0007Wi-61; Mon, 07 Dec 2026 11:38:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xabjX-0007WL-2J
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:38:35 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xabjV-000444-2q
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:38:34 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7GVBAh2226513
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 16:38:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YrrvAfk2mHjq34wsx4y+E49QegFIvWSVjL+DTFDWNcI=; b=d8/8u10nPvNJHy7N
 q5iIgjqhjx8OVgNsDc3tlJyMlz/XEb+QhwGZQV9xTkgPDBIAd2PtvXwKxSmKMZj6
 jhl7vSQR33QNlAh7OVETd94CKgFR11Qff9xf+Qv/7D9KgQ4fZLL+hTflCsi80uad
 iVtb0TNGRGFWircEywap4PmSEnwW0nGUWv4tnLrXzDYSXfwvr7FiOivOTYiHPxyW
 saEemR7/ioxBHcWZNxQEyWVqZVV5ZH59hYr9ieUM8jO4W/bDxokaWULI8lR05DNu
 Z4fs6eUKJMcGpgrfBjGjX2yaiD7nTVGGiBiGuZT7sTxavzR5VeMcgy6dzGp9Raw5
 qMANNw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vrvnc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 16:38:31 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d5f0e191so3498722c88.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796661511; x=1797266311; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YrrvAfk2mHjq34wsx4y+E49QegFIvWSVjL+DTFDWNcI=;
 b=FNbeNJSqebyK0XCiD+H3i1u80OS4dlZku7ZSQb2NOQiLPzVLHVjHSY6g/GcoBzNplK
 3oQ/FHmjZvz37SNLJ9ytW1sbUCAk4N0uZ12unciItGYL5Mb+/szDX/7rFk1UFpo74+3j
 /2TiEkQ2DyCsY+zvEsrP+D7B+/+Ty31mX0fCmuL6OACJPcrGQNdqTTwOXpCAIkgNXt8P
 r5WYO5m1wrU7P3FpUVSMM5XKNHtlKDmThp0t1S4aGHDaQyF6E6sDT+yhX7PD5T+BlHqp
 GhU8LnqlyV96EdigmimNcxtKWYf2ixXiRYhEYQ1K0uE5+Ipu2Fpt1yanJQhIeDKBFSqm
 4lpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796661511; x=1797266311;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YrrvAfk2mHjq34wsx4y+E49QegFIvWSVjL+DTFDWNcI=;
 b=CkyFAqtFiaYnLe5CIbM5whqLZTrifW4+VZaiKuQhJ8VN5eZOJBoU2/MIYyYO3rU83l
 iBdrYgtGkwOJf852K1FYkT8zuAa+kdF0Mt4hTBuawWOIET5weS9yr0NERyzNxh0ORXUK
 Ox9VyicbLl7Jxnq/nG+MO7IWseNYzJl9YNCp3VbuG4VLI7Sr6LufyPQcelqplpZ6B4qL
 cErIXO7k9T5mWMLNIV3AUgob3A5bnBdR8HyN9o/pFE2MKyasUV4fdxl2b/cbWkRu1cto
 uQkEBFYtQZ629kYJUyNZvnlhayO2zE2jQZEkyg6xSqMPnBAabBnIsCC+KiXVm17OvVbf
 tXEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGBJGUv8jI5v3FunGmzJY8ARFJPHv4hAu3HATIu3weK/Hgk89PRWP7NFL5jIFQ9lzoaEP86UmTl7H4q@nongnu.org
X-Gm-Message-State: APuU4Z9wnxYA/l9+Zn9Bq6S8+V/kxP13xRRH6/7sOvelYo/xMi/j6Qdg
 kJILuiijjiTN/liZkphiZrqKMD9LCQCUNKDXf5dwYcBog1/moyuCCneGafJHmB3NFkC8tgWpHmZ
 wrWTOiX8lFKrtdERqgpSYhzGdPhy5Pg/84ktGvgvgr62TduLd9XeHI114oA==
X-Gm-Gg: AZFdTZdDK0Jq6dFuUCXu97788nZgqIqzS6Fevk8fE6R2qGhJOrR0XZdyuWsruw7akT5
 fvYvwMDyvA/wEyMgHqgrpgzyzPV24Ddzn52Z9YSZxQalX4O6HgWed1XmUG0ZoE/s5qTN0sRHW3l
 +FoGH97SIpO4KTDATj1S7M/QOFXsKGDwbAtyESCgA1q/4mwiToUo6HjqlgHztsg3GMRqJ68BAkD
 YP21rQeT159s19a3vG/TEy32sTo+pYMDAvmsUjMfm5baqzhPlB2c2suV8AQmi9wPrMmFmjfRQhl
 ByrJxjqZk6TH+ZDgj+fBhFlSGj3OUWPkIecDIfMI1uZkQUmD03T1Gwmi3xIAyFYmL10IgQHXGrq
 l3UZ2icTga6+vhhkayMmqY9+EloyWTu8kIs+pprCr6YpUpWEzk/u7KUXG3xANN/bk8Euqa9M5sD
 Q0jQQTX2l+BA2mcDQQYDBbv4kaqUzhxyAdALfGS0QK9A==
X-Received: by 2002:a05:7022:b1c8:20b0:1b5:d170:5cb7 with SMTP id
 a92af1059eb24-1b5d70fb567mr9893946c88.12.1796661510154; 
 Mon, 07 Dec 2026 08:38:30 -0800 (PST)
X-Received: by 2002:a05:7022:b1c8:20b0:1b5:d170:5cb7 with SMTP id
 a92af1059eb24-1b5d70fb567mr9893924c88.12.1796661509508; 
 Mon, 07 Dec 2026 08:38:29 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d642de41sm33242611c88.3.2026.12.07.08.38.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 08:38:29 -0800 (PST)
Message-ID: <2291a88f-3c7c-43e4-b4eb-7b910aa8bbb8@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 08:38:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: tests/tcg/riscv local failures
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 QEMU <qemu-devel@nongnu.org>
Cc: "open list:RISC-V TCG target" <qemu-riscv@nongnu.org>,
 Alistair Francis <alistair.francis@wdc.com>
References: <1840da85-ef99-41b7-9b9e-7bb95339596e@linaro.org>
 <aae34534-1070-44ad-a42d-1e9436cd4320@oss.qualcomm.com>
 <cd334e28-89c3-418b-ac0e-b2981325edd7@oss.qualcomm.com>
 <c5832faa-3a04-467c-80ca-7cf6e699cf69@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <c5832faa-3a04-467c-80ca-7cf6e699cf69@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16e107 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Z7-yGH2l5ZRAU2ifRlYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NiBTYWx0ZWRfX2R5PkkVx6LIx
 sifc535Iq4CIrbt25971Ec4/0JxCnXDHMJNBnoLAg5KbENFG8U1fOmuatGYj6N1I4pbBFEdZlgD
 pOVJPm+A1WSFXNzCb7dcUK0Qe7sCjWiFIm1nGl/6GSz3g0/ZJqL9SUda8uOHDmICzOVkIlia3r2
 Y3F0f50TPmJHnvU39IkgWdKY9NsW67jrWI1ny32CjS04Pag8Fa19w67obz8GnE1i1A63IRjuq5p
 8nz82p6k/iE+mCRC77wJl4dGg+Y0iLoY08//EfmbrBG23oxOi6zXNacSqtnTTVIrd8MlHTNVlJj
 sSJYG5DnwubTTE6o1IlNt9S6cIYJvh9rY8bFfxT9mcF+29xoVvXZz7a/0KuerLLBYVOayR+eHId
 H3djBzQmeWVKkJ+ETic3zFskcFPH358SY3XlNtmBp4IVmYKejyimWDEFR6LiueIhZbvv81vfSg6
 JeILydEfrSZ44f2mivw==
X-Proofpoint-GUID: Jo4j-quinwB2ksOObHjii2DE6wuVC_wi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NiBTYWx0ZWRfX5Ge2PNimKL3f
 HiDjXeRbwpNGQcyjlm60r+0MS/6VvU5ahdB/MZz5RPpgrQ5BuSXQgKhgih+UTUwfDXApmVKcM9P
 m8D12Q/qUwyoRin97vdDTYmJxSsxJ3c=
X-Proofpoint-ORIG-GUID: Jo4j-quinwB2ksOObHjii2DE6wuVC_wi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070056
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/2026 11:36 AM, Daniel Henrique Barboza wrote:
> 
> 
> On 12/5/2026 3:59 PM, Pierrick Bouvier wrote:
>> On 12/5/26 3:29 AM, Daniel Henrique Barboza wrote:
>>> Hi Richard!
>>>
>>> On 12/4/2026 10:16 PM, Richard Henderson wrote:
>>>> These are
>>>>
>>>> https://gitlab.com/qemu-project/qemu/-/work_items/4473
>>>> https://gitlab.com/qemu-project/qemu/-/work_items/4474
>>>>
>>>> which have not been failing in CI but do fail locally using the host
>>>> cross-compiler: gcc version 15.2.0 (Ubuntu 15.2.0-16ubuntu1)
>>>>
>>>>> 2465/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-
>>>>> test-aes                                              
>>>>> FAIL             0.27s   killed by signal 4 SIGILL
>>>>> 2467/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-
>>>>> test-fcvtmod                                          
>>>>> FAIL             0.25s   killed by signal 4 SIGILL
>>>
>>> I don't see them happening in my env.  Both work with the following
>>> cross-gcc:
>>>
>>
>> Reproduced by updating our cross container to ubuntu 26.04 (debian
>> testing works also), which has the same version than Richard:
>>
>> --- a/tests/docker/dockerfiles/debian-all-test-cross.docker
>> +++ b/tests/docker/dockerfiles/debian-all-test-cross.docker
>> @@ -4,7 +4,7 @@
>>   #
>>   # https://gitlab.com/libvirt/libvirt-ci
>>
>> -FROM docker.io/amd64/debian:13-slim
>> +FROM docker.io/amd64/ubuntu:26.04
>>
>>   RUN export DEBIAN_FRONTEND=noninteractive && \
>>       apt-get update && \
>> @@ -81,20 +81,6 @@ RUN apt update && \
>>     libc6-dev-armhf-cross \
>>     gcc-alpha-linux-gnu \
>>     libc6.1-dev-alpha-cross \
>> -  gcc-mips-linux-gnu \
>> -  libc6-dev-mips-cross \
>> -  gcc-mips64-linux-gnuabi64 \
>> -  libc6-dev-mips64-cross \
>> -  gcc-mips64el-linux-gnuabi64 \
>> -  libc6-dev-mips64el-cross \
>> -  gcc-mipsel-linux-gnu \
>> -  libc6-dev-mipsel-cross \
>> -  gcc-mipsisa32r6el-linux-gnu \
>> -  libc6-dev-mipsr6el-cross \
>> -  gcc-mipsisa64r6-linux-gnuabi64 \
>> -  libc6-dev-mips64r6-cross \
>> -  gcc-mipsisa64r6el-linux-gnuabi64 \
>> -  libc6-dev-mips64r6el-cross \
>>     gcc-powerpc64le-linux-gnu \
>>     libc6-dev-ppc64el-cross \
>>     gcc-riscv64-linux-gnu \
>>
>> mips toolchains are gone from debian, thus the extra noise. We'll use
>> older debian dedicated container when updating the debian-all-test
>> container.
>>
>>> $ riscv64-linux-gnu-gcc --version
>>> riscv64-linux-gnu-gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0
>>>
>>> I checked the files and nothing jumps out as wrong (i.e. opcode
>>> changes) that might
>>> justify the SIGILL.
>>>
>>> My hypothesis here is that the version difference might explain the
>>> behavior.  In a
>>> quick internet search I read that glibc is now targeting RVA23 and
>>> the linker might
>>> be enabling stuff by default (e.g. RVV).  If the binary ends up
>>> including vector
>>> instructions and the test CPU does not include RVV that explains the
>>> SIGILL.  RVV
>>> here is just an example - can be any other RVA23 extension that -cpu
>>> rv64 doesn't
>>> have.
>>>
>>
>> That's correct, using -cpu rva23u64 fixes the problem. The issue is
>> within the libc, not the test itself.
>>
>> --- a/tests/tcg/riscv64/meson.build
>> +++ b/tests/tcg/riscv64/meson.build
>> @@ -7,11 +7,11 @@ tests += tcg_tests['multiarch-linux-user']['tests']
>>
>>   tests += {
>>     'noexec.c': {},
>> -  'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=on']},
>> +  'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=on']},
>>     'test-div.c': {},
>>     'test-fcvtmod.c': {
>>       'cflags': ['-march=rv64imafdc'],
>> -    'qemu_args': ['-cpu', 'rv64,d=true,zfa=true'],
>> +    'qemu_args': ['-cpu', 'rva23u64'],
>>     },
>>     'test-noc.S': {
>>       'cflags': ['-nostdlib'],
> 
> Care to format a patch and send to the ML?  I'll add a r-b right away. 
> You can
> also include the "Resolves" for those 2 gitlab bugs.
>

Sure, here it is:
https://lore.kernel.org/qemu-devel/20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com/T/#u
 Regards,
Pierrick

