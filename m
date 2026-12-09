Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D14606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=peE3WCGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GasJaPRi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbQoB-0004Nc-Ne; Wed, 09 Dec 2026 18:10:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQo2-0004MJ-R8
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 18:10:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQny-0006YW-GN
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 18:10:37 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H9UEP3135467
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 23:10:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /LHyjXc23bgPlEBiJ1lrqbsbxKkqZ8k0enZRWgnyoz8=; b=peE3WCGQPc9OwWu/
 gJDczZwUR4W7uD9giaFkrVGP14Ryg1gsgwfotBsQTHG6luMAbN+DoPw0IQyMbnyL
 OCQf5V/WBWk3aaPM7Iu98Rmc7Q2D5eQmgDufwNYZtrxKmuyiuX6GjysJJYPmmeDU
 CUSbfMf2ItX4pEpjLiOhO7dofCKBd8MdEplMufHlJDC/9BkkvP4bYWXlBVKI88Op
 yv26ygoEcEYGNq41EWhDbbpUgCBuIRG7oxNXb+6Lvc8iG9wnQ4mkmuR71caTQJQj
 oS5s1LXew9Wpukrz1mTFMr42jTq+mUW1l87t0/+geihHcQjZMZr8R8LkvYjedECi
 Eq45qA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb521d2r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 23:10:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-383ec96a7deso2683375eec.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 15:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796857831; x=1797462631; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/LHyjXc23bgPlEBiJ1lrqbsbxKkqZ8k0enZRWgnyoz8=;
 b=GasJaPRieg9/xqrx96IGhWz4mai0QP0lpRkszJe40Dw+N3E/swI7y3olQdvD2ju9n/
 ZysYPAG44arBHB2j/TJL+V9akLLlcsd2AoWzms3Y1zYyyrxtqQyuIDrEzR1rRvFion33
 oETZZ/FTP6Q+ksqz5tfhL/4T/MQVYyfIFBYibb/pZtRFrIpzGYoGB8Osos/NFAFUiRnk
 KMMhD5Cz1aG4u528RYAPJT1SjgiH8Nij+20v7nWxHgxC0cW6utwl2GXWx4tuFphvY7Fk
 1Wft15Ipybt1ad+JQUOAv8HAPZVIIkHAhd2jtFJpy1MHGdrsmmShWGitHuRC2VXroBfC
 AuYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796857831; x=1797462631;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/LHyjXc23bgPlEBiJ1lrqbsbxKkqZ8k0enZRWgnyoz8=;
 b=gqB2eOWWuAzHn12h0PfG+FElNIh6scULNYKUulSVjEkk7VqiLLsc41lCdgYq01dg+y
 8SwNTbI4iORweukPmqVeXLj/GV0J+bWV6paAcUngB0HaewfUNjAGWWXHCGHMIU30vrby
 Mgo4Ov9/jQN1qVlESKKVm1FHt3yf8vY0hTxSL/eb3KuoSvtOv5kaURF/bGdvTuh0W8Hx
 RHK3W8Dn1f7YUKd70apjyJb4qdFuDUZko4CU/8ARf4HOOC4c638af6umEMp2EhoLbjwM
 MnxC5GE2M09EtrEHbZkiMuV3KRtoksqPLqxJC9sGLKgPDPqCWb76z/nuxAZ1Mv8/xcGM
 lJXw==
X-Forwarded-Encrypted: i=1;
 AL+hErHuU2TJg4kxt3J5wqxvrykz1Tkj/b6d2kgGOAX9YPKrsoFSwuUhksQMq08s0r9HFBcmNEex03UTjhCV@nongnu.org
X-Gm-Message-State: AB4q+uG008UbUYUSaYPkJ58ISxlLU/N3/nJtrVyO6+gypXpFM0Fl0qbg
 AEnECMlCiLavNagPbBi/Zxzzhuq5Dzm6Vh436NpeA74dIHGBpEZTXVOh6XfYIeFlycBJXJ5K6w/
 2/yWGMPGpsDMFTw44EEr5XX6i1u+Ov2knpdoNvKF1Po3KQ8o+7RlSMkfhcw==
X-Gm-Gg: AZFdTZeTWt6Ao0RWnhuic97P4gFU7TEPbAhpb59HFz05rxrWDHNMkKQxqN2pUDEnO6b
 L2VuQhYh31J6uLYJXImj435AydYSGuFbbDKfKcLcgDCefqxmEILa3g0h3O6lBmd2nWxLCo8Nw2h
 Ld+ffAqmIudAYuoBAim2nVbUfvig4RWfna8NoXc6nAe4lxom+4pIR1C8Js264CD1DDoyFXEyP2d
 m66egdyazwM6fZaxBOtPLQmEmKf3Cb0nmgMbrfqX/o5tA4I8lZkVkicHu49VSVA8EZAYSKwnCZ9
 k9XpzjyXl/0TPBMrHc6JIXd2EsWCnMKiHaOFUReGTTwxyN6DDI6delCvZA66hzIkN8zBbNfCJyu
 +FnN76q92oe8eNUeVL+3eWMvjGFsaDfWO2SqBxKjeI+wTjq6kndKovT5LI2B0q9qWy+W6aIlc2n
 Dd+OncyWjSJWNLxTu1jjuveMhZwEiTFKMVMPXVTITRXg==
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id
 5a478bee46e88-389bc354d6fmr3368121eec.18.1796857831209; 
 Wed, 09 Dec 2026 15:10:31 -0800 (PST)
X-Received: by 2002:a05:7300:8a9f:b0:386:548e:e533 with SMTP id
 5a478bee46e88-389bc354d6fmr3368093eec.18.1796857830465; 
 Wed, 09 Dec 2026 15:10:30 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef6b06bsm12937871eec.12.2026.12.09.15.10.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 15:10:29 -0800 (PST)
Message-ID: <e73f0760-feb0-483a-b7d6-17a6700fe587@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:10:26 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/5] hw/arm/virt: Add PCIe Endpoint Controller support
To: Manivannan Sadhasivam <mani@kernel.org>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
 <20261204-pcie-ep-emulation-v2-4-ce3b3a393e7f@kernel.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261204-pcie-ep-emulation-v2-4-ce3b3a393e7f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: u_77_22S2vgMAfy9J-I2ZzskWdbE4Uw0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4OCBTYWx0ZWRfX4bfPOOEFkSP5
 ARzhE+Cbcv/b6k5trEYW3KUKfTNcidokOCnWP4lLn3UlqTTUgo/BwZgmfF6cROXumoLAgWuJah8
 CYcSnvmUNgI1ERuCtIfMjIn4gUXakBz3K3w8M/ITMJQ2oRZD9VPf3eGD7cT50LR6JWAefxq1Qnd
 Th9rO64IJvZ/q+Y4EBMSwvO5HKlA0wFk+JBrSibKDBYYSf/F/KvHpQEY2xgQex/7tqt16yxQxRk
 RqK6ngrH4IDcaiOCgkrCeLO8EYpSRDNp0Q5yBMsUIabKSi8DPRhVKk688rGOP0casbpiTIMGbkI
 R6qJ94y5YxiPyWQErrOPViEYe1GCzptMZulStvXXYEBB1xX+QtRS2ax4491BHfq33ut4oX9G/xH
 po+YPDzDVOBd9n0wlbXN+zHawr0KjTU0m2D4vLdXIdUfSRMXrGxMoXeE5on5ukREFxW3NWa9Ka1
 DGXUWCYJOWXfALKdxkw==
X-Proofpoint-ORIG-GUID: u_77_22S2vgMAfy9J-I2ZzskWdbE4Uw0
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19dfe8 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=IC6NlTuw7mBTZrVC7O4A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4OCBTYWx0ZWRfX3y3Bp7jhEWeI
 1D1QEtkb8zEHpmLBK6O5tDQ8hCVsPsxifdBjzh7aPYsBr40WrDS2HsRxa4ARVdyA6mTfEG1g51d
 MYwnE02B11B3BnhT7q924xlNE3R56P8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090088
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
> Wire the pcie-ep-ctrl controller into the ARM virt machine as a dynamic
> sysbus device on the platform bus.
> 
>   -device pcie-ep-ctrl,target-bus=ID
> 
> The platform bus assigns the MMIO windows, so the machine emits the
> device tree node (compatible "pci-ep-generic") with the resolved
> addresses. The node is also marked dma-coherent. This allows the
> Endpoint Controller driver to allocate coherent DMA memory from system
> RAM for the Endpoint Function BARs.
> 
> Allow the device on the platform bus with
> machine_class_allow_dynamic_sysbus_dev(). Also register a no_fdt_node
> binding in hw/core/sysbus-fdt.c so the generic platform bus code leaves
> the node to the machine.
> 
> The target-bus property is used to identify the PCIe Root Port onto which
> the Endpoint Function is hotplugged when the Link comes up.
> 
> A single guest kernel then drives the controller through the
> pci-ep-generic EPC driver. In the same kernel, it enumerates the
> resulting Function as a PCI host. This allows running Linux EPF drivers
> such as pci-epf-test against the matching host driver without a second
> QEMU instance.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  hw/arm/Kconfig       |  1 +
>  hw/arm/virt.c        | 57 ++++++++++++++++++++++++++++++++++++++++++++++++++++
>  hw/core/sysbus-fdt.c |  2 ++
>  3 files changed, 60 insertions(+)
> 
> diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
> index e9f796f718..263936117f 100644
> --- a/hw/arm/Kconfig
> +++ b/hw/arm/Kconfig
> @@ -37,6 +37,7 @@ config ARM_VIRT
>      select ACPI_CXL
>      select ACPI_HMAT
>      select WDT_SBSA
> +    select PCIE_EP_CTRL
>  
>  config CUBIEBOARD
>      bool
> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
> index 0b11f7e328..da283f50d4 100644
> --- a/hw/arm/virt.c
> +++ b/hw/arm/virt.c
> @@ -92,6 +92,7 @@
>  #include "hw/core/cpu.h"
>  #include "hw/cxl/cxl.h"
>  #include "hw/cxl/cxl_host.h"
> +#include "hw/misc/pcie-ep-ctrl.h"
>  #include "qemu/guest-random.h"
>  #include "hw/watchdog/sbsa_gwdt.h"
>  
> @@ -1585,6 +1586,57 @@ static void create_rtc(const VirtMachineState *vms)
>      g_free(nodename);
>  }
>  
> +/*
> + * Create the device tree node for a pcie-ep-ctrl device instantiated on the
> + * platform bus and hand the device the absolute addresses the bus assigned to
> + * its regions. Called from the plug handler once platform_bus_link_device() has
> + * placed the MMIO regions, mirroring how the SMMUv3 device builds its own
> + * node in create_smmuv3_dev_dtb().
> + */
> +static void create_pcie_ep_ctrl_dtb(VirtMachineState *vms, DeviceState *dev)
> +{
> +    PlatformBusDevice *pbus = PLATFORM_BUS_DEVICE(vms->platform_bus_dev);
> +    SysBusDevice *sbdev = SYS_BUS_DEVICE(dev);
> +    PCIeEPCtrlState *ec = PCIE_EP_CTRL(dev);
> +    MachineState *ms = MACHINE(vms);
> +    hwaddr pbus_base = vms->memmap[VIRT_PLATFORM_BUS].base;
> +    hwaddr ctrl_base, ob_base;
> +    hwaddr ctrl_size, ob_size;
> +    char *nodename;
> +    static const char compat[] = "pci-ep-generic";
> +    static const char reg_names[] = "ctrl\0outbound";
> +
> +    /* Absolute base of each region as the platform bus mapped it. */
> +    ctrl_base = pbus_base + platform_bus_get_mmio_addr(pbus, sbdev, 0);
> +    ob_base = pbus_base + platform_bus_get_mmio_addr(pbus, sbdev, 1);
> +
> +    ctrl_size = memory_region_size(sysbus_mmio_get_region(sbdev, 0));
> +    ob_size = memory_region_size(sysbus_mmio_get_region(sbdev, 1));
> +
> +    /*
> +     * The EP guest programs outbound window addresses using these absolute CPU
> +     * addresses, so the device must know where the platform bus placed the
> +     * region to translate them back into window offsets.
> +     */
> +    ec->ob_base = ob_base;

This part seems weird, machine, and even less dt generation code should
not have to modify device state.
Is that something that could be set through the driver itself, on kernel
side?

> +
> +    nodename = g_strdup_printf("/pcie-ep@%" PRIx64, ctrl_base);
> +    qemu_fdt_add_subnode(ms->fdt, nodename);
> +    qemu_fdt_setprop(ms->fdt, nodename, "compatible",
> +                     compat, sizeof(compat));
> +    qemu_fdt_setprop_sized_cells(ms->fdt, nodename, "reg",
> +                                 2, ctrl_base, 2, ctrl_size,
> +                                 2, ob_base, 2, ob_size);
> +    qemu_fdt_setprop(ms->fdt, nodename, "reg-names",
> +                     reg_names, sizeof(reg_names));
> +    /*
> +     * Mark the controller DMA-coherent so the EPC driver's dma_alloc_coherent
> +     * returns cacheable coherent RAM for the Endpoint BAR backing buffers.
> +     */
> +    qemu_fdt_setprop(ms->fdt, nodename, "dma-coherent", NULL, 0);
> +    g_free(nodename);
> +}
> +
>  static DeviceState *gpio_key_dev;
>  static void virt_powerdown_req(Notifier *n, void *opaque)
>  {
> @@ -3930,6 +3982,10 @@ static void virt_machine_device_plug_cb(const HotplugHandler *hotplug_dev,
>          if (device_is_dynamic_sysbus(mc, dev)) {
>              platform_bus_link_device(PLATFORM_BUS_DEVICE(vms->platform_bus_dev),
>                                       SYS_BUS_DEVICE(dev));
> +
> +            if (object_dynamic_cast(OBJECT(dev), TYPE_PCIE_EP_CTRL)) {
> +                create_pcie_ep_ctrl_dtb(vms, dev);
> +            }

Overall, see sysbus-fdt.c, and add a new add_pcie_ep_ctrl_node there.
This removes most of the changes in virt.c.

>          }
>      }
>  
> @@ -4183,6 +4239,7 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
>  #ifdef CONFIG_TPM
>      machine_class_allow_dynamic_sysbus_dev(mc, TYPE_TPM_TIS_SYSBUS);
>  #endif
> +    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_PCIE_EP_CTRL);

This part will stay, only the fdt generation moves out of virt.

>      mc->block_default_type = IF_VIRTIO;
>      mc->no_cdrom = 1;
>      mc->pci_allow_0_address = true;
> diff --git a/hw/core/sysbus-fdt.c b/hw/core/sysbus-fdt.c
> index 12238570b5..d59defa45e 100644
> --- a/hw/core/sysbus-fdt.c
> +++ b/hw/core/sysbus-fdt.c
> @@ -37,6 +37,7 @@
>  #include "hw/uefi/var-service-api.h"
>  #include "hw/arm/fdt.h"
>  #include "hw/watchdog/sbsa_gwdt.h"
> +#include "hw/misc/pcie-ep-ctrl.h"
>  
>  /*
>   * internal struct that contains the information to create dynamic
> @@ -142,6 +143,7 @@ static const BindingEntry bindings[] = {
>      TYPE_BINDING(TYPE_RAMFB_DEVICE, no_fdt_node),
>      TYPE_BINDING(TYPE_UEFI_VARS_SYSBUS, add_uefi_vars_node),
>      TYPE_BINDING(TYPE_WDT_SBSA, no_fdt_node),
> +    TYPE_BINDING(TYPE_PCIE_EP_CTRL, no_fdt_node),
>      TYPE_BINDING("", NULL), /* last element */
>  };
>  
> 

Regards,
Pierrick

