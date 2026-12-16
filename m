Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083B7606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f13sD8yI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QW3nGCRq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyUX-0002xn-Bf; Wed, 16 Dec 2026 18:33:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyUS-0002wQ-9f
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:32:56 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyUQ-00076o-Ew
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:32:56 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6a94854774
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4ULeKCwjHWDaWoq6HPIR/NVJYxn2b9kbJ5uctqAyBRA=; b=f13sD8yImjms/tHb
 NmSXQ87mZVSgMrkeIXA0Iikos7NzyegUGhy03uFGiY23skSrf4lVpUSxkHYE24/S
 XkW51L7qNB9/gKqUYnOuSBr8PYSYkgM6nL0EB9ep1+7qzQPCagjh32IGTtz45SoZ
 aZP2iQw2K8dZMGeNvhQvpAzTWTTHdFjGpOJAWDt3CLMBdUaXINuCEHy9b4ZFys/+
 7b8VwWyxB2xkUcS9lvXIbry/+TzinIlGypmwQfaElz/1vXphF0jgku71VHr+HATH
 Dx/gsAzbvCZr0BhWVEWF7K8FceB1/OfsNfnnMQD0UY9RfHE2irxLQblNWVoR9FBj
 CYQZPQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhfm4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:32:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-341eff9e381so115728eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463972; x=1798068772; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4ULeKCwjHWDaWoq6HPIR/NVJYxn2b9kbJ5uctqAyBRA=;
 b=QW3nGCRqQi+0bWMjJ7QcQjwE+pYBDClj3+XaskF19QHrpYO+AId81OBXdfrm6fNa4b
 YINXRoQBnKCReulNT8WZ2tlYuouvCqHIrpDbqZt14MwuiGN5C3FH0S9VXYyGaX7ms8Zu
 Zw0iWNs47Z/EHZZxjrK5Z500wJBGKX5faFPZyci9iscvjVfCkO7eUsZYUAxlxk2MmE1E
 XqxUda9EAJZcfAMAvjkC1S4Mr/Gr5tWtt6qOMWj2OpbnN69Q+dSiQ+3aX5aYjEpA0WnA
 qp89A+3XuKMWgiKm7k8MlYk/CRuPGgRhSPrRsn4tbfyxo8tyETUm1yp6cEiMwnJdEPli
 KAyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463972; x=1798068772;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4ULeKCwjHWDaWoq6HPIR/NVJYxn2b9kbJ5uctqAyBRA=;
 b=g5ViksdqS80yM2rdHHBYRot8KVFlcssHSJ3yWW+hXhmU2a2w7NkYhuWnPqHrhet9NJ
 +RD/80F6GltBcW5VuHbawqC+wCwGdoaJQ1WhX1Kl4YhUxS4Quk0i2XJ7by0aMVUCizA3
 6bcWvXnnOND7nrw83soWF28Ffiz+t48Lbf98gUYgQGt/+eyqnAGNZf+2uhaiTc0JEocq
 9nFAZCIHGPAq8isjYfMDYHYi6ELcMZ1ye13TDQGJfz31w0eG825ZcFhl20QEmfGT9QjT
 8JeFxh70Yd5o6ACDbOXTTzcSppBMhs+Peyyupvmld+IW0CLaRikILl5KSmeBFrKMy4BN
 NtcA==
X-Forwarded-Encrypted: i=1;
 AL+hErG3AQ9hCpI7h8veSCwc2SVEICnIPeV4vzPE1GAIpgJ86HZ3ECcC7m+q30CAjJ088BtBPI7u7yXRhCu2@nongnu.org
X-Gm-Message-State: AB4q+uE81FPaVy8N9q4/9Muas7qI+J6VVCXKeGdZzhNEU1ckTxCFpnAP
 GulM5SDSQqR/gi7Wb5ZQlqaJWRy4HrJE6yXN0RC+gDFuUQ/T5AuiKSvCCHGkrledRJb6qpDPlYQ
 3Y8e4ZGq9yl8AbjJx1BIh8+H2omlb3x3D8P/LRraXW7W5rsqb2eVIj/Plug==
X-Gm-Gg: AZFdTZdrXOI/WAk70P9zilryMb3cdUdaCO+QauFGacfpUDgnKenfE1jYfZqc80wf7VW
 SXPLKIPKVdamJVIseSxwyFqZucMJc7RyqeyNpqY035WdPNwT1Y0p6zai7mq6oIq8hCOezShWb/j
 kgmK9DgIBMogHG/efVQZljqWARedvRaKuWYh/w3ZlC2GMjJYOqwxxtTNXBc0GwT9T2N3y6ZA8XA
 FhakOX/FswL2Vhp1ue7zDn0yqcSiP4tbbium7FTOd6Zy103JJkYxZulbtAlBNopdkCtNA8J0+Qs
 jBdvSomHAFGpbv/KTf7xHMZLxA5Qoi1h1QUgpZ/UqGca7jaqihBGf0c0pxTdBNDRZYZVQHvS+8f
 sLWIDrFuj2fvaCuqzkmllmUmqCbjnJqTp25oNOr7yIH8yUe0/A4ggmLdTFykbBZzqcq0sTnnrdE
 IPCuSqn7eY/Tux4fCnYTibacNEaTyXTKVUDXFT8P5vO+pOUXQTUjVg4w==
X-Received: by 2002:a05:7300:4341:b0:38a:474c:f84c with SMTP id
 5a478bee46e88-38a577f1768mr4290760eec.30.1797463972006; 
 Wed, 16 Dec 2026 15:32:52 -0800 (PST)
X-Received: by 2002:a05:7300:4341:b0:38a:474c:f84c with SMTP id
 5a478bee46e88-38a577f1768mr4290713eec.30.1797463971512; 
 Wed, 16 Dec 2026 15:32:51 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419ffe03sm17080740eec.13.2026.12.16.15.32.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:32:51 -0800 (PST)
Message-ID: <5010e330-7e94-4911-9e17-6a5486ee718b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:32:49 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 05/20] hw/ppc/pef: move KVM SVM code into
 kvm.c/kvm-stub.c
To: Utkarsh Verma <uverma@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, Nicholas Piggin
 <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
 <20261216220106.1475167-6-uverma@linux.ibm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216220106.1475167-6-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Kky2gWHccueMtp2Sv7GcgLqqczNUd0AT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX7DFcCo1OODG2
 8HFHk1lNopy6Wjy/UODog5YEAX2F1uA+6jprqZIj/qTz2gUyu+9+gFLvXNcSY5LfBY4Y70VD96h
 YfjSm9nQGVz2t/Mr4meSu0PS4WPhOzw=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231fa4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=36x69wWsx-12b5Hqe08A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX+LcY5HgM0uji
 p+NK822JOuMGntZSMbfkIlqk3q35Y3IX3ozFn6xEryc4Kw7A2Cz5daMvl/0M9TsyDo5EdIb7Wn9
 OxAy920gm7BpP6NH9rxn8A7y9ctWFL1w3JZP0KoYzLUkF3/LfsvIO7vnDagKVFF15jrhas50kW0
 e016PGYWbGk0zVPiHviklIeQHbqKsxwF1TUkgwQZ/E6dMG5+a0ezngFjf6VjFq/1RyS1yFvpS5S
 I+uGPCwBuD7vr6JhRHPrcH4xq7gdHfKs1yL6WxcK4evF3TvfJ8T6dqwyQZiDRhxRxBfSndKnoY4
 hID7TENzbuNx3Vnq/8mscd6rruDb0cVlQ+ncIptmjML8KgLVFWHxyH4mtTbIKzSlxJI1P5nuoBU
 mffyeK6w53ByTu/d6s6dO7NdHyWTdtldy4TJscickOVgR281jfI/pH5KWYWHW2sMQoJQMuAiNkR
 mElUcUUdPLo+Blm+tLw==
X-Proofpoint-ORIG-GUID: Kky2gWHccueMtp2Sv7GcgLqqczNUd0AT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160093
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 12/16/2026 2:00 PM, Utkarsh Verma wrote:
> kvmppc_svm_init() and kvmppc_svm_off() use KVM ioctl and capability
> calls under CONFIG_KVM.
> To remove the CONFIG_KVM ifdefs, move their implementation to
> target/ppc/kvm.c, declare prototypes in kvm_ppc.h, and add stubs in
> kvm-stub.c for non KVM version (built when CONFIG_KVM is unset).
> 
> AI-used-for: code
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
> ---
>  hw/ppc/pef.c          | 54 +------------------------------------------
>  target/ppc/kvm-stub.c | 10 ++++++++
>  target/ppc/kvm.c      | 46 ++++++++++++++++++++++++++++++++++++
>  target/ppc/kvm_ppc.h  |  3 +++
>  4 files changed, 60 insertions(+), 53 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

