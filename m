Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D78E606A6A6
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sv6FMnRM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eax7gcb4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRS3-0006wA-2t; Fri, 04 Dec 2026 06:27:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZRS0-0006vj-V1
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:27:40 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZRRz-0005tD-7z
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:27:40 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BIjZN241944
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 11:27:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8y+AKa1EQpjcEAOIF8940nFmm8i8azJ/ajtlX4jWHG0=; b=Sv6FMnRMo2s7hetF
 B3tR10Y6Qq8NIlbtis6hDJ5p3l+BZCAl49NTjmHog7UW4hcNzLOXOefkoNuTrxz0
 3Dk5zYBQGb+WU4W4gV3o4a4NSWPtVGK4PnuXKitBRcT/d1XLWK7tZBEzH7ELAe+a
 o93eLF7UBglYzqJRVPSniHSvGTLEOmdGkpRf9AHLs49TMcZH+0jrUJpMN7clztsA
 N0FlbSUOk6CaWlnMn+rOsVRdBbkwBeqYB9HFq7sW4DGROcjWhyudT0SCqASNgM0G
 dNm8SJvc+5Sufjla7iHt0RWdY9uhBbOX6EkhloZ/9+mObtY6u+pJILHPFXzC2a7Y
 65Ir7w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w93vs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 11:27:36 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7cc01d48a1bso1483882137.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 03:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796383656; x=1796988456; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8y+AKa1EQpjcEAOIF8940nFmm8i8azJ/ajtlX4jWHG0=;
 b=Eax7gcb4LMJxE+sX4DjuqxfFCC0afimR2FWdAiVXqnzDphOe2g79uX478tk+6zwbwe
 SFZQPVCqg86iCq48ztj4nDY8i7/ksD5bdoIWOocSCmMNuSQSb5fHa4/g+gGaFrLMyBzu
 TTK/C6UGVa8be9UVEnLWg/aFnFeWKYeYD+htb2MYa4ySr74PQZT+LkYvt0BFyFe+iNAH
 HFHGvNQVNTiy0OxZw3v/PiJR/lkNrWxXjoYt7L4jopZzAfD/VKSwgvuLhAy80pGc634P
 z+YJuY1kEA9bt1cNbmg6SfVj4jGUZSMExrj6IeIbRbNSPW2K80KhHKKFhHzwIQjiUUCQ
 ZdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796383656; x=1796988456;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8y+AKa1EQpjcEAOIF8940nFmm8i8azJ/ajtlX4jWHG0=;
 b=upFau8LJptudOjuujD4DQfS4XKoSGHEhoPn8O7VPMyUT0gASB+0iJQW4HJVtIcm/07
 XH1MiXiAVht9PMGbmMhyEobLFmrd3yC4TQIAFBmseumOIR25lhtH/eX7rJvwnoMcnXHL
 zPG6VpBAPa1nMP5BvfyCUSTU8m1rOCynTWhHeEGgKvx5hloEwV/IrAslfP0epaLsqtNF
 f1mV1qX29PauF/XDUiTruKsq/bAosouZpm4w7Ku+sw35QyWymtiUZ/kSNT9KY6MzX3h4
 Z21cEm17JU+ekVjpjEDs7djePti4N5uhOdqkH2xQ/j1NpODYenkp+XYrHyZgPNW6+ksL
 FK6g==
X-Forwarded-Encrypted: i=1;
 AL+hErGJx1o6FkHQl+y08ZHdearj2sd2WMA96qoOXx7RuPpQE7WzK1v4gnxRK/y0eFhwwgTIacJpDi7NbgfL@nongnu.org
X-Gm-Message-State: APuU4Z/ESm1gK0oakFF+ELi8ffMnaGq48Dg9HnLseV/nbM5PsZwDh/gL
 7qP2anliQjyAdg2mH6WGdhZGOL94uzGvSy1o2oRjdsTLgyYS0DBPdTFS5tfCL6w4dV8mU8nI4io
 5N7z6e+ijbWGKJJ2SwI2BKYY6dQjTrE9k8Q/x1QK0JsB2fiTMAX9UFbDS+Q==
X-Gm-Gg: AZFdTZe288iwkzwZF6XwT9BegqsDeSayAYVK/+9OElc3EO7LzzOyOx0gSc0ZB5BPvpo
 vpZ+yAcY+i62/iu3sN/QIEcBTaGeaQGlkmIV089PJEkXYuw+UUg1llaJFPN6+cv7qDuudzEOFmD
 AVUTkK2Yrt4pFZDCjw1rw5LQVXqJAC9r6aK5UU225cNpXpJhQZ3XUocWNLAKnaWTR0+KEqQuydS
 ogS6ItqRfruYp22ZBYhsFNQ3FZOOi7lcInXyqtT/0YQ4a7+OhHPHFAFTpGu6unqIl8XcIJ75C4A
 GVRS8s04V6f0cmrHkgATgsPQB/KiLNTSF7YJgCCSTDYurBFk+0uh3Evn5ksj9FN5ksODoBvg3c2
 hf9JYLM0YjLhxAwzUO2bf377uXSGR4SuzK3t/jthq4bgyv3eUPSQtRlojJynX8aNMZsYYHrYqDQ
 8Z/fpKC3jn/53QK3r0AQ==
X-Received: by 2002:a05:6102:580d:b0:7cc:8e7:bde3 with SMTP id
 ada2fe7eead31-7dad664d28bmr3805954137.2.1796383656026; 
 Fri, 04 Dec 2026 03:27:36 -0800 (PST)
X-Received: by 2002:a05:6102:580d:b0:7cc:8e7:bde3 with SMTP id
 ada2fe7eead31-7dad664d28bmr3805937137.2.1796383655594; 
 Fri, 04 Dec 2026 03:27:35 -0800 (PST)
Received: from [10.60.206.224] (196.153.128.77.rev.sfr.net. [77.128.153.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17445284esm5083914f8f.44.2026.12.04.03.27.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 03:27:34 -0800 (PST)
Message-ID: <6b5a5afd-2ffc-4adf-8604-7ec47c95742b@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 12:27:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] hw/virtio: don't mark virtio-crypto as secure
Content-Language: en-US
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 "Gonglei (Arei)" <arei.gonglei@huawei.com>
References: <20261204111126.798503-1-berrange@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261204111126.798503-1-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX72GELS8CIgry
 TdkCFNgtul4tdP21Q4emFKa/Iq5vS1MEWC5m6+NluN2Z34wAQbaclQnLnVsdN/x74zTlZukh2XK
 zgGbPn7/Hny6RzRyoOmgyeYArQE2Xxe0M6ewttlByx+/zR2iCaAyWDbJeNGT+AsTexysLD5Gfvd
 UEM9n16/JPAu9pNh6x56sLVE0FeRaCV8YyD4t3XtdYa1onEcNdGN294uLEJGKQmIy1/tofNI2bJ
 nKL3RAGP35IdEm+XSRZLBfW/buSQ8d8IQg5jljku3n8ztRK4xTQX3RRKmFKRO8i4VuJSLqwIGqT
 OaYET8rdrNIBRSOHwB2GIzgzr+i9pFT27dqvA+zbSNaGlqoPSyYmS1CLnsL1CiARfOPYJCYnRq5
 Pykg0HHvTfrQG4Gvq59fDn6wua/Y93G+zDS2HrG6bcYqiMlyoIbgRe8QErK99QjVqtd+neL9g5e
 j9sb6FdUGh5X4eCKlSg==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12a3a8 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=IQ6KZ/e+kiAnNLEYD3dqHg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=XGkRev2bguVOdB3ZcJwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7JViPHkXXKqq
 E5iKr0rpUuyPRh4gAKIsEPgxBs/bTKWp7feOGAna7SZ19Yn9TOEvNDkpUkewlPrqznwWKCtKdm8
 qE34ecaC4BB2Q8HzOOmgfKHiUfxeHpQ=
X-Proofpoint-GUID: rXs5JsXEHYOpFI5T9-h66oQdjjItanVi
X-Proofpoint-ORIG-GUID: rXs5JsXEHYOpFI5T9-h66oQdjjItanVi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044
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

On 4/12/26 12:11, Daniel P. BerrangÃ© wrote:
> This device was deprecated in aaf25b4ccc, and given the messaging
> in that deprecation, it is inappropriate to claim it is intended
> to provide a security boundary going forward.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>   hw/virtio/virtio-crypto-pci.c | 2 +-
>   hw/virtio/virtio-crypto.c     | 1 -
>   2 files changed, 1 insertion(+), 2 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

