Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEDE606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CzvaEERb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c0e37/2y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZUc6-0007h1-AM; Fri, 04 Dec 2026 09:50:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZUbp-0007fX-Oe
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:50:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZUbo-0003N2-1K
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:50:01 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4ERQ802628904
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 14:49:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iRtsthq85sFBjBoT9FklJZdEyjdIzmO20V1AgH5iUlc=; b=CzvaEERb+2am2TZF
 jSa61KIGJpwSXmRjhCot6/jjckiAKDKr4xCwiwrUsqsQCNmLD0N0+2WgJF7LbA8m
 I3yWuYrpI6Gcpn7s2KDPQiKde2/MotUTHeKLgo8aG3aECjMd9ibd1x4YHRUr1Wys
 MabwSqwKhh9g/scZUaZEN+CyGvkhZ68enuhnAgbI4mCWOrcL1TN6n0nJ9POQhdQv
 +3SOzRAYXH+rlsGkCLGZwepRixrxNnkiIRh6E7GJN+SgMh1E+NgAgCX/e3YGD2YE
 Un5pLOiX086VKc54ccHFS9YMP0riTvcfhlC2L0ri0ESt6kLM9oQKf/X+K7uvpyAy
 FVDvmw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rhpcq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 14:49:57 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-99e0e6de971so168358241.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 06:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796395796; x=1797000596; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iRtsthq85sFBjBoT9FklJZdEyjdIzmO20V1AgH5iUlc=;
 b=c0e37/2ygdd6VABxlNfkZxYov6TaL1p+jsttJkbUHPi7Y4YSDhmgIfdunE++ttaxub
 ahy+uB8hBpb4G3YGOf+7I+RqxaCrYzPADe+ZVM1ZL1hsI+xWlMbpnegYWtwAYfVfpFMp
 /OTKvAZ2w2TwMvmX98sRNrXZBIA16Z69B265Pj2SjWp0XH3iXiqNMq1zmzZOLj/gnXVZ
 VY2AUrDkmwd/HprpWBGKUlaVsLwAHRla0GlkrY6lxG1HiXvQ5d7g9Potgt3vkU9GVamB
 hWzGRbfKduf82kD+L7/xPP0xP24WgtumQRut1sH1S8jGTgo4WdC2GWVZcbIi6PStGiyD
 aykA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796395796; x=1797000596;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iRtsthq85sFBjBoT9FklJZdEyjdIzmO20V1AgH5iUlc=;
 b=yv8gUqRSooQO6p66JHXOHPDahVxIvaSMoMilpRSVrHdS1beM2qH5JgrrBTX38umXIr
 v2JFQsNwxzq4CK/pBPm4UD/xAt6WEOs3hpkJ3r7GCxFa6341wYuZZ7hovI7VNLiSrWpH
 /W0OLspcL/uvfV7GjxdvxUEmT2B+GLzgNTm+XIgG94JxoyUGpI3yHbpyCw79CFrplkBE
 99tMykSEeQU9NBfGGA+jj9v0Xv6xh+w1BX7Kaw2oTtAyRomreD0wU6ENUYL0t5pt9dIs
 hTk0x9Jc02vtBEjV4fV4Hi5BU866qzug+k/fYrL5vtvRvilJ9j399QsHApqh4xB7RzQU
 OcMQ==
X-Gm-Message-State: APuU4Z95CI3+GRruYJzwxLic084nZXw64xAJkELS6TXdLk5M/NMDxKw2
 6a3z3hpxZXusFE82Vy4s5V5e2JdjvJH3GG/eTuhTkHtaPDmLq0f9+1qvPqnAIsdxyIPttdJFkY9
 m3aVlcLFjvi8pDJm7ZzbaLlDZawmE9S0JhPDNlKn5hWO9r7FJGFYy2NJnfA==
X-Gm-Gg: AZFdTZd19gLmeme5TOO2wZqpBv4PyA+aQzJpW6b7+rdhkGm9HHnKWxxzMIqXiuJTEv2
 6OO2vdX4oXbT2bCXOQSI8X+oZWOUMBrI+WOjoOGRPpw9hq6dzcCDj7iRKdqGtzI0IAT/jyFsGfW
 6wl5iN9eV7rKiNyMVCY5f7GV8MEFQoT7qAsYFS4+faUmdFruqtcYaP1IoFO71HIXqtuGC2jZbs/
 sIMx6lHSeijdraYNuO/mmENQW4NbNVmOISfJ6ZMHDD+yz88VRLd1wHZapG+5U0mi7t+Q9KGfaUV
 8VSeKZsj7LsRrxdpA6oFDVtinrmv12IR4yB9QhV9zlFEmRVEKbCafcdReRQyJFWXTP982a+KQCI
 xss1BC/6qLJrlefxnH/lRwBVPUG+5HPqUm1VdXk78wkA3D9VwPex9IxOY7NXSw6qcSdPdwoYcPf
 FlqzugYUkwjL1ynh91MQ==
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id
 ada2fe7eead31-7daec8043aemr1568045137.16.1796395795996; 
 Fri, 04 Dec 2026 06:49:55 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id
 ada2fe7eead31-7daec8043aemr1568026137.16.1796395795492; 
 Fri, 04 Dec 2026 06:49:55 -0800 (PST)
Received: from [10.60.206.224] (196.153.128.77.rev.sfr.net. [77.128.153.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172f3635csm5689899f8f.26.2026.12.04.06.49.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 06:49:54 -0800 (PST)
Message-ID: <7f276bdf-4043-410f-a26e-f1b84943492d@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 15:49:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2-rc3] igvm: push the new cpu states after igvm
 processing into kvm
Content-Language: en-US
To: Ani Sinha <anisinha@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>
Cc: qemu-devel@nongnu.org
References: <20261204144016.34725-1-anisinha@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261204144016.34725-1-anisinha@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: xkI56uyhAkdsStQVUXEoe-IDnHwcXE5j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX5rR4YFPAbSAc
 mWi61vhmzdwWATlbeY/m3K6ciPxvD7MTBpnk7H9f56MmnBNCN1Zc3miRcqJ3fXEHJr3KA+78k1D
 qiV+NQDfmdWPPtzhmbOnHSOTWgI7Pg0=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b12d315 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=IQ6KZ/e+kiAnNLEYD3dqHg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=20KFwNOVAAAA:8 a=opXeNmii_vgX6BqhjXcA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: xkI56uyhAkdsStQVUXEoe-IDnHwcXE5j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX57bKe19W1cHT
 fA0DiRsqS6ejXqmI2okDpuxFWMriwJmxvoCdVHGD0bv6FxpgD9r0UJPiXMNieHrZRZCobm8U49y
 wn51xB0DQjDiF3z9Gp/WhPLRFktZwjz9MV5zH6Nxo9aruH9686R6Pvw8jxFoWdrMJrxNGlNHQNX
 DBTU4jU79T8txnVkPZjZRqdLRflv1ic6v+RZyyrunDldwwBSYlR4/AVl73DzA1jVB/L3LqcUa6E
 d5YZUTValoYdXKkTHeYqm5qZ6mrs9KGHQeqmV+v6Xqdqeo8/VbkPgIlSTJZVI6mcnShoNaEsn0Y
 qZtQZfCsKSkn2JPSA41/v+UHDei+bA/mWiq3mO1rgIYyZTMZr9y/iUXy9MXfoAYY8DSWkuDZ7ON
 wkPbG++XsvAf6PDSL3nzY8ZS9G3B3z4N3RUspdODRe9/O9nsQijSayZy38lRUaApSSwc37ZQBaf
 +hKpAUFuAGVfO1yJCog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040058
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ani,

On 4/12/26 15:40, Ani Sinha wrote:
> Once the igvm file has been processed, QEMU has new cpu states. These states
> needs to be pushed into KVM before finalizing and locking in the launch state.
> Fix that.
> 
> Signed-off-by: Ani Sinha <anisinha@redhat.com>
> ---
>   backends/igvm-cfg.c | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/backends/igvm-cfg.c b/backends/igvm-cfg.c
> index 653f79bef5..7967087ff6 100644
> --- a/backends/igvm-cfg.c
> +++ b/backends/igvm-cfg.c
> @@ -14,6 +14,7 @@
>   #include "system/igvm.h"
>   #include "system/igvm-cfg.h"
>   #include "system/igvm-internal.h"
> +#include "system/cpus.h"
>   #include "system/reset.h"
>   #include "qom/object_interfaces.h"
>   #include "hw/core/qdev.h"
> @@ -68,6 +69,9 @@ static void igvm_reset_hold(Object *obj, ResetType type)
>       /* cleanup existing memory regions first */
>       qigvm_cleanup_memory(igvm);
>       qigvm_process_file(igvm, ms, false, &error_fatal);
> +
> +    /* push the new cpu state to kvm */
> +    cpu_synchronize_all_post_init();

I'm suspicious about a such call from hw, as I'd expect more
to be necessary from KVM perspective, like kvm_reset_vmfd().

I'm surprised this is discovered at rc3, this is a kind of
invasive change.

>   }
>   
>   static void igvm_reset_exit(Object *obj, ResetType type)


