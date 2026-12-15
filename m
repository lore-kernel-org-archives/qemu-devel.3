Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96970606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QYmuK2SE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLNODIXf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdaJz-0001UO-7U; Tue, 15 Dec 2026 16:44:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdaJq-0001S0-Ga
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:44:23 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdaJm-0002uN-1j
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:44:22 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLHEqf1584032
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:44:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gnEO4glxaJtzKV/rWYYRIl2u1zWjA3D/0WLonZ2NxYw=; b=QYmuK2SECmOmbTQ3
 v+l9/6F68hypboT15tnwCfOTC4Y5KOzxz9hvRtAyimhJc7QxBQ3RZOxSXDkE+foS
 ex+wx8eciGNZ5PXCmY1NVUtKrEGEXjuj0g3VzL6EB/sQDbSsvklhgHCro2sJ5Xyq
 TtadMBmHumqqjzpXQuDoegwTdhyNR209Il4AF28N4SkNwCn8ay9ya8B7sZoNQHTs
 Jejz8ZP6YIXSnuQR6k0znPy6Ux5hAG0N31gfM/Zi7eLIJ1E/BhtyxRz9J5aK9ijA
 aMqhlX3+504oRYrYHM9rTKNLsDZQFNJg4T2/nr9SOT9504Y3aapMpHBd034PgnzR
 Vvx3vg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bguk4a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:44:14 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b58410c467so1597936a91.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797371054; x=1797975854; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gnEO4glxaJtzKV/rWYYRIl2u1zWjA3D/0WLonZ2NxYw=;
 b=hLNODIXfLnkMj57jpx+jEdB8qKpfZVNEbU9Fio+hPO3pxK55FN+MER3deHa1C3aSJe
 5MbEbri/IBxVvqVWQUBu1/ANRdFlI0flGI2hloH7hKM3w4wtYHIcxmqhdsiEouREWmom
 fiG4QJprdRxgrL5LiFfDyFk7GqPEd8i1bawbreANmdfPm2doO5ohOkZjgbHqxZjcsvca
 3LxQF14pNkEVk85sQSayRGMte+O5Q+jUFPra47pz7PHURfQAO3O6cmvLnvtw+zdbDwEY
 gvUSRG0+zvE5ZSdZ2MupfgIsd4D705RGpTftt4fHDJEkYHph+2mZmJGxxxlQSpYAKBbU
 I2fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797371054; x=1797975854;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gnEO4glxaJtzKV/rWYYRIl2u1zWjA3D/0WLonZ2NxYw=;
 b=UrB7uj6ZyLNRkxrFAyyu/ZOlVlweAixyH9mLhtowjUT9rWhpsPhGlOIN20tEO/bipd
 Ew4+v3OUtyFXRojPj1sokGGk3wAOGfrV0/cHqwDTtXCIoRcOSsaULms7IsgjsV+o6FyJ
 xgbndPR2i+bGUwH+vS3HAgjbwSWushu+XB0eIut/Sreid9yF9kR87js1Qi1BU6YgIjwf
 LD2d7w1kwHUjJBcBS+YbRPhjO7B0lNauEOQt0Lih1cThq9sMj9Xnvezo6jVS3LyAL335
 zFBGLxI38DfIZMC9VRxMoDiJ/T451KYAdcG2tVSEtqDP0q0kYgQmkoxD9U2KrldxyZJD
 A2Tg==
X-Forwarded-Encrypted: i=1;
 AL+hErENjSTEzxJng5eCDpLFuRPzdKFTRMuOQmrHdK6gpSWLNbwDqbH2J6fGXinBsGuo2eOITPBinzXF5ppe@nongnu.org
X-Gm-Message-State: AB4q+uFPLELkbfAz1Ao/eNVn9hOYXtSj6seldZTv4bpaJNSgOR/SWaCh
 oEjyYxD0DyKX9bPRcYNMVLRYhOoLwcwiFrL8a92SWuN7eXsNvIV9qkEnqEY1Gz8QJz/UItjz+zG
 O+UMiH1bM37V//TgXf12mVXAlFg2Vc+ZmzzaWmbLQxFV0XSSkn3pXUyn7pg==
X-Gm-Gg: AZFdTZeHjHplXjqWfsRxfkJsu6wmECyPEXRW8Rgl4Ym1vJFpVm2YZrNCyodEm6VOD5O
 8LExVhkAfMBM2MVy8itgqFQvMGCniuFQd1YBMl9TbJ09z8vkcuL6LA6+VtToIKC8vB/uwJ1vLX5
 +mNfg47mdGwiuEnDERoHIHEs0mNXo0g5uQn7pC7XDbJCTa8VItqeb/fbAI3YNK0/CNCHkc0csn9
 y0xk5eDo8+TRpp8nXXVGHIQfUPs4p+hkHcb/EovK4IlZNeQ66nGu+HuPh0LDoEH0YDVCd4YgiQl
 uWw083Gw97p2EOdh/jZMdCWlc4BluWUTxcFFClh8h54wDDmTRtCwZZZOuyiGW1ZvV0PqpiuIy5q
 4oRjzHz/PMfF/gz+dmjWXTFK0XviXuYDW7HffWnDxO30+QxAaEz549XMkOIXpmQ2yNDzMlt4uh0
 OtjYgx/LgAUsjpbvNNXKefX6QR8biMjt0O0VJExb1K+XQ=
X-Received: by 2002:a17:90b:2d81:b0:3b9:4806:343a with SMTP id
 98e67ed59e1d1-3b94806348amr444725a91.17.1797371054016; 
 Tue, 15 Dec 2026 13:44:14 -0800 (PST)
X-Received: by 2002:a17:90b:2d81:b0:3b9:4806:343a with SMTP id
 98e67ed59e1d1-3b94806348amr444703a91.17.1797371053497; 
 Tue, 15 Dec 2026 13:44:13 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9352ef9b5sm6093170a91.11.2026.12.15.13.44.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 13:44:13 -0800 (PST)
Message-ID: <4e9fc2be-81ea-4be0-8da2-c5ada2e1568f@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:44:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/15] hw/dma/rc4030: rename the rc4030_dma typedef to
 Rc4030DMA
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-14-pierrick.bouvier@oss.qualcomm.com>
 <8effde1b-a9e6-4f16-870c-c2366c7483f1@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <8effde1b-a9e6-4f16-870c-c2366c7483f1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: kZig__wn07Nt_qO3gOHnsjn2pUrZ7yN8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NiBTYWx0ZWRfXxhI69dFbRUmS
 SPlvHmmDVVl51cPlXPfIuweiUZSRwBINjjMSsIeXfimq65CaLfGPzWxfmjMXgfMvsObwndMyK0H
 NRASVPEsxFOah6nABJG74T/ilZFz5JU=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21b4af cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NiBTYWx0ZWRfX9YdJL2ecP8wx
 AcJFphLBSug96mHIciHemk6SSXzVKpD8LrCO+a1pFJD/K8S7RQKfUY7p6Mea4uH0Vd5CGrE9IsS
 HhICd8ruv3UGW+D1xqRomiRGUBzHMuRA8S4zI2fJLn+jKG9Q0dsnwxC+UREPRptpULBL5l1J3WP
 tLAJwej5ckawnTbV7YB7G+XkvOo7jvtcl7fiYtG4L/l2NCoDfg1tdOYznXDooMXj8iK+76XqzN+
 fnZjhFUp2T+Ab08iCWBG7REW18cWtHGfR/CUsGHnQ9W0AibvW/IyPsGX7GH8StISZGNQR1npDge
 xYpdUE7ZhsdFDIrgK9TERLMojaA5qdV/ede1OFIYj3h9C9DLeN0K+nneqaH+9PkQPzJ1mv2OrT7
 Zlpb7pXj0P++VRtWMNHNAMpcQ+UdHD91sWzygMbDK6l+sgck/2Bn4yo/RweXoZKcI0Ctnc5we4/
 FCdMjlMUSRxnOgXn8rg==
X-Proofpoint-ORIG-GUID: kZig__wn07Nt_qO3gOHnsjn2pUrZ7yN8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150086
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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

On 12/15/2026 12:29 PM, Philippe Mathieu-Daudé wrote:
> On 2026-12-08 23:57, Pierrick Bouvier wrote:
>> Mostly a patch to satisfy checkpatch which is not happy to see
>> rc4030_dma ** in next commit. Rename this typedef using the existing
>> CamelCase convention.
>>
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>   hw/dma/rc4030.c        | 12 ++++++------
>>   hw/mips/jazz.c         |  2 +-
>>   include/hw/mips/mips.h |  4 ++--
>>   3 files changed, 9 insertions(+), 9 deletions(-)
> 
> That would be Rc4030Dma, anyway:
>

Renamed.

> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>


