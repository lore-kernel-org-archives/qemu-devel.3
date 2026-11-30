Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17675606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TzDE85P3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F9T7GlqZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4rd-0002Ku-6t; Mon, 30 Nov 2026 12:08:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4rI-0002Gt-2O
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:08:09 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4rD-0003LJ-Vf
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:08:05 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUGRtp6662115
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 NIP8K98/MwokxqTExcZUGeqjhYS/kRB9YljEKkUv11A=; b=TzDE85P3YXCKSCLx
 UCmW6aD72+PGVB+ifMjuJgJ5DIW1xZqFmJKp57jQrP2GlYmz/6XYz/9ntK1UETz7
 A9LAimSqwfHPe2lQzjAP+qPet6RvbISMqRcS1Xl2cL02sVHDa/WIFcfEW8IcbLCG
 0d9OkIL8ZW04OMDWHHBATwfEqHyhomj25S+lJrJqWeG9BeX3XcxXIjSlhx93dnuL
 KnjBbn/Ube0eNEJcU6ev/gpHmIJNTVeIwKUok44OMi6pY34JOybKG6PIQFBBM8IC
 kFHQjtiYrohk2DROOXbIUlCvh93vSlsbp5UKrQIXtp62DsdUNfWkCnRo/yOOXgae
 a4fZmw==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphr58s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:08:02 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id
 956f58d0204a3-677c2db10b1so15993013d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058482; x=1796663282; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=NIP8K98/MwokxqTExcZUGeqjhYS/kRB9YljEKkUv11A=;
 b=F9T7GlqZAorm5tVJ6Xrdlo34G4ZvINZYvQoEAuxX6bi6Wp5e/JHkuvtOqPdU4yrU+N
 dsjdU6fAmd/k3beSUrb+twVrLGwTa6tysPJUyLdZ8lzEnMHCj3vnkcei74RydBLj02xe
 UsAaQriIyoSbSWA4ObJPRCdbfRQ9oTA/VsdD6G0jtRKMjutfz7v7W32M1B+ghuUQNAlg
 K/msj26TbBVMl3rJ6yLiWHmbPigDB1+BIRyoECaaWoqL/vFzp2yXqEMY9BrRVasjULxa
 uFYmqAe6Zzt3gsAmFhs7y0F/zwbvKkPzTxRINzP1qSZ4XA87N0M0i+WdnKV9y/SYdD8w
 AS/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058482; x=1796663282;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NIP8K98/MwokxqTExcZUGeqjhYS/kRB9YljEKkUv11A=;
 b=qIaGelYPzZD7aSj52mIsRx+150dxIqj4T6PALJuvsJ4HJff0z23rOLX0XHgKXNpAFr
 rGvm/g+LKT5nN3UA8VytJMAjxgmCK4EJieZQfUdi9lb+BVIM/STj014zILqEgkUS1gzT
 JKYYnxNjHyHC1e8nCb+Yu+0F2YlHVcYqU88zqdKc8yqndsv8Rzu4EUV1qLM8seFSnim9
 ACBGh5I8l4HngUykSdGCXYsZ6Wm8XKNuzezdbxHP40jik2FjC0w71G0o55k58F2Jz2HF
 9tBbGZ+qVZc7hs+r9fvCbGhlAFUKBF27cglzC4lg4XA6Fqds0/+N3HTzuKsLc4toIyZM
 ZGxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHdh0NYSQ4mqRjlm5g0fAsd4yq79BcA0KJARCqXbabwuAz9juuTZnptZA1GKXZ0RJtIzMB4AlboUtX/@nongnu.org
X-Gm-Message-State: APuU4Z+eG7YE+05REZ5U9HKa6Cn2cBbBeYlf0Bd1GYkibDNaxfsjzkti
 gLlRTNqi/51G5S0JX+9dtFz8SVs014G3UEVmjVKJChJ8GDP8397Vot/CuKn1th6hali/rYd3D9s
 DU2/Y/bOrsaPJJqjlodBHIZMjwN7SlvEbHma04d1OxdzLTBmmcya8w4GlmQ==
X-Gm-Gg: AZFdTZds6DtEUD0Z5tGP/1UflHL85gKr9RjoZ0zzRnBoVx1/eWI9C7DnafKYB7Xbe+p
 CROVOEPGderwC02eDGhb25CR8dbWu7wzkLLPnML14HHO37Nasym4xzvgv7W4pAPJAw9vt3Thlmw
 lUnLtFCO3djg3dZGTTKbz8HMrLZLPRRzGsziKACGC2nIZbugNPQGOKKB6rz4omML9tR1W5beHlJ
 qNeQ3oAvsTe0TDvfWol/GjVIe8hPhsaEaNmNP2X26O7ROHPBY1F9lMJZaQOU0GJ6czY9GbLjuxH
 iU4pM5Kzmk9nRnGcl8+QMjlYS8XoWm4gOGU9F1Wk2vUVUfFnCjHwcEHcvnNLRbn/oz4W15yFixy
 axLq65XwDTAk+yHF782WxxoJjN6OKPBxCKA2NjHQGmAAPUprEz45O22eM9bZiQv/rUEA4k9xjdi
 JFvVba8N56rjE+C3oldZB5SjK9M7hSICs=
X-Received: by 2002:a53:a38b:0:b0:67d:aaf8:9561 with SMTP id
 956f58d0204a3-67df449aa2cmr9773947d50.67.1796058481907; 
 Mon, 30 Nov 2026 09:08:01 -0800 (PST)
X-Received: by 2002:a53:a38b:0:b0:67d:aaf8:9561 with SMTP id
 956f58d0204a3-67df449aa2cmr9773867d50.67.1796058481322; 
 Mon, 30 Nov 2026 09:08:01 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853368d3sm911849125e9.1.2026.11.30.09.08.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:08:00 -0800 (PST)
Message-ID: <31361c1c-5ee8-4fea-90f8-a17d1e4617a8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:07:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2 0/3] Fix registering of VM change state handlers
 in post-load
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Laurent Vivier <laurent@vivier.eu>, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-block@nongnu.org,
 qemu-ppc@nongnu.org
References: <20261127144439.627586-1-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261127144439.627586-1-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0dad72 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=GaQpPoNlAAAA:8 a=EUspDBNiAAAA:8 a=eZ4aVGBTDvc8R7sXzEgA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22 a=xF5q_uoM5gZT5J3czcBi:22
X-Proofpoint-GUID: _a7sEbjYuMNIWLaYExOfK8oDOd7VsAVF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX7tPVsmp1EIKq
 k9zOkUk6d9fXi0KxY7VpbgeXIyFCKYEpqWUQliIxwojn4x9BG0ewz1n47Ml0JRkFoQS1Kcf7hDq
 Wmy/uZf7vyhcV0d/GefSY1pg+mg82XQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX4iidfbpveB5N
 2W66A7d6M2eJxpI0D+WO7jRiLKIxYlDSpGE8A+42roc4XwV06GMx6WaxWfux42WNV6IOprLwgmG
 dL1mVFUIz3/eh2wycyG/VR1Frg0TspeUWLwGkqJ8QQzCoC1Ywcqn9RkJ7bYjs7FfM+9ECDqLYAt
 BcQiMKJ6/dNUogSJ4kM6dtq7iNJqd0Q66cxKI7y/PW6cWppbvlEC5glAP+zwl9NjKxYAbNNBkov
 mWosJutwZ5zFnJJSPeV31C9VEbFkg2K6nNORgh8m4GtlIoLCKrWkVz/CDopDuUZUeWk+ozSa4ed
 WZHUovt000ug/FSH9azu4TIUL5fgmUgiG4SeDP08b7tCJoff+ru5SfV/fJXePQEX72T4Z0BQLMc
 JgbN3tXnJ2Ru6nEiYpkW7koeWSiDAAjOtT2XF5BG0kAUYfTXq6U0bSrguajXXzXSTf2+RwaVucB
 98ggE26E6u8zHLGCdRA==
X-Proofpoint-ORIG-GUID: _a7sEbjYuMNIWLaYExOfK8oDOd7VsAVF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300068
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -14
X-Spam_score: -1.5
X-Spam_bar: -
X-Spam_report: (-1.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/26 15:44, Peter Maydell wrote:
> We have a handful of devices which register a VM change state handler
> callback in their migration post-load function: vapic, mac_via,
> spapr_nvram, pflash_cfi01 and pflash_cfi02. All of these except vapic
> have the same bug. The intention is to perform a one-shot operation on
> first resume of the VM, so they register a handler in the post-load
> hook which then deletes itself when run.
> 
> The bug happens if the user performs more than one "migration load"
> operation before doing the VM resume. In this case the post_load
> hook will run a second time, and the hook gets registered again,
> overwriting the state field holding the pointer to the VMChangeStateEntry
> struct. Then on resume the core code will call the hook twice; the
> first hook called deletes not itself, but the hook registered second.
> These callbacks are allowed to delete themselves from the list,
> but not other callbacks, and doing so can result in a use-after-free
> (because the QTAILQ_FOREACH_SAFE() loop in vm_state_notify() keeps
> a pointer to the list entry for the next iteration).
> 
> Fix mac_via, spapr_nvram and pflash_cfi02 using the same pattern
> vapic already does: only register the callback if it isn't already
> registered.
> 
> pflash_cfi01 is fixed in a patch from Philippe already on-list:
> https://patchew.org/QEMU/20261124185556.81132-1-philmd@oss.qualcomm.com/20261124185556.81132-2-philmd@oss.qualcomm.com/
> 
> thanks
> -- PMM
> 
> Peter Maydell (3):
>    hw/misc/mac_via: register VM change state handler once
>    hw/nvram/spapr_nvram: register VM change state handler once
>    hw/block/pflash_cfi02: register VM change state handler once

Queued, thanks!

