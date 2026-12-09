Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E4E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNsp5RxY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkPZMG0V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbR9Q-00011W-7o; Wed, 09 Dec 2026 18:32:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbR9O-00010w-Ik
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 18:32:42 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbR9L-0003g1-Jy
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 18:32:42 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9LZt7U2095885
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 23:32:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FCT/d3jA5dd/7BkhqsFwF6widNYVb0cd80iIuVF11GQ=; b=nNsp5RxYoGXQX572
 Pl43ZRaJYDrzajiMDjWOc5zLlT5/ZEdYpgACLiE7kpt5adp8RnUToZN36b3yt5Oa
 HLG3Y6ZfYK6pS0wAH+ostLKtbm1X3FmpkXbYr2YzWavcZHeNUhRwa/2fKUFnBI+k
 uQJxO5AkhFoTF/auc3/ZRODvpDI964NiHQRLNrQjvN+YImUadVavqvHGARmjMO8s
 fbXI73CeLfpu+GvfqJeEc7ukwpoaw0tF/Yz3ujf4eWeFSYpVrIGTHYdd8816CrLa
 zk5h4tg7FVg5LvQhbfCIdJoM/WTzItQa2GJVyhoMsBHaJbYiB1Xt4ikwvQC7yYnV
 AwmvlQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muj610-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 23:32:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33713e5e6daso2323520eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 15:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796859156; x=1797463956; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FCT/d3jA5dd/7BkhqsFwF6widNYVb0cd80iIuVF11GQ=;
 b=GkPZMG0Vo2aZZtTnatqWlhO8tDKW5Ha7zWqAwKwy3Ch0d6dM7MUpUszLNxaDqmUT2K
 vdt8MSaKbrPSs18Y4DGKrLLnJU0OE9yqdWczfEJfj1XE0V61T/krMSKa6sfFPpiDBxv4
 e8Jw/uGSl/PVcOQ+KpElfuHga4d1JiEFpPDYJSvANvkN3SmrkZ/TS2xjdQXYrGI29iNE
 eVgir2r5QwhKwds9K/LkIZR895c+VtkyOES7AuYfpmRjIO9QNMs4+bBONrLu8lawg+d7
 DfWw/4TMnGh7E+BRNZP2sNJdjTR7IzXT8fPNqwVKshttILJk8TNwcp7Uu6UJcAOoorbG
 yO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796859156; x=1797463956;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FCT/d3jA5dd/7BkhqsFwF6widNYVb0cd80iIuVF11GQ=;
 b=vEtrQNkoGTu3BWxq9HVF7dsbjXXFUUJQ/gC0ZdIa/41JhQ3AxWiw48ReC3ggqGRvME
 C5FQfBPqijLjZS4nL7Q6OdsHGdb+a2kyR6TCgxtyOTyZU4SlrGuxbYic/DquYq2gUpi0
 QiYqmj1sDZrfiqhTaFEG/zMVyM54YD+am6M0eNOVV+agBNRrfjzf675bptMAiQhbbHjz
 Pe0n13KTQhvQcUDM9GxSY0HQJUb1wI6yK5jCV4SgffisfuGB4BMghAolNevHaqdsDKx7
 g8lmXWXcdepMZfWXJZEScQXdr1x6QbqO2KrszNO/T4bdpwxswfaqrhEHgrqJUdtx/t+n
 18XA==
X-Forwarded-Encrypted: i=1;
 AL+hErHAWc2u5GBxA6dgwf+S21iV6toglV1f0B5k7/GGXpQ3XxP204shNRHw9mStQg68EaXeP0eHjuHwbg2o@nongnu.org
X-Gm-Message-State: APuU4Z/DVzmfh2ErOnzgJmSFeqUpBtyJw9vOJP36Krku/CQuUwbxzYyj
 3FFuRhgoZMhX7zlvPBf8oBQRUjAsQlhiA34ljIj91ROwx3e4odfQKhgf4f9gTaLYLe2PpPiy7i4
 h6AHJ4DxnYj8TMUXr2g9Mdi/XnjhMRgAPsUDaun3yCw//Np0I9BZqUrrmtQ==
X-Gm-Gg: AZFdTZe+q1mYPYUYQcMLd6ZOwVM9gnbkoVhZMgZwoYcAnJcLH2SBfAvv1ykHstfue7M
 UlA4Nor2y53V74Vh0pJ8mSk/qdvXemwP7reFM0FfdDo05loFxMWlG/yp51uxXwSzD61Bp5kxZ3f
 G9Usnz8ZcqM3b0Ytnief+eot2JkSWXggQPpyhNabjOWHsU69HNujq1/Fu4ROFvw5Oq8fSwv32ic
 Y5QCxFHrNQLxU2+JJxfcIxJcWdjUZWVLj45LDwL4oPeuEXPsUUEOA1+fVGe0kHTqhBerqoshNFg
 SoXAxAO3on/k2vEYtqK8/L/EmJcs8K2Aj4WjTOf/9yYq8HNkffx5th8JoG9gkIGzPgxGRfm/QKC
 zeswDou9uhogo+gvqhFrYLDs+mN06ClHTznLWvwRGCwPrtcrDgSIxJYXsePSlLiCd9kUeu6nOkT
 hGd5zn/qoMZFPKAo1lq8Vwn8dX8fqtAiScoJ0KwX9hhg==
X-Received: by 2002:a05:7022:ed0e:b0:1b5:d171:ef99 with SMTP id
 a92af1059eb24-1b5fe84a2c6mr3347610c88.27.1796859155740; 
 Wed, 09 Dec 2026 15:32:35 -0800 (PST)
X-Received: by 2002:a05:7022:ed0e:b0:1b5:d171:ef99 with SMTP id
 a92af1059eb24-1b5fe84a2c6mr3347591c88.27.1796859155051; 
 Wed, 09 Dec 2026 15:32:35 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe657a6fsm11243613c88.5.2026.12.09.15.32.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 15:32:34 -0800 (PST)
Message-ID: <2f6350e4-cee3-40e2-8c48-0ecca4a6a9e3@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:32:33 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/5] hw/pci: Add PCIe Endpoint Function device
 (pcie-ep-generic)
To: Manivannan Sadhasivam <mani@kernel.org>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
 <20261204-pcie-ep-emulation-v2-2-ce3b3a393e7f@kernel.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261204-pcie-ep-emulation-v2-2-ce3b3a393e7f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b19e514 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8 a=O27uwRVNu7x7bQd1UEEA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: twQD0qB9vCCoJQdU-gTD0i93ApgBFHCa
X-Proofpoint-ORIG-GUID: twQD0qB9vCCoJQdU-gTD0i93ApgBFHCa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfXxaTkWbjdyE/1
 4ZNclg5F20bCRVfqytVqa+avmkeAbkG/TDM8qz89awNdWYYwo//PxvdK0Bdc9BAb1O9TvYLLCC+
 M8PaQmB4YUSTTkZAqyHLmUMT6Nqu1L0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4OSBTYWx0ZWRfXzbFOmDG9FASU
 X1wQMjSPX/sMkP+l7GF8RngN2R0Vmv1C/R1xD8Eg5RO1Uek783l7Nw6zU+/y2g8ckM0hlPO9pDz
 KoA90GIbD1L79XIdqsVPAlLt+oX1ejwrqMlDEUicMGn60PegRm6TqxU7Xx5y4KShLUdZzTKJR5l
 eA340hpEV/jWKeFy4j4W8jFYhQuqfpjqB8MbEW1SdsiM1QbokRPNMtcRLhFmzGPf1re9ywvANlH
 YtlzGi0Lz1hRmFcTBsrIrFJcaqyk23P3EVgZZfm7U90/j2d7gevDbaTuwwB10gfK6qeBpayFXfb
 5uR+hnv840Ybnp+AtaYJAcamM/U55tCXLjRHu40p47P5wsszLh40w14k3+x3YvwPGU1L9kZDMNH
 8qJCLt19EzOsyianalkXStFHGUqntHERwdQ/V5odpKrJAHzxLdsAkKywAgCU+ZGBAhLNFr3Fywk
 zkgBea1VO5TpjtN30MA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090089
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/2026 5:02 AM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add the PCIe Endpoint Function device driven by the pcie-ep-ctrl
> Endpoint Controller.
> 
> The device is created programmatically by the controller and hotplugged
> onto a PCIe Root Port when the Link comes up. It is not instantiable
> with -device.
> 
> Its PCI identity, BAR layout and interrupt capabilities all come from
> the controller, which programs them from the register writes issued by
> the pci-ep-generic Linux EPC driver.
> 
> Each enabled BAR is a memory region alias onto guest RAM at the address
> the controller was given. This way, the Endpoint Function and the host
> share the same backing memory without any copying.
> 
> Interrupts raised by the controller are delivered to the host through
> msi_notify(), msix_notify() or a legacy INTx toggle.
>

From cover letter, and code, msix is not implemented. Is the commit
message incorrect?

> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  MAINTAINERS                      |   2 +
>  hw/pci/Kconfig                   |   4 +
>  hw/pci/meson.build               |   1 +
>  hw/pci/pcie-ep-generic.c         | 236 +++++++++++++++++++++++++++++++++++++++
>  include/hw/pci/pcie-ep-generic.h |  64 +++++++++++
>  5 files changed, 307 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 87921e7dba..106319f72d 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2319,6 +2319,8 @@ PCIe Endpoint Emulation
>  M: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>  S: Maintained
>  F: docs/system/devices/pcie-ep.rst
> +F: hw/pci/pcie-ep-generic.c
> +F: include/hw/pci/pcie-ep-generic.h
>  
>  ARM PCI Hotplug
>  M: Gustavo Romero <gromero@redhat.com>
> diff --git a/hw/pci/Kconfig b/hw/pci/Kconfig
> index fe70902cd8..c5719ec937 100644
> --- a/hw/pci/Kconfig
> +++ b/hw/pci/Kconfig
> @@ -11,6 +11,10 @@ config PCI_DEVICES
>  config PCIE_DEVICES
>      bool
>  
> +config PCIE_EP_GENERIC
> +    bool
> +    select PCI_EXPRESS
> +

PCIE_EP_GENERIC is enabled in next commit, maybe reorder commits to add
Endpoint after controller (or keep both PCIE_EP_* KConfig separate and
enabled in hw/arm/Kconfig at the end) ?

>  config MSI_NONBROKEN
>      # selected by interrupt controllers that do not support MSI,
>      # or support it and have a good implementation. See commit
> diff --git a/hw/pci/meson.build b/hw/pci/meson.build
> index 984c7327e5..c6b9f2e2a2 100644
> --- a/hw/pci/meson.build
> +++ b/hw/pci/meson.build
> @@ -19,6 +19,7 @@ endif
>  pci_ss.add(files('pcie.c', 'pcie_aer.c'))
>  pci_ss.add(files('pcie_doe.c'))
>  system_ss.add(when: 'CONFIG_PCI_EXPRESS', if_true: files('pcie_port.c', 'pcie_host.c'))
> +system_ss.add(when: 'CONFIG_PCIE_EP_GENERIC', if_true: files('pcie-ep-generic.c'))
>  system_ss.add_all(when: 'CONFIG_PCI', if_true: pci_ss)
>  
>  stub_ss.add(files('pci-stub.c'))
> diff --git a/hw/pci/pcie-ep-generic.c b/hw/pci/pcie-ep-generic.c
> new file mode 100644
> index 0000000000..cc7afb0a88
> --- /dev/null
> +++ b/hw/pci/pcie-ep-generic.c
> @@ -0,0 +1,236 @@
> +/*
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * PCIe Endpoint Function device (pcie-ep-generic).
> + *
> + * Created programmatically by pcie-ep-ctrl and hotplugged onto a PCIe Root
> + * Port when the EP driver brings the Link up. Its PCI identity, BAR layout
> + * and interrupt capabilities come from a PCIeEPConfig handed over
> + * before realize. Because it is realised after machine initialisation,
> + * dev->hotplugged is true and pcie_cap_slot_plug_cb() fires the PDC interrupt
> + * so pciehp on the RC guest enumerates it.
> + *
> + * Each BAR aliases normal guest RAM at the address the Endpoint Controller
> + * programmed (the Function's dma_alloc_coherent buffer), so the RC host and
> + * the Endpoint Function share one address space with no copying. The BAR is
> + * a small container holding a low-priority RAM alias, so a capability that
> + * owns part of a BAR can overlay its own subregions on top.
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "qemu/log.h"
> +#include "hw/pci/pci.h"
> +#include "hw/pci/pci_device.h"
> +#include "hw/pci/pcie.h"
> +#include "hw/pci/msi.h"
> +#include "hw/pci/pcie-ep-generic.h"
> +#include "system/address-spaces.h"
> +#include "migration/vmstate.h"
> +
> +/* PCIe / MSI capability offsets in the Endpoint's Configuration Space. */
> +#define EP_PCIE_CAP_OFFSET  0x80
> +#define EP_MSI_CAP_OFFSET   0x60
> +
> +OBJECT_DECLARE_SIMPLE_TYPE(PCIeEPState, PCIE_EP_ENDPOINT)
> +
> +struct PCIeEPState {
> +    PCIDevice parent_obj;
> +
> +    PCIeEPConfig cfg;
> +
> +    MemoryRegion bar_mr[PCI_STD_NUM_BARS];
> +    MemoryRegion bar_alias[PCI_STD_NUM_BARS];
> +};
> +
> +void pcie_ep_endpoint_set_config(DeviceState *dev,
> +                                 const PCIeEPConfig *cfg)
> +{
> +    PCIeEPState *ep = PCIE_EP_ENDPOINT(dev);
> +
> +    ep->cfg = *cfg;
> +}
> +
> +void pcie_ep_endpoint_raise_irq(DeviceState *dev, uint32_t irq_type,
> +                                uint32_t irq_num)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(dev);
> +    unsigned nr_vectors;
> +    unsigned vector;
> +
> +    /* The Endpoint framework numbers interrupts from 1 */
> +    if (!irq_num) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "pcie-ep-generic: IRQ number 0 is not valid\n");
> +        return;
> +    }
> +    vector = irq_num - 1;
> +
> +    switch (irq_type) {
> +    case PCIE_EP_IRQ_INTX:
> +        pci_set_irq(pdev, 1);
> +        pci_set_irq(pdev, 0);

You mentioned that it's not routed on virt, maybe do not implement and
advertise support for INTx for now?

Could the problem be that the two set_irq are set directly, without
coming back to host meanwhile?

> +        break;
> +    case PCIE_EP_IRQ_MSI:
> +        if (!msi_enabled(pdev)) {
> +            break;
> +        }
> +        nr_vectors = msi_nr_vectors_allocated(pdev);
> +        if (vector >= nr_vectors) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "pcie-ep-generic: MSI %u is beyond the %u vectors "
> +                          "the RC enabled\n", irq_num, nr_vectors);
> +            break;
> +        }
> +        msi_notify(pdev, vector);
> +        break;
> +    case PCIE_EP_IRQ_MSIX:
> +        qemu_log_mask(LOG_UNIMP, "pcie-ep-generic: MSI-X is not implemented\n");
> +        break;
> +    default:
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "pcie-ep-generic: unknown IRQ type %u\n", irq_type);
> +        break;
> +    }
> +}
> +
> +void pcie_ep_endpoint_get_msi_state(DeviceState *dev, PCIeEPMsiState *out)
> +{
> +    PCIDevice *pdev = PCI_DEVICE(dev);
> +
> +    memset(out, 0, sizeof(*out));
> +
> +    if (msi_enabled(pdev) && pdev->msi_cap) {
> +        uint16_t ctl = pci_get_word(pdev->config + pdev->msi_cap +
> +                                    PCI_MSI_FLAGS);
> +        uint8_t mme = (ctl & PCI_MSI_FLAGS_QSIZE) >> 4;
> +        MSIMessage m = msi_get_message(pdev, 0);
> +
> +        out->msi_vectors = 1u << mme;
> +        out->msi_addr_lo = (uint32_t)m.address;
> +        out->msi_addr_hi = (uint32_t)(m.address >> 32);
> +        out->msi_data = m.data;
> +    }
> +}
> +
> +static void pcie_ep_endpoint_realize(PCIDevice *pdev, Error **errp)
> +{
> +    PCIeEPState *ep = PCIE_EP_ENDPOINT(pdev);
> +    PCIeEPConfig *cfg = &ep->cfg;
> +    int i;
> +
> +    /* Apply PCI identity from the staged Header. */
> +    pci_config_set_vendor_id(pdev->config, cfg->vendor_id);
> +    pci_config_set_device_id(pdev->config, cfg->device_id);
> +    pci_config_set_revision(pdev->config, cfg->rev_id);
> +    pci_config_set_class(pdev->config, (uint16_t)(cfg->base_class << 8) |
> +                                                   cfg->sub_class);
> +    pci_config_set_prog_interface(pdev->config, cfg->progif);
> +    pci_set_word(pdev->config + PCI_SUBSYSTEM_VENDOR_ID, cfg->subsys_vendor_id);
> +    pci_set_word(pdev->config + PCI_SUBSYSTEM_ID, cfg->subsys_id);
> +    pci_config_set_interrupt_pin(pdev->config,
> +                                 cfg->interrupt_pin ? cfg->interrupt_pin : 1);
> +

Check that interrupt_pin is <= 4.

> +    if (pcie_endpoint_cap_init(pdev, EP_PCIE_CAP_OFFSET) < 0) {
> +        error_setg(errp, "pcie-ep-generic: failed to init PCIe capability");
> +        return;
> +    }
> +
> +    if (cfg->num_msi > 0) {
> +        if (msi_init(pdev, EP_MSI_CAP_OFFSET, cfg->num_msi,
> +                     true, false, errp) < 0) {
> +            goto err_pcie_cap;
> +        }
> +    }
> +
> +    /*
> +     * BARs alias guest RAM at the controller-programmed address. The alias
> +     * goes into a container at low priority, leaving room for a capability
> +     * that owns part of a BAR to overlay its own subregions.
> +     */
> +    for (i = 0; i < PCI_STD_NUM_BARS; i++) {
> +        char name[32];
> +
> +        if (!cfg->bar[i].enabled || cfg->bar[i].size == 0) {
> +            continue;
> +        }
> +
> +        snprintf(name, sizeof(name), "pcie-ep-bar%d", i);
> +        memory_region_init(&ep->bar_mr[i], OBJECT(ep), name, cfg->bar[i].size);
> +
> +        snprintf(name, sizeof(name), "pcie-ep-bar%d-ram", i);
> +        memory_region_init_alias(&ep->bar_alias[i], OBJECT(ep), name,
> +                                 get_system_memory(), cfg->bar[i].phys,
> +                                 cfg->bar[i].size);

The config is accepted without any further check. Even though it's set
by controller, the endpoint should check it's correct.

In particular, check that the entire physical region [phys,phys+size[ is
mapped and in RAM (memory_region_find + memory_region_is_ram).

> +        memory_region_add_subregion_overlap(&ep->bar_mr[i], 0,
> +                                            &ep->bar_alias[i], -1);
> +
> +        pci_register_bar(pdev, i,
> +                         cfg->bar[i].flags & (PCI_BASE_ADDRESS_MEM_TYPE_64  |
> +                                              PCI_BASE_ADDRESS_MEM_PREFETCH |
> +                                              PCI_BASE_ADDRESS_SPACE),
> +                         &ep->bar_mr[i]);
> +    }



> +
> +    return;
> +
> +    /*
> +     * QEMU does not call ->exit on realize failure, so undo the capabilities
> +     * here. BAR regions are owned by this object and freed on finalise.
> +     */
> +err_pcie_cap:
> +    pcie_cap_exit(pdev);
> +}
> +
> +static void pcie_ep_endpoint_exit(PCIDevice *pdev)
> +{
> +    msi_uninit(pdev);
> +    pcie_cap_exit(pdev);
> +}
> +
> +/*
> + * The Endpoint is created programmatically at runtime and mirrors live EP
> + * state, so it is not migratable.
> + */
> +static const VMStateDescription vmstate_pcie_ep_endpoint = {
> +    .name = "pcie-ep-generic",
> +    .unmigratable = 1,
> +};
> +
> +static void pcie_ep_endpoint_class_init(ObjectClass *oc, const void *data)
> +{
> +    DeviceClass *dc = DEVICE_CLASS(oc);
> +    PCIDeviceClass *k = PCI_DEVICE_CLASS(oc);
> +
> +    k->realize = pcie_ep_endpoint_realize;
> +    k->exit = pcie_ep_endpoint_exit;
> +    /* Placeholder identity, overwritten in realize() from staged config */
> +    k->vendor_id = PCI_VENDOR_ID_REDHAT;

Probably better to leave this as zero by default.

> +    k->device_id = 0x0001;
> +    k->class_id = PCI_CLASS_OTHERS;
> +
> +    dc->desc = "PCIe Endpoint Function (dynamically configured)";
> +    dc->vmsd = &vmstate_pcie_ep_endpoint;
> +    /*
> +     * Created programmatically by pcie-ep-ctrl at link-up, not via -device:
> +     * its PCI identity and BAR layout are only known at runtime.
> +     */
> +    dc->user_creatable = false;
> +}
> +
> +static const TypeInfo pcie_ep_endpoint_info = {
> +    .name = TYPE_PCIE_EP_ENDPOINT,
> +    .parent = TYPE_PCI_DEVICE,
> +    .instance_size = sizeof(PCIeEPState),
> +    .class_init = pcie_ep_endpoint_class_init,
> +    .interfaces = (const InterfaceInfo[]) {
> +        { INTERFACE_PCIE_DEVICE },
> +        { }
> +    },
> +};
> +
> +static void pcie_ep_generic_register_types(void)
> +{
> +    type_register_static(&pcie_ep_endpoint_info);
> +}
> +type_init(pcie_ep_generic_register_types)
> diff --git a/include/hw/pci/pcie-ep-generic.h b/include/hw/pci/pcie-ep-generic.h
> new file mode 100644
> index 0000000000..8c81d70b5a
> --- /dev/null
> +++ b/include/hw/pci/pcie-ep-generic.h
> @@ -0,0 +1,64 @@
> +/*
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * PCIe Endpoint Function device definitions.
> + */
> +
> +#ifndef HW_PCI_PCIE_EP_GENERIC_H
> +#define HW_PCI_PCIE_EP_GENERIC_H
> +
> +#include "hw/pci/pci.h"
> +#include "hw/core/qdev.h"
> +
> +#define TYPE_PCIE_EP_ENDPOINT "pcie-ep-generic"
> +
> +/*
> + * IRQ type codes written by the EP driver to the controller's IRQ_TYPE
> + * register. They match PCI_IRQ_INTX / _MSI / _MSIX in include/linux/pci.h.
> + */
> +#define PCIE_EP_IRQ_INTX    1
> +#define PCIE_EP_IRQ_MSI     2
> +#define PCIE_EP_IRQ_MSIX    4
> +
> +typedef struct PCIeEPBarConfig {
> +    bool enabled;
> +    uint64_t phys; /* guest-RAM address the BAR aliases */
> +    uint64_t size;
> +    uint32_t flags; /* PCI_BASE_ADDRESS_* flags */
> +} PCIeEPBarConfig;
> +
> +typedef struct PCIeEPConfig {
> +    uint16_t vendor_id;
> +    uint16_t device_id;
> +    uint16_t subsys_vendor_id;
> +    uint16_t subsys_id;
> +    uint8_t base_class;
> +    uint8_t sub_class;
> +    uint8_t progif;
> +    uint8_t rev_id;
> +    uint8_t interrupt_pin;
> +
> +    PCIeEPBarConfig bar[PCI_STD_NUM_BARS];
> +
> +    uint8_t num_msi;
> +} PCIeEPConfig;
> +
> +typedef struct PCIeEPMsiState {
> +    uint32_t msi_vectors;    /* 0 if MSI not enabled by the RC */
> +    uint32_t msi_addr_lo;
> +    uint32_t msi_addr_hi;
> +    uint32_t msi_data;
> +} PCIeEPMsiState;
> +
> +/* Set the Endpoint config configured by the EP guest */
> +void pcie_ep_endpoint_set_config(DeviceState *dev,
> +                                 const PCIeEPConfig *cfg);
> +
> +/* Deliver an interrupt (type = PCIE_EP_IRQ_*) from the Function to the RC */
> +void pcie_ep_endpoint_raise_irq(DeviceState *dev, uint32_t irq_type,
> +                                uint32_t irq_num);
> +
> +/* Read the live MSI negotiation state for the readback registers */
> +void pcie_ep_endpoint_get_msi_state(DeviceState *dev, PCIeEPMsiState *out);
> +
> +#endif /* HW_PCI_PCIE_EP_GENERIC_H */
> 

Regards,
Pierrick

