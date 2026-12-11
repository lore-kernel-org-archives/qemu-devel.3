Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFE0606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RLFtyz0U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpYSvYKV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc98c-0006o4-NH; Fri, 11 Dec 2026 17:30:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc98a-0006no-V5
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:30:48 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc98Z-0007c2-9B
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:30:48 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7cnH3000776
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 22:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vce+PzHzJzD6oxNBjygX5uNIux+ASaymF/azxHV9uaw=; b=RLFtyz0UGPTVnOVU
 C49qB3fTM5y3559yZL1pltb15e63txFYUNVlGChgCCXXYmAJehp+oRnKMO3ulILL
 /YTqXYTYkqajLz1raBYjz4Y4EkuPfmQgRcLRLrFVcrhiaLTqF+VRpVy2dQjvY7rW
 x3l5MUAZWmCvDqt9SMPSWSA5fRNU1v3XiSUYfJlP+GkA7kKqbMG0sxdKY8tF7HeF
 PYwZJXCCpte5vPezWN8dIUP0BtolE0L/sNNKnyJrmbCvRR0IYYjqqc/8zRdrvxh/
 3070pu2Y2eKQRDaezqals0lVL6QUusqVEtEEpfnYZ7n0+nFC9vzpjZeui1mVVFGw
 D1iNTA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukkhj4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 22:30:45 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d7544d113so28942171cf.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 14:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797028245; x=1797633045; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vce+PzHzJzD6oxNBjygX5uNIux+ASaymF/azxHV9uaw=;
 b=OpYSvYKV78sWvSI4DzH0RYt5Tjy1B7djs7w8HrErJaunrgLkOjCdKs8A2Ly3JY/LQ5
 C5Isc32iWS5zSa8nybrrHkr5iWpyPoTkYrR4cFleNLude6tZbBgCq5xU5n9b+k0DBQFH
 g4B5menBXC6NT1PNelF0ZcPnA+sTCSWpQf7YoXA0udiqaZDuaPnpwXPD6kkgZ3cuqTeQ
 QXssQQgA29ldhhmvJtwM/csS8YUWWLixQPgwtCgmctrPxyzJ3PWBy9bwoPg3u0OCWEbD
 y1TgHTndAWqa9CuLWRuBASPid7h00oe6E5dAQl/GWkJ8ozTOFK8fozw7J7GjK/zfMnqe
 xT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797028245; x=1797633045;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vce+PzHzJzD6oxNBjygX5uNIux+ASaymF/azxHV9uaw=;
 b=dSd9PDt2wQ1LCDovYSfmVzlxm/VKIvMUX5Y2T6dN4usFwbDa7pKfpfgjrtvkuxnfJc
 9/lCOesMhEqwGe3w1w1Z6CytIjxZjkBDYajAJj27KcGDV9Um3MEmGK4VanSzGJ8J0Yzq
 I6U8ynfloGOPvFkcBzhhTx7SP6oTvKakpoMeR1Kl95MHZVq4YP4PHqYLb0zID0/gbgXO
 YS5gf337VsF2nt7LQSaEeq6utKjicP46+zwNisfRbl5C1SSvnu8matoozLh+IkCfDpZd
 sNDzhe6KbcFw0LWDoSLn9+OjbfLy5e17m+c2sbmSEEWcC3BpdYWMZAyOfTrUTlYkkHn/
 xFRA==
X-Forwarded-Encrypted: i=1;
 AL+hErGu+mRNKUx2LEMjtYhnL9j9fs5pCYYc3VFeBeEPzqU1GRq0DKI6lE/PuYkLEMyDtLGvQfJfOJgALnDy@nongnu.org
X-Gm-Message-State: APuU4Z+O/7wRH0JNZ+Uo3Zsh11e6TwfK8Z/NaZmv4i1Y8L3EEeD9oedt
 80VktFmeMKHSXOsmBrady6F3wNkJ24Tyw8sLboK9M40eWbV5NFaKYklPvroKDb5AtiSoQUN9TZh
 qs9tlo3rh4DJ8UtNKslOrCoo6/jb14VYGikVCgIMXqWEdlgsM5WLL2oJk+A==
X-Gm-Gg: AZFdTZfQxFjxt3VmjmlTa4Z7wUx5AOK3XCi8EEksoZfBqmEzJAidwYg19AYIDV3J/m3
 uwQx5DBKbbbUVeknQXO4JbyOwYT0uh5HekA9Q0LIrVlug6CORYN7BPoxng6JSmWwJXXpIWX0HqX
 S4ID9etD9BK6ILJ5eWI6F97NG8smUwatFA7DEEy4vBGeZxpPoNlwVLsEMIQI47bBZ8ouNxKpqhb
 bK0Yh9LiPIrlhwJDr4IzZSBZkGWfqxIePgbXvzynlZI33bWkHteZKQR1U9cckSJOiBm2KrxdIFY
 TnHcS5OZxVfF5k8c0h7nYAgG/grvtGsiOwYaIOYmt9HKS+ZCVt/D0DTc+QXvf5t2cbcOfefxKiz
 65QnDkzeLml0ABSkRqgdg2RECvDywlIXIdrYH3u+3+1vruOnkcV6gB9lNnWO1SzF2ZJF8nJd86Y
 2+nDq0lq6opsClgf+DXw==
X-Received: by 2002:a05:622a:64b:b0:536:5a1a:e5c0 with SMTP id
 d75a77b69052e-55e990de88emr71650001cf.53.1797028244936; 
 Fri, 11 Dec 2026 14:30:44 -0800 (PST)
X-Received: by 2002:a05:622a:64b:b0:536:5a1a:e5c0 with SMTP id
 d75a77b69052e-55e990de88emr71649501cf.53.1797028244410; 
 Fri, 11 Dec 2026 14:30:44 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bd69c2sm39147625e9.1.2026.12.11.14.30.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 14:30:43 -0800 (PST)
Message-ID: <ec1e7606-0c2a-4339-837d-1e9026a0cf6a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:30:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: target/hexagon: Add info tlb support
To: Sid Manning <sid.manning@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <CAJpW4SUWhZmq8ESjHjV6YRBP+kthQ7aifdDSjABYEnO7-r6jVg@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAJpW4SUWhZmq8ESjHjV6YRBP+kthQ7aifdDSjABYEnO7-r6jVg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: BJIa-wXfa90Oh_b2VLahEGJ7q66GbEzz
X-Proofpoint-ORIG-GUID: BJIa-wXfa90Oh_b2VLahEGJ7q66GbEzz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4OSBTYWx0ZWRfX5VqFtppTQQkF
 dkUkY3t/CLqKMGvBOnuz3Jp4Er6Hc/f6Z5dhXcK52UH1DqayzBU0QUNfmMXyRM2z6sWmLr/g+S6
 hRqBQzaTZ2Q2VLmBWCURQUDw70mXbszH64IcQ3GKIBo+rOCKtMs7GXbxBAFl9aCISzK2fhTki5P
 8tv/1uOa2t2GeTbH20u+SqnDsPdIdR9chv89PTdoBmVaoPxkZ+WFw0FL9oCNTsuKX47sRZiePl+
 p50mxOBLTRLpH7GkV2zvu1vaFBV2ZKhnmAsx1GNokhXHOvjfVXtwSrjKCVPTAtGqW2BmCY/CWSy
 F1JsOvDJC22+ZwJ2Fyjin8bgcI+abuBwh6tE2LQncEAKGszbsFStVW6ZfEiXUoqEelgsWmUZpHw
 gIsGDYc4VMLi9rEOYTuBhNuVM7S/1KCDz/1SCAI+YP93rxOlBTVV3rA+JDiHtdLlAiHdP4bk5c8
 4CKRW0KeurWBkJ7nAxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4OSBTYWx0ZWRfX7nX0u+bsPuQK
 3UHYgQuqe+dS24EKhbFXpgHbXtq6cRi3VXSV6z/0mcA4qBU44sQXxJYB39HqOrMGmo3TGXxlMPH
 Z0ZSVTl8Xq20a8fmM3GaKNNyNBT9oec=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c7995 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110089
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/26 22:21, Sid Manning wrote:
>      target/hexagon: Add info tlb support
> 
>      Expose the TLB contents via the 'info tlb' command.
> 
>      Signed-off-by: Sid Manning <sidneym@oss.qualcomm.com>

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

