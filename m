Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EDA606A32A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:39:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S5tKcIw2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X6OrKOUc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3Sv-00020p-E4; Mon, 30 Nov 2026 10:38:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3So-00020M-2U
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:38:46 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3Sm-00023S-HS
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:38:45 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUD8CMP2348446
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:38:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PaMWnARxSYmG7kiFPKhHysn0/wcdUH5a6YRwNGci7Rk=; b=S5tKcIw2SwVKjPbG
 is6kTHBeEpzg60HqdTpj+ZhI6IxBFbtg/7ap0FNEs2u0MCSdrtkVr08/AxcHsQMH
 xZ5utRc/VqIdgtoAhZZqdFyqOFMQbxx6X4FMZ4UN7R5QaaBSNNu5+LOqqazqVxRS
 aYbYGCHiFjnR8+gPPSgpw0dMQjQtqkzx9FF0QougaozGpMa1lP8AuCnJM3jB12je
 dchouONDSeyN7ihL1JH6p6ByCKmRpRts59B+Ha9zRpffv5+sit9LID/JWx9msj4W
 l5jFG5/TT5tcsYjqBOVaIIyE0G2tu3jNcM4CbT58dGRd2aJ0JV5LVmbDPIcwRVkN
 rNBZWg==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793h94j-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:38:42 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b0e878f574so157845367b3.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796053122; x=1796657922; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PaMWnARxSYmG7kiFPKhHysn0/wcdUH5a6YRwNGci7Rk=;
 b=X6OrKOUcbudLTaEHcL3OVmqP7E3+vHRE4k5RIRA8sWzq2JG5dXHx7+/sETCSwddYxM
 IslOzQIX4EWcyD/kDiIuLCqVmcBsMzqROwfC1vTeTVvXDyXrs4npYLOq1osO21mFQzca
 20FeXu8vapXvKVy2/bFxncpVrWeL+UNl2o13Sztig4K7H9yqeVwE6sV7gSbyKsvoKTyp
 gImaqOTwKi7gNilTwTDlEuIypV5VmJzm9rFn55P1mbQSRv6s1dOybywagRtDjmFRlY2T
 MtP58xrh4IXYyXoNA6Zx+m0Ao79K0HC9/MjcZFOXkLAOpD5ujntNMa49Y1smJmfXIeik
 xpiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796053122; x=1796657922;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PaMWnARxSYmG7kiFPKhHysn0/wcdUH5a6YRwNGci7Rk=;
 b=ynmUH/uMcUm4c8cWaQSsJi+2LtgiyIThKdspm3U4q7t2dJNA2fPue4Lty75Jxco4Zg
 72dSv0RbxieWnP9jVFpwbROKsjYgCoJv0dvx6zXtBgjSh7q6X8eoihXl3gGPgf219hL2
 MMsG0BofF0KxvZH0DhrHGmzWVhkR+41wAsaz6VeSAZQ0RgD5w8bk9+gxLrmcsmqNSIyu
 3Wvc2lhiSmK0BIihfh/dB6ty6rQAIPxMfBquxfFDr0uJybWAZ3U4obYTdPQK9FXsOs7z
 zi8oMcsKgkWpY7/tZrrvvPOi3A5eMtah8xD6zWZsbiyihn5WtOXSY1J7BvRg5ofhWdpd
 jPtA==
X-Forwarded-Encrypted: i=1;
 AL+hErFGu1oDG43qq3SCGzJteBAOmGw5JdF/d81EbhjNc3PZ2F/vkZQeEzBuBJCSQvyADvbH09obS1nWbnhD@nongnu.org
X-Gm-Message-State: APuU4Z+xkDeMNrELBJ8K6sLqPb3wvB6JeVXiNWsnlvZDVDE+WYBMOGH0
 Eu8BjXaB+r/6RDuspGMRcOnN49CmJZ6VyEuo2jHudfI54sJeCB5RyfhQq0W6ZU8m/+55w69TXpg
 3VLwH8BQ4kX3jfPDTBwMbHytXOm7j8InJ8v+5gCqxA9h0ya48bSF09fuxjA==
X-Gm-Gg: AZFdTZfYZYRhSVPa/jtNT46p+2CF7qPmK0ViGE2p1oDAHPYzqSTfogXV3Ahw7cyfpvI
 q/MWo+phj1WeYqDpm0yoiC4lYlAqa7x1zLm/bF8sT+W7Sfh5YrwdgYDNiQaybJ/VNt33b+DoHei
 FH+W1hAQkrF3Y/TVsN/dItp25g2saTMY+2DY60rdFgU5LVvEsMwstvxAicTkxEwFUCCcr3wnFD1
 5w+TnCcTJZXhBdZ7Scb2N2oV0+KfKBwc3qP9kewuUQKNIuG9lK8T5wEtBBWb5k3/W57JmPKv6Pl
 oFLwMPInWXq+DkNtpDFLfemmfAj4x1mzYQlnbadXRS8v3Vmp3OfGVOPQ3srlojnobLeE7CnJNUy
 kDJe6S98ESgI26fwriZ6tAhV3L3cDJzoXgdPHjBejcs7cNQKJsGiiu4b6U+dHNEFUOArpsphe0g
 iPimwPLFSxAYQRA+ClMTGnESgNr9TK1hk=
X-Received: by 2002:a05:690c:113:b0:8b4:d982:9239 with SMTP id
 00721157ae682-8b518ee8b03mr134183317b3.20.1796053121892; 
 Mon, 30 Nov 2026 07:38:41 -0800 (PST)
X-Received: by 2002:a05:690c:113:b0:8b4:d982:9239 with SMTP id
 00721157ae682-8b518ee8b03mr134183187b3.20.1796053121292; 
 Mon, 30 Nov 2026 07:38:41 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b1ed8b6a05sm41613493f8f.43.2026.11.30.07.38.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 07:38:40 -0800 (PST)
Message-ID: <4020ebe4-b323-482f-af23-26a5801030a0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:38:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/remote/message: Use address_space_read() and
 address_space_write()
Content-Language: en-US
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
References: <20261130-remote-address-space-rw-v1-1-621fc4a6b4c3@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261130-remote-address-space-rw-v1-1-621fc4a6b4c3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX78Pqbjs0uBAl
 tFwP7e0Pr3cg5Dejegp0eeoHXU1q3fdFQPqPlCxZmbevVN6HuqifocIGDsJPyM5RZn50cUajLZE
 QqwQb1TNRiupM4xwlyxDoi1PBDKVL40=
X-Proofpoint-ORIG-GUID: 8jpTMW9ZxkTPQi0c9V559eAiQgK786DV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX0VwqSZtlbvEU
 7FUxKcb5x2Oz5i3j7HcEEFAGdIM2ynXuF0ZhULT/sLd/QMR5oxA9MUrrApBQa7iHqsmQLrzgbB7
 3c2bsDLOEchZYWKiM7gNWCflgi8qYVXdpDM1FMXqyH3WZ2lWmV+dRHM6ZpPwngxZmNzpsZgmQFR
 lFpbqmNowyU4BpzM8kuO+DBrJRqaOqgGvl/4EJK7p6MmSnQ+W115Qtd287WBub49pM28vt2O028
 Yn8BgGtYgavFd7ZhTmsPEKzthoU6a2l3OZDK2U5kKfZ3HYpgoSeUhBVU3JCvIC3D1HgyU0WzuWU
 a6tLzaWMQNqO5DKoJeCDnbZFxwByhhjJcG7i7kIOvfVoGhvnXQ01+yea3Qgdu1BeVJPQSe4fsCC
 D9lDua0DMjTGFYqS4rJ8HfRocrX59LbH0TWQVcriAUEgVHrOhTPLF9KHqrjfVEs5cu1zROS1jgm
 IEgjgZabxDW9DfXxcfw==
X-Proofpoint-GUID: 8jpTMW9ZxkTPQi0c9V559eAiQgK786DV
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d9882 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=DnjwBfAP5B_SQ4TY1cAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300062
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/26 08:28, Oscar Alejandro SÃ¡nchez Lucero wrote:
> Replace address_space_rw() with constant direction arguments with
> explicit address_space_read() and address_space_write() calls.

Correct but missing the "why?" reason.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>   hw/remote/message.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)


