Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22C2606A696
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hs3tfPOI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f8UzAdPk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkZI-0006Ew-TE; Thu, 10 Dec 2026 15:16:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbkZ5-0006DI-JE
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:16:32 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbkZ1-0005JR-Mv
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:16:29 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAIAm123900655
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 20:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KBm+ywuuRi4Gx939rabU7c891mDepjNUZQkIIC1Qu8w=; b=Hs3tfPOIBQ+T5cYr
 EYMjnEVj/iE4/sI9b3iqhmkndYOmKFbu8/xdp8NI1gd2rc8Cgv05dsKGcrr/Dn1r
 QPu77rK1ZW8TworOR64npVApl525ZfwnS0IiUwIGQgo0hIGeGZod8FocxClxgblA
 u1whQXohdl6l62fb885K4J773ZbEdOdgPuqvSGH6Z0oIMdqopidyD6K3YZLagqNG
 FBUrRNBO1khA8V7gevbm0qWiQaoztWgZxrTeEtLiF1qv+SUokInsrXD5SOCW5C03
 r9obQz3P8UzOC5mIUNInwU3jMEM1ZYyF1K7DyrumbqFWXYa6OZwTUqx1tdJo9vFd
 vpV0eg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjkhbw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 20:16:22 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5d5f0e191so151804c88.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 12:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796933781; x=1797538581; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KBm+ywuuRi4Gx939rabU7c891mDepjNUZQkIIC1Qu8w=;
 b=f8UzAdPk/zXwo+sEUAprYGCp/752lT7oEpnXUgXr6J0alH8rtQWMAnkNO7Fiz4peuv
 7yPddLRFYh6tABakKs1TsDImwOyu2RjHwxgL4rk0ytWLZFV7StqP5t2gsmbQmpkV9/TN
 ogKztdbBhghy+CSXTcw1Sn7RkwGVsYzumMmz4tsVRGMssPRJmWTpgExq6FPiFWGVFc4L
 RaHIJxth4JRoy6lp3RSDsqTQavvCkAMnzmZ2CXbPEk48/HeVYdCNuaNZ9nORUMdsbiVc
 m45oAaH1o03RaP7RtumdpfG/bfy31T6oUB+OzKXky2uChidK3/3R6KVz/dCrcfd/uP01
 by5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933781; x=1797538581;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KBm+ywuuRi4Gx939rabU7c891mDepjNUZQkIIC1Qu8w=;
 b=2yGNy9ndRZbaiIJf7nBayg+iWxT4UL7At0njHc1bun2DweTxfuT8ka+xFUu1dPxAHU
 WhYL+HiXn38lGfbE6vteXQJY9z8Rn++O89MK0UzAbPlr9ZftSPwQVM5Tfuc8QmuzJcWC
 LMnIq+nRkRcWNfSSgejAT66YNtWH/8MJ7ZilaL1sLflZHLPzVwr8a3JQOHXcxQjnTmdU
 OvtenPndh+T/0tcfgj3LLK9ap5xzxiLJ/ZDmwp9f/lT6YrAa8Y1iCvN+W40svEYHt+6y
 VofNK1QX3zQjzHuoYgaTsjt/ZfV3A1HI+y9PU1WKBBYHULrTOySo1rNsKPyKIw6g0rGU
 5nGA==
X-Gm-Message-State: APuU4Z+SFLp1ETwfr9TmXGRiQ7bkBdTb/W0LffOWMeadrJT6hN58gLWf
 JrzZdEdo3WnJl9PYoAUWoKVN9EgD2RP+vgPusqvHcTInK9DVljcW5mwh3qTRt0r2++W62jlNw+b
 ZVF2IYN5NNJntkPrrhMqsVKD2/s/DU1/79l1UO9dOcja5Qf1P1wKRTeDeuZJ9a6ga+w==
X-Gm-Gg: AZFdTZdjsl3HbZ8lPjubiaANIOiwbcKgpk1KxNI2Gn3rZP50BZtIGTwRqwM0jqMVj1c
 My7QuZ4LH0wZzOunnHJWQc1hQwR6SB/Beof65oLfC9AnLTe1cyVgaIYVHso8kqnw03rP2OiUFbw
 gxSxk81gbKQdRHeWcaIPbNpWpwXzzt34CxjnESQ2FqCcRvg0WuVvSB9YG/mn4Dsm8buWbT/KpnO
 NjW1ytYNULu4XnHLTuQZtmCgS0nMJm1lvLhxyed+vnpPlT4+A+e/Wge2oYhEzRg/rJ2DfiXTK/0
 xHL66lN8vxamUMNfWb3ananXY2n65SB8Or92JS3TNgz54nolwd6L/gkaA/ZSPc63UKzxcRe7Y/X
 UWIIX8+XIUyAtkTRoonRVJyzo3F9EF/2dTLu0pyorjBPvRRmr7cIKJH7pWCHeIr5LoKii+uIRRU
 hMNFNh1MOsq1ufu/9w/Hsfd/2koGnuj/aADhZzz1QGJnY=
X-Received: by 2002:a05:701b:4194:20b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b614dd89e0mr601811c88.17.1796933781151; 
 Thu, 10 Dec 2026 12:16:21 -0800 (PST)
X-Received: by 2002:a05:701b:4194:20b0:1b5:1a6c:af64 with SMTP id
 a92af1059eb24-1b614dd89e0mr601786c88.17.1796933780518; 
 Thu, 10 Dec 2026 12:16:20 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b615777ab3sm760602c88.15.2026.12.10.12.16.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 12:16:20 -0800 (PST)
Message-ID: <f20bcb06-4dd3-4684-8189-51f2cf79142e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:16:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/tcg/riscv64: use rva23u64 cpu for some tests
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>
References: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: d05TltoTFOf0ujpHH8Mm9nmeAjnMEu1G
X-Proofpoint-ORIG-GUID: d05TltoTFOf0ujpHH8Mm9nmeAjnMEu1G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4MCBTYWx0ZWRfX7wsOoAYNzQ/b
 hepd4sTbHGwZdk5ZDIyBVmjcTo9Zp5YYmqrs0koBoVxYCz90sjBomkcfyVxOR25XF3EB/wH5MJr
 44FiMqKVCPw6TIJ7jHLSlXAg51Zkb+c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4MCBTYWx0ZWRfXxkc6rR1VRIDz
 iv/jNfuk1NAQx8UxK88HVAszL4GLU2orlxQzaKGGB5We06O19XM256Htz+1ZlHKMIb/BoYD1CVv
 OiKRNKwNExn3XQcR2S69RD2Y6kgCpY4uaoKNInl2xdNV8aOHepyRxko38Cw+ABVLc2+p7ZoUPzT
 u3u6mB9RTITrgQA9EYd/g3XFBahmDar05iJlXJ2tvKPRT6X/swyBZMQBr/mw9+8V83EopggSnOI
 WiLkPrOPQ+1+DyjIbVZSWUNLunSJayxBg3DkTuolKWHyKmadTrJFW4EWAEFSpuFJ1hDyglEEh4h
 u50WwcntRrZgCCzE5Cyktze22EBuzBOQcHNu+szbUGiWMlhePVxK8Tkyf7X83tXt8lSeWqZWtYR
 BC8sYmmIrM9VWy6l/POyoFvLqVMYC96/qPIxKzv1Xc0i2uuVNzek5398N7pwjKl3fP6PhPlcoq+
 ab+Icv70uzHgyzHdEDw==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1b0896 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=KhqUSGDuAMp8WV558RkA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100080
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/2026 8:34 AM, Pierrick Bouvier wrote:
> Recent riscv64 toolchains, like gcc 15.2 from Ubuntu 26.04 or Debian
> testing, ship a libc targeting RVA23. Tests statically linked against
> it are killed by SIGILL when they run on a plain rv64 cpu, which lacks
> some of the RVA23 extensions.
> 
> Use the rva23u64 cpu instead.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4473
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4474
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  tests/tcg/riscv64/meson.build | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

This was merged into master (848d75adaeb03c8b1e158d52435810f91f6d301d).

Regards,
Pierrick

