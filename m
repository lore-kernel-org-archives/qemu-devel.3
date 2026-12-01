Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8FC606A32C
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SrikMd3e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkHTOBwA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYRTC-00082E-Jh; Tue, 01 Dec 2026 12:16:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYRTB-00081x-27
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:16:45 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYRT8-0007bb-6s
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:16:43 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1F7bKC283967
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 17:16:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QOR3Ij/24HXk95LnDn+y3YtoUUk//24kil6FzYEbuAU=; b=SrikMd3e3jdY3iCR
 urSh5DSz3+35YNnNui6VrnDMFSBYRq+YRgIDGw1PJs8xQspASsUIxL2MJQkU1D6f
 SjdlMqBBaVHu6huoNhtfYOcHLknMnnauuqxrfzSdXpUz7K3C+qAm7NEFfBQM+Z5y
 g42q3Qpk1LXsTZThyNEy8ZBAQ49YERfO4HZzeWELuX2JgE3/Ls6EGVGnuNizstdV
 UXQ0j/35jMueywFfAEn1EsT92jfKvWP/qLynRbjWOPGrdWLDpRkmBRDXaX8/WIbZ
 RuFqfAdHTz7UCQMeu8XXCO/DXRmQa+ZsPzq2Zo6yK2zhylnYzWSBvUMN0SEdrHNf
 EtW5DQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng2bn1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 17:16:37 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b3b74c495dso184213327b3.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 09:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796145397; x=1796750197; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QOR3Ij/24HXk95LnDn+y3YtoUUk//24kil6FzYEbuAU=;
 b=VkHTOBwAC3w5hqeeVKsUwAWlw+k7VyfgCOFfqei0qexaU1X6uSfQePAxk5IBjW1Ejm
 CbEjE5XSMLOWf6qrhMGJGaMtCf1U/WwwCOSjtN+hhIOrQXXrBKeP9eGaHvN2pgKe/yEt
 j2xNTP/qJseFXHyBBKahU3++0P1Z9VSFfLIFyaptoRb7zlRrUK7DeAj/GSwOzNoT3S9Y
 L4sToiKNBKB9gGUGHIxo+b9sTDAy359eauhn6c10PYDUF978IX1s5M2P99bbDc4vAHrF
 JxXC/Y9yl0Hct1hX2vQxJUNjuSbgJBl8UpWuIZoNwnQpUBXpik00RCOMcELa975HUVtE
 6s7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796145397; x=1796750197;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QOR3Ij/24HXk95LnDn+y3YtoUUk//24kil6FzYEbuAU=;
 b=iWClwj0rsnw4M3QHUbTxAhUM5h9FE/eHfXXE7iNFEyNsZhFNz4fFccj2LqBb44cdy1
 rKpuU+/pq4CQcVufWq+xW+2eumbFQjzD5biwdiwNA5BUBdAP24MKgIDAATlI/yXrhJz/
 EuxlKs93i/ZYkTu/ipnRYOjm/IOZp4rcNwSkrgSzRu09jxnrgfWlPi2jd2S55klQP3HA
 P1dgfoEb9LZAxIklNag3bdw1BzgtC6XZRfS4O7AQQ/xTFqt0ZFqYrOeqi40jIYfcTKcO
 m/RNaZ7ZT+mF1UTly7w3i9fAV12gV1VAapp/W7Q7N8lscCN4gbxEp9YxRlyjjQKv347o
 qMlg==
X-Forwarded-Encrypted: i=1;
 AL+hErF+ZJ4aq0n8+yLusfeRWusHNu70VHd1r5wYE9AZ1n4VRS4KqoDLqDol4FQ/CyKtknPc0/ay49TaATHi@nongnu.org
X-Gm-Message-State: APuU4Z9N76+ItmeKQ61b8Afl2XhXSdKPfaHI9ZhRyqNB48wSWNiSuJwA
 44Fj2IkSWhYWzCSZoFXdodkicae8jhliIFmMUvJwXOZM+wbmn3+DZnOb/TUt5KKWKDNhFQD7/Lk
 kP5XcNsDddAxCFlqaFCHI+ZwD55PCA5WTGzzVgO8VPVE/GjZx5ECRKCfTMwNbHuq9YQ==
X-Gm-Gg: AZFdTZc8UA/OnshkqJ8oFuanlhLB0YBQDVPxc7mPgv2+ba73hh2te11A52V46NIQVRt
 LEWwmVFBd7tgpx1l0cUUr7XNv8CjAxZrC0solDX8vMsZpcHHKFzJp7wZroH2NFgQJBbpbR+5MgG
 LzxOjBGIRqREzA5s05acQ8Hz+N6zK3Gti1afAbBDKS8itpVAVRLz6oL6aKVHPpMh4UwJWQjkQCI
 HKAqbJ0G/BM5/RtKCy2jjqjE1KQ5gnbillKTfPjwHfFgGsusGmX2j4rvgvCg28thHoAITWY+NlH
 Isfz+pr8XqXWdvtJrv7LNRTND3ujCIqLNZZHVfPsrpgYBTKm4fKxkKVuQg2d15cO3rxXUiFSQgb
 XsSOEkStV9krhC14NRfMcOxQp7uX5hZzBHnARwIkdk3hn0E5EfB9hb+PSC/Unr+3rFfGpFKGWJx
 6jrBZ72sV6BrvJ30sH/1ud4exB0b4MUQ==
X-Received: by 2002:a05:690c:2a83:b0:8b3:5a91:61ce with SMTP id
 00721157ae682-8b52031b979mr145747997b3.13.1796145396843; 
 Tue, 01 Dec 2026 09:16:36 -0800 (PST)
X-Received: by 2002:a05:690c:2a83:b0:8b3:5a91:61ce with SMTP id
 00721157ae682-8b52031b979mr145747737b3.13.1796145396310; 
 Tue, 01 Dec 2026 09:16:36 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b2c9sm74487757f8f.31.2026.12.01.09.16.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 09:16:35 -0800 (PST)
Message-ID: <e7de7d64-7fcc-4228-8a34-363812a8e8bc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 18:16:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/intc/arm_gicv5: Make lpi_cache hash value be L2 ISTE, 
 not pointer to it
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
References: <20261201113633.1083586-1-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261201113633.1083586-1-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: sgYhAbIQoOqg7Vc0ODbrBhEeu_ZvAUbx
X-Proofpoint-GUID: sgYhAbIQoOqg7Vc0ODbrBhEeu_ZvAUbx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX60KlfyLbuL5G
 E6EVAZk9vq7fAF8ji/02KfKaIT8itNMiVclSJj6tjgAHoxSaasNUMoEbL4P6wwhOJ/4bgRuXV8V
 3fgX7Su5Gs6zbEQPvFyAZGeSsu5q4wEMHUngCpTCd8pmRKAjT2seqKhOqtqzAKvBQbEnRYXRyrA
 ztx7gvL8PDJ0uZohmZa43SLiq1tB7KmJP4qsBdIkSTy9f57/CWM9QPt0lEH9De8PLYmgVPMZmp4
 yZNdGuB7pKu9Byb6nh4eIpN8zGuaVRJhljoXU6HYE9+gK1YkeUPz5PMk9J9ZM53IkJBzt63YxNQ
 jQur6AbKsZtgMcpBTRhxI7I74h8tmWbabQlPUYfPDD3kKVA6W5CuIkPipt0yDWc2mYojZWpQ4lf
 CrXAn0G/nVV4pv6UuIUMZcPFhgIvyaU4/CPGOWEx7CXPEyulx62eicv9p8gVcUOa5wSo62Mku/5
 r0xtU9B5YE4JHbA35hw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX5Kc+o76JbKQl
 Sn+kCgRLaFQLefwpSXzU4cU/heRBMd5J1iwvXuoPc+0F+ul/xCm2rTyVbqCiZdDZTHmWMTSp3UB
 k6YfiglimYadkyWY/ih8x3IIkaL8MDY=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f00f5 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=ey6N4KfJh6ME9jKyWf0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010068
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/12/26 12:36, Peter Maydell wrote:
> The GICv5 model uses a hashtable to cache the L2 ISTE words for
> interrupts which are currently pending.  For this hashtable, the keys
> are GINT_TO_POINTER of the interrupt ID, and the values are pointers
> to allocated memory containing the L2 ISTE value.
> 
> Because the L2 ISTE value is only 32 bits, we can avoid the memory
> allocations by having the values be GINT_TO_POINTER of the L2 ISTE.
> 
> If we ever wanted to use the architecturally permitted option to
> store implementation-specific metadata in guest memory in an L2 ISTE
> (which makes L2 ISTEs bigger than 32 bits) then we would need to
> return to having hash values be pointers to allocated memory, but it
> is unlikely that QEMU's implementation will ever need to do that.
> 
> Suggested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
> This for-12.0 patch cleans something up that Philippe pointed
> out during code review of a GICv5 bugfix patch.
> ---
>   hw/intc/arm_gicv5.c | 67 ++++++++++++++++++++-------------------------
>   1 file changed, 30 insertions(+), 37 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Thanks!

