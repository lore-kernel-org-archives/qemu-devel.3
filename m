Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B43C606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 19:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvqQCxER;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FduTMOlY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZvZ1-00066F-8k; Sat, 05 Dec 2026 14:36:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZvYv-00065n-Tq
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 14:36:49 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZvYt-0000TZ-Q9
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 14:36:49 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5GmO032276748
 for <qemu-devel@nongnu.org>; Sat, 5 Dec 2026 19:36:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 U12ztbfXn9YabBc/Kh6ryxPbzZy+I2GUenCf+CNvr6g=; b=BvqQCxERRkfAtAdX
 g00gzcs6YFCqeZB/AZhl2E25mqhMthihNRQ1cbhlFclh44FrZhL6Ip/8TuAFZk7B
 ZGpxYYoD3SpZsbhkPyhvP/FJE31VjdhPxT8hENOsDSd6hTXhJ2ft5UcD2iWHbzCQ
 QksuFgW5CPiUkrz8Tc1Ck66bt0/xpCHMpcC3MWoFHHj3nixH/vJgJyoxJE6hHM8T
 uO4XfQ+8O5jVPLOcn+E/5eZcb7dHvNTYASafCJ0jm1PCB1JgF6FcG8ZSbQfqLNeP
 CWN2DnqEOsk4AxD4rBuZgzSFiSZiLjibWOSe4mTPh1sk+UKpQBC3ARKLiuz7JWnm
 PLSYUA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk51x8m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 19:36:42 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1383723dfddso3380252c88.0
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 11:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796499402; x=1797104202; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U12ztbfXn9YabBc/Kh6ryxPbzZy+I2GUenCf+CNvr6g=;
 b=FduTMOlYWqJEeMv9P7jdQLB+VvhzA/9NyyLKAAoFHTQFP+IhO9YhIbg1XHscF50Amb
 4sVJ8AWYXJMagUxZ8vcUNnn0i1WRyprbN+n7Oy28DqM2Toih0AZ8k/cwyDFGORew/pZ5
 LUQGB45DM53OmVsCaL1I3lFaqwrERLODMVs4GaRFJA6ylBrgpcoLNsy2PX1Qk9/6Lz09
 6uLWM8DMp/uui0WfMrKRSpooHZbzDLPW+bdPMiCxlwUj6VySV5RQeqgTJ+gRsaN+lmEt
 Xgh4OTjkpx1Mkx1wGOAZZAUMLKX+i8Ea0ktgjwvOxl4bZAfPypOP9PL77+zEEq9bIt0Z
 M0pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796499402; x=1797104202;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U12ztbfXn9YabBc/Kh6ryxPbzZy+I2GUenCf+CNvr6g=;
 b=cktZtkWktD/r2pfIhIs6dZpSktJhbdX/IEaOrAOy5c8IY2KfUXBMAVelU8jtEldpvu
 sGZN8dHoN7Zr3rDbQA3lNwhNj/rp4zzEaJl1iz/hrcEPGi6FMHmVFgJeoZyvpgubTtQj
 CUoxuyuatF0PDfpktcNglNWlFAL+WhDcLca7IqaNKGDywvytfS7hl3fXZREbq2yXk7xm
 JJarNA4HEvYq9KpunxNDHFKn0h585kkITGzBySesObhBKGoN6U1R4AxazCBi7l3R8H++
 ux0DiVEuGarwiQSowTZdfrU1x76vSguFe6GyVtYNlCbK6ZVLTMJswxH7QwM9CNHEPPwZ
 84QA==
X-Forwarded-Encrypted: i=1;
 AL+hErG6dBFBmRpLh//bVrPy7yShSkX5ISWgOPYpvJ/HoM5uh7kRtzKGGpayEUoDhVVfX8/1hcb3L8ClwThJ@nongnu.org
X-Gm-Message-State: APuU4Z8d6h7hBBQxN76ehK6rIjH4kr/1cMX3MG5wgQlFYm1qNBaDy+cQ
 EgLmKuZi01qy4CgxFE3yBpK500sK2ERLV42hp/nVkQlEsJqy+jxNTZ/PnJPUYDPHKN6XvGgrdq4
 QEQKzPvCl9CgOEshEgn6HfIGT8enXAkS6pl52OE8qOkI/p4r51eZRXqTMhQ==
X-Gm-Gg: AZFdTZcgoLO43NA6n3j27w6L+0lFlwC4bgZ215Ia22c+gYrClUv7JmMZKhtBRI79/U2
 p1uX06JdpFSeoe5lTusmLicfHo4pBc0TUkL95j+lrpSkHx7zKfpUb23LJjucdC/GznHnVCPgttv
 y+okHwWb/yU3kj1bV2RLnNlb3wdFGGyYboOIGkCWAI7QIwDU6L1ihcnUtrb6AsANZpmzkQLhvyE
 s8KL1iIf9TLiEzxrQzlfSk81HwxKdW8FpLAK7ZFd77bLTA2WZVmtgDMknwdMtLFT9QkQZk9zkek
 q7VBoD66r/AjZ/i0Jo5eDzdBDpa5YDsUHo9epj/D4bwdBKJ2n1JUxxsar8rRGmTiGvhp5CNMy0j
 v/eWod8NjkS9kkuq4kxPtuLsa2wy1F928e7m3RdjVNKVAujYFUNXHrQvy8qtIP0kXNqyYMopL6U
 0rkQA09ALe
X-Received: by 2002:a05:701b:2509:b0:1b5:aa3f:5ed6 with SMTP id
 a92af1059eb24-1b5d70e16d7mr5517255c88.18.1796499401202; 
 Sat, 05 Dec 2026 11:36:41 -0800 (PST)
X-Received: by 2002:a05:701b:2509:b0:1b5:aa3f:5ed6 with SMTP id
 a92af1059eb24-1b5d70e16d7mr5517232c88.18.1796499400457; 
 Sat, 05 Dec 2026 11:36:40 -0800 (PST)
Received: from [192.168.68.101] ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d643dbd2sm18653290c88.6.2026.12.05.11.36.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Dec 2026 11:36:39 -0800 (PST)
Message-ID: <c5832faa-3a04-467c-80ca-7cf6e699cf69@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 16:36:36 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: tests/tcg/riscv local failures
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 QEMU <qemu-devel@nongnu.org>
Cc: "open list:RISC-V TCG target" <qemu-riscv@nongnu.org>,
 Alistair Francis <alistair.francis@wdc.com>
References: <1840da85-ef99-41b7-9b9e-7bb95339596e@linaro.org>
 <aae34534-1070-44ad-a42d-1e9436cd4320@oss.qualcomm.com>
 <cd334e28-89c3-418b-ac0e-b2981325edd7@oss.qualcomm.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <cd334e28-89c3-418b-ac0e-b2981325edd7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3OCBTYWx0ZWRfX6BYDxu0VTGB+
 ldII6Wv8GogxNxHk6gdQ94WMTB9x+8H5l6aiMsJkynQAaULBKswQ72ECVkqMEocYAQkqyLmPCHv
 xziT2ZP2l15HLcwkQpDvdjupG0KMckc=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b1467ca cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=vW1PiVuiq4ownSfN1NQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: Tq41znptABHerowEbPzMrj_7qeMJwg4d
X-Proofpoint-ORIG-GUID: Tq41znptABHerowEbPzMrj_7qeMJwg4d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3OCBTYWx0ZWRfX7eAbbLpK8Ukb
 b3ZAbcXgU/OAYvK4VA0DoUreFu1na7CtHFei6eWc1Iyv7rdAre1cITM8XEzi+TofSIzMMClqJve
 fDvx0W1L9ewec/OKiVnMlXBil620o+zOmu6wD8FoOY24RTaMv7xt56brp3R9BnnTA7WB3wU13bw
 HIii54CjWgGe5AmHv8Ph4zEEy9cakJRNj8rXEp/bq4nGd0tiSHcUkQ+CFNoq4FnR0tMZOQJdG4o
 a2BnopLhU2vPb55lNAlprOhiRLPYd8MaNeAThm/KuOu2v9MEiDCMETnBdNIOa82001sRgzD+FqY
 oWRbkvHTzPlqOPhFTEd5ZreRYq+iLUnRqyGcxSCNzf/7hrRUDSF+HTuhWrbIUsgqx2tc0Zl428X
 rpGR3ijPbSN4+uW/iYDzj5DUasq/Ah1o6PxYTw8XlMzfLPe4HBdmwynci7zqTxDXkziBxk1zaJE
 SPTCNBOh5o1SUB7tioA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050078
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/2026 3:59 PM, Pierrick Bouvier wrote:
> On 12/5/26 3:29 AM, Daniel Henrique Barboza wrote:
>> Hi Richard!
>>
>> On 12/4/2026 10:16 PM, Richard Henderson wrote:
>>> These are
>>>
>>> https://gitlab.com/qemu-project/qemu/-/work_items/4473
>>> https://gitlab.com/qemu-project/qemu/-/work_items/4474
>>>
>>> which have not been failing in CI but do fail locally using the host cross-compiler: gcc version 15.2.0 (Ubuntu 15.2.0-16ubuntu1)
>>>
>>>> 2465/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-aes                                               FAIL             0.27s   killed by signal 4 SIGILL
>>>> 2467/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-fcvtmod                                           FAIL             0.25s   killed by signal 4 SIGILL
>>
>> I don't see them happening in my env.  Both work with the following cross-gcc:
>>
> 
> Reproduced by updating our cross container to ubuntu 26.04 (debian testing works also), which has the same version than Richard:
> 
> --- a/tests/docker/dockerfiles/debian-all-test-cross.docker
> +++ b/tests/docker/dockerfiles/debian-all-test-cross.docker
> @@ -4,7 +4,7 @@
>   #
>   # https://gitlab.com/libvirt/libvirt-ci
> 
> -FROM docker.io/amd64/debian:13-slim
> +FROM docker.io/amd64/ubuntu:26.04
> 
>   RUN export DEBIAN_FRONTEND=noninteractive && \
>       apt-get update && \
> @@ -81,20 +81,6 @@ RUN apt update && \
>     libc6-dev-armhf-cross \
>     gcc-alpha-linux-gnu \
>     libc6.1-dev-alpha-cross \
> -  gcc-mips-linux-gnu \
> -  libc6-dev-mips-cross \
> -  gcc-mips64-linux-gnuabi64 \
> -  libc6-dev-mips64-cross \
> -  gcc-mips64el-linux-gnuabi64 \
> -  libc6-dev-mips64el-cross \
> -  gcc-mipsel-linux-gnu \
> -  libc6-dev-mipsel-cross \
> -  gcc-mipsisa32r6el-linux-gnu \
> -  libc6-dev-mipsr6el-cross \
> -  gcc-mipsisa64r6-linux-gnuabi64 \
> -  libc6-dev-mips64r6-cross \
> -  gcc-mipsisa64r6el-linux-gnuabi64 \
> -  libc6-dev-mips64r6el-cross \
>     gcc-powerpc64le-linux-gnu \
>     libc6-dev-ppc64el-cross \
>     gcc-riscv64-linux-gnu \
> 
> mips toolchains are gone from debian, thus the extra noise. We'll use older debian dedicated container when updating the debian-all-test container.
> 
>> $ riscv64-linux-gnu-gcc --version
>> riscv64-linux-gnu-gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0
>>
>> I checked the files and nothing jumps out as wrong (i.e. opcode changes) that might
>> justify the SIGILL.
>>
>> My hypothesis here is that the version difference might explain the behavior.  In a
>> quick internet search I read that glibc is now targeting RVA23 and the linker might
>> be enabling stuff by default (e.g. RVV).  If the binary ends up including vector
>> instructions and the test CPU does not include RVV that explains the SIGILL.  RVV
>> here is just an example - can be any other RVA23 extension that -cpu rv64 doesn't
>> have.
>>
> 
> That's correct, using -cpu rva23u64 fixes the problem. The issue is within the libc, not the test itself.
> 
> --- a/tests/tcg/riscv64/meson.build
> +++ b/tests/tcg/riscv64/meson.build
> @@ -7,11 +7,11 @@ tests += tcg_tests['multiarch-linux-user']['tests']
> 
>   tests += {
>     'noexec.c': {},
> -  'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=on']},
> +  'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=on']},
>     'test-div.c': {},
>     'test-fcvtmod.c': {
>       'cflags': ['-march=rv64imafdc'],
> -    'qemu_args': ['-cpu', 'rv64,d=true,zfa=true'],
> +    'qemu_args': ['-cpu', 'rva23u64'],
>     },
>     'test-noc.S': {
>       'cflags': ['-nostdlib'],

Care to format a patch and send to the ML?  I'll add a r-b right away.  You can
also include the "Resolves" for those 2 gitlab bugs.


Thanks,
Daniel


> 
>> Can you try changing the tests cpus to 'max' and see if it solves the problem?  If
>> that fixes it then if you could change that to '-cpu max' in upstream that would be
>> great - it's a matter of time until other host CCs will start failing this way.
>>
>> If that doesn't fix the tests then I'm wrong :) and at that point I suggest disabling
>> the tests for now.
>>
> 
> Ideally, we should avoid that. There is always a compile flag that will do the trick, or a sign we should update the cpu we use. It's great that we can catch and reproduce failures with new toolchains from containers, so let's use this to our advantage.
> 
>>
>> Cheers,
>> Daniel
>>
>>
>>>
>>> Any chance we can fix or disable these before release?
>>>
>>>
>>> r~
>>
>>
> 
> Regards,
> Pierrick


