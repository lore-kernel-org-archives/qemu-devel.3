Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568A1606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XnXSFGH1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJTbrnBj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3hL-0003Sr-J1; Mon, 30 Nov 2026 10:53:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3hK-0003PC-4Z
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:53:46 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3hI-0002Yp-Dr
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:53:45 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjvNW1406659
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:53:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 biN29hjJkE7adhU36qDE+OfFvLwuRqwr/UeN44hsbWQ=; b=XnXSFGH1qJftt/OG
 W1gI73JYqAzNoqygnhwY+wb+BxjqNyPnO7GNk+vZVXT7Uh9ih9FuvSfZ05OMfnQz
 b4AZfBwceKRmw7eS4GYoT1etFaWffLlKU1sBKkhgl+Tpa1pg1kidR1UqtOxbgk4T
 vLWQUDUIw+jNjIbbelVCKQL6Rm1H5BLKPV29YswXuxCnwNuGvMUkelSAZZ1Q8QJQ
 h5A8+94eXIGqjeqj0CX0aDjRy4TwYcxSnVlf3Lgb7iOMEiwxd882+Q74pglVXGRa
 xv5E2vTYxuQ95niZ5H9xgNAgPeJOP8lJBn5OG95RNR2SIGNunZvbxSa1IBcocPW9
 0BVB0g==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrj1w2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:53:42 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-5ec3e1921ecso6967934e0c.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796053940; x=1796658740; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=biN29hjJkE7adhU36qDE+OfFvLwuRqwr/UeN44hsbWQ=;
 b=kJTbrnBjxWefSTuARQzttLOFgEkwO23QAE2IgbmK3oyY4+ps0i//FDHRl9p+ciOSNT
 zLv3VsmTlO0SU4UYcKU8ogC/lboeOakWLQ1YixI5EvT4trI694AJOf+5xnPJUO1LCK/a
 tw1nMuQ43cw+qYFgAsYVeUkzS2MSw0RlA8+VfLBn8MEEawre5GM8npnl917vRhq75dT9
 p1nRVc5AUNacHJTPEDSH9oDt8hlLUf/H0hSFNON/CBDaVtYy7Pe2JSbhqtKyS3xlJd8M
 0+MYxW9iWtkzwt3e/tJg2zHxIHLQ5mnHNeaWBOqaw6mwH0c/wRuaWaW1S3IDg6g4UTwV
 0zKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796053940; x=1796658740;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=biN29hjJkE7adhU36qDE+OfFvLwuRqwr/UeN44hsbWQ=;
 b=gf9O3Sh0LEsv11yoo+8g40q19T1CqjtxrwAvtnpTJqHqFnfRjWessatouyc5/9+thJ
 gsVgGcxThEw42CvfYCevmgK/i92pGyv2MUWGYHrEnkI7NxvDb2W1XfAB/JkKtuK2IGUI
 j6nu6epAsi08QKy94ukkI7lDoamIR+m1fjQeVCcdPgDZ97YvnWSNTce10UwSC0WcOAN2
 dwbwnmlfn3tNLuhiPC/yfhvo2GL8GuAwOI12FwRzAf1zgT5famQr9aVlOSJd2YwgY2nY
 7dwRbdWa5vPYZgR3YhXXBTkv4LzfooYLGSmBmqr14eUu5z9wIiUPKtWurAM+lkg6sZHQ
 LCJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGMCAb8Vf2OohK5ekGd7w4eo/HtKKJ+7abc6gQkdZdIRVH0VWFYY85pBFDVSIxrEV0PZ2mpkk7LQfTN@nongnu.org
X-Gm-Message-State: APuU4Z+azFuS7Vyj2ZwY81BOmsmW0aeZbB9N0hu9AeqtSrJo+YZgZwCD
 OkaaPjtXRFK6fGaH1H2yZ9ekYrzW4W+CLEqWtVnz/+s6zxB/R0Sj3ffR/DPpogmFq935k9ZGiAb
 bnKfHvrd40xBUr1NwT32Ek/lH13NgQH22TfBQgIM8baU6AiR/buj4MTCvQQ==
X-Gm-Gg: AZFdTZe2Iq5VXZzcBk0nWHbiw1/6uiVcvVqXXGFs8+p0Hf1xC0ezm9jVHbufes2zNRN
 vYysB6lNzxddL5NuNH6VsIST+cDfOwAbd9WcByn0lhKSHig59GpNju5o5EqFzH8h+h2UyJQdGbD
 JToa3bMHekjv+bt/dppw8Q5ORaJJpFB6M+nugHt9m9IuMR679rZouqoeXnVCW2fe5vSN0BuNSWM
 JlgDjP7IHqjzNoaQp32mMUmwp1BpIdWP6E58hsTmx3cwqalNu7ZboyG3hqyvl2NH5lTfj4P6n16
 ZwdJ3n9hL1yfq8BJqKE/pFfyTH3x8hDz6Ffxd3e4dC+DT+dj2fUgUM4hhBxk0YewumjwghRlatF
 99qfzA+PTctEbpf4NYZs/IeSpYdV3JvPIW/HhMhwlNuGjbDSqW8KD2NhD62TzzjbwfVBBsle8G4
 BWLSNCtQr4jlNpvx2thSEopfRJnAbKI+8=
X-Received: by 2002:ac5:cf1d:0:b0:5ed:e8fc:b13c with SMTP id
 71dfb90a1353d-5ee8261f236mr11233574e0c.8.1796053939995; 
 Mon, 30 Nov 2026 07:52:19 -0800 (PST)
X-Received: by 2002:ac5:cf1d:0:b0:5ed:e8fc:b13c with SMTP id
 71dfb90a1353d-5ee8261f236mr11233534e0c.8.1796053939157; 
 Mon, 30 Nov 2026 07:52:19 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853ca452sm895798455e9.15.2026.11.30.07.52.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 07:52:18 -0800 (PST)
Message-ID: <9f89b34e-9a32-4ee8-85c1-6fef7edea491@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:52:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2 1/3] hw/misc/mac_via: register VM change state
 handler once
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Laurent Vivier <laurent@vivier.eu>, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-block@nongnu.org,
 qemu-ppc@nongnu.org
References: <20261127144439.627586-1-peter.maydell@linaro.org>
 <20261127144439.627586-2-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261127144439.627586-2-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX5qGTgbSIn6Ih
 nPKw8bcQISIh6TNlGLFa7d9X4SncphCt+hfxe0TCkAwU8rPOUvyRuO6WSRc0+f5ZOfXqjSKmC8k
 aChXuV0e/EN5CL5Yckt9j4bb88SxdtiDbZlz8uL3AMscTO6hKf+BQignQVUqKCUA45xC2fJneiz
 7KYrfk4KLR7P4t0zMOQO8755vSI462pT2fUJs5ky2kQSqOVLQk56SaAXLRRkuP/eefj/oEBR5Ta
 EgrBVWv5DjEFrW2GR/Bqe7bEaFrn4CvmJ2jPm99bxSIlGXHqPb0eTTBeU7GfaNoWk1eqEVrkzZO
 hyyxTKQ+5DkUuaYDkfPwTVSrf9DTpsMrs6amAUcx+sfaUU0HyUfIwJS+72wP0g76t8PQxjS3GBi
 zQZwPMM9bUfmJ0VvmYzhFxHfryt7phyqz+sHHxi1WXH8b9hR2kURFx9P7XiUVYGcFm2I+Av7lc5
 AsxOaCFjkj+l6KpasUw==
X-Proofpoint-ORIG-GUID: zZKY8ZYRlqOwrUgx7-6KsCJq-llkg67o
X-Proofpoint-GUID: zZKY8ZYRlqOwrUgx7-6KsCJq-llkg67o
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d9c06 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=nduAlACe2qzP6_SDP94A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX2KXaXQ0P46HX
 gqGZ9QMNWhrFfzDPkJSDaNP6qRyuRyenvhVbbpdw121TlBqpwX6FujNTaGt8KsCGkB+mJ6eQfzF
 ltAEhdj7oavhU4pbTfBCSAPOJO1Yk2I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300063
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
> In the mac_via post-load function we register a VM change state
> handler callback, which is a one-shot (it deletes itself when run).
> 
> However, loading twice before the VM resumes means the post_load hook
> adds the handler again, overwriting the old v1s->vmstate.  This can
> result in a use-after-free on resume because the first-registered
> callback does not delete itself (which is permitted) but the
> second-registered callback (which is not).
> 
> Follow the pattern used by vapic.c and only register the callback
> if it has not already been registered.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: eb064db94ccd62f054 ("q800: add a block backend to the PRAM")
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   hw/misc/mac_via.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/misc/mac_via.c b/hw/misc/mac_via.c
> index 26ee230dcc4..dfc7d304ffc 100644
> --- a/hw/misc/mac_via.c
> +++ b/hw/misc/mac_via.c
> @@ -1192,7 +1192,7 @@ static int via1_post_load(void *opaque, int version_id)
>   {
>       MOS6522Q800VIA1State *v1s = MOS6522_Q800_VIA1(opaque);
>   
> -    if (v1s->blk) {
> +    if (v1s->blk && !v1s->vmstate) {
>           v1s->vmstate = qemu_add_vm_change_state_handler(
>                              via1_postload_update_cb, v1s);
>       }

The logic is a bit convoluted. Why do we call
qemu_del_vm_change_state_handler in the handler, and
clear vmstate there?
Can't we just call pram_update in via1_postload_update_cb,
eventually checking v1s->blk.
Where should qemu_del_vm_change_state_handler be called?

Anyway,
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>


