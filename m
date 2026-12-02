Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8598606A329
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JxVXIXLI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FvoQ6tNt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhMa-000671-2w; Wed, 02 Dec 2026 05:15:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYhMY-00066A-DP
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:14:58 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYhMW-00037o-Q6
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:14:58 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B26q3ws4112031
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 10:14:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wH87twaRFVJ2HIMDsouZD+C+t1rKLsu7hpFvIkKoGhs=; b=JxVXIXLIFy2mPz1Y
 onhgAVSrw8dKj977Fp3UyUEjZKPzipIFnA2LqKFf17Gx6ENmCQHQNHpn8BGptmwW
 7zBV8w8ZJtCmRwLaW5/kknZ/I+M0+/1WqX9GyEEcHt4hqKd2nNv7bMWcEK59uooE
 bJDDWmPRIC16YQOh8d87/uVk4DDWTeERTYamTRFcf9kc+7BNzCyJUNr3UbOiA8Gc
 F1q9wPwOhO/fOfVFrrHYWDjs2omUBl1IpW19Mo7Pe0Omj+sgT2+6EY897zioURlG
 HeKldO1O/tk9MUuRMH9xun7TUlWMsO6nU3lmS3NFb8PZhmWvWwQtI4VsHvIgRyH3
 c3yl0w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vksdu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:14:54 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f2c0e6653so1170613085a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 02:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796206494; x=1796811294; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wH87twaRFVJ2HIMDsouZD+C+t1rKLsu7hpFvIkKoGhs=;
 b=FvoQ6tNtdKXQltJePsV1wOcK9lOt1Rfqt7w6ci5J/HT7gSYzGCpBGemSzXekSFl7TC
 bjJJe3EUEfpfPSmcWeZ7gEuBXV3CtPwrdB0D6a1dKZ4mv8W9Y1h6UCGzpSSuRyP2kPx6
 Sere+R16sa037/CpH6vlfYm/loWy418JxZ66zNojOtPunk9EYt4K8GDO+CgUu5G9uPbm
 zDXBAx6/WP/TinZfpmrwhJVN6rPceFc6z6n2NCBiu+b0Z1us5DOS0xRxbEXrJNXoVxOX
 3xqOMjBaldOB0j0wK6ljSG7D8/ahPOAaj/N+ZoLwNHZrlqOTz9co0wsBZ2EBTQrYXhzR
 XGWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206494; x=1796811294;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wH87twaRFVJ2HIMDsouZD+C+t1rKLsu7hpFvIkKoGhs=;
 b=Ln6EmJ1NPO3Epda/ohJpMmelZJPaJdabVV0Fe8DTwLQ7UqlNwuxqAvui8N2CwIPlj3
 XuYfclbmXa6Cc1KeHHwYMXSHHGlQBZ9ZC+HVp+o5SYPYTnYvDxNH5BSnTkSkY8Pt8NIP
 7c8XKxu5iQc3b05FfiMxlLr4YQ78AaLNU6QvLDFlg0gEwmEdIvMwK6iW9apBAYmOnCNw
 wpzWzLZMHPf6nIr9zQX3IjigRD5mMOY9JhEDjHOv1TMuN0BTWtNLsQwl8ko+h5UXADr7
 7GJ/J+e6oKzDXtgHx+pWAeCrkNgFzUxndw0hWAyDB1XyN/h94VP8/WQ1S+Gh9EoYC3Oz
 wcLw==
X-Forwarded-Encrypted: i=1;
 AL+hErGaAThKDVL50hMxSUH2TSCpArraosyuPTF45OF1XMvBGEZObVtMQib1iVW9pbDM02XwnpLkIUdJMcdq@nongnu.org
X-Gm-Message-State: APuU4Z+XbLQ+TfQDM18Vzl9uTWwlb6/Q0Vdove3qqswTCsz5tcoCDpsH
 szAv0coAOFbgOc4UpnOs9mzewySmP5K0EWTjcTlo8hDg7zOj3TKeqiHqw6uTSNWnEdiH6F/ZTti
 B1zWs/Iwr9RMDYAfdXurQKWt61RPf49/af/WnbAdXD/rDdXJQyQjRZhwflQ==
X-Gm-Gg: AZFdTZdYDVEJnsoWKet8SAxy2C6igH0xQBFRjwUcZNzliLP8kRb8MY3O049npUvqD+J
 zP4Bw/qT8MLSUTwCuXORpJNhw26h9MUNPz4rBARZrxlKcb4Jc9xqrgQxzpUeSJfPAscSgSpj6L2
 vnzlTk9F0m1dG0VTlxXGipl1fgVb6dMvxTAn+4CzVUiP27V0fs05IMA6GJfx2sn6lgVtxG12x1w
 +QmvdrKWB9XAdQKQPrUy1SADhL16L5CU3c+vj1G0dB3UPJYLzHdlUyL0EIoQDyHmrIg6UEOYGav
 otF8kh7SXqvyZNN368V6v47YfF5amLBTVfAZ3N2SMO5s/VQ2cG+Tkjpy4fBn/UFamMYCURp6veE
 yJkNnfjgjNphH77I28wICb5wXM3ibAKWwjlt9B/8tBIKCk7w1PIbkO+sCEJzZUKRseuH+QVgWp6
 hIH9GJSjiAJ2KylhXCCsEQVKT5e4tIPw==
X-Received: by 2002:a05:620a:5411:10b0:94a:4246:d608 with SMTP id
 af79cd13be357-94a4246d62amr1346435085a.15.1796206493882; 
 Wed, 02 Dec 2026 02:14:53 -0800 (PST)
X-Received: by 2002:a05:620a:5411:10b0:94a:4246:d608 with SMTP id
 af79cd13be357-94a4246d62amr1346433685a.15.1796206493545; 
 Wed, 02 Dec 2026 02:14:53 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm70839860f8f.25.2026.12.02.02.14.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 02:14:52 -0800 (PST)
Message-ID: <3df1b9fb-8ae2-4e98-bcdd-699b1ea3b4ad@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:14:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] hw/arm/virt: Use g_assert_not_reached() in
 virt_get_caches()
Content-Language: en-US
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Jonathan Cameron <jic23@kernel.org>, Bin Meng <bin.meng@processmission.com>
References: <20261202-virt-assert-not-reached-v2-1-d58f4b4ce276@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261202-virt-assert-not-reached-v2-1-d58f4b4ce276@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX1RB9am7iE0j0
 DEIOueyNGcGNf4xzSganagRyD7JCgfFYVdr7I3LdoNwf5Bky2nJolpFNPmeo0r+o6HbkCmPVEcz
 e1H23qzWUeCrvT67/b8eHEpfUzhftKr2NSLXXZRlUSnr+4Uika81ZAmTceMNKXVKJe28q4voQcy
 3s45Pb1ei60kQMEqR7tZCjOoMezRYXryaco4Xmyw3ZlcbnMWqC20bvc+1C1dheG1Tx+7MoNGEnv
 3BGoinITz4Qz8UhxXbmXjtZnOff4F8CxbiVOPkrCZqpq4BPQuKRM1ILwH01KGUh41+l5D9QEWvZ
 Mp7khcbdITzkhQR7C0I0UYrdPkuVs9HIi+OucymAEl04Xqms4Khy5Fja98DXryhYNUHvMulFL9+
 7u1x48r9huGOcFa5NR2OJQ62Dn4F583NzeGvjAlIc0gDnt7mHHblLo64AKnA+bPuvXIanc/64LO
 s2uPA8YxC+vZINR3mGg==
X-Proofpoint-ORIG-GUID: VRKwj6Z8yJbNEpUEkHxsrHElmJJxPvTp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX2f/sMt2P/Oyu
 K8XUT8nSCcYg/JRJxeNpHAEO/TJSYVik6rKp8UFhl4hCB7oM79fAJYHUZvHiJmk15oI4bDXNGmi
 L/tZSrsY25/aohUIwUgAt2bbP8E9UnE=
X-Proofpoint-GUID: VRKwj6Z8yJbNEpUEkHxsrHElmJJxPvTp
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fef9e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=FRSEYCzRAAAA:8 a=EUspDBNiAAAA:8
 a=w6LgPoCG6vIwv3AzfNwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040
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

On 2/12/26 03:01, Oscar Alejandro SÃ¡nchez Lucero wrote:
> Replace error_setg(&error_abort, ...) on an unreachable branch with
> g_assert_not_reached(), as documented in include/qapi/error.h.
> 
> In virt_get_caches(), clidr is never populated from a host CPU by any
> accelerator (and is explicitly forced to 0 under KVM). All non-zero
> CLIDR values come from static TCG CPU model definitions in target/arm/,
> which only encode valid CTYPE values 0-4, making the fallback branch for
> reserved encodings 5-7 unreachable.
> 
> Reviewed-by: Bin Meng <bin.meng@processmission.com>
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
> Changes in v2;
> - Explain in the commit message why CTYPE values 5-7 cannot occur in
>    virt_get_caches() (Jonathan Cameron).
> - Link to v1: https://lore.kernel.org/qemu-devel/20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com
> ---
>   hw/arm/virt.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

