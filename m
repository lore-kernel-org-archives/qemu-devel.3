Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D145606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gyiCnWcA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCNKYpXD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQR6-0000xy-L4; Fri, 04 Dec 2026 05:22:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZQR4-0000xd-9U
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:22:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZQR2-0002PI-LV
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:22:38 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B45JWiF2777982
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 10:22:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gPEpYBZqvc8Ftb4HtAQ2zikFZ7ZGsXXDx4eYG3Ow7QQ=; b=gyiCnWcAxXKRUZrC
 l23wyqSk8si6koSAooVBRL+4A4NbURSaRMZgZfmwUq/CKnPgqyMNUPA0Y1Z8PvK7
 H+SCk2320s3yht3wTDw1Cb1tROvZyLTuABrwGtLmPYd57KAcVxSpCQ/rm5MIUx1n
 tqZQoKr4iFq7I6uok5t2fMKK984/RL2w2aZkLym9llKVG2Vj/nfpYivM5XxuJT9Y
 X89Q5x0MCoDuSHPSBuEEBW0/uKDYRhNoDCVpczZZNCruhMLw4dP9qRumvk2wRB8K
 QfzEIK7oa0GdmwEkmPWr+gZI8z5fudZjZ/RMbTwB37XTxsfm5R16obFoLAZ6eZXM
 1m9Cdg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s0we9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 10:22:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-949dc497896so79828985a.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 02:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796379754; x=1796984554; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=gPEpYBZqvc8Ftb4HtAQ2zikFZ7ZGsXXDx4eYG3Ow7QQ=;
 b=UCNKYpXDCXT9HOjuNoAoFAYNDDIrIDsEuMCCWaBRz/XEJt5RRJqeqoJeOZJAkjDNS4
 NEKWPxdV0Gib9dUxUXZKBcKhWVsOrcYk/jUz1mxAlVbUfq098hfFiLTCzpAQRGTiyL+l
 +G8UAk84qd16nitbEgn+xde305A+TNuFZakzi1IivMFKSzWwIcyMYvI+you+5Hi1lWO9
 wMapuL8GV3Ai6E6lMaTI0Y7ivNHwuAh/QMKKU9CpSpf3RP1WzhyyUMVFSo5R+NYcurBJ
 Nts3eceM7A0yt6sr9ZKQHjZ+rcJZkdaV+YgL0krI2jbmULUFV5u+RFhyw3XuFGLV4K3Z
 tCUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796379754; x=1796984554;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gPEpYBZqvc8Ftb4HtAQ2zikFZ7ZGsXXDx4eYG3Ow7QQ=;
 b=vea86quh2nQP/tOALFhSWEptZ3P/DyyN3Cc95VxoYS65oXGT3Ar9trvxpqlb8bAto6
 PiyUD/Mste1ILIVczuOG+kY1MJeQp0mfhU9W4IHfpXaWlMlPuOlDM6KhWmGbsYVfRxgY
 D9Hboaeua1tvJcETDesVvNBa52WkHO11dmwc2lVVspp5xVH2Y2xi0E05dBu3lSecgiwy
 qIcsvi8FN0xaYbfcOiDk03lHDR2RRg5OZFd7GT49rkZxGFWRiPA5WnUom1AeaP3s0wwM
 liJHVf7+C/6iSZDS1L8l8bLjVfPnNG740qZXC1JGpEEXjI/eAA52WIbpJYR22EqFEXgw
 cmQw==
X-Forwarded-Encrypted: i=1;
 AL+hErFkA7pmPHgq6X3KGyj7tjpMj4/PFf4Uajjp2biHOauniqIOmkXgSBylYPSZmxtRtADa4s5eZKCqYnlx@nongnu.org
X-Gm-Message-State: APuU4Z/1EszgKkcSwZlliMNHU1wLOPWACtDTRm8DaOsPdPUzJt2VFqqX
 YnUdTgBfBWzqcBtzW+rvp8H8IF2UqP/Rsmcf1tPdm7SohgBU0mIHs4Q4DJxbSzAb3Hth+pHsLv+
 yv53C5noBV70tj2MtByD8OZdtgEj5x5uyp/ZxAL+ztQYBEfCvPh4lxRmugA==
X-Gm-Gg: AZFdTZegQK2IiwnvyevRjjGRN8pmBhBgr/P2Fzahlt/OcsrItR8DETwG1BtfHUzUXdi
 xmB4pBi2CXs9qA1LFunjjaHSzAQh60jT2MaEG135YVXLJOFbegr2eOf9y0/+O74Qs31bqZTweaS
 wl4VWYc5XXeI9bsUWUhO+lojTbFrPOAGovOFR7KaeGxEWeXp5LauN3BNFX13BHobBb9ryRh+OYN
 aeWcmM0/OO8Ofb7H35T0GpY1nVt4Hlk7D7yzSxR8jPHheBfrywLgcPcj3eGVfUkCo9d15fdwSnw
 tJ3QVRQ2JNDPzXVQ/F0AHVmiXKsGleSKaD8WOmb4sAIHfb9xPBr2HO7YgcktJWVul+MY/xoyRBA
 jhQa/chgEo2Quhf3lQZDk6rOAhuAeJyibLgZQ/KBxI+8WsMNZ17T4MHB+FFuovprIx7PKRepbTn
 6/+JxJQDHZ9MFc76TsGA==
X-Received: by 2002:a05:620a:2952:b0:93f:102:566 with SMTP id
 af79cd13be357-94a82df4176mr208958285a.67.1796379753937; 
 Fri, 04 Dec 2026 02:22:33 -0800 (PST)
X-Received: by 2002:a05:620a:2952:b0:93f:102:566 with SMTP id
 af79cd13be357-94a82df4176mr208954785a.67.1796379753498; 
 Fri, 04 Dec 2026 02:22:33 -0800 (PST)
Received: from [10.60.206.224] (196.153.128.77.rev.sfr.net. [77.128.153.196])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792besm140043105e9.4.2026.12.04.02.22.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 02:22:32 -0800 (PST)
Message-ID: <cd7ccf47-86eb-41c8-a2f0-c796ad918480@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 11:22:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/i386/tcg: ensure clear cc_op_dirty is clear after
 assume_cc_op()
Content-Language: en-US
To: Paolo Bonzini <pbonzini@redhat.com>, qemu-devel@nongnu.org
Cc: Hungyu Lin <dennylin0707@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>
References: <20261204073729.1765687-1-pbonzini@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261204073729.1765687-1-pbonzini@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MSBTYWx0ZWRfX9R+djZ/qeMaT
 7qpiikIdo4TwxIGWj1uVs0tZQyQDoYqHjUaNCRozcoKkWTXhUQ7l0nRIJzrdaQtOZATfL2rrsWb
 vuznmSn8KLgG9hipUW3WEsGoJnBSNh2TyhdBSTDQa/DiUGDyqAtA7qNe1snndOC7fHITdbu1yY4
 8D2pUcj5ASYJfDWxp/ChaBOp+z4ic2ZIdn2hlCyJZRZ3nX1RaRoXKMU6lBx3P0hbha/928qGUDL
 d2jWmVoPlsvCkxt0u8kmokAsCH/1dxWPdZpdQmCixADlPM0SLr29/GTC4XzFeKnt8VNRCsbFlad
 uqkrgMvhTpuogOWUxIRHYI5rCv9Uqz0giAtnCDs2WAkSoMWMBdkBohtUjPmJNn+hBhIw788gb98
 OkS/L8s2j2Hcsf9iZY6pgx9rhyX2IHU0byj+lqZMvSgU6Xly4lhQsOGTHQoAmN5lvKiGXpCgbhU
 8g1KGdGA0g0tgJqJ0ow==
X-Proofpoint-ORIG-GUID: 9I_K6JEXFQo2e47QAoVs5NBXKWgeBJTU
X-Proofpoint-GUID: 9I_K6JEXFQo2e47QAoVs5NBXKWgeBJTU
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12946a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IQ6KZ/e+kiAnNLEYD3dqHg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8
 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MSBTYWx0ZWRfX5LyRHqlNJ6+h
 1yDA4RmtrvtpW3Pb1SrFOGtPO58m2vqK/ySA7qNUJT+9HfIx7WzxTR4jLO3BGK/r6pogC8yWvEH
 lSQ+EGSmCBWYxr1Ljy9YaIXf5gB98v4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040041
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

On 4/12/26 08:37, Paolo Bonzini wrote:
> If an instruction sets a cc_op (for example a self-XOR setting
> CC_OP_EFLAGS) and a subsequent helper also sets the same, it is
> not necessary to flush the cc_op at the end of the translation
> block.
> 
> Always consider whether cc_op needs to written back, even if the
> set_cc_op_1() call is otherwise a no-op.
> 
> Reported-by: Hungyu Lin <dennylin0707@gmail.com>
> Cc: Richard Henderson <richard.henderson@linaro.org>
> Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
> ---
>   target/i386/tcg/translate.c | 1 +
>   1 file changed, 1 insertion(+)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

