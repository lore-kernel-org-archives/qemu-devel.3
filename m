Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA25606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvCrsDUB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QEcveDYV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYscH-0003Ul-Ra; Wed, 02 Dec 2026 17:15:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYscF-0003UG-Vs
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:15:56 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYscE-00043I-1n
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:15:55 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGoFX2211523
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 22:15:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4rSWe6pcuJWnk6E1HvU481RL1mOokA/5xo+RaD92P/0=; b=BvCrsDUBclCX55Fg
 nQyDf0hZJWFBd5CIoxtap/fhvum/QAKT2yaFNyT0GJje0Uj/jmH1uIjmpc4/yYH0
 p+QN1wzJgl9mvymDSo2KDZ5i9DU4gNSDU8N7O2A/TJw46WQ4BDluh1G2YtFMLb/Q
 k8Dz1HQt3W4SZS3UDTbeDEoki8I/TTBwg9eGH+3bAsgMMEkrvNmsQgzIFQEPUiZC
 eOX8CSuc+4HbqtPQYya4n8IyKZxRobiziQ6jgTynAIthSOVR6lOxG3xahg94pB4s
 koMgbvoy2jmfBZMyIeUiIy1FTFBHBHqbkd7KrQjzhdeRg2uK/W7gNW/IVv93+RA1
 e5qnag==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj432kxw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 22:15:51 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a65fca25so13512755eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796249751; x=1796854551; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4rSWe6pcuJWnk6E1HvU481RL1mOokA/5xo+RaD92P/0=;
 b=QEcveDYVez68p9oYUywzI02CGGfkU4QCskPyGP3ucQg4q09DMTGmW/a4GaYIGGKT31
 dJ1iNKfFTdll7uNNUcu6OaAF0mLuJMp4FQmsgv5/zeQ4mafiLBOOfOu0WH2OJPucRTZh
 aUlkyTtSQL6UP6/8o7D33oLTMXhln3MBNPNqU4+2yf/7GhmuHKXR9FlclLJ6FbksrjSu
 IpTadRf0J7lFNsTDaEoqs6IxV1GxuSTpKQTw5dYxQSlsNeNqIk+uVcj86+X5vew4GBQK
 VKG7vPo/c3H2kskmJjOH/jcsSMKt6U93NeO+7eG37/BndH+G7uIrT/bw3WoQN6rSw07x
 exKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796249751; x=1796854551;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4rSWe6pcuJWnk6E1HvU481RL1mOokA/5xo+RaD92P/0=;
 b=xT8KE3mzyEYcbsoALjdMDtVunYBPrSv+j6pfPr2a2XFUX01lbt+sdqktJPd+Axvq9a
 eDPX2xX0i/uS2oBZ/mmuTKwYHlegEjpIqVQJBdQTDk3N+0aFl+1EdvI8qnMB64UlKiwt
 mcEL+illoN624EoZOFcsjRxZnZH6NyfOmAKK7a0jupeInv4U7kxukYtYoMYk+tJmrP2p
 PdL4cokE8UAW/HNiUiXfPWz497jK016QNsPR2ZL+NrLiW3j++QHkDu81EGnRLajw34xp
 yGMax47/a3dkdO74NeykQgTvnDBW/kuij+HNki4FoDd/NG2tdsOoJNwWemp26lCROrM5
 XcvA==
X-Forwarded-Encrypted: i=1;
 AL+hErEAp2y0tXwIzbP1spVnkaIG2mZFx3EnqeNRcO+0tUh8j59P3nKNmpLT2TZlKYADQMwkzVI/q2MnX50A@nongnu.org
X-Gm-Message-State: APuU4Z+qUbuoWwgGPLnv0Fzfzr3wrkZTo2RrquoBbNlco/jTEm2a2mBg
 q5KFSJhEuLYUHtEAgJv5HQjU0JqNU7wAFivFp01eYNV4pi/aMlMCBrs1SqgMRlT7yb0Ax3weQk9
 Arhj8SVUP/mCoSererTfFJDLBL07wMP1fnzjl8fVPoJsop0sR3L3lmHnBdA==
X-Gm-Gg: AZFdTZfubMrJD2zubMQuyzY5V/rZbZAvqMHm2H6dg1m3TfDe2YkCRH4PQiPJTXruoqC
 lINBzd5sl34av2c/8CRt7lSe27+hPuxiH77ufXuJf3wV3wbDcY0UCa8pl5Ko5itp09y97ioKWeo
 jshXyO5mb3Op3FCZlvL16rmCgc1gReQQpUqVBbekHCDSgRUoyaBeJOI5r5npqSHOUIGwHy4lYDO
 BLFtgAY/iB477UjECZNXXGaTYcpHrV8+4eO86YbG44z1I51oD6iNTfvXbONtuSasUBzD6nK0M+y
 SL4kxF83LcjN1QIiY2zO4V1Yfxj6DBQOfJ24BCY3218qMpu6LzW9D1fiosEkRt7v7WNylbOFZ0W
 ySKzUu/FJHJpXgvuQv1L4dUIFK/q4PiK1WHwMA6nmEJzrKSFwHNF9ieySRwfXHNJUQ3/cxyrFku
 QXZ0Z8igofTZ2wvz8FmR6Wu6hBX/RQF/mTPXSc2pld1Q==
X-Received: by 2002:a05:693c:8959:10b0:387:435c:c223 with SMTP id
 5a478bee46e88-387435cc4bemr16061eec.32.1796249750861; 
 Wed, 02 Dec 2026 14:15:50 -0800 (PST)
X-Received: by 2002:a05:693c:8959:10b0:387:435c:c223 with SMTP id
 5a478bee46e88-387435cc4bemr16046eec.32.1796249750331; 
 Wed, 02 Dec 2026 14:15:50 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385646633d0sm209480060eec.3.2026.12.02.14.15.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:15:49 -0800 (PST)
Message-ID: <a3fcfe50-9e9a-440c-a7b4-a7dbb28e19ce@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:15:49 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 6/6] docs: update docs to refer to minivm
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
 <20261201214715.3042464-7-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201214715.3042464-7-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfXyQu7vRP9woI4
 kSH7F3tyks/9mY8gWq/ktm3is3GQQ0W69YasmU5UwpM4i9nWmviGSbOKbGK3YrEToeTpP9r1Ycs
 9pFZYjhjEzJzcDQnGZPwIUfu1zjTwtviP+ZWynMGIMEAGTv2KZxQvCD4Di9jKWREfq7cAuMKALw
 ebUxi9JnlLvI0xlfV1KllN5uM01vx/c9NiJUcupExpPFoFv58LTdEneNXZOTvTvyUX6q3XPqd1T
 9zL+tIaPcKU1bIuieayrl55F//8oJJPWBz17ZlrppmM9oCHZPTwt8E+3ttQOtWbYyS3r+sDSIYW
 cOI/s3w1OmgVnGrBJtXknLg0psK82OCWeSto46JI2Rer2+tXFSlkG9MkxqtjGA+0h+lvuSrZnvf
 K1z3tR/7Ipk2XSlIsTXprx0hwMeTrUEyzyv3JWwociyhWNakWx4D+jBEnvNVnAaaaBqW5VbWKOx
 1tw/FTGwB1k/YoNKtEA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b109897 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=75vm2KtsV9dCPAymN_EA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfXxRaVz5NnLvM7
 QPw9Ruzg/tusDFaSsHt18jAflbhittZ5Inzr3hFvKqrzdoJ5+gTksC2SK1AH68nGLfgtwuAe4EH
 8rlwXsOFWXKWrgMHuPZvnGEVyuH4gag=
X-Proofpoint-GUID: KOFoByVOqqRfr21lnAu4x5nLxVheryge
X-Proofpoint-ORIG-GUID: KOFoByVOqqRfr21lnAu4x5nLxVheryge
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020088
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 1:47 PM, Brian Cain wrote:
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  docs/system/hexagon/cdsp.rst              |  9 +++++----
>  docs/system/hexagon/operating-systems.rst | 23 +++++++++++++++++++----
>  2 files changed, 24 insertions(+), 8 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

