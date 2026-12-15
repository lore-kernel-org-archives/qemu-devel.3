Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7153A606A327
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MqPT6Gtr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/B23eqS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdMkC-0003os-C9; Tue, 15 Dec 2026 02:14:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdMkB-0003oR-AU
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:14:39 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdMk9-00083w-Iu
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:14:39 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3Gejn726367
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:14:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2jf7Wm69siTj9hxeMXx/56x/08jqSPHrRKKI1CzmPa0=; b=MqPT6Gtr1SAnA3IU
 E/fLTwHOq2zAkp4EDv7OlES8pWT8yiuGaz3TvE/ZWjLlKwmW3L6+kf6XA2pGOa/d
 vM7h8fpfmTna9it4YIJC7TTu3LF6MW/ty3SbEb6z/3Np/hlYfhXELEMWtJESOn3s
 Ic5W5Ws/+XO5ZvQhgWlC2+oiJ78gMkEuWjCqjI+SKOVIogAcaqwa72zE57pQ2iQX
 7h6e8lTCnwRUvMktsD6kEjffTKHzLJU8/zabVdHEe9rpyHGOZ8FYYOf4tUGEJPHE
 U6RX3/Xr6OO/U9F2FqQYaCpIeGRXCbfF8k8cJ54Z32wovFHRXkWBPuSDrCwAsxc1
 d01ELA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhs965-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:14:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5602169ed7bso8591921cf.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 23:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797318875; x=1797923675; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2jf7Wm69siTj9hxeMXx/56x/08jqSPHrRKKI1CzmPa0=;
 b=X/B23eqSCdrD2JMGNxhg24Bv3h766mKmtrZutERrCukloc5hu3FuPmoDC+fHOSg4+i
 r4+HiMgWifj1tzqhMeeGSXUzwOgS7aef1lcuZFBZbBJdP5Fs3AjRDvTo0dofteNWncKl
 zGNUg2ImFgKwzD09xX7DHzheFwnfp6KLocUgxtYZpf9sCfitpCWsAyayzQC0W/xEN4Da
 lYysomBoZO1uZ8g9rdNklkW/VhpKgZDoZHuWtcpGr0ManxDsoTWGsPUiBx+5H+xGA2wO
 hdk+WyiZ8l+5YByXG9SBWIv4K8HmJBtvw9az3SwxeHOVO6rmA1lAlxrMTQpeOrR39h3p
 lgAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797318875; x=1797923675;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2jf7Wm69siTj9hxeMXx/56x/08jqSPHrRKKI1CzmPa0=;
 b=HQzu8O2nNjOTW3/FRxuiFIx3/WlVf9tMRE9xCVTxHjawBSkhMCZ2YiaO47qMoTExj2
 aawgeDK2Y4mItpKZcr50NSaldwJ7UzB0Fzcz0CiAEFb8plJkaOSb6WjlIQIC89w02ziu
 IsQcOFRKbH1W3sKZFluFMn9ulITSohjhUhKqYKq1s1wpSUOdOCNE5cO4/ZkLhxs83bbw
 MDdAJrYOUF0/7hQfI7/TLq1bmhGEgKgDI6ofqMOJjF3beh2XpqGEkDNv3hINKBPvghbz
 YpgmB4Jh/FLr2wGFM7FcBEcKl6scw8OpjtPGLbcBZ90PgmMMKxjltV3HFDmYvG3Ypqiz
 d6uA==
X-Forwarded-Encrypted: i=1;
 AL+hErFMkguN7fZJHnAy9WkX8KUSefK8mbAKYm/mCFzDwT2yNhrZJioozAUD3nUlnzvSFHKXzsxmH33kKwvF@nongnu.org
X-Gm-Message-State: APuU4Z/aimHGbWryNLckji3/mB26J49ShhabwhKxaMtcY2lPmg4Z/Dmk
 0fvvfBkHt+9lk0HzxtQNlAJ9min1ltHJLajaSa7SybCyOOIXRWP3Hc2VB0lAWdPh+2Yi/QLTmE2
 pgFWs37g5rZ0bmJms8iW1dOZd1nJ6mo1rHqwKkW5cNs9Nor1ttrs1SDSh2CDmUi6rAEa3
X-Gm-Gg: AZFdTZf+/Ts65mFaHgWDi/+m0unx8y5MAfyc9NPEIHfjXse2U419he0CUEmDqQRAvlz
 eKXHzUc+ZTaPrPnz+eZA5ZW+GvJQ3MIoPNVyK2MUtj3Sca4uFPgHwtVqhZ5mWsJDUGcFQvaQwj9
 um42i3PT6vnfkbEwAAYE0SlY1g1Kds7rlFRkMTFAFsA1uuTeH1sYuVFFeoYa+/fXNiu31GtD3zw
 WZwZT3TcV45IFSPQE5g2r2Un6LakJXsTrYR66VJznj+PFytR4UeFb+PD91MC710S5PGzr/yts8d
 rh4fDw/c2nVfcgrc994BHx2Nx5MzQ4yJXyk0Qbu29STTeu7Nq4NMhA5DSnaGJYz60A7KJH776ln
 uDuxQWeJa+3/O9l4Wa/UaI46otR7SMOsAL/r28miS8e+1p39Lxm+mibJCSXVzd6fKG5T7cdAD3c
 mxo00A5paFBuXNfU4kuA==
X-Received: by 2002:a05:622a:4c0c:b0:560:25c7:f8e with SMTP id
 d75a77b69052e-5602fde3377mr25458121cf.31.1797318875092; 
 Mon, 14 Dec 2026 23:14:35 -0800 (PST)
X-Received: by 2002:a05:622a:4c0c:b0:560:25c7:f8e with SMTP id
 d75a77b69052e-5602fde3377mr25457821cf.31.1797318874650; 
 Mon, 14 Dec 2026 23:14:34 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f66ccf0sm1560614f8f.59.2026.12.14.23.14.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:14:33 -0800 (PST)
Message-ID: <a5fb7372-e4e7-4591-84bf-4385e442f04a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 08:14:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 4/9] fpu: Add float_tininess_after_formatting
Content-Language: en-US
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>, Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
 <20261214-alpha-fpcr-status-s-v6-4-01a5c85b22b9@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261214-alpha-fpcr-status-s-v6-4-01a5c85b22b9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX08iIXNkOTqwX
 xZuX0YdEVxksC9aBlcBsTeYF1PL1mdUHsBtUAGCYNtBjDzkGmx6mfzoc0Wl1GRcae3lcNUYDNLp
 tzeyzxwEXycckMauUnn5KMPVLGhBpskx/45GEi9avMjc3wWEHLV7/67SzxcXsU/ZAgt2F9KCNhC
 /DAD54Q32bWgozAJbXTDrNy62ifKJmzJ8/qnuNdmZpLtgQTYtr5ZbwgBKmoiykzQ5/8KwFSLVhy
 VxLZNWIZzUhO0D8Vff6BILAWboSrg8NWn69mnngYk4rGEpfIDd/IWKJb2o6nEyCX4BiPlVkDcMH
 PRQwrvEwLnvq/OB/XlpyPq/Vjb5JT8Ii9l1LuPkogSVuXFpf2yegsI7JsLnUQXGHV9ZpEzd9AbZ
 IaFT8uOug2ekc1B3FYW7mAaOjutJUWaS8c3P3XDN7xn5bSc+jYZMyudbKkr4dpnq9s+5HrN8a2u
 E8XUWAQ6IWJqC01KHag==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20e8db cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=D3MH3XFiM--gdweqJrQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 9d2bdobMFo6GFtmVtzurm1O5AjtYS0at
X-Proofpoint-GUID: 9d2bdobMFo6GFtmVtzurm1O5AjtYS0at
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfXyJDWc4e+HqA8
 faY9iU+bRcZJy5yRN89VJTpB1oPHQRXN0pN460rVE7MgWt1YqWjeklLSO/9NxZa9tsFQcEbh05J
 EHQa5ymt4pp1z97GG16WBk0IDbA8MwE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/26 05:36, Matt Turner wrote:
> Alpha detects underflow from the result it delivers in the destination
> format: a result is tiny only if it is not normal. IEEE 754 tininess
> after rounding instead rounds as if the exponent range were unbounded.
> The two disagree about a result that rounds up to the smallest normal,
> such as
> 
>    0x4p-1024 / 0x1.0000000000001p+0 in FE_UPWARD = 0x4p-1024
> 
> which is tiny after rounding but not after formatting.
> 
> Add float_tininess_after_formatting, which decides tininess from the
> rounded, denormalized result in partsN(uncanon_normal). With
> flush_to_zero and float_ftz_after_rounding, only a result delivered
> below the smallest normal is flushed.
> 
> floatx80 keeps treating anything but before rounding as after rounding.
> No target that uses floatx80 needs the new mode.
> 
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>   fpu/softfloat-parts.c.inc      | 7 ++++++-
>   fpu/softfloat-specialize.c.inc | 5 +++++
>   include/fpu/softfloat-types.h  | 8 ++++++++
>   3 files changed, 19 insertions(+), 1 deletion(-)


> diff --git a/include/fpu/softfloat-types.h b/include/fpu/softfloat-types.h
> index c63a92b0ac..63f882439a 100644
> --- a/include/fpu/softfloat-types.h
> +++ b/include/fpu/softfloat-types.h
> @@ -128,10 +128,18 @@ typedef uint8_t float8_e5m2;
>   
>   /*
>    * Software IEC/IEEE floating-point underflow tininess-detection mode.
> + *
> + * float_tininess_after_formatting considers a result tiny only if,
> + * rounded to the destination format, it is below the smallest normal
> + * number. After rounding instead rounds as if the exponent range were
> + * unbounded. The two differ for a result that rounds up to the smallest
> + * normal number.
> + * floatx80 treats float_tininess_after_formatting as after rounding.
>    */
>   typedef enum __attribute__((__packed__)) {
>       float_tininess_after_rounding,
>       float_tininess_before_rounding,
> +    float_tininess_after_formatting,

Widen float_status::tininess in this patch.

Maybe mention /* One float_status entry unused */

>   } FloatTininess;

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

