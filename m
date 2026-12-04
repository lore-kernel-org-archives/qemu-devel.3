Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45E3606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XovubNeu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZMBA3xwX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQIE-0007TD-OW; Fri, 04 Dec 2026 05:13:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZQIC-0007Ss-Kc
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:13:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZQIA-0003fg-Mi
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:13:28 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B45GILC2911628
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 10:13:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 n6Kh2HmGXQhoWKDTUCl2FacHnZu5mJC9ImoWNQRMMso=; b=XovubNeu3ZojuCoB
 MASNwwIZZBWTVX3PUfuQJ/8GrDWnBhO71KXGnbTo0hbdhig83ZD5GeMkhoIwBPX1
 5t20gwpa8dFOB3cGR1JNdir+8T+UUFW9zrp9Re6lvBTRHXJ1PuBPmrd6j7Mi9fD7
 8/D4+dmwliBchKnFvcRLWHfa+670w8uD86eNaRN/pWHZwPeMNxh+vKsLjciJutVC
 eBMSXcpdwFYEf/CYadZD7z+42NG5HJbAYfd7KI75OSACS1hvbE/BbDZYOF0P/4ly
 IRny5zaVQl/TEEtJdZBQfX0hkA7qm9sqKVh5mWd6lRJ76lSAn77G++KyNdO6Ru3x
 oK5P+g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qrv3q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 10:13:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f32050e72so199943885a.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 02:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796379201; x=1796984001; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=n6Kh2HmGXQhoWKDTUCl2FacHnZu5mJC9ImoWNQRMMso=;
 b=ZMBA3xwXIJxt1vAKF+kA/0J2j1T5BZ/nTf2Ry7dsWs2Dx7xRoDkNSA3Uw/J5qmqa3H
 QY/fgmtAaVERTxq821+zY1yKLNilS+jG2dNBy/21MDaxHd9Fl+OHNm2c7VBtVZJb9wRW
 JVFbtW8gu9RY53LMa1OLYdUk6Y+BhtCKIYUE4O2QSW9WLOBn0RZmRJ3qHiU34imh8r7R
 RjxgvrbAqim+iVRfJdcmmVbikZLR/8HoKl8ytEIjbkNKUncU8jHX4bGrfH43lT8XKnrm
 aOoTE1+P7ViWeiWGM5dpVkGC6oQLcYvRiwfiTjyRmtw9Nqnl/pxLzGAtzDJ2+SNDrtdg
 FStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796379201; x=1796984001;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n6Kh2HmGXQhoWKDTUCl2FacHnZu5mJC9ImoWNQRMMso=;
 b=14XhK/cYywnwdqpaDgxUXdtu1x3tIzOJypGa7V0YKyM6R/iFfpcZ4LnGorYR43TLJc
 +nnv8iaOMJ7Mwp8BswWLC5aIe2NoFvfmHZYGM2w1sOCBpefR/EXK/mcKxOpIxxUwYWuO
 DL5sW3MFj50NjpP4A7c/y+I7bkInxAK4qdtBGnoZF0CTW4gj2bK14Q69PcPrroA7PDHe
 k5pLOl64ACIIHz9QOuQlyyc3NJp0Kx/aBYRP07Q3Z8u3t/6fgKIBMDGmAMu/iFdlbrHJ
 ylRgB5mAhuqBE4G+kvnPwkek8n+S2gimyhCbGhkrngloGmrPgkI0fA4M3qJdeAou5ToT
 G30w==
X-Forwarded-Encrypted: i=1;
 AL+hErG2lMMddAZvH64QJuTq8sCHyB6SBTq/y3jCwPS7zbItUh+1XonjAYDUwPXzQQEEtNQ7jVyB3QHGWVJA@nongnu.org
X-Gm-Message-State: APuU4Z9m+Rp6eY7hdVdRXeM74OUmRNUg8wppHxXuLfBM8HeT6QQACuP1
 T2dagwSYvWP+bEQkFLDwHGpJspivCpG96VN10TPAo2W17GafngwXED4QO9cayHWhp4VlpzICVCY
 oxawLV89prCNgfPb0FE+WxS7z+f20wY709MT3+eStDQoKAtSaIHcmL3mL/w==
X-Gm-Gg: AZFdTZc+oxzOObtmsF8o4pFUaM6zTl+HI//sFpBNspBdS0cmIm43lAAgyQG2r/SvqDp
 SlzaSvJC1pE3tb6sPrfRtiVA+OFLjmwDsx2NOKIaceak+fncwLh1JXfbArxjm4NpYOZx5P6umgo
 PHJ4r67BmMFBjc1R9v743asUHo/WlOtGsR5GQYVzhcxhgUhNRRJRpm6Fn1ETvjeqIofAIv2YvIB
 CVV9KYzqJLY0AZE5hIDNa6QGOoyH9TPs0USbjIpYdi2Lsbtn05y8wHmKb7lmOo4ICLkPDancYw3
 LzOAG2j40tWy3k+dkyqiJoTjfDHqWTqcGYc1QOVMOmNKM/gu73uw6tm+jZl89ZOrmM/5TkLkE1F
 f4ejxOq7Bx4MmccjhLxRj+6JtxX5Ud4JaJe57qHGIBWS68fojiTQTI40zZ+4F0y/IfxzaqM3vsR
 hcxyGpjRB8oH45qYNffA==
X-Received: by 2002:a05:620a:27d6:b0:93e:7dfa:2f3f with SMTP id
 af79cd13be357-94a82e196a4mr212421585a.62.1796379200669; 
 Fri, 04 Dec 2026 02:13:20 -0800 (PST)
X-Received: by 2002:a05:620a:27d6:b0:93e:7dfa:2f3f with SMTP id
 af79cd13be357-94a82e196a4mr212416785a.62.1796379199762; 
 Fri, 04 Dec 2026 02:13:19 -0800 (PST)
Received: from [10.60.206.224] (197.153.128.77.rev.sfr.net. [77.128.153.197])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea297f3fsm39858515e9.1.2026.12.04.02.13.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 02:13:18 -0800 (PST)
Message-ID: <19a2aa06-8e28-47dc-ad8a-1d81ec5b047a@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 11:13:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2?] hw/usb/ccid-card-emulated: Avoid fixed sized
 buffer for option processing
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
References: <20261203160413.1857735-1-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261203160413.1857735-1-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b129241 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=3PGnfVE6aMqSbrjLu2aZqA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=2OjgDUmBihQb5WMb22wA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX3EAWTpifj1AE
 zzGF5er7ZdZyY2XypzDQTVsNEINvdCGRKbZoPFw+BtNWqzvMDzhGl7X6ah7raq0esUD0uEz9N49
 QOcPa6ZWKEuJimwhdyOOmbPt01RUOsJcG+AsZ//+E6/4pcGwCfUgTrgjbGU2W4eTHRjMutflMGV
 V/9oqVYbIAYoaI9gb5SxDj4GXjHCVl1PfL7QC8tB5dcdVxtR30jh6/lDx70eqM7fBe8Woc9OWhc
 CvjntmOPLad4IgcdPQXMnqLXDc20qZi7N7HtfifxngKUrzy3gJcnO/+Ego9ntbHoQFeLbKAO52+
 /3SMRVK3LhpQhQUlX+AC7jlmnhLMyoWwLmhltiw51qawPmghI5BokF+COFiMM6+J3ChnX+cd2uh
 yi2P95ULmAzXiPUrC7q+X+6Rozpn4tNgq9B07wEbshHL8Qo/Tgd0dHYXs7bTiAbiz2gWtO88f6P
 QXmw/apayprZImYQdcg==
X-Proofpoint-ORIG-GUID: f86gLxZz6tKG6f4GRpRgr7DR4x7hkhmT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX2DQn5l0g7OWe
 CZrTE/ymF8sVvX5QpXsBeIgfdvh6LKsfNMuACzVhdleLw3/lCKoYzvYg+QoyI3E0SwQzQBFlG1D
 cWcGdD2ghEvA+oHz/oBYC4Xa1iACOfU=
X-Proofpoint-GUID: f86gLxZz6tKG6f4GRpRgr7DR4x7hkhmT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040040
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 3/12/26 17:04, Peter Maydell wrote:
> emulated_initialize_vcard_from_certificates() construct an argument
> string for libcacard based on the CERTIFICATES_ARGS_TEMPLATE
> format string. It uses a 200 byte buffer for this. Since it uses
> snprintf() this doesn't overflow if the user passes a long
> directory string, but it will be truncated. Not only will this
> fail to do what the user asked, it will also cause libcacard to
> try to allocate a very large buffer, because it is not careful
> in its option string parsing when it's looking for a sub-option
> terminator character that isn't present.
> 
> For a command line like
>   qemu-system-x86_64 -serial stdio -display none -vga none -machine q35 \
>     -cpu Nehalem -m 1G -usb -device usb-ccid \
>     -device ccid-card-emulated,backend=certificates,db=sql:/home/pm215/qemu/build/x86-tgt-san-dbg/tests/functional/x86_64/test_ccid_emulated.CCIDEmulatedTest.test_ccid/scratch/certs,cert1=id-cert,cert2=signing-cert,cert3=encryption-cert
> 
> emul_args is the truncated string
>    "db=\"sql:/home/pm215/qemu/build/x86-tgt-san-dbg/tests/functional/x86_64/test_ccid_emulated.CCIDEmulatedTest.test_ccid/scratch/certs\" use_hw=no soft=(,Virtual Reader,CAC,,id-cert,signing-cert,encrypti\000"
> 
> and the address sanitizer complains:
> 
> ==1738272==ERROR: AddressSanitizer: requested allocation size 0xffff8000123d3923 (0xffff8000123d4928 after adjustments for alignment, red zones etc.) exceeds maximum supported size of 0x10000000000 (thread T0)
> [Detaching after fork from child process 1738297]
>      #0 0x55555769c5e3 in malloc (/home/pm215/qemu/build/x86-tgt-san-dbg/qemu-system-x86_64+0x21485e3) (BuildId: b25d287eb5d26e4d61d6b02c69801354717b3c6c)
>      #1 0x7ffff7119b79 in g_malloc /usr/src/glib2.0-2.80.0-6ubuntu3.10/debian/build/deb/../../../glib/gmem.c:100:13
>      #2 0x7ffff712fa87 in g_strndup /usr/src/glib2.0-2.80.0-6ubuntu3.10/debian/build/deb/../../../glib/gstrfuncs.c:419:17
>      #3 0x7ffff5e2099f in vcard_emul_options (/lib/x86_64-linux-gnu/libcacard.so.0+0xb99f) (BuildId: 6339b327365bc4d2e4a31ab390cac012fc67fa9f)
>      #4 0x55555938dfdd in emulated_initialize_vcard_from_certificates /home/pm215/qemu/build/x86-tgt-san-dbg/../../hw/usb/ccid-card-emulated.c:447:15
>      #5 0x55555938c236 in emulated_realize /home/pm215/qemu/build/x86-tgt-san-dbg/../../hw/usb/ccid-card-emulated.c:518:19
>      #6 0x555558ca6da7 in ccid_card_realize /home/pm215/qemu/build/x86-tgt-san-dbg/../../hw/usb/dev-smartcard-reader.c:1533:9
> 
> Use g_strdup_printf() instead.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: 585738a6e62eb5 ("ccid: add ccid-card-emulated device")
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
> I found this because the new ccid-emulated functional test was
> failing in my sanitizer runs due to the pathname length. It's
> possible the libcacard-side bug is fixed in a newer version
> than the one shipped with Ubuntu 24.04.
> 
> This could go into 11.2 as it's a bugfix but given where we are
> in the release cycle I think it might be better waiting for 12.0,
> as the consquences are mild.
> ---
>   hw/usb/ccid-card-emulated.c | 9 +++++----
>   1 file changed, 5 insertions(+), 4 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

