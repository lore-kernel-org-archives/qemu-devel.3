Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C44606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3ikcffU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MpRTj/Dz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaqBt-0001S5-Px; Tue, 08 Dec 2026 03:04:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaqBr-0001RE-0f
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:04:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaqBp-00059z-6H
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:04:46 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B86OMc41776120
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 08:04:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 T21fP1UKTLLnkxGmQQikHXcr1z3VmiN7S3Bl7+GTSz4=; b=F3ikcffUXjndBY+T
 wgQSgNcV+QbpKjQ9KxUNrsQOUposT5s3Xwpt+bQkXYuk48MOr0fHkz8Hdy52QuIq
 bqFIuB6m2x7ERflJmIn/TXnxQ3bQftaz1HTT3VKvJqigLdMnpWH5Z+wKCOAl4KpJ
 7YAToL03XezaqslCx/W0wmaOQ8Ru4OGzD5/AS1jtqgdMWhMViNPZJ6WThk6m7Wo6
 XiN8ISiwElXl/NCsMtQB1iGcpvWAJHi3ar/4x0/vWn8lVhV9EOHUcuoLBopSobuK
 jB3EWOgm3JoRy3+Ssoldvxy1CJik0zipu7384OUE3xMlE0Cte2TJLrqAq0JKIxHp
 0Nb7UQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hma4tj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:04:40 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7cc4149b885so3264688137.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796717020; x=1797321820; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=T21fP1UKTLLnkxGmQQikHXcr1z3VmiN7S3Bl7+GTSz4=;
 b=MpRTj/Dz4uneOp27wuMIZuRoknmD265A2VxVDeHIlF9bfDQyri+vF4WdFIwCO+uLRb
 nl2M6NrQnZqsA6qdXS5jnVRwRQGjwz4SCdSg4yQZS7i/sE5PC7KInWXI/E5S7CDvAQEw
 3oVlG8fbXU8Vws60gp0M1CXrsIWsMryby3RMPoIJJWkY0RN3ZIveU5DR6WHgdq0t8gqs
 QiRMnazGu/Rg0WLAy7R93lNoCtuwwstIBBT43Qm9KuBMumLpoXKATQtLFEso4EJccOjn
 Mq9tXBpNt6LL4m4CCeTb2wkFnBSSSAzswfWc8QVVaqGwthV2zZUUtUn9dEtBU54DPqlw
 xSYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796717020; x=1797321820;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T21fP1UKTLLnkxGmQQikHXcr1z3VmiN7S3Bl7+GTSz4=;
 b=KrXucUUNoQPhbAjeyPVvLcM3enYl4oPNVOmn+HxqGtl3I8BIoo4JfJwOPa2X3NFROX
 XtSB02EabxU1zRkkcKMA0Uh20XyXLEOky9GSOYOKAu9mRan1ov44gnn7bsUCmaSeEsu7
 LjPBgy9lkNpPQ/u8zOKZozjVe7yFRb8Mw51YZeVf82hCLUH4SZynEi9xRjw8SkKVOExW
 jiD3GnWSzL0Wn7qftpyen+lk0aO8IuWiKKE4Azb8usC5H6hIEv/me//JpDqc6ez959CB
 fkIZwp8hhJbSGOnoEYctfiKselqDjUmDDWQwfkHezRKBDwFaDq5KYgvKBvrDSrksAiaX
 8lSA==
X-Forwarded-Encrypted: i=1;
 AL+hErGbPVm8zOZUQ0U22e5uEZ/ar7LMyLmL6Fg75Ksf3+7CPsXdkT+4ZXcDwcto7OIafTSgl0lA48TrYe6M@nongnu.org
X-Gm-Message-State: AB4q+uHKaVEWWilh8cz7M6OZ1HutM4vXVKYjcd1SXGT8PmsQkdOpMkx6
 T9MZOzbgH1eLG5ALbIswo4tjHTgVTcVy98RIDtySoHbrD86osdGXBOT8cBLi0dqv8BEzFaU8S7t
 y0OzbtHLcZ23apzzkcmqffFNVzDpD5rw9vz5H2UPcmigLgOYTGrnl18hIvA==
X-Gm-Gg: AZFdTZdoR+ap8AnY2S8wMwV3psNet8Lw7dPFNZdACOiK6exFrmZy9HEtalOTEkjzNKh
 HNzG6o7svEOqkdyjt1C7A9HPvqUV5OnY+PZ3IubTxLD8j1FNS0qZHLQS1tNIBqNj0ohbGXln/yr
 XmBotd9lxrfYTCAmukaH4zyz3afiRWDp6OekbtScjIain1v+1vFfkW2kc+pNvAFWSYR3drBmTLb
 UJNTtP4J1gZKxo3eC5zwBDk5EvbYGZGKr5B8gHirhTlMC0KdYCzd8rfQzqYi5VRVcVQ4PLgMU3h
 gNbCrPo3Qt7ztKaDSEeoM1/aMOFegAYxoLMHFQKbYjwm/mIvYAiBBnw+s8bEmBfVFkHm9MJg3ru
 FLH55Em876l2LqcPcZ9sHFu7yqI+VPeyGRO9XctigAMQNniv3LhxMm8/IoVHqtzw0cF578TH//H
 Ju2GZakQ==
X-Received: by 2002:a05:6102:6b01:b0:7db:320c:653d with SMTP id
 ada2fe7eead31-7db320c6d06mr1606630137.30.1796717019635; 
 Tue, 08 Dec 2026 00:03:39 -0800 (PST)
X-Received: by 2002:a05:6102:6b01:b0:7db:320c:653d with SMTP id
 ada2fe7eead31-7db320c6d06mr1606615137.30.1796717019191; 
 Tue, 08 Dec 2026 00:03:39 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace7csm27127058f8f.14.2026.12.08.00.03.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 00:03:38 -0800 (PST)
Message-ID: <a8baafb3-597e-48b9-b860-1194853e6ba6@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 09:03:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] util/qemu-timer: Make timerlist_run_timers() file
 local
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-2-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261204131946.2175006-2-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17ba18 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=-_S_dl5oyfadgauEjEUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNyBTYWx0ZWRfXy/BjjJA6op3e
 cdmlhT41AIOW3/52PEAN1VnfZ7Ms+zIboMa7vifx+Ephx9ozKZdXFJ12xpe4HWOSkGIfm1szVFy
 NnQGbppMa/G9/jN0j8f0jvQ7ZS9L7Wo=
X-Proofpoint-GUID: wQfNbOBylDmJZJt0UsgSOBK0s3E5Imkl
X-Proofpoint-ORIG-GUID: wQfNbOBylDmJZJt0UsgSOBK0s3E5Imkl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNyBTYWx0ZWRfXzy9j+EePGwWH
 64Jgoj2At2X9aXK8Rissn1UtUg3y7cZMe7NCt4F81H+/ilMET1kPBhGMs6G4t0JwhP4nWKWSdaq
 m2SaE2mrRYteX1do96Itx4hUMh54/z5RuLXdQa04fCKYaHHcspuPn4KVjVCUHbJsBKC69Um8VsU
 nMfMIUSxnSwxAsdgZk1yA5x4b+aNinivf6rhWUUy4a8e69Ue4NFrR6p8eqDowtyX7Xeuo9iG/kK
 uBb169zbbLYrGI8Z3lNIxD0GxIBBVWW/fNCAjjGMsAgW4E6aUyG1YgYsibls2wCA3lRkBd62fhC
 CmGB7CcrL9aO5zdkGWxZXZsjvZ6B8Ug3mxaizQaRT0p4D2GiAl8aOI+OE2dBBO/4lyjYxxkhBOt
 8gU/5GQx+ZmVjI3TNpNPWR0tdSxcr+CePnxG18ovDCB+DAX+K0WcYD0EkjNSQGTlQzSCIrx7YCs
 FG+J50ESVWdstsyWS5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080027
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4/12/26 14:19, Peter Maydell wrote:
> The timerlist_run_timers() function is called only from other
> functions in qemu-timer.c, so it doesn't need to be global.  Make it
> file-local instead.
> 
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   include/qemu/timer.h | 10 ----------
>   util/qemu-timer.c    | 10 +++++++++-
>   2 files changed, 9 insertions(+), 11 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

