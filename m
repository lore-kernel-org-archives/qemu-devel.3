Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC25606A322
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fJ/x/yTk;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ieSJ1kgX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdZa7-0002SD-7N; Tue, 15 Dec 2026 15:57:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdZa1-0002Qd-TN
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 15:57:03 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xdZZx-0004lo-Lz
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 15:57:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797368215;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=FwqR4BNfOCqjy/EPCYQXvXY4+uNqEA6HJfm5eO0MFbM=;
 b=fJ/x/yTk9CvCSOzAsYLFrjUDYxZuGDbkS/Oz82fXRat9hOfyqzNOIvidXf2/nD7mdUlWiL
 +m+7AH7PwIZLMaUfxMicQq25IH0JA+kJYzxHvX20Ui106hJa+ov+C6jAmt3t/qVtdBNyNQ
 1aRF/Dz2+HXA+dkIgqJJSnfIXsEakDk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-455-HJ-Cl6iGOSKZ-MvRmgZPIg-1; Tue, 15 Dec 2026 20:56:53 +0000
X-MC-Unique: HJ-Cl6iGOSKZ-MvRmgZPIg-1
X-Mimecast-MFC-AGG-ID: HJ-Cl6iGOSKZ-MvRmgZPIg_1797368212
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-48e011829easo761951f8f.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 12:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797368212; x=1797973012; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FwqR4BNfOCqjy/EPCYQXvXY4+uNqEA6HJfm5eO0MFbM=;
 b=ieSJ1kgXTuC9FRf6CLszLfWP5s2xTu2Lz2MqBzD/47oA6aFmOe/YhIWjLCiQTyx7li
 UmNP/CBI/1PUYRiTALUeTbuppFjv6u5cBS02vLkulWfAschykMaYTkUrNv13+TcaH7EL
 GgNSqv6Wh6VLl6rDL/j6T7v3qHN2g3Hbo1UtFlfybnrg5O/hWhHkr4n7WXJG+qrntw7l
 wAa94zyOCa9SFm7C+Iq4oMpcHXoOQcL37iqBA2ESjL+OSQyRF8Sm0v8nSYWwZDcdEWjA
 bLwVuX+PbWIjCcWV+DzZImD5kPcCKMPu/C32PlixOp5WKAtlv/d5HNym3+jpEzhi3rzj
 pFYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368212; x=1797973012;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FwqR4BNfOCqjy/EPCYQXvXY4+uNqEA6HJfm5eO0MFbM=;
 b=EYQMfR546v0UypJe4tGTCPcCrRBmYMWXYtmHkzuSr0bB2TkCgbosZAavsWySWX9VkG
 z3EVLwvOupiZfC5FvejeFvK1N9MuUgP+mQZw4dAzZQ+belc/RN9sj4FrZgq+Bf5KHrj8
 usrfkeNn5ceKPFOAn4AJtp+xnx140g5mzoLyvYLDd29GHRR9rrWEf7HkUneziG80eAT/
 gHwT1mpkt/OYUd+XC9gpCw3BmKgARAynbHYYVWZ+o67bglSfvphxXdjk3FGFgJALPLuf
 8NqLxmhYMiyGWWJYQBdlyfZfPFH2tfvsON+lj2uXrI4A0YNofAfP/RGCLCfPATYSvLvX
 b34w==
X-Gm-Message-State: AB4q+uFae2Hrz7Dz9HtEnOtxHkRybZGz2XQllniIqhzhi8PWHR5+jJPA
 KqzgIr+jSqXYSvLuIKi0nTnB+ZvTZs9+tXkBSMXfhEqeH4oD0kIdjhtz4/qAzvvhSsdpchIxxoq
 KHU943wGOWOeDeQUx6gkTnA3M8vJwREyCWg3vaor/h+yO8kh/weS66EMp
X-Gm-Gg: AZFdTZdLHi8kQNqx20+X7iAT1LxLk4uGE4Nsr306muhFlRuZnxsiIASBEMFfv2a4GWK
 gbzrno2OufUKZnj837REcoIfgxj3JYRwWYX8j50sk48B5UwgigLC9zOAE9hYmt3VdeyE03Uj8kx
 TnfAXILqgbZd/syj3/EWMQx2WTFYGneqGrA79Y3kGo/+cwAkMkHp+rzugkyq19N8UcQ6oNOwfRq
 dMzddYNnwA4Hgt/2nB6bnVoelFyhqVXpHLlWyMYOvTOL+OtnF887UuAz/GRTPMpn+VkiL2IHBZF
 z5SyumOTSyMN2Obf0JECk98B77UZ6LBpp9Gq0FejE0ybw8IujmuLjB0SkNQfSllsh+rAAE4J/Sm
 VdPINur9ubp0P8ORRpnbochQ9jpZS4zK7YGmjuR26pA==
X-Received: by 2002:a05:6000:e51:b0:4e7:3a6c:906a with SMTP id
 ffacd0b85a97d-4ea7ce111edmr152298f8f.28.1797368211383; 
 Tue, 15 Dec 2026 12:56:51 -0800 (PST)
X-Received: by 2002:a05:6000:e51:b0:4e7:3a6c:906a with SMTP id
 ffacd0b85a97d-4ea7ce111edmr152257f8f.28.1797368210758; 
 Tue, 15 Dec 2026 12:56:50 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5848ad47sm979996f8f.4.2026.12.15.12.56.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 12:56:49 -0800 (PST)
Date: Tue, 15 Dec 2026 15:56:47 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>,
 Peter Xu <peterx@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>
Subject: Re: [PATCH 14/15] hw/pci: Guard PCI control with
 pci_bridge_engaged_in_io()
Message-ID: <20261215155420-mutt-send-email-mst@kernel.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-15-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215190627.3850482-15-peter.maydell@linaro.org>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:06:26PM +0000, Peter Maydell wrote:
> The functions pci_bridge_write_config() and
> pcie_cap_slot_write_config() can both result in calling back into a
> PCI device: the first one via doing a bus reset on the downstream PCI
> bus, which calls into device reset methods, and the second via doing
> a hot-unplug, which calls into the device unrealize method.
> 
> If a malicious guest sets up a PCI device to do this (for example by
> programming it to DMA to the PCIe root port control registers for
> itself, or by setting up the MSI interrupt to be written there) then
> this causes the device's code to be re-entered unexpectedly.
> Depending on the device this might cause QEMU to crash, to access
> memory that has already been freed, or otherwise misbehave.
> 
> None of this should be possible for a real hardware PCI device,
> because in real hardware PCI bus memory transactions can't see the
> PCI controller's own registers.  In QEMU this can happen because of
> deficiencies in how we model the PCI address space.  Check for it in
> all the places which call either pci_bridge_write_config() or
> pcie_cap_slot_write_config() using the pci_bridge_engaged_in_io()
> function, and ignore the write if it is from a device downstream of
> the bridge.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: CVE-2026-144214
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5077
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5078
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4889
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>


Can we completely block access to ECAM instead of this specific
register?

I think it's justified and I can imagine all kind of weirdness e.g. if
the virtio pci config access makes device poke at ECAM and that makes it
poke at pci config access again.


> ---
>  hw/pci-bridge/cxl_downstream.c           |  3 +++
>  hw/pci-bridge/cxl_root_port.c            |  8 ++++++--
>  hw/pci-bridge/cxl_upstream.c             |  3 +++
>  hw/pci-bridge/gen_pcie_downstream_port.c |  3 +++
>  hw/pci-bridge/gen_pcie_upstream_port.c   |  3 +++
>  hw/pci-bridge/i82801b11.c                | 12 +++++++++++-
>  hw/pci-bridge/pci_bridge_dev.c           |  3 +++
>  hw/pci-bridge/pcie_pci_bridge.c          |  3 +++
>  hw/pci-bridge/pcie_root_port.c           |  9 +++++++--
>  hw/pci-bridge/simba.c                    | 11 ++++++++++-
>  hw/pci-bridge/xio3130_downstream.c       |  3 +++
>  hw/pci-bridge/xio3130_upstream.c         |  3 +++
>  hw/pci-host/designware.c                 |  4 ++++
>  13 files changed, 62 insertions(+), 6 deletions(-)
> 
> diff --git a/hw/pci-bridge/cxl_downstream.c b/hw/pci-bridge/cxl_downstream.c
> index ec450d1aa09..6eea552d08c 100644
> --- a/hw/pci-bridge/cxl_downstream.c
> +++ b/hw/pci-bridge/cxl_downstream.c
> @@ -75,6 +75,9 @@ static void cxl_dsp_config_write(PCIDevice *d, uint32_t address,
>  {
>      uint16_t slt_ctl, slt_sta;
>  
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
>      pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
>      pci_bridge_write_config(d, address, val, len);
>      pcie_cap_flr_write_config(d, address, val, len);
> diff --git a/hw/pci-bridge/cxl_root_port.c b/hw/pci-bridge/cxl_root_port.c
> index e2093ac39ee..b6005b461b1 100644
> --- a/hw/pci-bridge/cxl_root_port.c
> +++ b/hw/pci-bridge/cxl_root_port.c
> @@ -251,9 +251,13 @@ static void cxl_rp_write_config(PCIDevice *d, uint32_t address, uint32_t val,
>                                  int len)
>  {
>      uint16_t slt_ctl, slt_sta;
> -    uint32_t root_cmd =
> -        pci_get_long(d->config + d->exp.aer_cap + PCI_ERR_ROOT_COMMAND);
> +    uint32_t root_cmd;
>  
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
> +
> +    root_cmd = pci_get_long(d->config + d->exp.aer_cap + PCI_ERR_ROOT_COMMAND);
>      pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
>      pci_bridge_write_config(d, address, val, len);
>      cxl_rp_aer_vector_update(d);
> diff --git a/hw/pci-bridge/cxl_upstream.c b/hw/pci-bridge/cxl_upstream.c
> index 69773ff1638..903d8872c8c 100644
> --- a/hw/pci-bridge/cxl_upstream.c
> +++ b/hw/pci-bridge/cxl_upstream.c
> @@ -64,6 +64,9 @@ static void cxl_usp_write_config(PCIDevice *d, uint32_t address,
>  {
>      CXLUpstreamPort *usp = CXL_USP(d);
>  
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
>      pcie_doe_write_config(&usp->doe_cdat, address, val, len);
>      pci_bridge_write_config(d, address, val, len);
>      pcie_cap_flr_write_config(d, address, val, len);
> diff --git a/hw/pci-bridge/gen_pcie_downstream_port.c b/hw/pci-bridge/gen_pcie_downstream_port.c
> index 3084a208a85..b53edfa3f32 100644
> --- a/hw/pci-bridge/gen_pcie_downstream_port.c
> +++ b/hw/pci-bridge/gen_pcie_downstream_port.c
> @@ -62,6 +62,9 @@ static void gen_downstream_write_config(PCIDevice *d, uint32_t address,
>  {
>      uint16_t slt_ctl, slt_sta;
>  
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
>      pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
>      pci_bridge_write_config(d, address, val, len);
>      pcie_cap_flr_write_config(d, address, val, len);
> diff --git a/hw/pci-bridge/gen_pcie_upstream_port.c b/hw/pci-bridge/gen_pcie_upstream_port.c
> index da3e9e2d637..36b1bf18a31 100644
> --- a/hw/pci-bridge/gen_pcie_upstream_port.c
> +++ b/hw/pci-bridge/gen_pcie_upstream_port.c
> @@ -60,6 +60,9 @@ static void gen_upstream_interrupts_uninit(PCIDevice *d)
>  static void gen_upstream_write_config(PCIDevice *d, uint32_t address,
>                                        uint32_t val, int len)
>  {
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
>      pci_bridge_write_config(d, address, val, len);
>      pcie_cap_flr_write_config(d, address, val, len);
>      pcie_aer_write_config(d, address, val, len);
> diff --git a/hw/pci-bridge/i82801b11.c b/hw/pci-bridge/i82801b11.c
> index f702b20bcd5..1ce3845517e 100644
> --- a/hw/pci-bridge/i82801b11.c
> +++ b/hw/pci-bridge/i82801b11.c
> @@ -78,6 +78,16 @@ err_bridge:
>      pci_bridge_exitfn(d);
>  }
>  
> +static void i82801b11_bridge_write_config(PCIDevice *d, uint32_t address,
> +                                          uint32_t val, int len)
> +{
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
> +
> +    pci_bridge_write_config(d, address, val, len);
> +}
> +
>  static const VMStateDescription i82801b11_bridge_dev_vmstate = {
>      .name = "i82801b11_bridge",
>      .priority = MIG_PRI_PCI_BUS,
> @@ -96,7 +106,7 @@ static void i82801b11_bridge_class_init(ObjectClass *klass, const void *data)
>      k->device_id = PCI_DEVICE_ID_INTEL_82801BA_11;
>      k->revision = ICH9_D2P_A2_REVISION;
>      k->realize = i82801b11_bridge_realize;
> -    k->config_write = pci_bridge_write_config;
> +    k->config_write = i82801b11_bridge_write_config;
>      dc->vmsd = &i82801b11_bridge_dev_vmstate;
>      device_class_set_legacy_reset(dc, pci_bridge_reset);
>      set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
> diff --git a/hw/pci-bridge/pci_bridge_dev.c b/hw/pci-bridge/pci_bridge_dev.c
> index 86e8daaa068..f037fb028d5 100644
> --- a/hw/pci-bridge/pci_bridge_dev.c
> +++ b/hw/pci-bridge/pci_bridge_dev.c
> @@ -149,6 +149,9 @@ static void pci_bridge_dev_instance_finalize(Object *obj)
>  static void pci_bridge_dev_write_config(PCIDevice *d,
>                                          uint32_t address, uint32_t val, int len)
>  {
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
>      pci_bridge_write_config(d, address, val, len);
>      if (msi_present(d)) {
>          msi_write_config(d, address, val, len);
> diff --git a/hw/pci-bridge/pcie_pci_bridge.c b/hw/pci-bridge/pcie_pci_bridge.c
> index 03b6b1c0f54..aa21c661785 100644
> --- a/hw/pci-bridge/pcie_pci_bridge.c
> +++ b/hw/pci-bridge/pcie_pci_bridge.c
> @@ -116,6 +116,9 @@ static void pcie_pci_bridge_reset(DeviceState *qdev)
>  static void pcie_pci_bridge_write_config(PCIDevice *d,
>          uint32_t address, uint32_t val, int len)
>  {
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
>      pci_bridge_write_config(d, address, val, len);
>      if (msi_present(d)) {
>          msi_write_config(d, address, val, len);
> diff --git a/hw/pci-bridge/pcie_root_port.c b/hw/pci-bridge/pcie_root_port.c
> index 7c3e78010b4..5f779b3a9fa 100644
> --- a/hw/pci-bridge/pcie_root_port.c
> +++ b/hw/pci-bridge/pcie_root_port.c
> @@ -30,10 +30,15 @@ static void rp_aer_vector_update(PCIDevice *d)
>  static void rp_write_config(PCIDevice *d, uint32_t address,
>                              uint32_t val, int len)
>  {
> -    uint32_t root_cmd =
> -        pci_get_long(d->config + d->exp.aer_cap + PCI_ERR_ROOT_COMMAND);
> +    uint32_t root_cmd;
>      uint16_t slt_ctl, slt_sta;
>  
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
> +
> +    root_cmd = pci_get_long(d->config + d->exp.aer_cap + PCI_ERR_ROOT_COMMAND);
> +
>      pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
>  
>      pci_bridge_write_config(d, address, val, len);
> diff --git a/hw/pci-bridge/simba.c b/hw/pci-bridge/simba.c
> index bbae594e119..923e8042022 100644
> --- a/hw/pci-bridge/simba.c
> +++ b/hw/pci-bridge/simba.c
> @@ -36,6 +36,15 @@
>   * APB: "Advanced PCI Bridge (APB) User's Manual",
>   * http://www.sun.com/processors/manuals/805-1251.pdf
>   */
> +static void simba_bridge_write_config(PCIDevice *d, uint32_t address,
> +                                      uint32_t val, int len)
> +{
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
> +
> +    pci_bridge_write_config(d, address, val, len);
> +}
>  
>  static void simba_pci_bridge_realize(PCIDevice *dev, Error **errp)
>  {
> @@ -76,7 +85,7 @@ static void simba_pci_bridge_class_init(ObjectClass *klass, const void *data)
>      k->vendor_id = PCI_VENDOR_ID_SUN;
>      k->device_id = PCI_DEVICE_ID_SUN_SIMBA;
>      k->revision = 0x11;
> -    k->config_write = pci_bridge_write_config;
> +    k->config_write = simba_bridge_write_config;
>      set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
>      device_class_set_legacy_reset(dc, pci_bridge_reset);
>      dc->vmsd = &vmstate_pci_device;
> diff --git a/hw/pci-bridge/xio3130_downstream.c b/hw/pci-bridge/xio3130_downstream.c
> index ded948ebd0f..3b1d377e2c9 100644
> --- a/hw/pci-bridge/xio3130_downstream.c
> +++ b/hw/pci-bridge/xio3130_downstream.c
> @@ -46,6 +46,9 @@ static void xio3130_downstream_write_config(PCIDevice *d, uint32_t address,
>  {
>      uint16_t slt_ctl, slt_sta;
>  
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
>      pcie_cap_slot_get(d, &slt_ctl, &slt_sta);
>      pci_bridge_write_config(d, address, val, len);
>      pcie_cap_flr_write_config(d, address, val, len);
> diff --git a/hw/pci-bridge/xio3130_upstream.c b/hw/pci-bridge/xio3130_upstream.c
> index 9d58105f8bd..ea27dbccd94 100644
> --- a/hw/pci-bridge/xio3130_upstream.c
> +++ b/hw/pci-bridge/xio3130_upstream.c
> @@ -41,6 +41,9 @@
>  static void xio3130_upstream_write_config(PCIDevice *d, uint32_t address,
>                                            uint32_t val, int len)
>  {
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
>      pci_bridge_write_config(d, address, val, len);
>      pcie_cap_flr_write_config(d, address, val, len);
>      pcie_aer_write_config(d, address, val, len);
> diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
> index 00c9449c4d2..bcaf6898960 100644
> --- a/hw/pci-host/designware.c
> +++ b/hw/pci-host/designware.c
> @@ -309,6 +309,10 @@ static void designware_pcie_root_config_write(PCIDevice *d, uint32_t address,
>      DesignwarePCIEViewport *viewport =
>          designware_pcie_root_get_current_viewport(root);
>  
> +    if (pci_bridge_engaged_in_io(d)) {
> +        return;
> +    }
> +
>      switch (address) {
>      case DESIGNWARE_PCIE_PORT_LINK_CONTROL:
>      case DESIGNWARE_PCIE_LINK_WIDTH_SPEED_CONTROL:
> -- 
> 2.43.0
> 

