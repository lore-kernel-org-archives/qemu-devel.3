Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B9C606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kukEyL1J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c3pPBs/h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkqQ-0000Zg-Pp; Thu, 10 Dec 2026 15:34:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbkqG-0000VK-TA
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:34:18 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbkqF-000881-BG
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:34:16 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAEvQRh1930669
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 20:34:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BkwiKDURIGSYGqtNyafao274DjFMsPwU2ZJpEGYUOys=; b=kukEyL1JDC8A0Xwn
 rqZUN4RtD8Wy+P7AOGFQHo/9rldh5jejiSZMAZIDPSR0a80UFy/nHT/M12fhaqxV
 ed+d4dtGkHRJe4utYec1IwK4/0CXwrP3VRB78F5QaHtT08yQT4ilMoPkf+0xi4MK
 zBFyP3WQHl7nmmPomg3tzzhPwl0IP43Rn7lefyIvCJ3oHgNNiYH/CarP9AEqOakq
 d3LOaZboU2p+MCiVEKzVDDiBeCc18xdeeOuIgjg+jkQYBI7Aai7j+i2ViRsuSN1T
 G1EjplsJB40mwrnUuggD/taSmaTRyI26k85+9xZAOlb7y8y2pBLqs5xvPAeFjmRN
 xT///w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa39uw2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 20:34:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso161040eec.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 12:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796934852; x=1797539652; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BkwiKDURIGSYGqtNyafao274DjFMsPwU2ZJpEGYUOys=;
 b=c3pPBs/hifkGXs63H7OXmJeJuoFM4cXJ7d3zkkIf+emBB0UEBRuUbWIkfqglntT/VY
 z/luU/00jMdtKfKVIin1LCqT5HY2pyN1cxvvYux/X/X4Nk4AEzvZeEYDFTf0lOkO/AnB
 qn82rbbG0ZhpivLlWykuVWtr8U9zpRkg/7E9eiesHDG7Dxfjbe1dRIsXm4l8wJbCFhDI
 16ofubo0PHNnAVevNQBBP1IDnTRvU3v1vsil9F3TJmXrCYx1RL+ua+kAxkLlG/5dmNyQ
 WPz6QwzszlLdMbVtmG20fEona7CR+G8mvn8xRnxSz1Peg9aetFojO7fIVrsnz4QZehzb
 YWPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796934852; x=1797539652;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BkwiKDURIGSYGqtNyafao274DjFMsPwU2ZJpEGYUOys=;
 b=NI3c3QGyru5l4tA/0C1VvolB6/EAoiBEdumerYS4hsPBp/gGUVODiEue18+PyndlAw
 7tEXC3ucFiRD/rje665b+zuReAEjTujvWLUeWAvZgbDgcDvyUnfecy4H7E4B4Xj+riTd
 WLtKgIJ55XeFhLC11jUrayo8gZnTpaSWzqATC4MxaDUqlCjRGc0O53VtwftZnxReE8Aa
 PHIf7CzF2jwxg5RuSDYqkli/u9pTusvA/MQi1X+TVdlqhaOJIT4S/tk56s5MAJUienAj
 1fsz6xltYSRc6OsHc95bsU5AAD9BZjrhA9SKJImOkUkfPTvh4ykATeRre9A9AIRN7gN7
 UE6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEAzkH45In7zxMLj7GRUU7hHzSVz/jpeWu9bPioKdaPtAuDzOh2NpxiBaIxwQqBwu4Bzg1ahtnbAWwN@nongnu.org
X-Gm-Message-State: AB4q+uFAllxDBX6Cpoj3ytP9IMixQl2Be6rb615SbQPtTW12fR78DXbF
 xPGG3DPWopMOkSI5axba1eV4kJnDhWDlQqMF5TmpTN800/gxejWWca0qFcn0qejCIJ66B4tTEPq
 qWk3FE6acu5DF7qPG8FKLLVp51X4SG6GSYq+0uoQ/1S+WpBpNXTmtbv670A==
X-Gm-Gg: AZFdTZdm2v/MR5zC6ZV4K/AeY9A+LG9U1RMDb+5f2W5SNLNUkBcb5BMThwpSUc6LG8y
 t5oa882qYUvtVehS6uEeX5b8AfU5tF8EaU7UfJagukg9SikCwjqNd9oMpnsupztnrccoVdh7AUe
 MMccnUyz9t7t5MxxKC+8Nzr/EVxhA4xNBPQ3oWtT0oh//rj2ilAgWkyv8f7YTcMJQNzZKjsfm+K
 FJeuoM92bfA2r1RdL7KboitqL9ibD0ibp7zGC7lftodonLVHI0fOCbfcQrkUH8WrdJgujdYiY0d
 e6wQOoZrFDXrrfSJ0SCeYMcCz1julsNwgIarwNtMpCyIB/6+zkNU8979a1u06ys+mqMsdhz0a55
 LFuQVN8OfOahf0wADb3PQV9Z1d+lwIIoHN7bSRhPBBPqp+Fq88W9c/ah0qJjjFCMCqfPGrZNGZR
 lSx9a9DhEWynboy5/xyM0NPo+ZHOmofKZycgeSnrSWmlo=
X-Received: by 2002:a05:7301:678f:b0:383:71a:2b14 with SMTP id
 5a478bee46e88-389e3623df9mr258855eec.10.1796934852232; 
 Thu, 10 Dec 2026 12:34:12 -0800 (PST)
X-Received: by 2002:a05:7301:678f:b0:383:71a:2b14 with SMTP id
 5a478bee46e88-389e3623df9mr258833eec.10.1796934851546; 
 Thu, 10 Dec 2026 12:34:11 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b6166463ecsm73367c88.2.2026.12.10.12.34.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 12:34:11 -0800 (PST)
Message-ID: <b2f78ba5-f3a5-4b5b-a51d-88ce0eb0be04@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:34:10 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for 11.2] target/hexagon: make SSR.CFI writable from v83
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Michael Lund <mlund@qti.qualcomm.com>
References: <20261210155552.4145528-1-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210155552.4145528-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4MSBTYWx0ZWRfX5YVFVaTIUxJJ
 8APNLUJkMOZQdXtzj9tYDGoiF5Ylb7Jl49STN9cHQnJMo2mB1SpQrh/qrPdEwSHpw5Gyccu9XAq
 /yAcSfQD2+C/DC7UpAXBJxykF9SmSB5WXj9r5FMV5LartQPiylGHmA9Y6M7fn59VzEJQ/+oAu4z
 Rhpi4XhLhl6Pgj8AM62WVpiLKvpewE4Z3RDfQ6ChIOE0n6o7SaMGHFPZnEY9szD+LFmDY0S/PfI
 Adg9eLavNs4a2DhMTU6SEFSh3w/P4seqVfiPmHaAhTb5Z4PB5Q2PT7mP7W04mSQiG+JA0PKe1cn
 y1x122stf5YwjZki9etd32oNjFEedACHPCLqo6LpPS0iyzdWSi43cALYTXEvLTyEM0LWTTkUXAJ
 mnsNlxZA8Q9a69UmZpBpfb5xotLEiu9FCuvoj2c+bzbPTHCQA95vJUKoKD2f0l/TsttOddiT/u9
 fd9ogccFrK++Xb1MFbA==
X-Proofpoint-ORIG-GUID: sYRzxpgsow31F29lFjs1awOy6ywKe4Of
X-Proofpoint-GUID: sYRzxpgsow31F29lFjs1awOy6ywKe4Of
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4MSBTYWx0ZWRfX2Tnn1LMe8cPV
 lYL2wWPanrsMzMXh8v6Mz2zTe3tp+N/38ikCOpszHKy2vnlWZ+u7W+6wE9U6vlaA7+aHRna3sJ9
 +q9YKAOWntIHMNFvHXF+riafQfFupEI=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1b0cc5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=fHvrEMKGglb9i2IiB6EA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100081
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

On 12/10/2026 7:55 AM, Brian Cain wrote:
> SSR.CFI is a read/write bit starting with v83, but the SSR write mask was
> set to immutable.
> 
> When a guest OS restored the SSR of an incoming thread with CFI bit cleared,
> the write was dropped and the stale CFI=1 of the interrupted thread was kept.
> A later rte then restored that state and raised a spurious CFI exception.
> 
> Allow guest writes to SSR.CFI for v83 and later.  Also make rte take
> the CFI state from the SSR value written by the same packet.
> 
> Fixes: e35867b9ca57 ("target/hexagon: implement control flow integrity (CFI)")
> Suggested-by: Michael Lund <mlund@qti.qualcomm.com>
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/gen_tcg_sys.h | 7 +++++--
>  target/hexagon/genptr.c      | 3 +++
>  2 files changed, 8 insertions(+), 2 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

