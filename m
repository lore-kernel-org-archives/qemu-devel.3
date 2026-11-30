Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871C1606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oduRNx14;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bpjYbAbp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4nn-0006Cb-76; Mon, 30 Nov 2026 12:04:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4nV-000635-Pw
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:04:16 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4nT-0003q4-2a
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:04:12 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjnj92190702
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:04:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dZ7sAnQ0Ty1mDb97Nr3xqpwrt2kWZUzwXYjbgKshHvg=; b=oduRNx14PxVx7S10
 DYKn8aMDbXS5iYUMpw0S10pCO3pFEesxuo4yC0NOPOCag9k2kJ6zyQcDvZwufbXu
 cS0dhBeckq69id39daX2IOORdA3TE0FmS/sCII/ndE290vyrC6BUddpdWvyq0lai
 LBd3inuX0sHf8hQ4T1GmZPmvHEgkU8SWWt7kKKyzg4okm2MCHWMQ65iFN2qto3yM
 xLkk2m8XCRCnBi02+cKRXYtiEIAF3PyPdeIEOaSGp/za1S9TWFp5u0OURo/M2YdX
 tE88g4AaUERNYb2qpwzLbuZQmbTgFsi2gfyjg8v19HE8HzaK1+LSmxpHwUmHnBYx
 zMsBBg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dsp1d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:04:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b40e7f4fa2so13583861a91.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058246; x=1796663046; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dZ7sAnQ0Ty1mDb97Nr3xqpwrt2kWZUzwXYjbgKshHvg=;
 b=bpjYbAbpFvmiVdxTFskwn//zFlfWYstbQgtsmhg45hEZcLf3Emql6ge93EpDKcyVuI
 q5iCQp9jgc5FciuWbiVvKVh8AiDF6PiwNPPUlSL6/L9/0v5KXIviL/pcfY/E66kYRdt+
 d919wO4iTXzcv1I8u0og2y84VQvxBwHEUaNqXbM9Iz/jPkPwDSWY5ZZ5eg/Ua4LHZ9JW
 8vqDloZMnBPgcjspR8PyC4o+o+SjMnN8ehtVLQxTyGPsDupIBDSmankdlc+IAQ7hQCTG
 XdiHu6jHNiQK8gfp5YYogbW45ob7LwbmAoYr30epRO5kRKhpv62+EdyXErCqj/5MWkZ1
 871A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058246; x=1796663046;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dZ7sAnQ0Ty1mDb97Nr3xqpwrt2kWZUzwXYjbgKshHvg=;
 b=0vYv5QVC4dWXUmMUCA1YSLOLzbpM5IANY+yJLsg8bCEbGkwgs/Cx5TeLYZprDWvPSt
 Jt6FnTsUM7L3ZBczPY8TryQ80vrQkvnXP4AXt+S7HAPS+jPy4qJRYdWix6Y0AqOeu8Et
 O73ecYutGgTzy8sN1xqnUFkJzwK8q3SuacS7mbOMkrEJjoqj9ZEPTEOOQj0GZuWdhKTN
 sQxUAuZ+L+2ShRUqu3OhO+SFEHxkm5csCtVhWAaB+sfVLrEtQl0mp0xltR/LvT+944+n
 YpYGvu+gRmQmcfHpWucLHB8Zpm3iGSWlxcFBaywlBHopTxntYcnVGdHxSM6ccfEnBxYU
 8PFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEVI6ccq6tl2JFmXVv6/GcMPL0jaYL/A8rqpiRIoU0p7RsR8e98HxjCrP2jorTASyntpiyt+SAFqXZO@nongnu.org
X-Gm-Message-State: APuU4Z/xHRyfMK4z7Kz1DX+xnyOH9lne9aOTv+oqlzLbbQwl4DQfB9KZ
 zXqswlMIN0irmXsyTrXwe/HouGztDp0VmXeGwMLlbagwOIj8ejL1IgRsGNT2QNngQbQv9hMl+h6
 JNVpiR+BFMu0rpWKANx17SSXncf8WCiZtMDL1agqW+3wBKfGE9WEDOTJ5Fw==
X-Gm-Gg: AZFdTZdDOrFVSVUTtbLq3xxDavr5VkXysEhOIHFnkhyrMFpDUXdNAtujIXc+L6f4Oxw
 5Kd7aNbn8SKbHMaWbdkpN07eo/dlffyfSQvQ33okmyF+duMR1tv7hKyD/221h0gPVFi0K6+FVy0
 j4lTqZkIgAal+e9ItYMpyiTDw6/a6bUiqTz7A2uBp+IEkw8muYSV4KolV5iDc1x+KglcMNIoSVU
 ONeWX/t+foCNNPAJ29IZ/gaabDA3lsZ36JB6acfLk+cGCHtckbGgEnOaHPOnE92qpFookclRDsr
 Nua8U1GcnyojY1rAZQazYgT1XTU3AGsbx49MyNXOITAfVfyxNdSyQdqLRYFqVKEu/rnc4DytT2z
 BEhmFAdWJpGN2jzf8eR6UzVkVphlpi59MeKHgJ1jv+9KMaC5d+QLRXaBZHGe/xDhw92V6K68ITn
 /CWhb5lyZQNP0TMjm21dSdNUFczQLA09o=
X-Received: by 2002:a17:90b:250f:b0:3b4:f648:c416 with SMTP id
 98e67ed59e1d1-3b4f648c518mr14431005a91.46.1796058246332; 
 Mon, 30 Nov 2026 09:04:06 -0800 (PST)
X-Received: by 2002:a17:90b:250f:b0:3b4:f648:c416 with SMTP id
 98e67ed59e1d1-3b4f648c518mr14430961a91.46.1796058245690; 
 Mon, 30 Nov 2026 09:04:05 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906635c7sm632725695e9.2.2026.11.30.09.04.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:04:04 -0800 (PST)
Message-ID: <e0a5df76-667a-4f9f-b4d9-466db5c7fdc0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:04:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2 3/3] hw/block/pflash_cfi02: register VM change
 state handler once
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Laurent Vivier <laurent@vivier.eu>, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-block@nongnu.org,
 qemu-ppc@nongnu.org
References: <20261127144439.627586-1-peter.maydell@linaro.org>
 <20261127144439.627586-4-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261127144439.627586-4-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: dr07Izt3o_zjREW3DQb0-pE8akxZ2wVe
X-Proofpoint-GUID: dr07Izt3o_zjREW3DQb0-pE8akxZ2wVe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX9DAmPpljqHVw
 yqTSvU/8iKgJT57Y73oFtXrjx7jfx/Y2h+f/I+BWdoBbIGfnjHocEj/BxGeJGdjY5RlJjKwvbWM
 NaBsrOw983AAdvv2yWcjcCt7rUkMDZP7P9qU394L5n3aCSGnTIhd2NsRbVMOZIELWM2DQYjw/1s
 KOg3WMEw1d9acYBGKjJYe9mXJSVsMnwt4MAaGTmYi5/eMVOzoZtFURZ1hP5DrIRmfo4XPljXxH7
 xvCz+CZJobBoo2naLDiCxmdo+Nq+xYs9qPkDKFQwylm8rO+Aq/J4+ACuXyB3v1hwH/fYrAmTkPk
 P8IIXZmtGjwIqlxJwIFzfa2Ie6bjmvtcnYN+LYMIIGS6hcgb9V+voTCWOLUlVcCqOK45ArhAvEs
 Bm2E8/K1W78FW3zOif6ltLjJ6mQ57zEriXaVt2BBQkQaMd0xRYlA5WxbRvYrDdXITIUHvKeCsu7
 hG+ZHcyoToCtaDx96LA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX9jjI339zd6ug
 GfEujHbd46o/LuUMk78BZPGkAHR6P0rpcnzEfN/IBsK/Hi8LJ6m926gJqQ+F9HRLq8A4Q303LwT
 tW3MnivKE9rUBo/Fj1fgQOPZRa0Uoo8=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0dac87 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=So_46UyH9xX1FAfZbJ0A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300067
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 27/11/26 15:44, Peter Maydell wrote:
> In the pflash_cfi02 post-load function we register a VM change state
> handler callback, which is a one-shot (it deletes itself when run).
> 
> However, loading twice before the VM resumes means the post_load hook
> adds the handler again, overwriting the old pfl->vmstate.  This can
> result in a use-after-free on resume because the first-registered
> callback does not delete itself (which is permitted) but the
> second-registered callback (which is not).
> 
> Follow the pattern used by vapic.c and only register the callback
> if it has not already been registered.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: be71ba48d5c632 ("hw/block/pflash_cfi02: Add migration support")
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   hw/block/pflash_cfi02.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

and queued.

