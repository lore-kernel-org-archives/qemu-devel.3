Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA31606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TqN15bu5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kg+IWqxl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyPR-0000pq-Q6; Wed, 16 Dec 2026 18:27:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyPQ-0000pT-5s
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:27:44 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyPO-0003Cm-8s
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:27:43 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6ecX461349
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:27:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BD55mVlFCjmWczu7U7zfcYaT1XsVqNuuSVwm9RVNvrs=; b=TqN15bu5w4IVLaY0
 w+Y2JAbXA9KVkqnSD7z2IkDbzJlFfN+eI7EKC6hL5TF6uukMtFqyHzTCPy6NEwbx
 2LJMCBkmsM0KDK4eb2eY6LSG0Fl7nYh6miTvXC2ZkdSMbwFZd7wZ+4niF4EIdRUx
 yp9cLO3dTx3YfzY26o94MADDQqP123KZ6zmWSM5QEt3Ew+VTI8YiaBF2JhWBcODW
 Jh1BXSC6unOaEblDagalwVdsGd/9oCYPt3rX5AjpjUoIHhiuOlR6YFaab1x81nGi
 EIi4VGYqyYJJSXOg1wGiVO0AM0cJtSk9pgL6LRJepBLi5qMZ0bE11pq8t2I2/BD1
 tIQQzg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbhe6d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:27:40 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5d5f0e191so95282c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463660; x=1798068460; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BD55mVlFCjmWczu7U7zfcYaT1XsVqNuuSVwm9RVNvrs=;
 b=kg+IWqxlty1NSE/MXdDLlDE8ZAozKqaWSAbgRHQzAD2VRXzpdLdmUFYvNsRZ3g5Br1
 DGUX8nIcVXFzLZxiB/1aBW67I68E8MyNRuNdaEEwMLs+BJuQEYZYI+f506LL0fdG5oAc
 MpNc6nMM1eNmeTZVCuz3OR5/SE4Z/xz/2VmVTMvgKz3mbu4xDDXsjiL0YMEHEA/oPxpt
 NchTV4HFr8KDQzyc8iqQLt7njNYe9Osf2fpScv5mkAxQxbCkTgSHbsqzo4KRgGdXVoft
 L61j9d4xw2ZuobRRy79kbljMy1ktyJ9VWYImE/ilOentJmJvBDxsCJIiYwdtkfYBJF6D
 n79w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463660; x=1798068460;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BD55mVlFCjmWczu7U7zfcYaT1XsVqNuuSVwm9RVNvrs=;
 b=pt1nOkWKy6f636O16HPr7dgOr1WPWNRRtdiifyOA6lau3hNoO2CQseP3N4hOpzhwdX
 4ge6hEgLUhhKNp7OJ4IwNAttdspsbvV9U+4KYyCH8HOPLfEy1V8APnVXh0ZnGhlM2GfK
 1rDuwLZCG0dQ0aCj3ew0l18TRNCnXMDG5V7i/dH4RpbMgf3PJx7p1Z3ujj+4SzBT98cX
 dBq0LWFMMH1r4XuZhj9qCNeD7VFO9J4ZlgLGO4tMrPxYnobQTZpRmxeDaikMxqBE4NiT
 +V0qei6p4rbbfhZkN6DmD+Y7bHAzMeHeeYcu+o6oy5xDEbX0SlSl18UJoH8xEsvdzkH1
 BiKg==
X-Forwarded-Encrypted: i=1;
 AL+hErFp2B4Si1j71+ymI47xS5P+aX4w5iyhWaETvrfjgKkUzycKDSNo0cvksVEPnavjrso3ZW/XRxWR7AxB@nongnu.org
X-Gm-Message-State: AB4q+uH3KplC6mReLRQlB1WrKMEA13y1LR6AHzGH7epPPj8Wr2N7D2kT
 KhNiCSOjmlnlGjEjRQLRnnKILdkV7ny5+PMXAyoYAsSFHzhd/35zMMo9sfDLybBSNAd+zX7CsE3
 v65m3MJrXqbzfjfOxF0vYTvcbc0cdQHyWjjviUl/Z2PeiUBhIMNXTjh1pEw==
X-Gm-Gg: AZFdTZeQcP1kTllB3N6bVovz9xhFhheUxKrxsWm7NtWqsSquzdLCMVzA0ZxqxYkXonS
 mVSkp7DeC6homa4r3yEsvOKy0k2Dl90Vi6nIUvf98mhJ0PKqtMf3vNt8IeixsVs+eRmZ0KBycbZ
 tsHJvRA3bSRckV7f3ysOBY4kgrA2gKlwA3PNp/70Yhx8MixR6dA04nfAKd+OGHNr2Ak12nFNaSv
 cUmN2Iz6eBlSLRbZiR17BWMwE7WLuf37PRusn4QjVe62/snuiGHmqZ6R0ewBjhCWhHXCFPjA3Ve
 NtChNILleO34l0Tpl5KF2/R9UBubW7PR/kjS8TgG3ppt0/UO+1BffaYDTjn4i5gtBwd4VE+STp0
 dW2AInTw8ZXRG0tKbTnNvldc42IM2qpfWZdCJsf7frRA8HHvMcH+Cwdc0Y6mgi5xr+zepKk8hJi
 u5N/bh3Is6uUOAfTXEfbNHXJv1zIkXwTcwJSUrFDxY0IO5ziDav0yQjA==
X-Received: by 2002:a05:7023:e61:10b0:1b6:1eb8:cba6 with SMTP id
 a92af1059eb24-1b858f4d709mr4195600c88.15.1797463659898; 
 Wed, 16 Dec 2026 15:27:39 -0800 (PST)
X-Received: by 2002:a05:7023:e61:10b0:1b6:1eb8:cba6 with SMTP id
 a92af1059eb24-1b858f4d709mr4195572c88.15.1797463659348; 
 Wed, 16 Dec 2026 15:27:39 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841bdb5csm13661707c88.9.2026.12.16.15.27.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:27:38 -0800 (PST)
Message-ID: <3c3bcdbe-16d4-41bc-928e-a7874c958d8c@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:27:37 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 04/20] target/ppc: add kvm-stub.c file for non-KVM
 stubs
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
 <20261216220106.1475167-5-uverma@linux.ibm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216220106.1475167-5-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: a48aDH-pbqI_gyOpF9HEBrMbeZBpQXDx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX4SDKcTjSnRBP
 VauyjdAmZ5Zo2dnE9Z1pLBQvV0KR20zWe/A56m03gRUIW/jFFej3bRWkqzwXde5JllgLKm5YJac
 4yxbiZ/qzM6vyi5MAWkdf5kCTTeCevM=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b231e6c cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=VnNF1IyMAAAA:8 a=xyYr20Nu10Ay3pk5GYsA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: a48aDH-pbqI_gyOpF9HEBrMbeZBpQXDx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX+Az4YrENEWJe
 Zk/OnIG73G6jJDlRqR6g5rOfe3QX1gUNRfT/FWNifV7jKjR7y32RKNzNbjSFxPTQmFVyEfVpn7c
 mJ8ZQR225iKX5ev8Avp8Tx6XrxORIg3KS+v7JsCVFn/YdPx3CIWIk1XTdSoYF+BaDluCJ0Sf+rY
 BLmQEJZn3FBenxPbYykCTxmcwaV0un/yHyT8gMdo2pMvQJ1s3nlbVWRbDtsF1xknQIF9jF9Wk6c
 eyfehIGBpZS7PzZbMv6hZX5/pn+KBTUzzEKIqEP5rxFSouyFTjFEhDWM6u9rMnV6/7ipGsI/1ZN
 gTZfE9L00XKDbDV7NSILRw1xD3re6/Cu7jhUdCZlLqW906qJezCRkKPECCVSmteUxpGEaAkhXKz
 Tq3iu/hnn8KNfsk9LCMMFkDnKPE+K180A7m9HQ93c2bTeXQ7DYpCfKI3jJgX614y144r/AQi5t0
 TNqLZWWsb0lUvHTdb8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160093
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 2:00 PM, Utkarsh Verma wrote:
> CONFIG_KVM is poisoned in compile-once code, so to move the kvm files
> from compiling only for target ppc to common compile-once code, remove
> the CONFIG_KVM ifdef and declare the kvm function prototypes
> unconditionally and provide the non-KVM versions in the new
> target/ppc/kvm-stub.c (built when CONFIG_KVM is unset).
> Move the eieio/dcbst/icbi inline asm to kvm.c and drop the unused
> kvmppc_get_vmx and kvmppc_get_dfp stubs.
> 
> kvm-stub.c stays in ppc_system_ss for now because cpu.h still uses
> TARGET_PPC64.
> 
> AI-used-for: code
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
> ---
>  target/ppc/kvm-stub.c  | 360 ++++++++++++++++++++++++++++++++++++++
>  target/ppc/kvm.c       |  23 +++
>  target/ppc/kvm_ppc.h   | 382 +----------------------------------------
>  target/ppc/meson.build |   2 +-
>  4 files changed, 389 insertions(+), 378 deletions(-)
>  create mode 100644 target/ppc/kvm-stub.c
> 
> diff --git a/target/ppc/meson.build b/target/ppc/meson.build
> index d4ebbaf0a1..e00b8995d8 100644
> --- a/target/ppc/meson.build
> +++ b/target/ppc/meson.build
> @@ -51,7 +51,7 @@ ppc_system_ss.add(when: 'CONFIG_TCG', if_true: files(
>  ), if_false: files(
>    'tcg-stub.c',
>  ))
> -ppc_system_ss.add(when: 'CONFIG_KVM', if_true: files('kvm.c'))
> +ppc_system_ss.add(when: 'CONFIG_KVM', if_true: files('kvm.c'), if_false: files('kvm-stub.c'))
>  
>  ppc_system_ss.add(when: 'TARGET_PPC64', if_true: files(
>    'compat.c',

While at it, you can introduce ppc target stubs library, which will
allow to link later by having weak symbol semantic.

https://gitlab.com/qemu-project/qemu/-/commit/0da978cdbc61709d2a99cc1e771adee84c96eccd

Regards,
Pierrick

