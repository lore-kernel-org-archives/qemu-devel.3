Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EEF606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qs8xtZgv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=buT+yWtX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3QI-0000AI-Lc; Mon, 30 Nov 2026 10:36:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3QG-00009N-7u
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:36:08 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3QE-0004aO-1y
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:36:07 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUD82VL3096661
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:36:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=; b=Qs8xtZgv3oucQ3y2
 pYoOlzSs/t9yEa1o8HPOu3sA0GIDuQYuKueW+pRb2FohliMr4sLhuTXo/G/O9otv
 UDkqCuArqoFSu9iTLcw5hTqmRpP0/dwFY1Km3AVnhozN3Mnx/Hy2RteJwJxzXCyj
 y6PC/ydLsMJpO/sbUeW3Lh+FHXy2q/9oqkm228jcz0UDERtec7t8F1xkD8Mxvo+r
 iDRfRqhZGztCy0IyhwxIwU1rK7SK1hKeBbKTmhZK3hS/14xXb4YyXeAWSuPhHq7i
 NtvkYUL4M1V26OeJc9kwvdqfB4z1Kdt5YGvmWE2MRIulmhzLb+5G3HI5KBeJvOnK
 DdHVKQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8u6q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:36:02 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b2fb1f981fso131710857b3.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796052961; x=1796657761; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=;
 b=buT+yWtXIEfZMkykZrCAdk3ig9nkVvi5/WYHc+gUwgQQd/JPuZ9s8f4zu43aXyxuw+
 piNXZFOfMzJtTJ77QslNWcoYULOb+Eb7TF5Z0/3TkzkX8mvG8yH7J+cNd+wENzHBxtvV
 frIbmQvnI6alm0t5esJqq+uPMPYoZD/OxKwDMTP62FBRuOVIGNgyQJs0a4prrqcsBxG+
 QpLimyJyoZxcu2AVdq4lJ7EDTaWzv2Sef0QXlu8shGDLkwmGTGkVV4AZBqjSG//WHtka
 8tO06ARe0QowbcQhmNWjHIB02Viisi/1EnzqCraPttQsDnjj6wLEvjuZ3T11bvqRqRqB
 pfdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796052961; x=1796657761;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=;
 b=wNUco3fCV0zH4rTNuiEfCg3wYDKKSc2pWnYBOnUTIckE5QXdhwU3jiKQV1p+hSoxQ0
 +BXoA841WRpXMDcjKkvrptXOu9zFCRc/VPdMgWcZhvlzlB8AudK0snkXdcafGxPOcA8I
 XlLKzkXlq+WJJAJrl9We95wvz033SGIhzJUcQkaA8YukF9coZ3hfXSdIaXrVXeUq/qir
 bBClT65hXHDc6wTvvc3quR1ZnBzBL2GoeH6wkuwko3xwncOr+W124uoes2AB48XevHvN
 2Xq+CV2g6YSdI+TyXg5XER4CG1suTl/xCr9DRbymJeES3mEdAnggvBgRMdvZrXzmHtIL
 T71w==
X-Forwarded-Encrypted: i=1;
 AL+hErGLcjtbjfq1g9chAz+CY9HGaBg72cnAI9B2lpF22TraLC4WC25u9JoRzHa1aexTQPkOeyKhj7wYoTeV@nongnu.org
X-Gm-Message-State: APuU4Z+qAWuuw0AcRYqcb5ZN6kKaFjoqL/DYlfBO1t4yPnIta5dBRq8F
 5AbYVMvjkYcZHbbuqyyETOhgKsW5sWbpmKSI7ExljlwDU608tlMLKlMQ+WbZl/K4SEKuEeXCemp
 fOqf+t+TBCumnsel890nHAKNPDhYho4f+K0Z6I8vQBEeDDvqPfOdzvE9uLw==
X-Gm-Gg: AZFdTZcqjvOcYsOG3RZxOd9coydwVT4Wj8sQZ1XlFY2k4fZN802NGkIZ0kGWgzuzuiv
 TYvQY8JY00O3KA77Ugo49cSEJOC9+u8Sgs0XZ6BKimbB7jeKFAQuLPEuBGZymUPS8ZIrP1HTXDA
 1kNDobWo4Aom/kVOq07WE1wZoUtOH/hW0/UiWR+XtUIMRdDanBt63nv65H2rn1uXGZ1iP8GiRLy
 um80r1ps2pcEzNwChSsQmlTpraRCF1KNUXsNLsTxha1lPz56LlTBdrBwe/spt820W+cYw8VH3dS
 aDO5pQ8rGinczgDJQ1cFXx3yD2sFQnDoCdxTO/TdvsH/lkiyLCTZflwhJBCxYKE7+nhZ+UMhTcY
 Y1ToLCmDgEbufrWVEer/KDf9XzihGZEI34NRVoMOiyfeLMXSqpbc4YibshdeJxCANDVsYkRLfWX
 dtdmkFTspgcSB33atoHII2nSAjU3vVzVU=
X-Received: by 2002:a05:690c:dc6:b0:8b4:dc5f:a85a with SMTP id
 00721157ae682-8b52051ccebmr148871617b3.63.1796052961025; 
 Mon, 30 Nov 2026 07:36:01 -0800 (PST)
X-Received: by 2002:a05:690c:dc6:b0:8b4:dc5f:a85a with SMTP id
 00721157ae682-8b52051ccebmr148871137b3.63.1796052960326; 
 Mon, 30 Nov 2026 07:36:00 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b33a596f9csm35955926f8f.12.2026.11.30.07.35.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 07:35:59 -0800 (PST)
Message-ID: <49dc9367-034d-4370-bd02-7d3a92c17795@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:35:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Paul Durrant <paul@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>,
 Hui Peng <benquike@gmail.com>, Mark Syms <mark.syms@citrix.com>,
 Feifan Qian <bea1e@proton.me>, David Woodhouse <dwmw@amazon.co.uk>
References: <20261130143619.219423-1-dwmw2@infradead.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX4fIZE9Gd6n1Z
 zMoSYBG8XC2OLxaHQkDC0xIRWa+6nIom0GRiEDyfHIzL7LHFwpKM+QW1N+R86zend1IyDVLTsWs
 XLOc/dKGyNhyiNhgPhPNQ2mkpk9YUnc=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d97e2 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=JfrnYn6hAAAA:8 a=pBOR-ozoAAAA:8
 a=ybZ21GXEuUM7c93FlmIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX5rBYH3wXuzT7
 xizfjEgD+Kex/24/572byLq/CgmQjeyRgg5UKPmdQ+ygE2MDpq0LZTiWQMQ2gz7o11CHRDTyDVo
 j+MuOyNFK52BTLgZMDigoBpwWJT9OAWzNPQpD9S3h5M+YsiNtaX0LF2yHd+T7ygVFfcTmKhPEQN
 qiWHcnMDDVSoIpfmP/JHANRwsNJ3suFN0QBzpLM38W0v4RxdehrU6JACrvIrIDnrCa4liWxMIDm
 vjw5p7DsihRli2OjeyJ6h2zRwuPqrvDetPf/NaV7k1wcXqay3WU7ZvEhy1WABOQ1uU5/de1QCQY
 gv7HOuyogg2AUYhWYpgvYKyb+8f5ogWzZOua8P21l5FZa3SW+TQ06FRmFWJepALk68Kt3yhOegK
 G4WbdUJheXSk7xj+n9/Qa84a6mhRDhItZedMiJf7pN2Fj8r5eXPbpg1jWer2Y30k7m5JYBD1/VK
 j9steZwXG7UoNNkkVoQ==
X-Proofpoint-GUID: y7SmjdtkkN-dfGutF8PeAz2HH_D1TFY7
X-Proofpoint-ORIG-GUID: y7SmjdtkkN-dfGutF8PeAz2HH_D1TFY7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300062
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/26 15:35, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
> 
> The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:
> 
>    Merge tag 'pbouvier/pr/fixes_11.2-20261127' of https://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)
> 
> are available in the Git repository at:
> 
>    git://git.infradead.org/users/dwmw2/qemu.git tags/pull-xen-20261130-1
> 
> for you to fetch changes up to 48dd923e01abb4afd56dda31596455df5c5888a6:
> 
>    hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ (2026-11-30 13:50:20 +0000)
> 
> ----------------------------------------------------------------
> KVM/Xen fixes for 11.2
> 
> Round up a bunch of open tickets in time for the 11.2 release. As noted in
> https://lore.kernel.org/all/20261124232247.23169-1-dwmw2@infradead.org/ I
> used AI for almost all of this. I was hoping the policy change would go in

Should these use the AI-used-for: tag?

> first, but I'm offering these for inclusion in time for 11.2 anyway.
> 
> Most notably, this fixes:
> 
>   • CVE-2026-61403: xen_xenstore get_req() copies a full header length
>     regardless of how much was already consumed, so a guest feeding the
>     header in two parts overshoots req_offset and the next length
>     calculation underflows: a guest-controlled linear heap overwrite.
>   • CVE-2026-123069: the per-vCPU Xen timers survive ACPI ejection of
>     their vCPU, with the freed CPUState as the callback opaque.
>   • CVE-2026-123070: PHYSDEVOP_eoi and irq_status_query index the PIRQ
>     tables with no bounds check (OOB read).
>   • CVE-2026-123071: the xen-console output trim underflows when the
>     frontend sets a small enough 'limit' — up to ~2 KiB of
>     guest-controlled bytes written *before* the buffer.
>   • CVE-2026-123072: xen-9p-backend re-reads the guest's ring indices
>     after validating the request, so the iovecs can reach up to 1 MiB
>     past the end of the ring mapping (OOB read, disclosable via Twrite).
>   • CVE-2026-123074: grant copy segments weren't validated against the
>     page size. I don't believe this one is guest-reachable in-tree
>     (xen-block already bounds its segments), so this is hardening to
>     match Xen's GNTST_bad_copy_arg.
> 
> ----------------------------------------------------------------
> David Woodhouse (21):
>        hw/xen: Fix partial request header handling in emulated XenStore
>        i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
>        i386/xen: Free Xen vCPU timers when a vCPU is destroyed
>        hw/xen: Publish backend features before setting state to InitWait
>        hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs()
>        hw/xen: Validate grant copy segments against the page size
>        hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations
>        hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
>        i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
>        hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
>        hw/i386/kvm/xen: Don't leak gnttab handle on reset
>        hw/i386/kvm/xen_xenstore: Apply offset before truncation in xs_append_strings()
>        hw/char/xen_console: Fix buffer trim when size exceeds twice the limit
>        hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs
>        hw/9pfs/xen-9p-backend: Validate the request header size field
>        hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters
>        hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
>        hw/net/xen_nic: Bound the TX and RX rings' producer index
>        hw/xen: Bound the rep count of PIO and MMIO ioreqs
>        hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
>        hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ


