Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43961606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6qul7jc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TzCCCLEh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYHl-0004hY-Le; Fri, 18 Dec 2026 08:46:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeYHS-0004ay-Ku
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:46:00 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xeYHM-0003Ls-Kg
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:45:51 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBg3ke2620350
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 13:45:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JKknqUfIhSf5JcRme/9WLmbMQQkXHlDi0uBPvYViiKs=; b=B6qul7jcmdjq64Pg
 6CnbNMI5MQg5n4jLqr0I9TxqJ9stCDXQmVqHIKRyc2E5iWuBI2ThGNl56tGR8qbu
 ojF6GCrYcM47NeXRnmwVJOEAw0rjBVtSqCYljx1e48vjgJRtso79Nd66NVllFbPw
 8MiBMOSkjUh4qzdMAvfbXAbkKiqicsDAaZXE4MsqxI8hnbxcCje0pa5BtZFvojBW
 gIBaTVJphsRL82ioo8b61pnmMRed8K4o9IZkNHBfCz/iN7IjOQcSHXIPhneIFqvm
 tj3kk0ta+H8sTNuh7fcj5YRiyz8xarHmaNA1OdhT+dRpGlH8RgSzd4gxN7oBxUKh
 /InHbg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aby0b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 13:45:46 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b7a4893c99so24376427b3.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 05:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797601546; x=1798206346; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JKknqUfIhSf5JcRme/9WLmbMQQkXHlDi0uBPvYViiKs=;
 b=TzCCCLEhbiXKGbYOEZAtop4tNcB6fNspQxT1D8IIPxVnQL0981ShrL5oYzkAypsigV
 Ori9j6CxroyoMcHfbe3afRBZfkYJkAS/dfP/H/lGeqYyPpbTRgOVm1ZEujb2Qsd3XhLc
 6/0yF2s9vzIy6ta2vdaFtxt3BTxiWe0PVAGn/KUMIdynkY1G5c3F5oD2Cwu+CRdlNrBN
 vX4OtGYTTA2FR0B45+izEoLHX0UOYOGJBRFJ20e2sdbzW/WmDBH/kLmnHogewHaAvCcv
 wvETv3VHv1iSR4hfrF3CumKsM90PYe+W9gIKYe97YATgd6Z5VgB8XTr+HTFpxz0ZQOZV
 Op2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601546; x=1798206346;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JKknqUfIhSf5JcRme/9WLmbMQQkXHlDi0uBPvYViiKs=;
 b=BRaU4Rgnqkgbxw8ypXKNaHnOAUaU7CBMoXjuD3KuWhP4gykzBW/FStwVzfjh+405Fr
 0WtVttDkc9B9yQgLnKEc5E5gugz1T4zUqFmQA7lrrS8pWmMbWkxstYMq/jhLDMM+EEyt
 uJ56USzrOfebpH/pfJFHoTBRJMH6XbnyPvmrRsJqpgs/ZXRuNKvqlEXLzJryKNbrreds
 /kNDFr89BpIspsd4soCQRaAb67GdXMk253Isqn4KzeeYcVVGxz7LJXHIhF1WzWSbvv1l
 LI61gw8z0MJLdVGwZZR72qtapt6N9T6Y0aS9oPgumJkfVQW2xD6zhBhK/g6ZBBiY9DkA
 Nhew==
X-Forwarded-Encrypted: i=1;
 AL+hErG3M1GtbvmCljVPZv5Wb9U4XFKHSm+dk7zJCxw0gmbtgTbolWSX7UYZ3sIt+J2UwFNPU43fQleMq9+3@nongnu.org
X-Gm-Message-State: AB4q+uFk+9WZRtib40PrFGOCKWg2Gat+lv0zDA5FaIbZyXZIV5GO1FtJ
 /LKW7qCSWBSd4pFNpQwncZHe0SPR2Pid6HrtITxUzZQllUbpOJqEnVnLve7qYN1ljjhZ8WQ3x+e
 Iwd56nJJ4bhEtT/P/lgo1cVQ/g76kQS1drnArPIszoaDp9BEcWaDAtb/z6Q==
X-Gm-Gg: AZFdTZc5Q0Ee1jbSG15cIHLDy3H4CdEQVOQLI55/Sf7NWdL5lVJ+QU+2fNHuKJxbqM6
 MU2NcWfc/5GMNT/yYs1Bsmo/Xj4gsuXHWkBtMvxOEp/SN1sMmtvq8MoaHjiDxt5hRHj/VFdfO0i
 a3BObctE2+nKi1BXOIaDiSKi6zsXzPI20am1kPIQgmLzf+Cq6jd0sQyp+IflOEYmKeIK4zipcEz
 ijliSz3k5iZtCeGPeQ7/9QC2i0gj826eLewC71T+HRyyHHyS2y4zK2mvFSXqeXOtafeF6qcnINK
 B/HURAZJswrgEmcaWjNujhlAiKlzyxSH0s/49iuBuDNsC3U3YC7TkHirlTTOjROD+nEcYaSD/PR
 ZWX1OsbCaa3txQBVdaNSE49x6xOo9YancQmtazByQ56dfHfS66UhoUuvVOMulk9L0oCYMgyIzQd
 0jaFzyyn7zyFk4bf/TshmndlzgI4F9piPLmL9h1TBub79yJM9SUWA=
X-Received: by 2002:a05:690e:484d:b0:680:5a73:a1a4 with SMTP id
 956f58d0204a3-680cf54ce88mr779041d50.4.1797601545407; 
 Fri, 18 Dec 2026 05:45:45 -0800 (PST)
X-Received: by 2002:a05:690e:484d:b0:680:5a73:a1a4 with SMTP id
 956f58d0204a3-680cf54ce88mr779033d50.4.1797601544818; 
 Fri, 18 Dec 2026 05:45:44 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-680b3dd6392sm2773534d50.9.2026.12.18.05.45.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 05:45:44 -0800 (PST)
Message-ID: <df12fa1b-5cc3-4d69-a21e-3ea35458fca9@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:45:41 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] hw/intc/riscv_aplic: constrain sourcecfg[i].SM write
 values
To: irtaza-10x <irtaza.hyder@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
References: <20261217124351.502357-1-irtaza.hyder@10xengineers.ai>
 <20261217124351.502357-2-irtaza.hyder@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261217124351.502357-2-irtaza.hyder@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25390a cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=BAhqKu1esjLIBdEKIXwA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX+IHZLTc1ZADp
 Uqb8TEEjg0oqSq2ENNzzSrdLxIghRn8u2xkBhPml/Ldl+bS/mad8QgsVM7LkMs/QODRRK531vFm
 3jOHPFkxEJDY4TXasqPPlbRf303zrGU=
X-Proofpoint-GUID: QS4KGxJOR9Hz8reZGWzVANNGDL4FOxDU
X-Proofpoint-ORIG-GUID: QS4KGxJOR9Hz8reZGWzVANNGDL4FOxDU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX69qHjneFxwYF
 PTezT9PQm3ljmtMHu9PwapOqa5zNlnA05gEkN+T8rLfDaggd4JTjn7fVcP29I8AXsx4E9yGOjsZ
 A97+Wx5Pu28AWY7juR8KK2cwELfYhpisS4K7T2rZjNZDMlmXGOK1bLUNh0mv7qMwLPs7D7fkdPG
 k07oj++EMVRo9fVYcwIvgQaXcEEv6jcX44qWl4uxGQclbU/HGHT2XOFd1MlxJZjy261Apm9zoEH
 Yfom/UzYWmK47mmkSfVBcnYR8hLIoB5Wlm2ICMeEfmwu+gO1PEzqsNcGCRiyfL86tyOYqdqi1Hw
 K7dQypkcbiduDe8LRPoDuT8HLFG1PTOarxcN6zbYGFP6TBrEb3LtAj7Bzli0gj2pmDYS4DK6sEr
 p+83spDIF57XzncDPmetUJGsyT/7oGjSWAagZQgrGmlJhrdFb54cNdBcRdRK9UqOhBaNOE5Wrqz
 FcvUuIu/8NXtk4QV0Kw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180054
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 9:43 AM, irtaza-10x wrote:
> The RISC-V AIA Specification states when sourcecfg.D = 0, sourcecfg.SM
> is defined as a 3 bit (2:0) WARL field. SM modes 2 and 3 are reserved
> (see Table 7 in AIA Spec).
> 
> Updated aplic_write to ignore writing sourcecfg[i].SM when sourcecfg[i].D
> is 0 and sourcecfg[i].SM is either 2 or 3. sourcecfg[i].SM falls back to
> SM 0 (Inactive). This fallback state was chosen because it is always
> supported for field SM.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5183

We use "Resolves:" when the patch is able to fix the bug to a point where the
Gitlab entry can be closed.  In this case patch 2 is also marked as "Resolves:"
with the same bug, so I'll ask you to remove the "Resolves:" tag from this patch.

It is fine to mention that this patch is related to Gitlab 5183.  We just don't
want it in the "Resolves" tag.  Otherwise Gitlab will automatically close the bug
as soon as this patch is merged, and IIUC the issue should be closed after applying
patch 2.


With this tag removed:

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>


> Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
> ---
>   hw/intc/riscv_aplic.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
> index b29a22a455..b35dcf2fdd 100644
> --- a/hw/intc/riscv_aplic.c
> +++ b/hw/intc/riscv_aplic.c
> @@ -763,6 +763,13 @@ static void riscv_aplic_write(void *opaque, hwaddr addr, uint64_t value,
>               value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_CHILDIDX_MASK);
>           } else {
>               value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_SM_MASK);
> +            /*
> +             * Writing reserved SM 2 and 3 when sourcecfg.D = 0 causes
> +             * sourcecfg[i].SM to fallback to inactive (SM = 0)
> +             */
> +            if (value == 2 || value == 3) {
> +                value = 0;
> +            }
>           }
>           aplic->sourcecfg[irq] = value;
>           if ((aplic->sourcecfg[irq] & APLIC_SOURCECFG_D) ||


