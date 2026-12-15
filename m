Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32C3606A6A1
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oSOhlGCO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNdb5Bkf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbCS-0000H6-5r; Tue, 15 Dec 2026 17:40:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbCG-0000Fz-Aj
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:40:36 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbCE-0006kf-QW
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:40:36 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGc9s2352641
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:40:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NRLeZjVsiZqgIdka57eF1EDFL7xFP3WJk/3I0r/FqL0=; b=oSOhlGCOqukJkEBv
 W1AF1ymtwHv6QC7YCFZI0WH+1SLZyhtDPw3S0IUeeZgB4xn3F2VqFbLV6f2tJVP6
 SHORTQok7iTdoX1WWzgGlOmnUwLzORjW5cSut1XIV4owuTHI+RYnQ9BYWcgcbr/e
 1m0qIVFcAFC2utdZ9FdhX5HZx5rZX7JcWVnbSHcM2yrzXav/5r2Z8PsxaALm6+Q5
 XzrTHtP6i/FAQJiFQE/8MlohosFTfSzpDlpALaTFYmln6iV4SG+DiPK6+qplJ4hp
 g5PIoz01GG//1ehKo0kUWCf294eRP6KnA6EqSTLHOGy+GL5VLNe8F/WNhX1aNauh
 JUuLXw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbpermy9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:40:32 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f0329e57eeso12536025ad.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374431; x=1797979231; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NRLeZjVsiZqgIdka57eF1EDFL7xFP3WJk/3I0r/FqL0=;
 b=bNdb5Bkfwi7gP4pmlz9drTw7/1Bp7CrI/qLsY2SMVyQTbhHL8MzuFU/09yQ/4U3P1b
 Rpngqr7PqcfWOcJkAfMTqLyEoMOjvdnvAOuyJZpZ9imisYvuXFfSTeKS/a6it1chWoeT
 uz78JtjjYvZJyj9NQ0WAgrspKeMk7dGMZCZu2fl77IrEwNYsoAe4TviSOPWysUJ31xd7
 Ewqve1I8qycg1uhy6Lx/REKo9OCvJZ0JEN4X7eP94mxZ5kJaT3t+mveRpQee+fagaTAU
 aSzAYvN/sMTYd7sLnULHuxodrpwHb2skZJlJQKhVkN3laPxXFudRBRbgNDRjys4gfqH1
 zI9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374431; x=1797979231;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=NRLeZjVsiZqgIdka57eF1EDFL7xFP3WJk/3I0r/FqL0=;
 b=GIdKlEOogc+WO2wWVenI7iDMyK1BCnvVqlCSW9DvaH/+cRL+8CvEreMDfYt/E6LCYG
 fZ+PHxXURdi+oE7wa9Fp+wBRyaSLwli6c1JVaArDhEs8VHvLTuZdOKEuRVjr18ma8eSu
 fojmsfaZFA3tg4LPLK8w1TBYweW64aXpxFA1iQNLhdbJgNzYmA6EW0FxL2ylEWClCQ0A
 5TWwQfA7EU4KJwPJTvXP9Z8AKO6YkoCdfVVBKOxGixyP1eTh3KN9P/9XpggEwqzxVa7p
 lh54A/vVKW86aEWXqpAwoRGlBgDD+5rUn7BLlhIXJalVr/vtqhxDUYYUJTUfxO0W2Eym
 5qPA==
X-Forwarded-Encrypted: i=1;
 AL+hErES5qzkJTtua06swmDxeNsTeYbIVY60E6t+fHBSKrCIlTBpy2ToHsN46hVDOhC8DEOYQQmloLLkAMxM@nongnu.org
X-Gm-Message-State: AB4q+uH/hWJnWgxnWWwphyAZXtlUrjX3R9JTU1t3zhbhP+iE9dQK/J/Y
 75D1NDwNCdkSdSYmRoVSU/HJZHiZw3XBiWx9JNE+mPSPJd/9ivmydKlVLBNoYSpUZVq6Oq70+hv
 shZXxI1lcqAF6pSAZMpi4cmbud+qiG8/khmmvDb1OfRAKCvo53jWC0pil4Q==
X-Gm-Gg: AZFdTZcu9vOkYnSmNqK+UPDgI4z8MiAH3a2AYngFdCc+mTq2lSeetR6CRu2f6EzLxGz
 9hYZG8uGe7TuMeJRkmSWipzoJWcRVUvcvO/HH91MXBs+vfL/S5C6caQaSL954MxjLzyGeaTVzOG
 KUw4Go6Gxa9YQ30Iu2J35ij74SYgTR0IPvgb6Qk3lu4ppLsqv3UI9P6FymyNvgzdP7CJNLwnG0J
 9fYtO8/pKYyxuegLIWwXj7wFfJmj1GmucyOPwN027Ofud0e8JwUc7dvRGGUMCmXLby7VkEs40yR
 V0jK2xZWULdUSeiyWpQduyhLq7NYkXhc8lD4ukArRROyBEQL9+7t+23Bds1AlNB5j//6f/STLDG
 Bahdmsg5331hug16RwE4ENmVtgyjEn9OJero1zfPBPFk8N/sA8CRED/ucRZR87Zeha5C4xFGKVe
 BR30loUhcM2G+FPt1Xin1kETi5udhwfmUumme0Q1tOm8E=
X-Received: by 2002:a17:90b:574d:b0:3b1:2237:3c93 with SMTP id
 98e67ed59e1d1-3b946022585mr1008836a91.18.1797374431504; 
 Tue, 15 Dec 2026 14:40:31 -0800 (PST)
X-Received: by 2002:a17:90b:574d:b0:3b1:2237:3c93 with SMTP id
 98e67ed59e1d1-3b946022585mr1008822a91.18.1797374431046; 
 Tue, 15 Dec 2026 14:40:31 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351edd6csm6216579a91.10.2026.12.15.14.40.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:40:30 -0800 (PST)
Message-ID: <1322a51b-cd3b-4c7e-8991-f39c70c13431@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:30 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 10/10] tests/functional/hexagon: update arch
 tests to v0.3.7
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
 <20261212160952.1363423-11-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212160952.1363423-11-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B+csQ+tM c=1 sm=1 tr=0 ts=6b21c1e0 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Y7J_grYvzkkogfXX_o0A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX58vG6B2nFaex
 Ga7/AVDbruI9qHBgvMoCOUKsKN4KnBgobxSFuY18qom7p3MRHxUO96Bd8jAK9yVcqcC8xg4y8Rx
 +ECy0NYVINnGzU/skyvrgwc6gPg1lMjc5lAYAIsto73vKShf2bhAAI/Z+pTM1uknVOO9OxCxU1y
 l8ZsDUk7hDyH80LKZRG8xN7QsNgwL3YSLrIE3I6v6KYDVDDF4zyE4bDw6i+P5vDXHOYVG0umzTF
 JcbYJvlY/vCayq9QMInoEPfbol/fEAUAgEtNX+Ksl8S/qufQtXV5FwnX1Uj48pPE8W56b8CKuf4
 ENgEBxVkO+evHGlGoHgStL66QIUCWU8P+A9WPlPO8jNL1goTLshl9YRaBLNOXB2WmdZhwa6Kxea
 JkhKWY+iYgOJmwvblnatH0FZ0L+8iDUw/tSqlYldVAditM5Jcf2ItqSTBOGZWyJiNzvp5AZqx95
 oYSuwGFT7W9AkVHiFFA==
X-Proofpoint-ORIG-GUID: 1Ulkh6rmUpy7kEmeTKqHKhgXYCUHC4vx
X-Proofpoint-GUID: 1Ulkh6rmUpy7kEmeTKqHKhgXYCUHC4vx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX5+bUNfPlGnsk
 AuHxL7C6kGVsQrkKfnBJtvAY7R9uEukN5aPTmEvsa0lqr0nMO4TpINwOaHMO7uB2HUX6LfBRxwM
 xCD9oI85j6RtJ4b/sF84RxiP5Ktmir0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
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

On 12/12/2026 8:09 AM, Brian Cain wrote:
> Update to newer arch tests which exercise the PMU functionality.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  tests/functional/hexagon/test_arch_tests.py | 44 ++++++++++++++++-----
>  1 file changed, 34 insertions(+), 10 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

