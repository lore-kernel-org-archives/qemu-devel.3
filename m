Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78EC606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjPNWQux;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hp50sMHf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQkN-0007Ms-OE; Fri, 04 Dec 2026 05:42:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZQkD-0007M3-VX
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:42:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZQkB-00014g-6g
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:42:25 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B45H3p73647374
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 10:42:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DS1QWGKUidV/qn0wLVpcdZlWFZ+M8Bep+a3o75LEQWM=; b=XjPNWQux9v6VKJPw
 z4chhLkvdL3WHYONOZYha9Di4kx6rtnGjs1ZNrVAn1kc+KpsNM+O51hUp0GUSnUc
 AxO7PD30SidTfJbUGSspzBKPJW5yF+qT14WZOT+eSbi3wm7ei8tRHqBNmnBIkQoU
 Ajl/tMq/mwuOewahZnAwCUi+nhp00DJDBT9QDnkhxC/pHrjQvZEWIG66DnFlT0HS
 ntng+0wPe65qIk0y9zaRGcgZ2JF2yLjhTjt27Bfs+mX53tjo1QWn3aVozbLklAXo
 mmVtZaQQhalCOhxS2XVggIDC1zm+DL1F6ip5+PtMmTcAFLsuqbQeNrRzOlpakfUT
 4FsbdA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w8ymh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 10:42:20 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-990aa76e3daso169252241.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 02:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796380940; x=1796985740; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DS1QWGKUidV/qn0wLVpcdZlWFZ+M8Bep+a3o75LEQWM=;
 b=Hp50sMHflKsbJF4x6p9wZsq41V4NNwQRZ9HxAOjTJ0tHkdf5jdMcf6XdUaY+fF107x
 x68UyNFfeLSSqmbxX4z+IgoDWJtMfRPh5cwhtZlrW0H6o+ZpEMozYijEiajNiMail6aJ
 xdSAKkqnbf/fon9JuuVSAAqSTomlPiQ+IIOkYnQECfcNJ7v8dIWDtGt24RZ3M9rKUNaH
 Yld9QVtOX20/7QpyucpOHm0B21QVSc/tB6NYcmLBzmaI2Le1vL8HevJSW3eg1Mw/knrf
 DIw1sc1/fmQXFaGqacoYVAHGZbOLj14CR/BRrQhLLwt3Zux934W4cx/k/VDWvrb/X7Ds
 M9zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796380940; x=1796985740;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DS1QWGKUidV/qn0wLVpcdZlWFZ+M8Bep+a3o75LEQWM=;
 b=kq74spcPJ4Be5Ts6OZgvZcqt6yNIezKRfHWBIRtLSrW+9XJcIrqWXAPx9wjO48YY9K
 LDQXxsE61upRkJSYVzjB+2GbBMnroqUYTibwDT+rrj/vUtAPgevwJ2j+V+9SwOiIxp2O
 emH4dDMnmpHfiIA3pp2vVggfM8cLn3u7eJIravjYfVNrlhHZgDlGGibBN5eCuN7wDAOL
 F4xPtVrEMnc6uJ+hMgjfH4yvBRVgizzUhnEjpCdJV7vnJ35+/H1B6jdaI4jmlPibsTrz
 6x71Ic6uZ/iBJ+i67EiGfK3xMBiq8r1C/nhwOHAXEyT7014vKfmN33ku3P1YX+6N476e
 wTwg==
X-Forwarded-Encrypted: i=1;
 AL+hErE24YUnj04XGvsuXRVxJV4XkwC67ftwZNoI+H7XisSwt91cV2eaJl4bIv2rXDhDqOTQLrHza/qRkoHn@nongnu.org
X-Gm-Message-State: APuU4Z/hFsf4WQJF8gGlBXYiLBU+VdPI+jXPhkCfs+t8v0NNtlxGNZRh
 mThryDSLZAYK3HFyUSLw5svLY5tJ+5CTszpb/FOZXREIjXCsgeoAovoDCLzrDeinOxezUkRif6C
 BdbFJgzKE7tr21mrKKK1x/2JyuSAK3zWNYdtUbifAOOtWBSTTvmQQ0uAIwA==
X-Gm-Gg: AZFdTZekE1+ZsLTiA3cUclz2ADhraezD6zz8LZj5bStWarxsAwRmHXgpz1ANXTGFJjB
 SOMv9Xy//ceXFrM3fdt0yM1zFv/YnSd7I9D9epltm6rNM5AqM7jECMYug+xOuWzha7mGr03l8Wy
 2rPF5iUg6pN9Y40jH62tHpPTLm1H2LpwLecxgV4uzWERHiEiv7c7lY53UXafVTMKVcCJJd/GU6f
 p/96XhD/rSDYd0NJrfwuo3nJQt2wxpobf/H6byRDfPQV1RORssBSP8/ZnP2DJuUMPHqohI3iYWL
 6//Z4pEqnl7evfFMQ6TmkoHI+okuJZbS1mW5I14nnJUDRZN61wBryKSa5sMSkLZt/JFub95bix6
 YgHt1jMur2npJpqzoNx4s/saUibDdGWbqYsQegauPKdjl0B/iPEfrWYwvbfsshixuA35XtNyCN1
 CxHTmaH9hKnt1NR6f1zg==
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id
 ada2fe7eead31-7daec7ff565mr1040669137.14.1796380940068; 
 Fri, 04 Dec 2026 02:42:20 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id
 ada2fe7eead31-7daec7ff565mr1040653137.14.1796380939612; 
 Fri, 04 Dec 2026 02:42:19 -0800 (PST)
Received: from [10.60.206.224] (196.153.128.77.rev.sfr.net. [77.128.153.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm5766384f8f.9.2026.12.04.02.42.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 02:42:18 -0800 (PST)
Message-ID: <f7abfd1e-ad57-4f9a-b788-887141f79d40@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 11:42:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: Fix mnepc alignment for Smrnmi
Content-Language: en-US
To: Samarth Sarda <samarthsarda@utexas.edu>, qemu-devel@nongnu.org
Cc: Weiwei Li <liwei1518@gmail.com>, qemu-riscv@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Dana Coates <elladana.coates@gmail.com>,
 Juliet Mathis <julietmathis2004@gmail.com>
References: <20261128191946.5054-1-samarthsarda@utexas.edu>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261128191946.5054-1-samarthsarda@utexas.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX0QoclJUltcvi
 LjugQcM45B5OxdkPNWhFI+X+08egNj/HNgh/625OIYVwAYCQ0EC3KJFNTgpQfA+Wa31P/Bmd8sK
 0++NG2tQTnJYBL/QWMjC76n0u1YJ39FxbmomxopU+A/7O6gU3uM8FlGzCbbgfXFGtH7GVXsKN5k
 am4fP170oAYYBfHIVXyjkoBBp+LXp9X0UT2m83LPeFUkPRu904DztNQiVTYpNOTVPrkxjxR206C
 fvnesAd4XLSO94nYEELjFz5vqQpCpDVgmlDprLOG+kgrxZJtswJl92Toi3gqfVJGv+ogVmGaROp
 O/XFJdcyXAm6GGMIcJY1Fo6qrwDMmSxuCJzg4Jw4LMdrno1XxFnDc3yY8nUpPOGi7eSFDXB5aHo
 nHR276kt6KwsIB5wn2LopMe/9lTqFt+Jk/+KgkuCKrokLaHtG+TfbmXB3zGMlRkfzlYYw9WQmrW
 nL31fG7/UhV9DPQnYzg==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12990c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=IQ6KZ/e+kiAnNLEYD3dqHg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=Xcm-tC8OQnr1qLPRjiIA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MiBTYWx0ZWRfX5RGSpMuExz7R
 bgDTXE3gTk4xSH7WHSIh4/N4rqk4TpWlp+Ahy985/aODVu2EiDL8cg9Y7TgCujKxheP3KYKAU2w
 oCTwNxyhSCDR2jd0UIDS8P9uws8so5k=
X-Proofpoint-GUID: VS3QgP-foCZb3oQEZ5wuWakzmGm8KEqD
X-Proofpoint-ORIG-GUID: VS3QgP-foCZb3oQEZ5wuWakzmGm8KEqD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040042
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

Hi,

On 28/11/26 20:19, Samarth Sarda wrote:
> When the RISC-V C extension is enabled, instructions may only need
> to be 16-bit aligned. Some RISC-V implementations allow software to
> dynamically enable/disable the extension through misa.C. That means
> IALIGN can change while the CPU is running. When switching between
> IALIGN=16 and IALIGN=32, bit 1 must be preserved when written, even
> when IALIGN=32. However, bit 1 must appear as zero when read under
> IALIGN=32. The same masking applies to the implicit read performed
> by MNRET.
> 
> Bit 1 of mnepc is being cleared permanently when IALIGN=32.
> 
> Our fix preserves bit 1 of mnepc if IALIGN is switchable
> regardless of the current IALIGN value.
> 
> Fixes: 5db557f82bff ("target/riscv: Add Smrnmi CSRs")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4825
> Signed-off-by: Samarth Sarda <samarthsarda@utexas.edu>
> Signed-off-by: Dana Coates <elladana.coates@gmail.com>
> Signed-off-by: Juliet Mathis <julietmathis2004@gmail.com>
> ---
>   Changes since v1: Added a Resolves tag in the commit message in
>   place of our incomplete Reported-by tag line
> 
>   target/riscv/tcg/csr.c       | 11 +++++++++--
>   target/riscv/tcg/op_helper.c |  2 +-
>   2 files changed, 10 insertions(+), 3 deletions(-)


>   static RISCVException write_mnepc(CPURISCVState *env, int csrno,
>                                     target_ulong val, uintptr_t ra)
>   {
> -    env->mnepc = val;
> +    target_ulong mask = get_xepc_mask(env);
> +
> +    /* Preserve bit 1 when IALIGN can change from 32 to 16. */
> +    if (riscv_cpu_cfg(env)->misa_w && (env->misa_ext_mask & RVC)) {
> +        mask = ~(target_ulong)1;

Please do not re-introduce more target_ulong uses in target/riscv/.
Set bit 2 directly?

           mask |= 0b10;

or simply widening mask using uint64_t and call it a day.

> +    }
> +
> +    env->mnepc = val & mask;
>       return RISCV_EXCP_NONE;
>   }


