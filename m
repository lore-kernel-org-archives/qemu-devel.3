Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1284606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d36UgKhZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJdGyokg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyKk-0007OE-Iy; Wed, 16 Dec 2026 18:22:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyKi-0007Na-FE
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:22:52 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyKg-0003WI-Jm
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:22:52 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6jqw3166641
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:22:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jEjCzUgy/OChtykRiRyh//mWUp/eH/b5FGbII/KmOR4=; b=d36UgKhZI2792pFU
 HLgxXhx8BORR/GH5x0mQcb2WoiBA+tVpC3s0YpP7AZG52DfaV/HxSTHf+45ojCn7
 ozWaPpArItLdZtiOvE1dXpUSZLwjI3DYVi25d0e219pipXTPMZ0lBQKTKyhU4Mcm
 nELMyRpcWrAx/J4W+hm/6qBKxwQc/KvzqyZZ09O7CU6ozcDCQfjxpjGItg++QBFt
 F4kqocGToI5X8zF1ZpDSpY0LIihQl+1VkbDv4AClFAVkSDX1uJXJMIgKY6JlKAAx
 S6A3361asK2lvXzRshl181lL8SIieslt5z60WlcMLtvpjfJftzC3mafpsoqd3kvr
 M6F7Zg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0tws-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:22:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3869865a304so243663eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463368; x=1798068168; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jEjCzUgy/OChtykRiRyh//mWUp/eH/b5FGbII/KmOR4=;
 b=UJdGyokgeQtLQNc2XcMBnxxssBV0sw6nO2qI/IZgRvslrLl/ddbuyaxC1WJ+3IiIx3
 kKPWnTvpi7IK0HFyNWhhYydpbdKAPYAu2Gv5HbSzIy0Vg7U5W8PGhKs2KSt5rEBCyS+y
 Q8ROkbY1LiR13Sxv9vIGCPDNc3FO71G3us8BNRKOo6VnRTcrMUNvb02WcsJoYbjrWBwS
 vZzq96Oj2B4OKly6vsPK/XHEdDiFswxxIL9A2VRlU5KDLwRll/9HHFyK5N0UZtRo2dmX
 wmQ3JmdWRxsk3iDJWz74AMvIg0kUdjag/7Xn3CsDclBFwVZv1N+nftlra9ogtoZ3L7ZW
 KQ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463368; x=1798068168;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jEjCzUgy/OChtykRiRyh//mWUp/eH/b5FGbII/KmOR4=;
 b=SPFzdz5zgt8pmpRZAr3UtdrvS2hlbHsAPvqqGYmesG/1gRq4jbrsob2d8A1K0KDDFi
 P1e4ryBbFBJFImRvwpKKcZhye3C3fc8iEDOqLXbcrwXUCEEFqy5XzL4aHgqAWkzDnCqj
 x8Rwc1+Dvj1y00Q/S1kA/GzCbXZcjF5mC8T5+CRMcYe0gbzLdl/okOCKncja03bxLFlv
 eZPKfcr0ZQmYzkfCkxk2KCnlV/ob/5Hc4iyZMiOb1lBAY7Nw+mTGhHc8bNluz7EwNfjB
 eeen5myK/em47KzvpKd8QlGLQ+k6S2W50TOdqBGkkeBMU/84uhy3OuW32xcSW5S2Mn09
 K7BQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGTpYeih38a5RqoYoa4idzJQoTOSxEv758N3pUxq/0J5C8lh/HLqKFo8BTPzAJm8Sf8apkQmkof0qOX@nongnu.org
X-Gm-Message-State: AB4q+uGgrHIoyy8b+2iq8byWlbGpT0+XFWyEsUDBWeFtF1k3GwXLP+BM
 vNLCzPt7B5itJx8P2RG3bra7/hHX7EtHnp9ocdCRf41wUyeIT8JavGXtLm25cjSqTx9opZ6NVHb
 hz0wmNVYaR3RjJWPIdcTX45STYGhXKYf1TXz2FCrab9JPMxN+YZ1P6q+IaQ==
X-Gm-Gg: AZFdTZdR7orzvtb0eBivySyUTbg1Hjs+SarOPtDvk0TspJson2WXoDMCTIlwLjNDYm9
 uCXCBz1gW9vA7ZgX50k/WXDC+4VlMdTZ/3JCwEYljC7/wTtc7BOfi/sW4KAWb6Pt3rw4DNRg9nt
 RlnvcvOKM00hCLlMlFA5UX6HbpHOw5peL/stQredS7XwNZ9irFSoMwBFX6NYd97roNuAQ7m8ym7
 WtDw1Db7Pl/yzuxXExVrYd7+FW5ns/Fld30uP/2jrbp+meVfVe9EVv9R/tjSMSDAVJyVtG3s+jW
 /zA/HymuTQzALHrS+AeuxSMSwUB4gZPbXjkqoXOEspCh1CV0beXy+lUdn5MHn6IjwuhPuZTLG50
 Dxyi3RU2vLakhqI4y3IzaNFhspaypsVD6/ihuN+GZUIeZP1cqR1A+TV/TaWLSfbNhWdTD9ERSUE
 OsmUledDkwyd9KB+lmPtsL1vy4Fq5CAd5KydGUz5SNsWdB50CKo4f+aQ==
X-Received: by 2002:a05:7300:3b15:b0:36c:a321:9fbc with SMTP id
 5a478bee46e88-38a574650f3mr5492094eec.1.1797463368026; 
 Wed, 16 Dec 2026 15:22:48 -0800 (PST)
X-Received: by 2002:a05:7300:3b15:b0:36c:a321:9fbc with SMTP id
 5a478bee46e88-38a574650f3mr5492056eec.1.1797463367550; 
 Wed, 16 Dec 2026 15:22:47 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a3cf81sm14713137eec.20.2026.12.16.15.22.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:22:47 -0800 (PST)
Message-ID: <e826fcb0-ac55-4f66-8239-8c75d9949c22@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:22:45 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 01/20] target/ppc/cpu-qom: use single QOM CPU type name
To: Utkarsh Verma <uverma@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, Nicholas Piggin
 <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
 <20261216220106.1475167-2-uverma@linux.ibm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216220106.1475167-2-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: P4PV5FhIIaVYDyO52S5j1lgNsznWlAql
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfXyuI0UO/O0Gqn
 Uw9cxh2ITWA7nde58ARSyzKMGPuqwPNI3JoG6U30x9iOTyouZNz80i1hssNuSmm3edFrSwExNL3
 R8fPMIp0ptEtkga8y757MkUpiYBJA6u1SzlfxNFXWjF6L/l1ImVF5C53X9pSHc5Rw39lYNUj2v0
 zfTq5a0vSF9SUBujFtYEVgYACihvnAtHJ9JsLuwU6XRQgg/77oxKo9B4uVTKx2B7r26cSz2JgQ5
 ilyyJdIk9LBiBGjE5scfnvNoJtZEt3E4IdbgpcnPfnhaU8vZlSrFrLBKmNeHNyUMrxxESzwnGQf
 7ZUX6pslNOTpoS2Pwf95edTBob5Fv7L3rV0Up4JihNtthZI1gH2pXiAtZq0qfKwKMt6Jar0EXUF
 v/P/RUtwwV5O749c3WJUvG7C5h8l1aDZQbsJchW4kIWw4u81Os0GiAYkut5OeRdRnjAuiuXBi4v
 fylqJZLKiP9ERkmPV8A==
X-Proofpoint-GUID: P4PV5FhIIaVYDyO52S5j1lgNsznWlAql
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX4dzZPMq5/uIX
 9VPQ1nXoFebZT2Mvtbt/+nXnpkOYIph7rTGo/xTP6pWSGzecIPYv2zIHc/AXcHQinqujAtK0xNq
 HubHdYiyHWBY+OuO/fEqCEf7QaZ3c7A=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231d48 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=YAGCGdjiBk3Nacu6WH4A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160093
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

On 12/16/2026 2:00 PM, Utkarsh Verma wrote:
> For the single binary support on ppc, object files compiled once for
> both ppc and ppc64 must agree on the CPU QOM type name, so make
> TYPE_POWERPC_CPU always as "powerpc-cpu".
> 
> AI-used-for: code
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
> ---
>  target/ppc/cpu-qom.h | 4 ----
>  1 file changed, 4 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

