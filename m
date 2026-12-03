Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B9D606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fJyHd7Ki;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JGgqd17G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAwe-00089W-2d; Thu, 03 Dec 2026 12:50:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAwb-00088p-L6
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:50:09 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xZAwZ-0005D1-HN
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:50:09 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmdwU2625372
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:50:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dh5g4gP2lg9RQ9nY5fJw2MeqPLHxmMa7q+Z4PFijVKc=; b=fJyHd7KiABWKTlef
 iK6SXsVwm/zMKbV0GP61/1Aj5LzoriV94+Z/T+RlBYu8s+YVc30zscpdRmHN123X
 LNPvT3QeBuHcVvsVAN1yh08+ApZNEglunGVWtrlezC2kdspiM42KwCdTFtAF5AWJ
 efdl+gVav0O0d2cn3t2bhM34DTPQa9hquG7GWW4lWzJHiVMOseBAM8YlCSqcpotg
 3jOSmL3epzPgkTMtpUZWPJ4s4yKa2HkoSULyOIMrghWlAEbK0Q2Ohatoc4fAjxzO
 MeVcHbi2dqYxIlQQvhzNHTriU/Mkk9LnFzuw+z7v2Vx2mhUdGUInyWclW6e4uMy6
 p6Y/cQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2auj6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:50:05 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5d5f81059so46321c88.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796320205; x=1796925005; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dh5g4gP2lg9RQ9nY5fJw2MeqPLHxmMa7q+Z4PFijVKc=;
 b=JGgqd17GtZBrPByfMI5X2iHjHyt1DVCusWEegZ47aeVqgbqBm8pUjf8wyHnMvXQ9ro
 qSJ80wWjwXjImhqQKUeBpnWoQ+yqszqT+i4Q3qNJERQffTWWKxlQVXk74OAYFzXr0/G6
 zsGdHZ6AP1RH22lPNMJCjLfOv6yesdLVgiXe8yjPoB/aqCvb89H2ieXh0VqWyVGvY2A2
 3NnC3Qms5xz3cF622Ok5PR0s0RW2NueBSeKBJweOiCz+br8wR5AQdRCim7wGpLw8U91n
 NGjjT4/0ERhA8knB0uAbIDozqfsY2ACc6KaU1HqYdOmQ8KMaCrn/SknPd3XK2IoY9mwa
 rqUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796320205; x=1796925005;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dh5g4gP2lg9RQ9nY5fJw2MeqPLHxmMa7q+Z4PFijVKc=;
 b=cwsRU7HFEMMm1Z6UGERKeeg+hrO855JZzsBi39YACeC/fm4ZPP6vv7BvjcBG4gSXSt
 p0giSTpMxX/MFKAm4f09BU8cC4BLj1D6GAZ225GsHT7ogfxCYwkYDiH8VvLHg4YoJzdT
 TmX9Xe1D2RFBKzoigyFSgAuQtbotH9BeZNP+3h0H9rMCvtNARRJCg+W5Fa/cns75hNz8
 ZiyCbXd9tgkQSw7pO0IcDkLvn2tuPhUaUX6BCXsPqNdxZGhyvu/Dcx79/JUQx1alwLKV
 QJl4M8un0cAGY9Ye/p56581N5RfN+p9zcxlHUkUj6H8bi6SlVEmXsG6FqYnUP/Nvc6ww
 t8Yg==
X-Forwarded-Encrypted: i=1;
 AL+hErGmWOlmNQuNXDfxdCTWvmUL8SAy1ABV7svFUQS0UIXElGrBs2pQyKXDTE2JWjxQ7QBBwQzU0h019l83@nongnu.org
X-Gm-Message-State: APuU4Z/x9IPWEKzrcBZ50henGySCNAC5ljQcuQxO1lSNRdfUIavidoEg
 Ix10vVXMrWuc5URHujyZas4VE/B4M6a97W+c3aNpEGIpbis3vrA31HlHOOW20+qbHLM3MDWQH+7
 Ix4ZsTLTgSU50MXHcVuDWpvbTUlDwIZw5UJKuADq+8iCgAAtrvCVvxl3LmA==
X-Gm-Gg: AZFdTZcU9uKnFhT334snz3rgbVVN1PrVYG/lzW1r+e+XufhS/wHb/y3e43/HiwCjNnu
 jSQf1w+tau1kcU2gpwa3V4AQUQA1r9b4z5IXbP3p3MFUIso6myftC0io+tu3nnHSHkVUestKKUT
 HUIunBElT+wwZiXfkIRV+k6EoXIj4ly2QkMVfOdPUiBs8Ce6SZHVLUGdZSR0d5dYD3INuRcDPh9
 08laM7n4V+JqsYNRRmATsfbZIJoxGPVKAimebw6roLdeEtRQZtPTOyJkX73FOypIaxOqNyy1Is5
 LveZBrrDqRX6J28Vtk05KX9Wri/z0fYu+IVRwPJLp0yF72aOLXlvPntO5qhpBPYeDtgFzfZYbEr
 aguptxLD4QlmkSPWS0xdQtAfPsckuV546WTUeiRyoiQw+WQlFhYftYVSWef0W9JBQuWmyp0n4v8
 oREBBTcd0=
X-Received: by 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id
 a92af1059eb24-1b55ff0e104mr38797626c88.31.1796320204534; 
 Thu, 03 Dec 2026 09:50:04 -0800 (PST)
X-Received: by 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id
 a92af1059eb24-1b55ff0e104mr38797599c88.31.1796320203890; 
 Thu, 03 Dec 2026 09:50:03 -0800 (PST)
Received: from [192.168.68.101] ([179.133.98.224])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556840494sm103412855c88.12.2026.12.03.09.50.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 09:50:03 -0800 (PST)
Message-ID: <738030d1-df8e-4ebe-b2da-5991eda96bc6@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:49:59 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: weaker memory ordering for guest FENCE
 instructions
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>
References: <20261125-fix-riscv-fence-20261119-v2-1-89c8558ae091@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125-fix-riscv-fence-20261119-v2-1-89c8558ae091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX9awqvjnm+vtk
 JVf77/ctT0Fn98S2I2UQz2I6GZkjuFRPyqZ4I55c8ShMlQEJpRMfvMB41OQTa25I2YIdUunlWt8
 s2c9DUjLK9LG6HG79SschmQR83h44caQhA9cf/MHOrmxhiBZR6p9wqASlyn2oQUBIGB/TUVXnIz
 rp9Xf7T0kUxmla5zHsyroBhysdF7N7FZmvpvjYvpiEdSZ/t2C8Gb9fclVTeVC8ahHAh/STGz0Hz
 r8prlLwMaGz66qJ5ITYpnWSKa+uZ1Uh60/KUlw35yTNTcRP9voOwx8BH5AjxFFyuAQ5b9Qsn5u7
 HNtiDIKgB5XsNbPRlh3x7+mRJhS8FkXHnMOXq6dSP2HZ+7XzDKAeScI35uyWkugbSFpy4EON22d
 LkQ0iqMZGo6PhW1zMXS7etjVdRGq70Hz92yWNudOfUjfzxyp3VZYF60D5KZ7Qqw+Mh5iF6zX9Z4
 CRMzhpjrn2pX0Lidlzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX+/zWrcWF9Zk9
 Tb+cGGxJSFzW23+Ymlegwmw3QGJwS3rldIHkuT6NAwM7MI9ChEHFRIedlgx07+SsKzd0F0h+205
 OY/xyd4XLVdYrjIE4In6+TDhXB5uVag=
X-Proofpoint-ORIG-GUID: MWlrMxWFwYTBn0XCcc3NEATx_S8Xdy4D
X-Proofpoint-GUID: MWlrMxWFwYTBn0XCcc3NEATx_S8Xdy4D
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11abcd cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=MQ8T2A7RkUMw5vfm3Gk7XQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=QxFdwG9AeuzbvbumJb4A:9
 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030070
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/25/2026 3:19 AM, WX Chen wrote:
> Currently, they are implemented as full memory barriers, which may
> introduce stronger host barriers than the guest actually requires.
> 
> Signed-off-by: WX Chen <wxchen0913@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> Changes in v2:
> - Place the var declaration in the beginning of the function.
> - Fix the commit title.
> - Link to v1: https://lore.kernel.org/qemu-devel/20261120-fix-riscv-fence-20261119-v1-1-aeb9ba142598@gmail.com
> ---
>   target/riscv/tcg/insn_trans/trans_rvi.c.inc | 36 +++++++++++++++++++++++++++--
>   1 file changed, 34 insertions(+), 2 deletions(-)
> 
> diff --git a/target/riscv/tcg/insn_trans/trans_rvi.c.inc b/target/riscv/tcg/insn_trans/trans_rvi.c.inc
> index 4784ea1607e74eb5b0076425a732b5d3817b3482..a096da48cb95c69f56d12fd6f4f19061b74a1620 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvi.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvi.c.inc
> @@ -968,8 +968,40 @@ static bool trans_pause(DisasContext *ctx, arg_pause *a)
>   
>   static bool trans_fence(DisasContext *ctx, arg_fence *a)
>   {
> -    /* FENCE is a full memory barrier. */
> -    tcg_gen_mb(TCG_MO_ALL | TCG_BAR_SC);
> +    TCGBar ordering = 0;
> +    /*
> +     * FENCE.TSO orders all R/W pairs except W -> R.
> +     * For TSO, the pred and succ should all be RW,
> +     * otherwise it should be treated as normal FENCE.
> +     */
> +    if ((ctx->opcode & 0xf0000000) == 0x80000000 &&
> +        a->pred == 3 && a->succ == 3) {
> +        tcg_gen_mb(TCG_MO_LD_LD | TCG_MO_LD_ST | TCG_MO_ST_ST | TCG_BAR_SC);
> +        return true;
> +    }
> +
> +    /* Reserved case, choose the strongest ordering.  */
> +    if (ctx->opcode & 0xf0000000) {
> +        tcg_gen_mb(TCG_MO_ALL | TCG_BAR_SC);
> +        return true;
> +    }
> +
> +    /* Normal FENCE. I/R for BIT 3/BIT 1, O/W for BIT 2/BIT 0 */
> +    if ((a->pred & 0xa) && (a->succ & 0xa)) {
> +        ordering |= TCG_MO_LD_LD;
> +    }
> +    if ((a->pred & 0xa) && (a->succ & 0x5)) {
> +        ordering |= TCG_MO_LD_ST;
> +    }
> +    if ((a->pred & 0x5) && (a->succ & 0xa)) {
> +        ordering |= TCG_MO_ST_LD;
> +    }
> +    if ((a->pred & 0x5) && (a->succ & 0x5)) {
> +        ordering |= TCG_MO_ST_ST;
> +    }
> +    if (ordering) {
> +        tcg_gen_mb(ordering | TCG_BAR_SC);
> +    }
>       return true;
>   }
>   
> 
> ---
> base-commit: 08ed97c33c3818ef51a7c852347a28e9f66807b5
> change-id: 20261120-fix-riscv-fence-20261119-10a425b78673
> 
> Best regards,


