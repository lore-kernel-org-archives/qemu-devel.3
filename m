Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712E0606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ch6LLR+k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XhgIf4xr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3hp-0004K4-6h; Mon, 30 Nov 2026 10:54:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3hn-0004GP-K2
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:54:15 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3hm-00048u-3H
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:54:15 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjuEw2696829
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Jixb639/8Ro83ICoRNehBNUN7V/icoAv+TwzMcYVSrs=; b=ch6LLR+krYLM6VK2
 Ct4rLDbjTc/98sHxx+x57TZFsksmrcTl5KiXhYFGuTuZAJJ33hFYUt/W422YeYFe
 ygEzFzqcXGj3rpq/AEHrvo9wIv2fjGP7dpiNf82C4Yl/cm6bT+W4fUSA1JDt3loo
 HzEnOmsaQQpGyeLcibeqA4NmZsif7Wk7zxMA1T/Q2qOe3fd6+wD+cD4itarD5Gc3
 k7Y6LtteyaSzElaZ0RHoOZaZQtpOCRq6Q8gldSakg2DEdbpMp0+Os0ANT5tGk2Qk
 29Lx7PWjH/Ga8FqnKX6oyyTauiiUE7GL0in8S2+8K96KpqagqYIWEgGiFaJtFqIP
 R0cxHg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hb6n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:54:12 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id
 71dfb90a1353d-5ece56bfeadso7250302e0c.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796054052; x=1796658852; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jixb639/8Ro83ICoRNehBNUN7V/icoAv+TwzMcYVSrs=;
 b=XhgIf4xr4jGq5+wiWvCb7B5vlO+/JyLhd7mkne4Bivpwp908r66VwCK1wH5X36/2Y3
 G6era6uHZFSgK8G7KaLlQp31VOdiknD7kQ1OB1f83YHqnXB/KMb3XhRI9Ykgqvkdihbb
 wVZjowDCbSSrBZCKopsQHsVNwwA3zWMTTvivz+JYFfEjiwZuqPKF+ml6mh8NSqw7Q2Yr
 w7/jx6u4TUQYRv1LA9sE3/znpcVehLJlgmeGIL3T+Vg2YubAWw+bMtkEKJsT3Tviz5UD
 BQ7uSxvfCsaM8X1flQeCdgNCYQZrwMSo4DeMrvlCfrHpywxukmEgznfpN8pFTsgvf/Hy
 mVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796054052; x=1796658852;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jixb639/8Ro83ICoRNehBNUN7V/icoAv+TwzMcYVSrs=;
 b=PKjuOBgH3hr6Dn6Sew3ZX7vpszF1L68cHx4uWp+IlOdp2yHqx98j0pGG3nnv5bRWX2
 T71/kE2jqEyBZU1FrrT5YFAj7aV3XxtiYU9hz0mZoS81kTWYcR1Cr7CwUNnixPqOoM5n
 KhnIb1Z1mMvim88VodkB1tfrB7qXlqlNnrEFcGB3HCDOHUdiCyAtPHi4ozIkf2s7orsC
 3hMWgsl6t/qD4X2s6lJLVUgIl483/m7qgGwfKMyZEPcFNjoXzMFpWsk9yg5xLA5Sk9dK
 zZE44tTpRcsbWuQ8sCDPlDqL7vcE7AZWiwT97KKqMgxQIno5yjG0jhOjms28KyMG28GQ
 H6Uw==
X-Forwarded-Encrypted: i=1;
 AL+hErEsxmWerAQubjFOmmB4h2/7eX7ypZUovwkR7AtXP4zm2CX8mraEYEaRk/n0ry8uDMpGz8S8Z75j6woP@nongnu.org
X-Gm-Message-State: APuU4Z82UDaEpPGhPkr4m7VzI3176UQpjYz00P84bVNqxt8kyJgXm0XJ
 AXX9+NX0LTEHFDhTsZAtprqaffKZQVNz5diAm6zXz76y3UBBUq0O57YwphKA9WAqb7jfcaQeRN3
 kQetp7swk1qw/kZ9rN8FwJaPg7U0Kpqixgq1eA1SUM0f5SQ1ecHVLyGrqXQ==
X-Gm-Gg: AZFdTZeb0WPtmg0RlEZtJBCsgft7S+l7vYITyZIsmzzGlG16aU+ZhAC2lvuWu2HAMkX
 /NzZr1mgVDnZBuO1NE+6mgrj+sCZ7cxZp5l1bIqao4Eu4Us54TB9Ro5b5rV4W8j1vrnjUvpaEMe
 vAhixDemJp4YMo9KEYTUiteHhGqIKTQYVfS4d43Mr4kSLwYnjRfviwglP4KWvTSdHAWWVjcbTjr
 T2p0rcDXyMsUrlKtMMjvScNposx+i85woHLHXd/+jBn/oC0daiXjVxJywEggPG0TctWBF99zYsq
 GEBW2Rw84PR6OhbcB+7Fh4KBAoZhhbeMDa1HZZeTKnC+E0rAzG7NeMeVROLWuh2K0AF+kNf3r5u
 IHLZuCI1741FbmkTheTolaxFDodyeqIojAvGSDs9kVytyZbFANqf4rzZR4qiYEXupaMil3wfGhq
 +HQNpWkIcnThRxIYtX3o9IS1FmRLFuLsE=
X-Received: by 2002:a05:6122:4d0e:b0:5c9:ae70:e784 with SMTP id
 71dfb90a1353d-5ee8adf32e1mr19475755e0c.3.1796054052265; 
 Mon, 30 Nov 2026 07:54:12 -0800 (PST)
X-Received: by 2002:a05:6122:4d0e:b0:5c9:ae70:e784 with SMTP id
 71dfb90a1353d-5ee8adf32e1mr19475704e0c.3.1796054051786; 
 Mon, 30 Nov 2026 07:54:11 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb97e5356sm275857165e9.4.2026.11.30.07.54.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 07:54:11 -0800 (PST)
Message-ID: <94ad4c92-e6e4-41cb-a260-d8019b9be8ff@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:54:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] hw/i386: Remove the code of the obsolete pc-q35-4.1
 and pc-i440fx-4.1 machines
Content-Language: en-US
To: Thomas Huth <thuth@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Zhao Liu <zhao1.liu@intel.com>
References: <20261127144059.278754-1-thuth@redhat.com>
 <20261127144059.278754-2-thuth@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261127144059.278754-2-thuth@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXyaHCMJ4vi/nF
 yxg/Fgdjs5WsVUdTKMYq+r527aLgZ0ZfTVydkppo+56fDsmgNRGmDWigjzAc9Xq8OcVgBgMrF/g
 l52FBnNSe4x31PFptLrjvsZwUxDiBKQ=
X-Proofpoint-ORIG-GUID: iJgESx9FHgHnjcqGXw2IiMt1sUkzhZy0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXwU4tNEW7d1aw
 JNc5V1HmvLAbqJ971sVjYBZtqcerPQGVBHKyw+FnlRCLEn4s2sfNo0uUA9wVsqhclxjIgZwbi1N
 9b3bB1t5696VktuU32dLi9fxbC9YjEUjd0HhPpc1MQyvlIRbJNeYuQK/vMJjQFtupJBsODQgCsc
 aRaqG7Ldl3MYrNl7DdTE6ciOyUWXloiyTqpnaFCnR4Ao7feYeMiOUpPEbjUdNOKX5NWl0dmnMd2
 wfYItMmWfI3RyCMLvz9FT8vjlcN82Wrt/4Ggmv2+47a4qwa6oC+wsuPXEvhEzdmrDEW5eFn8uNQ
 b8m3V9lk7Jl0DxYLdiP05FyIdDyU9q5t+WFejJwP2nNDRGPFAmPI9tWmKp3h2HU7EDm+QRGDHpX
 2sSHsfYYvynSzNrFGsxos/Dq02tm2Y4ApTe1w3nY4DqUwf7y4suJA89C3X91VH1BK3gvRQwZJuz
 K2vp4A+KGdbsl5fkDVA==
X-Proofpoint-GUID: iJgESx9FHgHnjcqGXw2IiMt1sUkzhZy0
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d9c24 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=437eEJfPw-0N07-mBM0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300063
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/26 15:40, Thomas Huth wrote:
> These machines have been disabled already since they are older
> than 6 years. Let's clean up the related code now.
> 
> Signed-off-by: Thomas Huth <thuth@redhat.com>
> ---
>   include/hw/i386/pc.h | 3 ---
>   hw/i386/pc.c         | 3 ---
>   hw/i386/pc_piix.c    | 9 ---------
>   hw/i386/pc_q35.c     | 9 ---------
>   4 files changed, 24 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

