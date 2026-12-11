Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA640606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pl5BIx9J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a9vXrMlS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2oM-0000dl-An; Fri, 11 Dec 2026 10:45:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xc2oK-0000bl-DG
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:45:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xc2oI-0008Hc-7r
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:45:28 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBEvMBS026553
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:45:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AmpXkb0rh7ucY1tph9ggfl/w78V1BhWtfSaFCHo5zHw=; b=pl5BIx9JUokzq3yV
 ZFKj2WDakXrA+KYuWqoY0B7jH8RrAWHclSGNGiV6D2sVXs0uDQcZtovzdrD9VxHv
 kdzQQ8qmULOZRw2HqFZBUrXJ9bOoQ0dzrx2jB/ShRyUbo1S+1x+oTT5fmBY6s1Oa
 aDTu7b9IJXSQNfClBT/9VLvbXZFlfJtb4wXNKbiMmOJmyBPF7uOezlXTt3X07KMy
 xXo4wse4Xwp4Vr8cjYpKl2fmTw0/lwJvW0Efa6DAg+uUT+Znq54dcY2jvYpbfMsa
 vNBYUoIyHz94AC7C9FWe6viQOKwtQfriPL8s4HWd40O3075Yaqgzm1MoXib5rNS8
 p2DJ0g==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com
 [209.85.210.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbb8vd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:45:23 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id
 46e09a7af769-862ad1e3959so880284a34.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 07:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797003923; x=1797608723; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=AmpXkb0rh7ucY1tph9ggfl/w78V1BhWtfSaFCHo5zHw=;
 b=a9vXrMlS9KftQVOUNz2t1g5ajNmRVKs+dEpsVUYyCB3MzrKQqYKkKSpFxQNvJG/jGK
 wMaXmSu1ANav0Jn+q+Rkjm4vUlt/KFTRFA8NrsLVYh/7rY2L8ik7BJeeMSdYz7420Wt5
 y9W8RuXK7NuzNBWYES5IEqvnlwwUENLhkdmFrwVrmU9fmUSRk8RwAu9N1+9EQQ1aB1nt
 A4ZsQteTC1XDg41fslWXU75zDQkujtQy7TjOOgVHIbcRVJobLZG6M7phfYtOT9w94VtK
 ZCdcqxtjaEudnwW8mp8HIvvpNm2LHm7Imy0c1U9VA0LO+YrbxSb2BnpTE7rkU7TxMpOo
 wnLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797003923; x=1797608723;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AmpXkb0rh7ucY1tph9ggfl/w78V1BhWtfSaFCHo5zHw=;
 b=nBOikCff/cxx3MbMyZngFkrUaRNMP68Ad5X0lQS6CGybejWekE3Ln4nRt5y7p2XfQX
 6AWynHKOqM10ZOfcF0eHO67UgftlMR9hf4YfGUZlUXh1fEiLTll6JcPoQdLy6Hvid5yT
 juHOpUCluak/u/ogH1lf+J3s2tHKyh98OZtUIrt81YVLEhIReBQLHB/bT2dkQdlPd/0V
 rzSgyKh5okvD8M47y+GzTy51c8Q7ATny8fylr+fxE+0WkGzuyXyRAyJh2VNxlmowUbWZ
 cWGNvVMIYLzDoX0TMzg92y7rMRY5zL/c0ALF/TPf51xau6p5k2XEO8B2IIaQeit9aumU
 EsAA==
X-Forwarded-Encrypted: i=1;
 AL+hErGD2NjoHqhD0o9xtNv033jMu/P3aFfPBKsILRZAyDrV4JdHSVCEqRY0IU5dL0c6BByxUmFWVaJp/pNq@nongnu.org
X-Gm-Message-State: APuU4Z95Ia2t+eTwUJecGOUuYMnuUjYt0Ui/AuEMpzS8kzclfCBRO4HL
 ilOCFxhpN2OjkkhlNaXwZjv8e1DdVnVWBeBl3NI4xAMoWNyOtQgTE4km/ECbUJ9hFkX9KuIIB/A
 qmJWri43vFAizVWGwhjWmccLNmaYEFZM98JGaRMEB6vawQg+AU3d5GcZPeHOSGb0ZpA==
X-Gm-Gg: AZFdTZcFx0zDTSb4cjO19J8n8h53d9YyBX/bTifJN35FNfe/k53ERSTxBCkYEKVpimy
 Bb5qwe7VOeG/CI1ca+1rgp43NRyh2cJxi/MEEO9FKFKVICXvrjaip698oCyOztMsYHz7/DyA2O/
 6ED/nW+DUWs8gD0Zs+Sd9AbH+fmcuexmrTxT99CU0aMDGhXJYs8+RcMbFJoqvJxdvvL7Emu8Qfk
 lVuVEd2CaoeP7smcFDpF4rFxHmQfNQ2pZuJIVSMqVve4SI1O6rLSsBPEba0ioGvOT9B+jcR9b7/
 Xpigec0Qs6uRZUpSb2c7wdStARF22e2RqiuPo7hFQT2jMq6Noc7hS1Zz/cq0eXGLUuL+GZjzwo7
 SCs6LYkZ20YyZu+Cf69+rNklaPelKVd/sj67i7RhbM6iPF383PXlFrv+BzrnHdoVgYLjQRidsCu
 Byt128fAkzm2QKPd9os7ibA2DVGvpx8MUqHqDzs8y4GagDF8CBMVRj
X-Received: by 2002:a05:6830:4486:b0:822:95ff:43f3 with SMTP id
 46e09a7af769-8645bff1ac3mr2863907a34.24.1797003922542; 
 Fri, 11 Dec 2026 07:45:22 -0800 (PST)
X-Received: by 2002:a05:6830:4486:b0:822:95ff:43f3 with SMTP id
 46e09a7af769-8645bff1ac3mr2863876a34.24.1797003922041; 
 Fri, 11 Dec 2026 07:45:22 -0800 (PST)
Received: from [192.168.1.199] (104-54-226-75.lightspeed.austtx.sbcglobal.net.
 [104.54.226.75]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86460d8947bsm1846320a34.19.2026.12.11.07.45.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 07:45:21 -0800 (PST)
Message-ID: <fe3ea855-9617-49ee-ae25-208953b24a4a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:45:19 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] hex queue
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
References: <20261211135032.2476527-1-brian.cain@oss.qualcomm.com>
 <3f2a7730-5af6-4f65-9213-2e4df2f7d3e1@oss.qualcomm.com>
Content-Language: en-US
From: Brian Cain <brian.cain@oss.qualcomm.com>
In-Reply-To: <3f2a7730-5af6-4f65-9213-2e4df2f7d3e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: K8PDdV6KTXwhgd2eeweMPlJyQyf-peHE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX+/S2ZSDKujUW
 uPpRNkJCuJjQh51UQuuDWGGNzO6ZfX7DwQ7xFUcFYr0MvyXLanHdQ6v9Wd9jooD13mUtEH4B/ke
 Kvrcoiu8spyLz2hENipnJz3tbfPZOzwXuTS0air1bxrAwXis9kj7V9W3g6kVCr/J6QT504itSCq
 NMSW2fTnJJkPHqolKBG8fQ6keK9fMEFPOQDaWoWKACafcDvt2rRMfTRx+Cc7QGGLfE3c71tK65R
 U7cIk5R6DRWIPLPl++ENHfrLToJNkmW14hn2l309Q8c1E9GEP80pXv23dmn51/fagkMu3dbPN1O
 6ofGTM0VDyF6f8OW7ulR/TLcQ8WiZ55pjGyj3gpXMzOIfB/h5b7FLrz9bz07nC3RST3UePS9Dy/
 KqJyM9+8/fvogdh5cr6Bk4K3HM0bpyfF3SrOcReYVu01n7lWmyXJOwzldXFRXrWvCjIYsempAjx
 EPZbH9d7vqDycjtxPNA==
X-Proofpoint-GUID: K8PDdV6KTXwhgd2eeweMPlJyQyf-peHE
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c1a93 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=x6rl1zRT+JsLSO7OGbGBKQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=ID6ng7r3AAAA:8
 a=Lmso2fmFY0VSDMpfHl4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=EyFUmsFV_t8cxB2kMr4A:22 a=cvBusfyB2V15izCimMoJ:22 a=AkheI1RvQwOzcTXhi5f4:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX6f+HbA/pJr5q
 ubynuwn4JRfRZrnSFa8n8l1KJSnor2nLEwF7DwO3R6HRbVfAoVE5zS5L9ZiHR4Ueob/LmPNdfQW
 7uiwj/d8sYJA3a+/dd5L9vVXmDBaVyY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110062
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/2026 9:17 AM, Philippe Mathieu-Daudé wrote:
> On 11/12/26 14:50, Brian Cain wrote:
>> The following changes since commit 
>> 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746:
>>
>>    Update version for v11.2.0-rc4 release (2026-12-11 07:06:08 +1100)
>>
>> are available in the Git repository at:
>>
>>    https://github.com/qualcomm/qemu tags/pull-hex-20261211
>>
>> for you to fetch changes up to 4e5e5c2ff594b96ea6580e240f828e86929612de:
>>
>>    target/hexagon: make SSR.CFI writable from v83 (2026-12-11 
>> 05:47:59 -0800)
>>
>> ----------------------------------------------------------------
>> hexagon: fix for CFI SSR.CFI mask
>
> See 
> https://lore.kernel.org/qemu-devel/bfcf23d9-9161-4c82-9941-5847b0e1b9ad@linaro.org/
>
> Looking at git history, only security fixes are accepted after rc3,
> and only critical security fixes after rc4 (reaching rc4 is already
> exeptional, per https://wiki.qemu.org/Planning/ after rc3
> "Release, or tag rc4 if needed").

I see - that makes sense.  Thanks for pointing it out.

I'll propose it for -stable, then it could end up in an 11.2.1 release?

>
>> ----------------------------------------------------------------
>> Brian Cain (1):
>>        target/hexagon: make SSR.CFI writable from v83
>>
>>   target/hexagon/gen_tcg_sys.h | 7 +++++--
>>   target/hexagon/genptr.c      | 3 +++
>>   2 files changed, 8 insertions(+), 2 deletions(-)
>

