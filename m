Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89160606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GftJDjAB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LibW9QYA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbQPE-0007Ap-3F; Wed, 09 Dec 2026 17:45:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQPC-0007AW-Dg
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 17:44:58 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQPA-0003k5-2y
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 17:44:58 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H5qcP2749071
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 22:44:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hlyo8dLQ74B+o/i7g79YVxNY4WFPx3eGuYyOVCm+eSU=; b=GftJDjABricLLLHx
 qaJbkx4+6RLNTBJMm0bsRBIrZaegnyRVFPbgxJ1MbBNafufFhXdi2YTVyXwZSyAK
 7em+4eDLhU/O8xhjAIBzq8GsnmdaiTjSqxvxAKsYaaf6PGww9iOqX3HhEuQ0vYki
 0RcUDXkpaWNG7/X2oB77eeytZoeD89nJQvObCpbOYKB6TzoT/AKWmlwiNzkKGDzZ
 087EH8kvpG4/kZ4QxHbHk9jLUKBkYPpdT/BTxiZo787qKYd68XLzPdJC0LX0N+VJ
 0k76cWZrZxTvS/4LDhdd2VK/IIeWPhfEwyMaeYNFGkhebbQzQchKn5P0XHezIePT
 fC/8+Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b9df8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 22:44:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38355b03cb8so1818112eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 14:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796856293; x=1797461093; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hlyo8dLQ74B+o/i7g79YVxNY4WFPx3eGuYyOVCm+eSU=;
 b=LibW9QYAKfwK4tV9mpPD7SyPC6hf0cFFrboVId4lxEBh1pUqd8DGkUFzZgOWXHhl17
 Y2n1kSYTHwAe0N/4Y+htioLmY/XDfhB/fAh8NK/mlml4zxdrDZQiL2uZGvWPfa2uY5Et
 o/+5LxO33glmmJMOTlYc10hxbmdWywbW+vw+lKsiSZreMKDM6p+PKaeMKeh6uz/m/R2X
 WKbqx2N16gRYlSy+Q7cp6JnMdg144irhy6m/CZivTbS0ySl6H1sUHz2LTG12zHJY80Cp
 mveIhQs6U6dKl9kLifXTyzcGz9JiCFjDcxxnSqhLU4av4zO71BRYIYg6A7SIQ6HTpiUe
 lu+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796856293; x=1797461093;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hlyo8dLQ74B+o/i7g79YVxNY4WFPx3eGuYyOVCm+eSU=;
 b=2fec8MZurYvhWxm9iTJuP8kiXS/X+bHoyhjrH6CffY9YaodTYF5UZ/H7lxkPttoubK
 WQYD29kmKbw98BXPsBY8F1VfEvOgIIMnkjrvvQZDG9L3NK9UAmclFq4BrvSe4Q6muY7z
 b8Wb4mQCDzmiAgCHrt+ZIJD/Mf42KQUnbEhdEfaG2uvrHNS3fo/1M0z4QlQlbgOstPDq
 uWUKncSjnVqGOblwTlpyviX7HMtKbwkphv94RoaBMTwsrBk3sERjXBacWzauFfQVgyzj
 lh/k/x357vCAiWE8G9Pgnnz/CEETq9BsxTqSEKM6G9zHoBWTDrQtHEkW8gBIMq9L70YE
 nsIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFZDLrA/3x7U8JVIv7LvcyERhoA5arzaI2HlbCLyKC2BXG6PS9BKXNj/oluAJS54d/lnX2wPyM8TpKh@nongnu.org
X-Gm-Message-State: AB4q+uGTtfI4kcINdf5ipwiyt+9drvQxgpa7rQklb+pxF3zp7obSzR1l
 M1H1/idY6dEIaWDvMXue7+US2ZSkCTArP0VdUplN+JN//qHtW7SBPiIByyuYCtEkuhNRkPzzI4j
 ZTY6JNVsZx4JAEX9/hQdJRn4yDo3YuRqS1dQXMhcBcmpFqvwTJagnvzyCJQ==
X-Gm-Gg: AZFdTZdE5z9WR5k1H7uEN7tKi+IbgglWnMKCR5POfYByCMrlpJ+0teJzmTZzOKFh+kA
 d7BsTK6WlDh46aUEGOdv+zPVYDUtHdT658TjhmOK7kufoLyHhEMusHBj+ODb8Q0bPRnbYsL1dI8
 M9JZT5ELFxipm+LRTnGemE1odhlWw2KboSscEINnLtJSR6/QfHmxhcQu9rQtnPRYxtFfBFPGH8v
 n8HITCzeAOXi/2tnTYdx8MJRv6rJ00aia5WM0G3LtHj5yKe4+PV9qjR1Ei5+HFBtYnbX3/ZLNRN
 vRRfxmM/64YzAdPOjeXZ+LVaoXau+FURxHEOgkvmRfdIjOfw5TZkgOg18VnN4+Uos7v5ttLuHVY
 PzlxNRZWQD1BFHm6hIfqXYUBT7dSGUS+SbzZ+Dq8XpwYwSfOoU3pArEa37+t8bpT35uEqGu01OS
 9wCQuhjMPQ//oRkuj0V7/lJRd6bkEcWN6ORHAe4+V2rg==
X-Received: by 2002:a05:7300:a145:b0:373:5561:8d06 with SMTP id
 5a478bee46e88-389bc3bd6a8mr5060585eec.37.1796856293068; 
 Wed, 09 Dec 2026 14:44:53 -0800 (PST)
X-Received: by 2002:a05:7300:a145:b0:373:5561:8d06 with SMTP id
 5a478bee46e88-389bc3bd6a8mr5060550eec.37.1796856292470; 
 Wed, 09 Dec 2026 14:44:52 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe693ea6sm11358369c88.11.2026.12.09.14.44.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 14:44:51 -0800 (PST)
Message-ID: <4945f3d0-163a-485a-9873-3b81227d6a03@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:44:50 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/5] docs/system/devices: Add PCIe Endpoint emulation
 documentation
To: Manivannan Sadhasivam <mani@kernel.org>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
 <20261204-pcie-ep-emulation-v2-1-ce3b3a393e7f@kernel.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261204-pcie-ep-emulation-v2-1-ce3b3a393e7f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX8tOzCGyF1GHK
 o595kyswy2uUm6QTwZY+h1QXWQcoModvR7mcVY3eSVBVM+/0HoDgLq8gJMqUesT3q9R+PxPU8f7
 W7Oo5VuPGv2/bO/IyObpD8pueT/RbQQ=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19d9e6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8 a=69wJf7TsAAAA:8 a=JDNLdM4NkrtzTOWYDCcA:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: dXGYzlBo3NWL0BmsHvVxkb8NVApLdQOR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX4D+vvz1lm43e
 MQ3iKn0iI+fvR7Jv62piPkL+9E8qFfeup65XuPQP92t1s9WwyWlqf5OYJ7pmpePP1KGBHz7pYdn
 gq2KKUw4QrjkAuXmaSWkMG62YuV/gflTFVDlydTaOkOUTeEpv1+uNOG4+SzqOJHPfw29gd8kQuW
 +R2DKcu7tu8tiHS+7mj3uhpYimkgRrm1AYAdDNIbYqbz9OgsRkt+YGOmSi3bq69v52VmzkZntOg
 ma55oxA/j+ceMthlF2r0kbQxDAgHuMFirD59tEMd+XZ7cyMwH/rDYY81W2TWIsVRKentT0f6tyt
 GNt6mQIcJFAK2pBWJrmHjdmdkNSXVhc6nxxtsUxN5BbQGUKB5H+w72VHYNyaqIlsgozbTRwmkXT
 BWlI099zpt2lwsiBYFnv2bRPIaAlEW0n/Uro5NpTTBLc9LbdYEY2YCWFasfdbFxAd9hvCpbqy2x
 pbdSrJB8wuh+nfHxoMw==
X-Proofpoint-ORIG-GUID: dXGYzlBo3NWL0BmsHvVxkb8NVApLdQOR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090086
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/2026 5:02 AM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Document the PCIe Endpoint Controller (pcie-ep-ctrl) and the Endpoint
> Function (pcie-ep-generic), including how they share a single guest
> address space.
> 
> The documentation walks through the QEMU invocation and the configfs
> bring-up of an Endpoint Function. It also covers the kernel
> configuration needed for a single guest to act as both the Endpoint
> Controller and the PCI host that enumerates the Function. The current
> limitations are listed at the end.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  MAINTAINERS                      |   5 ++
>  docs/system/device-emulation.rst |   1 +
>  docs/system/devices/pcie-ep.rst  | 141 +++++++++++++++++++++++++++++++++++++++
>  3 files changed, 147 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ad9dfc4389..87921e7dba 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2315,6 +2315,11 @@ F: docs/pci*
>  F: docs/specs/*pci*
>  F: docs/system/sriov.rst
>  
> +PCIe Endpoint Emulation
> +M: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> +S: Maintained
> +F: docs/system/devices/pcie-ep.rst
> +
>  ARM PCI Hotplug
>  M: Gustavo Romero <gromero@redhat.com>
>  L: qemu-arm@nongnu.org
> diff --git a/docs/system/device-emulation.rst b/docs/system/device-emulation.rst
> index a7d247a270..08053bd2cf 100644
> --- a/docs/system/device-emulation.rst
> +++ b/docs/system/device-emulation.rst
> @@ -95,6 +95,7 @@ Emulated Devices
>     devices/keyboard.rst
>     devices/net.rst
>     devices/nvme.rst
> +   devices/pcie-ep.rst
>     devices/scsi/index.rst
>     devices/ufs.rst
>     devices/usb-u2f.rst
> diff --git a/docs/system/devices/pcie-ep.rst b/docs/system/devices/pcie-ep.rst
> new file mode 100644
> index 0000000000..1f1c87e47b
> --- /dev/null
> +++ b/docs/system/devices/pcie-ep.rst
> @@ -0,0 +1,141 @@
> +.. SPDX-License-Identifier: GPL-2.0-or-later
> +
> +PCIe Endpoint Emulation
> +-----------------------
> +
> +QEMU can emulate a PCIe Endpoint Controller (EPC) that works with the
> +Linux PCI Endpoint framework (``drivers/pci/endpoint/``). This allows
> +running a Linux Endpoint Function driver, such as ``pci-epf-test``, and
> +exercising it against the matching host-side PCI driver.
> +
> +Everything runs inside a single QEMU instance. One guest kernel acts as
> +both sides. It drives the Endpoint Controller through the
> +``pci-ep-generic`` platform driver and, when the Link comes up, it
> +enumerates the resulting Function as a PCI host. Because there is only
> +one guest, both sides share a single physical address space, so the
> +Endpoint BARs and the outbound DMA window are plain aliases of guest RAM
> +with no copying and no inter-process communication.
> +
> +Two devices cooperate:
> +
> +``pcie-ep-ctrl``
> +   A SysBus device on the ``virt`` machine's platform bus that exposes an
> +   MMIO based Endpoint Controller (EPC) controlled by the ``pci-ep-generic``
> +   Linux EPC driver. The guest configures Endpoint Functions via configfs
> +   and triggers operations (set_bar, raise_irq, map_addr, and so on)
> +   through register writes. When the Link is brought up, the controller
> +   creates a ``pcie-ep-generic`` Function and hotplugs it onto a Root Port.
> +
> +``pcie-ep-generic``
> +   The PCI Endpoint Function. It is created programmatically by
> +   ``pcie-ep-ctrl`` and cannot be instantiated with ``-device``. Its PCI
> +   identity, BAR layout and interrupt capabilities come from the register
> +   file the EPC driver programmed. Each BAR aliases guest RAM at the
> +   address the controller was told to use, so the host and the Function
> +   share the same memory.
> +
> +Architecture
> +^^^^^^^^^^^^
> +
> +::
> +
> +   +------------------------- one QEMU / one kernel -------------------------+
> +   |                                                                         |
> +   |   EPF driver (pci-epf-test)              Host driver (pci-endpoint-test)|
> +   |          |                                        ^                     |
> +   |          | configfs                               | /dev/              |
> +   |          v                                        |                     |
> +   |   EPC driver (pci-ep-generic)              PCIe subsystem (pciehp)      |
> +   |          |                                        ^                     |
> +   |          | MMIO                                   | enumerate/hotplug   |
> +   |          v                                        |                     |
> +   |   +----------------+   create + hotplug   +---------------------+       |
> +   |   |  pcie-ep-ctrl  |--------------------->|   pcie-ep-generic   |       |
> +   |   +----------------+                      |   (on Root Port)    |       |
> +   |          |                                +---------------------+       |
> +   |          | alias                                   | alias              |
> +   |          v                                         v                    |
> +   |   +-------------------------------------------------------------+       |
> +   |   |               guest RAM (single address space)              |       |
> +   |   |   outbound DMA window aliases  +  Endpoint BAR backing       |      |
> +   |   +-------------------------------------------------------------+       |
> +   +-------------------------------------------------------------------------+
> +
> +Outbound maps add an alias of the target RAM into the controller's
> +outbound window at the offset the driver chose, and unmaps remove it.
> +Endpoint BAR accesses reach the same RAM the Function was given for its
> +BAR backing buffers. No data is copied and no synchronization points are
> +needed, because both sides address the same memory.
> +
> +Usage
> +^^^^^
> +
> +A single invocation instantiates a Root Port and the Endpoint
> +Controller, pointing the controller at the Root Port with ``target-bus``:
> +
> +.. parsed-literal::
> +
> +   |qemu_system_aarch64| -machine virt -cpu cortex-a57 -m 1G \\
> +       -kernel Image -initrd rootfs.cpio.gz \\
> +       -device pcie-root-port,id=rp0,bus=pcie.0,chassis=1,slot=1,hotplug=on \\
> +       -device pcie-ep-ctrl,target-bus=rp0 \\
> +       -append "console=ttyAMA0"
> +

Doc fails to build:

/home/runner/work/qemu-ci/qemu-ci/docs/system/devices/pcie-ep.rst:78:
ERROR: Undefined substitution referenced: "qemu_system_aarch64". [docutils]

Just use qemu-system-aarch64 (without | |) instead.

> +pcie-ep-ctrl properties
> +^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +``target-bus=ID``
> +   Device ID of the PCIe Root Port the Endpoint Function is hotplugged
> +   onto when the Link comes up. Required.
> +
> +``outbound-size=SIZE``
> +   Size of the outbound DMA window (default 16 MiB).
> +
> +Guest configuration
> +^^^^^^^^^^^^^^^^^^^^
> +
> +Configure the Endpoint Function via configfs (using ``pci-epf-test`` as an
> +example):
> +
> +.. code-block:: sh
> +
> +   mount -t configfs configfs /sys/kernel/config
> +   # The controller directory is named after the address the platform bus
> +   # assigned to the device; discover it rather than hardcoding:
> +   ctrl=$(ls /sys/kernel/config/pci_ep/controllers/ | head -n 1)
> +   mkdir /sys/kernel/config/pci_ep/functions/pci_epf_test/func0
> +   echo 0x104c > /sys/kernel/config/pci_ep/functions/pci_epf_test/func0/vendorid
> +   echo 0xb00d > /sys/kernel/config/pci_ep/functions/pci_epf_test/func0/deviceid
> +   echo 1 > /sys/kernel/config/pci_ep/functions/pci_epf_test/func0/msi_interrupts
> +   ln -s /sys/kernel/config/pci_ep/functions/pci_epf_test/func0 \
> +       /sys/kernel/config/pci_ep/controllers/$ctrl/
> +   echo 1 > /sys/kernel/config/pci_ep/controllers/$ctrl/start
> +
> +The ``start`` write brings the Link up and triggers the hotplug. The same
> +kernel then enumerates the Endpoint on the Root Port as a standard PCI
> +device, which the host driver binds to.
> +
> +Kernel requirements
> +^^^^^^^^^^^^^^^^^^^^
> +
> +The single guest kernel needs both the Endpoint and the host support:
> +
> +- ``CONFIG_PCI_ENDPOINT=y``
> +- ``CONFIG_PCI_EP_GENERIC=y`` (the ``pci-ep-generic`` platform driver)
> +- EPF driver for your use case (e.g. ``CONFIG_PCI_EPF_TEST=y``)
> +- Host driver matching the EPF's vendor/device ID (e.g.
> +  ``CONFIG_PCI_ENDPOINT_TEST=y`` for ``pci-epf-test``)
> +- PCIe hotplug (``pciehp``) so the enumerated Endpoint appears at runtime
> +
> +Limitations
> +^^^^^^^^^^^
> +
> +- No DMA engine emulation. Transfers use the CPU, so the Endpoint
> +  framework's DMA-backed tests do not complete.
> +- Legacy INTx delivery is not routed on ARM ``virt``. Use MSI.
> +- MSI-X is not implemented, so the controller does not advertise it and
> +  the Endpoint framework will not offer it to a Function.
> +- The doorbell path is not implemented.
> +- Migration is not supported, as the controller mirrors Endpoint state
> +  built at runtime.
> +- Currently wired only for the ARM ``virt`` machine.
> 

For the rest, it looks good to me.
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Also, I reproduced and tested the full setup from those instructions and
kernel linked in cover letter, it works well.
Tested-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Regards,
Pierrick

