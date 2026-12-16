Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35840606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EG444yiZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jz6tBX2G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyo1-0004CI-5J; Wed, 16 Dec 2026 18:53:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyny-0004AW-3M
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:53:06 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdynw-00071V-7E
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:53:05 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6d4m3467208
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:53:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 HWZ8bitWfOIscns7g7wlW0uQby4a6GP0JGlqpdIWNRM=; b=EG444yiZe8ovR7wp
 x740P/giK64epLT7LdS89HzQVvX0JXaecsms8iLRSMyWEaPtO44D5Mx+U1e5yovm
 UHIg5+ZZtMRg/JbmLF6JVYTvKNVvJYxm9umwjH+VjzcUQhVtCDuNKEK4doPywyi/
 5PTi4Y5eMGWwJbuCfwB74Hyek7Dorpmd2l8ZsB2cKtyTDWn5MgLARjVqsiUS+nuY
 qiRWpkwOQHo2QIAejRMXsdoStPEo+28xZSIyw8RAh2/TauSMK6X7QNWZSFQvFO2I
 cO+NwjNg6/VLQ9pb+ZdOf0rxRqVX92xdrLNdH6BAdLbE0BgWKnM++IDAqVW38S5v
 FOF92g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct9rw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:53:02 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38a3ad5fcb9so93486eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797465182; x=1798069982; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HWZ8bitWfOIscns7g7wlW0uQby4a6GP0JGlqpdIWNRM=;
 b=Jz6tBX2Gjg0xsmf76gGt2BubsEiR0pI0V/pzmNs4YCld446ooRNO4tIjcJWVh/LVVE
 99/kmzgUzKNp03DfEaNRSsuYuLFelZnUEqvHP1x8rLXn9LUgcbcxBCV+EVsfM59x7atx
 hCr5LsxuXxy2qc0sRooxnKkomEKJvZbPG/+ybsBYNELxbtZ+hhWGk+fKEXHh8uvx2VeR
 LsEsbeyf2ZqCAIhOIfBoIPmm9AtV28zJJ8v24RuF5EAIVBYCEORneyKeT+7+6POO2R6W
 SygZe8k3JEBOMNIJQaduQm6F4SylEljvrjs2+c3ktZHrXgaIAUodTo0f/acRbx0z67GN
 n8FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797465182; x=1798069982;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HWZ8bitWfOIscns7g7wlW0uQby4a6GP0JGlqpdIWNRM=;
 b=zo+SrQN79tgwa1ZjSzbsqyrYrzU1Z/i1+XsBjirAarrtgNtQ8qCQxqdtgHANkBWxZM
 lHpszKN25ReGfRgtVY1Zr23HDNIgEYFLTvSbJVGOzZ0aDiTiMNERv0z8DiUN3pU0JzJt
 v+tzCbGT55A4bJLTo8pEqI84JTa4tpv6B5uCX2AS8vknnnfGze3904StQRPeNvUYKVp9
 tPjBI6r83/SJQYLq/xcAl/b0a7PmwTS/INKu5I+Brt9W3c/8WwR02xc5wQ5bnAW0lRTB
 51XOcdCQ3aIWmViuYIuCQHatkviJCnaNPUbeICdyNuNtoud0XeQ6ecQIOQTZeVHMbFVB
 jrxA==
X-Forwarded-Encrypted: i=1;
 AL+hErGLvX+43Jhgdua/YNmQgXHL5nLkntllTijcnQpLWaGuDkunx6NfGz49yTYwb3OIlssk7WlYmNCTxxEv@nongnu.org
X-Gm-Message-State: AB4q+uHH/SZAi46xHVGpmgzTwyvYbOEBaee725qPLDvNyqxqtf5LCJ/I
 hvK0wV3s5fW4pxKdnmwT1gk+9cWo/WfkL0kIQOFWtNJ1jtkvfRPnkd216yOiXhHlbYlDNvQYxwk
 3RhA43QUIP6f5lq5uEf+BkH6gI+ZQM6GwnfmN4FLa8kevPwG3Qb5m1X4SRg==
X-Gm-Gg: AZFdTZfYqOWgGMIbgedcIQfz/7youSm7Mh7u+vYd6sPAYi9Q/agwRbU0PhU2CdLSFRy
 EqvG3swGtg8Se/9eV018V0dpYfaxh5Xo1IOo3Nkrc2aN2Xa6CHAnmgeXjbFL/SH++BA2bCd9hkP
 yvdL8aE62TCosM2ObYKVyx9LNGBf8RNmvMxqCBrpnlQlSp4d94eCQi1NgZOzUi0mG+YAsUufXVv
 4QzXRbCiJTwYUwrjZH8faiBDpTAtgqPu77/PLdMKpkmGFa2dUvFVA8LWX5Tul7X4tZUz7/gZpC6
 XMMin5flZbf3CBzdm4Y7fdR313V3lgU86rUsxJt/YutYOkdM1ThrbfV1PXyEPow+czDH8sz80MO
 9/sNbCNIER6g7oH7MXz0XjVec8QuOwe3Rqy1lmfiIZRSllqXjL6nwhSSrAdVCCVrWMc0JDtSfJJ
 h4AkrFoQZZv41Bym9gLXYCMFtPPYEo7h/hkZqjRRvrQ1GXVi9aSmULaQ==
X-Received: by 2002:a05:7300:f691:b0:383:f646:9feb with SMTP id
 5a478bee46e88-38a5745ef9dmr4387574eec.2.1797465181447; 
 Wed, 16 Dec 2026 15:53:01 -0800 (PST)
X-Received: by 2002:a05:7300:f691:b0:383:f646:9feb with SMTP id
 5a478bee46e88-38a5745ef9dmr4387530eec.2.1797465180768; 
 Wed, 16 Dec 2026 15:53:00 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f7929sm15243794eec.11.2026.12.16.15.52.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:53:00 -0800 (PST)
Message-ID: <77049ac7-8b25-409b-b876-a8dd993f5f7f@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:52:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 07/20] ppc: Replace remaining CONFIG_KVM checks with
 kvm_enabled()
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
 <20261216220106.1475167-8-uverma@linux.ibm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216220106.1475167-8-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b23245e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=VVyDfA5NLWmDNh1Uy98A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5NSBTYWx0ZWRfX4grZSWk8cMj+
 BLJz+9jM2TF/UkIl7SzIGliqnVM1+7sSx4sJ77O33I+cZUXLJLE9L6VnUcD5/mTqZ//2IJImffj
 HZvnMz0HL3xhw/i4mNrgTg0QwFIGu2E=
X-Proofpoint-ORIG-GUID: HPPCMPIstUnbcVer6pSvdEDQ_5QzMJIz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5NSBTYWx0ZWRfXwK2J7JvmzFHj
 dg8k7KJ7lU/jjSHBWtdKKMkwBKlYkHbaiHUYhA1bGiRZruNDGiSyn3TtJwxcLFUTCKEd2pkNvkI
 6n8C/p/YmN03ObS6S9TxLo1Ybi5oPFvxgct70e6aGowCMe5OF8W08XdPvYZNDSJ5u44XRE7x0Fx
 i7qsoFl3Wp3ycXPD14Bhz5fhh1QWIVVkhHqeeRwp2XAPzEMnpBnTxnZ6qjxi+r3Mxo5mq7WGSNK
 Nj+k+akKIiCxbttgW+dl3ZCyt5iYHKGbEQ8auWpzTJmVw6eFAd4ZGw9OSPB7XmyIJS+HCFQhxwo
 kHRfkiPUl87CY73Amy/VTuMg0C7sae/KyyV2ho/Og6N59IHcgAW+x08WIkTKJaUO5ogx6u6VRZu
 fMWfa6mwya/y70ksnm1/p0uhqXC+x8w1EFKBJaZvxKJlenRiuQTmqmlPFxWS5LhhQUcS9tIoaQM
 EF6qh+84elfm1vudVSA==
X-Proofpoint-GUID: HPPCMPIstUnbcVer6pSvdEDQ_5QzMJIz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160095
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

On 12/16/2026 2:00 PM, Utkarsh Verma wrote:
> Replace CONFIG_KVM blocks in ppc source with runtime kvm_enabled()
> checks and stubs.
> 
> Remove the #ifdef CONFIG_KVM around env->tlb_dirty in e500.c and
> ppce500_spin.c because tlb_dirty already exists in CPUPPCState
> unconditionally.
> 
> Remove #ifdef CONFIG_KVM in ppce500_init_mpic_kvm() because this
> function is only invoked from ppce500_init_mpic() when kvm_enabled() is
> true and add the kvm_openpic_connect_vcpu() stub in kvm-stub.c to make
> the compilation unconditional when qemu is built without KVM support.
> 
> Remove ifdef CONFIG_KVM in mmu_common.c helpers because there is already
> a kvm_enabled() guard present.
> 
> AI-used-for: code
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
> ---
>  hw/ppc/e500.c           | 6 ------
>  hw/ppc/ppce500_spin.c   | 2 --
>  target/ppc/kvm-stub.c   | 6 ++++++
>  target/ppc/mmu_common.c | 4 ----
>  4 files changed, 6 insertions(+), 12 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

