Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71720606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GMKc+KRg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RkPOIq9Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdZ9r-0003ej-Q5; Tue, 15 Dec 2026 15:29:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdZ9q-0003eB-DX
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 15:29:58 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdZ9o-0001Nz-V9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 15:29:58 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFGwbj01006551
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 20:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PZFw2RfH6vkCypd9g9xRxHI0Po6VD6SFzKsMuMGgMnU=; b=GMKc+KRg9CBA+PHN
 hgZJhT4Cibdl6spVmMnq2IrVvYfY1OYAM64Xq8yZh2oHSi1dhSFzM9U/cGwTzQIO
 F22GZyfDNGGypukt0i1M9eM9nU7YrXUaBonC/ODl52DoU0OUJVKcx0Ak6HOb6jIT
 etF6zmPFJX0cL3oYv/IERHaHgBCcR3wYvJ3jQx60i4e5Cx2w0ZtvnK/EoiRfH1zK
 yr8PkGaxiIiFq5gFjq34BGnbe1RcO5Ptka9cZlJdjM4GA/jo7d4oO9b51P4Su5rz
 U77z2dGipq7maxkZDpsxlPharAtulhDOSeQ0LX02r9ry5GQN5615RaSpvVKOIq6o
 yXLTqw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgub6m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 20:29:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5602169ed7bso22705221cf.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 12:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797366595; x=1797971395; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PZFw2RfH6vkCypd9g9xRxHI0Po6VD6SFzKsMuMGgMnU=;
 b=RkPOIq9YhwdtGUkJcuUrZDtvh/cnx8h6clk/Zskh2QqTbPFcV2pMf+QcaqA9b2J3OR
 c7QEV0CKQzR6ejxQf7l+6fV24HctM+j1vOW6885mKUVgeoQTMvpLpBHy2gT519KbI3Of
 bDRcvzLMx6duLotwPz3NCJTxQ9j28LrYEbb/6Lmug3U4+ag+tJMEv7n/cF4zqrgKXCeW
 stUmqCOUa1tgGVsF0w+URXBC90Y2RkQ5c2YWxc4+mdw00BcTUHBBxnaENphL8CsPk/zj
 QS+EaSUPZ14OeKxmBAUuLC+OuWF9orAxpHbgLlPOwpjkejqpBwRDlkKgRNec/GcPlAbx
 cghw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366595; x=1797971395;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PZFw2RfH6vkCypd9g9xRxHI0Po6VD6SFzKsMuMGgMnU=;
 b=upiTqJlEpXZ0uIKlPSy6O+/fC+1hxrphTdRUcLstcwClGPihK6rF0D37/NT3KMt3/Z
 ehUlNVVtAMtsYRHxh/Y4pGWqP8gl+3ceS5jxoancGBL/fLXyPzdrg6T6Nn/4NcXJyJ0P
 /5pq/Ehc86bHYOB6axegEwuGILyDRpr+vBuS9v1GHSCJT7DXcTEyy8F2JOBq+G8AsCzf
 uq2gPi0dulD9eEg8k3qEDJ5ULYdDsSlOb9fCBe6GbzUf0MBtWa+Pf+qRtQLxlfqBj6hb
 9HZfHa7NnSApzoL8iaPkabyUsHFJEOPI7XPEncs2y89l02g7dUbrh++admsotPegq2AA
 CZ4A==
X-Forwarded-Encrypted: i=1;
 AL+hErFZpGkoMOuUaMK1FCvXGV+cLuceEI+Tp4jhQFsreLXaWvflfclCWwino1zQAP/5yjwQC4JhqeAAt7Ez@nongnu.org
X-Gm-Message-State: AB4q+uF4D6/QMPxgDq0m9Bm9sdXi5tHy+rkLF+bwg/T8wpRpBLurYJBm
 8pHwBhsvC+iPtTU9vteLosR6/2qSpLNsup3KM4HkB82BEQbBuSf/6nY5IBxFKhtXMYROFxJ1niM
 QXpjD8xOXVOFOvoL+esfOkowygh5ZF9+b1YtImU0u0l+mDDzo1rnE2g8Ztw==
X-Gm-Gg: AZFdTZf6wVk/fr4uxKWgB2AXCZQny9EaHtKMRxHYdylDIJHCgf+0ZlHZfakQSe5cafR
 +yBlsWBeiu2ih4BN6/e0TtHmq/b5TBtcA1XPx8JKbKqUra1pbJZMsGwe8H54mmOSSzq+ipbjKD3
 wn12CkJ57crdSQvaW0ehpHwaEgTYhz3+3Cfz0dEgfwGuYJrXnVATt7DP2KV5T6QoO/OzIUNMTl2
 xyEVTCJpm49RwOpCcpeCt7bnMKjYyAKBMBfyhe5jb6DeDBAQrBafOh03zKVqk0ANPupufUdkgMp
 cg0ev3v4ZcvqDjaN9iOoGQ1zBYJj1rxp62IST1RtFuTQg0D4FrIWHslAIf/Xd2fGq1spMXYePyu
 iVgkD3PAKJ+CciU+nyp6iqzfcQzwmk5Ibua40kOjTCHrrXTlc8lpfCr7Y7t/CjpykA6d8SzbxnP
 AFLKc/Tg==
X-Received: by 2002:a05:622a:4d0e:b0:560:32a4:1c65 with SMTP id
 d75a77b69052e-5603ddaaee6mr8972371cf.33.1797366594924; 
 Tue, 15 Dec 2026 12:29:54 -0800 (PST)
X-Received: by 2002:a05:622a:4d0e:b0:560:32a4:1c65 with SMTP id
 d75a77b69052e-5603ddaaee6mr8972121cf.33.1797366594527; 
 Tue, 15 Dec 2026 12:29:54 -0800 (PST)
Received: from [10.111.129.99] ([212.136.9.21])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb165bsm11660366b.33.2026.12.15.12.29.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 12:29:53 -0800 (PST)
Message-ID: <8effde1b-a9e6-4f16-870c-c2366c7483f1@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 21:29:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/15] hw/dma/rc4030: rename the rc4030_dma typedef to
 Rc4030DMA
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-14-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208225801.1458801-14-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: e3IZdKkWw4Pc7PlyZe_iGSSym3Jvpdcq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4MSBTYWx0ZWRfX3BLKxJt5uGG2
 D/ANuQ8dOz82gTUnj/s9utV3XN6J+XKm86JueUXJt1ZSo1h0tPo9BTzTjeI+HflqSzrEEsReP2V
 Qw2ETNyu0RuXQc8pMEBK7hdq0w+90bs=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21a343 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=/bviTfK1dmy+WGcHzWQ0gg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4MSBTYWx0ZWRfXxBKvS7/nAIsJ
 95Ny+IV6tOmFoYQDIfkldIbRq1q308eDPoe7x/OyLMR09nNY9lxP3ajufAizMOMFaBbLdY/iIP9
 isKMIudCnuET4jh1htyDdkVf/k3mvq8Rkt5ucZ58zSu80AZGJSSBOItnb25ScDkDKJzU5FYUy00
 16Wl+an7nFzVytl5jglsNijD+56giirXpcjSMm5iKFQR3Ouk/ijZy6CR4JyQWDGbAn3ZThq4qiX
 cQwBtFufnRsNE3GM4hJ6hv1g1Sbos/HuPPvZ5B6LHNUzCvmLiT6b/QNV4FSsTt50kPYo6za1NSn
 sDC1HXnGBhHvRJfSRFMdAFwSmk5wG9OEf/GlKcC23Bj7ZOHxFv45pydzRaOxzEuBld69okmvJI+
 DYrMhS1hKb/0jbcraUJy5uPySH2YGoilN6XLnj+7a+BWqLo93gIwb5+W4G6Db5jnQl+17FCWE+i
 5DJrgZNCfGbWVxRrEBA==
X-Proofpoint-ORIG-GUID: e3IZdKkWw4Pc7PlyZe_iGSSym3Jvpdcq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150081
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

On 2026-12-08 23:57, Pierrick Bouvier wrote:
> Mostly a patch to satisfy checkpatch which is not happy to see
> rc4030_dma ** in next commit. Rename this typedef using the existing
> CamelCase convention.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/rc4030.c        | 12 ++++++------
>   hw/mips/jazz.c         |  2 +-
>   include/hw/mips/mips.h |  4 ++--
>   3 files changed, 9 insertions(+), 9 deletions(-)

That would be Rc4030Dma, anyway:

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

