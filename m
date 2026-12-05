Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63012606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 19:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EHVctVvG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KNHOQh6h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZuyh-0000KO-Ov; Sat, 05 Dec 2026 13:59:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xZuyc-0000Jl-6Y
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 13:59:18 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xZuya-0000NJ-99
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 13:59:17 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B5GnWiP3962338
 for <qemu-devel@nongnu.org>; Sat, 5 Dec 2026 18:59:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GCAor9xeHKacsvdrVGihYFPf9rcKlMUZgjKEUofW/Nw=; b=EHVctVvGcCFWGiVQ
 6pwt5NJfPj6FBFNrOH4o/hBiFPg6roGCOOaEFHmap6jreEvtjVil/Fo7CF2ZnnC/
 SSyQXACet+h75oDmtXQtRXpNUIQTau3dltlCn58Uml4MHdfwKgf5Xdhck8CotvMv
 gL5qp+ywdABS+46oHWESFQ6Nn7tanEL6hxF7KxGEzV8Iz5KewPq9XQEkjt5Z8FJ6
 SBiLYCXqqa9J8d3cKvZ8TEbdSBR3QCqj9pO2ifOvubROSv1SWnk7W9W8xcrNIZBS
 y6CP+Bi66nppiODoynO1KtoFbwlIEyDcc3TfYGYyTWmzOetEB51hSqf+xS8KtEoO
 I/LUJw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr1sng-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 18:59:12 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b4b76a2b95so2505366a91.1
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 10:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796497151; x=1797101951; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GCAor9xeHKacsvdrVGihYFPf9rcKlMUZgjKEUofW/Nw=;
 b=KNHOQh6hF9YQQ8bh/Lsucx+Ii5bMWF4TogKfMWM2wvncwrN+5BcGMqjkHWax0Okkfy
 ijl1US1Qby+zKeM9slZKVuVIuXTyieys87Sa4EpHpFEKhxTochhLLBlZ/ZR+INs7wFXx
 pIpXTNgrkchqDa9OgPYxTnqb3ifv3bu7jCGVWZxwKXkXm2l+K9zInSZy/hJ/mGog6tXr
 CrnO7CsPwHpaM3KKvoASqxv2mPtGFOoCvpTH8bN7D+wJlhlFi/bja2DCBrc84qyy8A9u
 2T8Vhx2IFP1rb155KiNJmj7LDg4zbTa337w9IOx7djRHIO6gyqgqirvNHEBQ3SF6i/Y+
 RB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796497151; x=1797101951;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GCAor9xeHKacsvdrVGihYFPf9rcKlMUZgjKEUofW/Nw=;
 b=A8u84XBpeifSA3sG7nsNL7BKcdtt2Rdwy+8fQLVKnBYFGdTHnldyjXpXUKUaRgqhk7
 cQafXRIT6jNlspn6s+Ujm1L/Oj2lb4y8Uq/BAT9Wh9qaCi5j6BqTxlf2fjsbaXpgyZ8V
 epVQdO56gzLVzTUj6NAo3U7hxYWDbdyesJ2si2QgCNVVTDRNgybUNBY2kHvLEoPmz/8t
 RqLAhwt67XYSrwggTLrCGN2S18/XJNba8ZwD/rn3yZFdKKq3Dg2LGFuelCYZjO3+efjT
 AFJdbqAjaoljbzYU11biomrXlkNTxbC4rmEmjHs37bd2WUjjXPgiielFmHe/f2VpfsjI
 hz/A==
X-Forwarded-Encrypted: i=1;
 AL+hErFk6jQ/M5I7gOORe4gUSkMg2I114wu2FW0WMsurr6vMp6o+RQlD9LgsYI/eJENUMnhe+iBqeZUyJ6OR@nongnu.org
X-Gm-Message-State: AB4q+uFwsa49iBdyR7iIlzzbwOT+zZrhAQ208CeRmSAaYfIyRgsbESH2
 c2nKjGFHq2i7GPaP9BAIP8j+OsoagoMumZ9o80Kt6NgmJkZHp2/J83jPsAHQTVvLsdrdadMlPql
 l6EF8i7fqRvzVLSc2pY5Ram4qN/HTzhbv6u6OIHJb+FBB8+QE44tYig57kw==
X-Gm-Gg: AZFdTZeyGxGCEUIrQUxPXvnrKkr9l8VmWM9bvSoAdI7SeF0yb4JY6AknViS7mRKwNKt
 ZvoP+BuzejE3bMQEWyMy+97iSzDeu7uMOwCso1Onv4DiE+tJ2wtCojmuczt7hiVMF/cjm7Mcob8
 JVLwm5nxTZfvbcX+4YXrGzLvVMMfe2C4pff8lo1SoOvDnicq6X80ALS6T+HgcUQWTdtYlEWqxIg
 bg6GxmPiXeienHn5Fg7AM/f8Twm1s289SE+LAROIPaQekDxXhANQ/beWR6mcTw3DyTPNqy1Vfo4
 fhpnvraB0fTxIYjMWjchXMRELskY8fWW1rWb+S8uppuA+UurnVngk4wWx2WxnDAk2DXCMHK2iEt
 F3AbINjbh5gDPfBEhK7cQZ2BMpxr0sG2nBVhiCLfHA9Ey9Dqubl/YenaaV2QZpMyOwxSZF0WDAl
 3pNttg8fTioDkkdM7LzlcEMdMIBaYW
X-Received: by 2002:a17:90b:5887:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b5e06a6a40mr5181193a91.65.1796497150972; 
 Sat, 05 Dec 2026 10:59:10 -0800 (PST)
X-Received: by 2002:a17:90b:5887:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b5e06a6a40mr5181178a91.65.1796497150361; 
 Sat, 05 Dec 2026 10:59:10 -0800 (PST)
Received: from [192.168.1.169] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8df5518198fsm1727667b3a.28.2026.12.05.10.59.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 05 Dec 2026 10:59:09 -0800 (PST)
Message-ID: <cd334e28-89c3-418b-ac0e-b2981325edd7@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 11:59:09 -0700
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
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <aae34534-1070-44ad-a42d-1e9436cd4320@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: boDRyhhNwqcMIVrABCw2NvsQq9amJQx6
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b145f00 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=p0WdMEafAAAA:8 a=iiiD6eqJcb2vL5-PrWgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX734wUH3ES7Zo
 o66BOKVOt9Bn4L8/Jb7/2PXAM2bSfg6T68+j5+d0ngrJ5qeCKNVZslTBebrF1/yackuUtSr5+VF
 RBSizNO7MMSqzNXCSoyCA+KZRYMZQxUG2TJepdRGdI0Hnt2Sxz1upsAIdsHnBfiizJpv/ChZ+U6
 5mXLIoVNUptclUvbLl6kg3xNwVlflCiLXXmtnyi3y0Ib9zcFahr2iYutYr6+tZHgw+pw+CZYJRU
 4LcAJ21s2YrkyXuaIHv1IHMvExCpTTLy9innXW4FIYd7/Gwc71LCCX2R2Az8aRaAQFhO8FgL5vs
 7175Cvu2WokVxWsSLlYMjZQ9O6bSvodnTb5RQpIn8u8jC9XdRQL7dNRVoH/Ghs3dq040QNJSmdc
 smo6ZsOb/eRZDD4TQ2dP8aEdw2txOEw0rLJXrpDVfywYwTmKRSn4OpIXIKK7fnEO1+IiRLha1P2
 L8UN1IyAYLacgkyHsOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX8pBj70pl07OI
 FErc6saqgoKc3i2rAQWh2+hMswwZtTFedZHz3NCR2jnE8lR1X64d7JOwNP6QIY4fpouR1pihR8w
 vAOejgBfOyEAzTrNvWSG7f4ivoiTyG8=
X-Proofpoint-GUID: boDRyhhNwqcMIVrABCw2NvsQq9amJQx6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050075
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
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 3:29 AM, Daniel Henrique Barboza wrote:
> Hi Richard!
> 
> On 12/4/2026 10:16 PM, Richard Henderson wrote:
>> These are
>>
>> https://gitlab.com/qemu-project/qemu/-/work_items/4473
>> https://gitlab.com/qemu-project/qemu/-/work_items/4474
>>
>> which have not been failing in CI but do fail locally using the host cross-compiler: gcc version 15.2.0 (Ubuntu 15.2.0-16ubuntu1)
>>
>>> 2465/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-aes                                               FAIL             0.27s   killed by signal 4 SIGILL
>>> 2467/2918 tcg+tcg-riscv64-linux-user - qemu:riscv64-linux-user-test-fcvtmod                                           FAIL             0.25s   killed by signal 4 SIGILL
> 
> I don't see them happening in my env.  Both work with the following cross-gcc:
>

Reproduced by updating our cross container to ubuntu 26.04 (debian 
testing works also), which has the same version than Richard:

--- a/tests/docker/dockerfiles/debian-all-test-cross.docker
+++ b/tests/docker/dockerfiles/debian-all-test-cross.docker
@@ -4,7 +4,7 @@
  #
  # https://gitlab.com/libvirt/libvirt-ci

-FROM docker.io/amd64/debian:13-slim
+FROM docker.io/amd64/ubuntu:26.04

  RUN export DEBIAN_FRONTEND=noninteractive && \
      apt-get update && \
@@ -81,20 +81,6 @@ RUN apt update && \
    libc6-dev-armhf-cross \
    gcc-alpha-linux-gnu \
    libc6.1-dev-alpha-cross \
-  gcc-mips-linux-gnu \
-  libc6-dev-mips-cross \
-  gcc-mips64-linux-gnuabi64 \
-  libc6-dev-mips64-cross \
-  gcc-mips64el-linux-gnuabi64 \
-  libc6-dev-mips64el-cross \
-  gcc-mipsel-linux-gnu \
-  libc6-dev-mipsel-cross \
-  gcc-mipsisa32r6el-linux-gnu \
-  libc6-dev-mipsr6el-cross \
-  gcc-mipsisa64r6-linux-gnuabi64 \
-  libc6-dev-mips64r6-cross \
-  gcc-mipsisa64r6el-linux-gnuabi64 \
-  libc6-dev-mips64r6el-cross \
    gcc-powerpc64le-linux-gnu \
    libc6-dev-ppc64el-cross \
    gcc-riscv64-linux-gnu \

mips toolchains are gone from debian, thus the extra noise. We'll use 
older debian dedicated container when updating the debian-all-test 
container.

> $ riscv64-linux-gnu-gcc --version
> riscv64-linux-gnu-gcc (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0
> 
> I checked the files and nothing jumps out as wrong (i.e. opcode changes) that might
> justify the SIGILL.
> 
> My hypothesis here is that the version difference might explain the behavior.  In a
> quick internet search I read that glibc is now targeting RVA23 and the linker might
> be enabling stuff by default (e.g. RVV).  If the binary ends up including vector
> instructions and the test CPU does not include RVV that explains the SIGILL.  RVV
> here is just an example - can be any other RVA23 extension that -cpu rv64 doesn't
> have.
>

That's correct, using -cpu rva23u64 fixes the problem. The issue is 
within the libc, not the test itself.

--- a/tests/tcg/riscv64/meson.build
+++ b/tests/tcg/riscv64/meson.build
@@ -7,11 +7,11 @@ tests += tcg_tests['multiarch-linux-user']['tests']

  tests += {
    'noexec.c': {},
-  'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=on']},
+  'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=on']},
    'test-div.c': {},
    'test-fcvtmod.c': {
      'cflags': ['-march=rv64imafdc'],
-    'qemu_args': ['-cpu', 'rv64,d=true,zfa=true'],
+    'qemu_args': ['-cpu', 'rva23u64'],
    },
    'test-noc.S': {
      'cflags': ['-nostdlib'],

> Can you try changing the tests cpus to 'max' and see if it solves the problem?  If
> that fixes it then if you could change that to '-cpu max' in upstream that would be
> great - it's a matter of time until other host CCs will start failing this way.
> 
> If that doesn't fix the tests then I'm wrong :) and at that point I suggest disabling
> the tests for now.
>

Ideally, we should avoid that. There is always a compile flag that will 
do the trick, or a sign we should update the cpu we use. It's great that 
we can catch and reproduce failures with new toolchains from containers, 
so let's use this to our advantage.

> 
> Cheers,
> Daniel
> 
> 
>>
>> Any chance we can fix or disable these before release?
>>
>>
>> r~
> 
> 

Regards,
Pierrick

