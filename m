Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3193B606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MWc3FxHa;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jp39OBrZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc9su-0006Ln-Ia; Fri, 11 Dec 2026 18:18:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc9ss-0006KS-QM
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:18:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc9sq-00054L-Uy
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 18:18:38 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7VrU3000665
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 23:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 boRrhAlx1x//mIoZcSPTrYPGrUQvZmDlXmMYu0TIZ/4=; b=MWc3FxHar/fKLrEI
 bW51ViKcLDIOXPkL9JwF2n4CFK7uXqAd4+SsXnK57jS6Ey7zYGGquqqwVg7uLxqn
 +HLpNb4SFIUH97ioke/VilPbv8B7Ay7uigseOtaPbt8kI9In+kdK262wzSMA2b0p
 VBzrNIBaRLs3TnsMfO53+hz63KacjhLweg/vmWw9wc7w5H8+iXiSNqg+dlwfbRU0
 I52K7X5SBR0CF4VwCxFN+07+fx1037TE2h9Cydg4zRo4QlhdlJ+Y/YsXNJ+Q6u9n
 J4jO0RayB4EAYo/a22vlBggdiBjRl8fGPCFPLSyP1HbbdLBBic64GAs/AZR6ej3S
 Zd3y4g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukkq67-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 23:18:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-387504b29bfso2816644eec.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797031113; x=1797635913; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=boRrhAlx1x//mIoZcSPTrYPGrUQvZmDlXmMYu0TIZ/4=;
 b=Jp39OBrZoZMPLLFj63AHA4vEsmMdqHlpiQCSOL2/31p9wPWX53AdJFLcCEkAX5an+K
 y2OOPNiOYqS1FuhLE8UuvB9+T8BZZJMdKpPq9UrYD8RLHkovYL4ahwm2xXFffQBau4av
 PglAhnBlgH66b1vS8FlAyKdkDnizE3vTNMTkiNcgdWEYySnXbh4Y0eXiBKVXrXpjNbFP
 +UwHBun0vX8//VOWC1Goz0SllUbGqpN795Euy0rsRJLLwROe2C1X3YZ66mgrSMvkdqR8
 MCuru5IdmAPFMrcDCugpDAug3RJP1/LXPWww2ugi4ATKC0ceDMRbFweUwhVXvBpQQQN2
 TEfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797031113; x=1797635913;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=boRrhAlx1x//mIoZcSPTrYPGrUQvZmDlXmMYu0TIZ/4=;
 b=c6VHX7daaCqW/9ZyGHfvXTGvjwGE3BW/gsSirjFBBta36l+Y6aHdvfih7XHpFqWMCz
 rdvQVISz30f3X6VET4lBrVgue1Hjwjkjc6lr3qG4ap0uKbdRNI+71L/oREBndCtiqpol
 jnUPnrFaWaROt1rGhzESjAlU1H5bLnUcYK8RxdwCH/jDcEg83KJ95nM/xn3omDdJDhGi
 0tH6voVEmDXKiZSKophHm3Fgp1HHJO3hOlqEn8QvafBQHO/ntP5STQsD/QtVRYVXkNdY
 V7hj4+qJF1xMvteEVwC41gG4pyKWPXst706sXvYnElmcC/J3mYgh+At8Rjdx4t3ezMCi
 PVCA==
X-Forwarded-Encrypted: i=1;
 AL+hErE2Payarvh5aiqwGlLC4wLEHunZRn/VAZ5jZQWLUSRC85PeeDeeSG19L5qcjg7AFQEHRAvpu4YXIZCR@nongnu.org
X-Gm-Message-State: AB4q+uErgmr9VvezBLZxrg3Q5gGyUrC485PIcSR8CZX6CPvMlFQjxuy4
 jsYDhXFhXEzeSBnpHPquGFxhStecod6jfr+7bbsKPXHJ5quUxyKyDXQwSxpNZXPbYVHKhMpYYRM
 OdUvPhhv24ghsPrWkShImn6PYS6V1LCXnvuN18qN0jtDhxhCKFp59QUvbQQ==
X-Gm-Gg: AZFdTZd4OkplIlmBzozrE37N2VEAhC4LBHIjxxl9zp6drRYKVXma9aR0ppY/7m96IXb
 2K6WMgTFWP9eE7jwphYXBDNzOOPSwHfgfSYA3Hkbb+HC5ebt+rDechSItvzKEOHH6Bar8BUlK4V
 k2LBUhT/WmPytaRUKdvLs3qSwFDyMbfY/SLv9WcV2DOoHV5mRUMCxFVs7MyAzDHEjgAqGfe39ER
 jBEP+JVL8wize7BVawPJOxhEvdlM7jns0kSpA02LRO/UyZKutDpNoBAFauz7M0uuUmJFVI+aT1+
 D2cLcynV9gGVCYX/iI0gazoB4Jle1w+rrbcLNglHeptIgXH09In8O63OMvSKem50YR0kerGKIWy
 WXSayQyLJ/b2s9gotGy/XfsJ+qFtMUiNAC6F9BqibCeckJ9WpCZNEmhLe8bNp7ai5QInuDXUwEt
 XDdM+2n4qXjEM/PDPqPaVtQdT09Jhj1gASTQssQM43DCM=
X-Received: by 2002:a05:7300:220a:b0:386:a0cc:b97d with SMTP id
 5a478bee46e88-389e34450c0mr3999744eec.4.1797031112954; 
 Fri, 11 Dec 2026 15:18:32 -0800 (PST)
X-Received: by 2002:a05:7300:220a:b0:386:a0cc:b97d with SMTP id
 5a478bee46e88-389e34450c0mr3999720eec.4.1797031112293; 
 Fri, 11 Dec 2026 15:18:32 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76aaae1sm208217eec.10.2026.12.11.15.18.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 15:18:31 -0800 (PST)
Message-ID: <239a99d0-35f0-40d2-a6c4-3e78d7cdc746@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:18:30 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: target/hexagon: Add info tlb support
To: Sid Manning <sid.manning@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>
References: <CAJpW4SUWhZmq8ESjHjV6YRBP+kthQ7aifdDSjABYEnO7-r6jVg@mail.gmail.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAJpW4SUWhZmq8ESjHjV6YRBP+kthQ7aifdDSjABYEnO7-r6jVg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pUgsJxm4i5oV1BtoEN5Ec8a6NC0OL228
X-Proofpoint-ORIG-GUID: pUgsJxm4i5oV1BtoEN5Ec8a6NC0OL228
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA5MiBTYWx0ZWRfXw8flN2y3I7cD
 hIKa5ThEfTDb6KesouFMp0xjY0Hca0o1vF9U559PzAL2IMJDxI1kVePB6q23FosH+DMOuKpjFoY
 q/xe1ar7DvuxCfXV8UZj0+6QLosAyzlJeBYzX+VIsEg+7vXwb5uvPLW7a+tbK7l4DDrhLew3LR8
 09VxTjU90kEqQJhriHqyvqT2EWMEMjd6EQTxODxQ5OCOHNcBvv2h3jN+BjBpXHr24l5VZtk810L
 7+GL517B5+huozP84nGGI2n5xqUuEquD/VWID/wledUQjFLZSbvh7l6Ma8xnTzEq60YZaEJCvOA
 wek3yRO1qivmZBatnqTnUwIyuMib+vfjcXWtag5fiaCH4ovyvq5uJ8y8pN283lLZ1begUFcO1nj
 TBFhB/BThpb7TKMYMdmiwbjxB+YOYuQHupvLZEw8Z6IDDU34QAKSjdSthaNscqQM1dIPg9lYbrQ
 XQLygpSxfgWQfMNIHGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA5MiBTYWx0ZWRfX/6bHF9csWz8Y
 FDlt17f3KFCnXW2UxlDQyVMnNQoAspuwfLbOpweff/LjJogNTTXjKtQeW0y7L9IRgsy9STt1NM8
 PeH+XsslXGwiPvkxmWG/Agk1ZQZbmWc=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c84c9 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=DVvDe8e6pk12efya2BkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110092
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 1:21 PM, Sid Manning wrote:
>     target/hexagon: Add info tlb support
> 
>     Expose the TLB contents via the 'info tlb' command.
> 
>     Signed-off-by: Sid Manning <sidneym@oss.qualcomm.com>
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

