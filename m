Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061CD606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MmiIyTb+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YNBJH7K8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd3nT-0002lG-6w; Mon, 14 Dec 2026 06:00:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xd3nF-0002fF-Nr
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:00:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xd3nC-0005Jp-Qz
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:00:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797246029;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=UMXCecx8fNjWVpm9nTHxcBS3qcSs9HFOEgAEaHxe0BM=;
 b=MmiIyTb+a3RNHTcVr9UQnaLJwlljiYqYYucRExsFSif6qiS/8nLOrYDHR2K7a5BS/3kSFg
 mUaYxdBPdnllYwLEYakHSyb67naX0iTwrh7ztF8JkgVpap7mynnA+YRENBgVvgwa+SztRc
 J+r/WT/YJItwJfpfKzDKpPuQjsyInwU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-99-iXRTYcvGMIiymR52OWt3rg-1; Mon, 14 Dec 2026 11:00:26 +0000
X-MC-Unique: iXRTYcvGMIiymR52OWt3rg-1
X-Mimecast-MFC-AGG-ID: iXRTYcvGMIiymR52OWt3rg_1797246026
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bc23a9d3ddso28402715e9.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797246026; x=1797850826; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UMXCecx8fNjWVpm9nTHxcBS3qcSs9HFOEgAEaHxe0BM=;
 b=YNBJH7K8W5DLlGCcPfXEyg2M1cJt6fXMFNcszHreN2JEEZG3EOvHSrQrc8ZjQndMhW
 VMivA5HUd7y7U/LAfvzF7bKvivkx5D80HLZubv77L+1W2nNMvVaTnFefMNqc4UogzU89
 C3w8+rlMlPPbRW+WhdaFAt5F3mXe0i+il9dqu4RHw4yRomNxOSqbVAL47I27CXlIWqNf
 +YA469cVSbf4IyEHDolAl4jzOvwVlOz0voENe1rXrVijpBQfraZlMNZyfg0I4wtu4Adp
 O5IJY/qTM/lY779MX20EoIEanes/Zmz6r9MhHWT9ruD78Bv8BzPyhKwb/FnTHwVi1BlC
 agig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246026; x=1797850826;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UMXCecx8fNjWVpm9nTHxcBS3qcSs9HFOEgAEaHxe0BM=;
 b=WE9O4BaIRJoSQ6yiH+YTOrsJ1j93X5FUGtsJlOp3b1/5uqZZpTDESGkmyWrPOlbCwr
 05KbJwI4GcLkzwWqDKgYuv3oau6+QTeVWjw/aZMwN+kI9CNunjy/XMmN2VzqF0u013/d
 6Ua7AuVzRprSj91qsh/MewYPbetUIl3csD+Y8hOTCSLMr/j6xL58Hm9FIzPbg8tbp+8D
 kmAuKPZ8eLEvRlMm0IsrX0VvoAPPKFQSzywmSx9/J+biNt2DoVY8WAL+nFW8sm3IfJtE
 w6w7yf/RNOTn3AFHXVOahS62PYaPyGA5bg3sALCpC4STOP6qC8XzZqwUgxW9aozwP7tG
 uxhQ==
X-Gm-Message-State: APuU4Z9Oc7JdmsRW/zEKN1xi52Te0+aX9plC+FWk/kVi5K6+UQPk7R5H
 S+gsjg9yItrbRf18Bzj4fHwsV81GibmlMaM0gut3U3Cr6CKyCeoPCClgquhfCyX421b4B7qWLvE
 DML50rm2SKa33A6Aj177TNlGKVuYnKVs9/2Cw8VbelLAlIf/3kmc8Kf4E
X-Gm-Gg: AZFdTZex3pslMMKZisBDRvSqwvZmREEGYp/H7hdhUziiTsB88ShWSZf9L3mxdHEpBj9
 X46QFJSXoLIEpaM9lb7S5w+Ma3Gp6NPlr+tGRPLxb5O8i81MeXc9+PoYNHS7rSY5Y7n04vxyxE7
 2jxI2aU4JPWrM5izWtpqjLmWdLHMgL2jtWSir9k77Ba0NnPR247iQHOYy0ZX9gKEouhjVzHHoae
 I71y9/Q/5nCUpBDoiyl0Ew5aUaAXM4QEUPuPbmEvqSCIxL30Q9WCDGOneIa9+KmY1lU2OKn7PR8
 AlMj1CxHc7UjxqUMvYmmhXullPJCzNIoS6BOs5+1EsNmXAsHU2GdD3es5CDC6omMOkVKF2vnKCj
 ibAy0+t245SvcwZ3FkCe+76rJWHM=
X-Received: by 2002:a05:600c:1987:b0:4bd:8377:c249 with SMTP id
 5b1f17b1804b1-4bd8377c3c6mr37099425e9.3.1797246025321; 
 Mon, 14 Dec 2026 03:00:25 -0800 (PST)
X-Received: by 2002:a05:600c:1987:b0:4bd:8377:c249 with SMTP id
 5b1f17b1804b1-4bd8377c3c6mr37096425e9.3.1797246022471; 
 Mon, 14 Dec 2026 03:00:22 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc29f65e3bsm243300795e9.0.2026.12.14.03.00.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:00:21 -0800 (PST)
Date: Mon, 14 Dec 2026 06:00:19 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alex Fishman <afishman@redhat.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: Re: [PATCH v2] virtio-pci: add a PCIe Device Serial Number (DSN)
Message-ID: <20261214055418-mutt-send-email-mst@kernel.org>
References: <20261214105030.94251-1-afishman@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214105030.94251-1-afishman@redhat.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:49:26PM +0200, Alex Fishman wrote:
> Add the 64-bit pci-express-device-serial-number property to the shared
> virtio-pci transport.
> This lets a user supply a stable PCIe identity for endpoints such
> as virtio-blk devices and virtio-scsi controllers.
> 
> When Windows processes the PCIe DSN capability, it can use the DSN
> to construct a PnP instance ID that remains stable across PCI
> topology changes.
> 
> Signed-off-by: Alex Fishman <afishman@redhat.com>

Thanks for the patch! A couple more small comments:

> ---
> Changes in v2
> - Rename the property to pci-express-device-serial-number.
> - Use UI64_NULL as the default for an unset serial.
> - Document the property and include a Q35 example.
> 
> Previous revision
> https://lore.kernel.org/all/20261202104935.29518-1-afishman@redhat.com/
> 
>  docs/system/devices/virtio/index.rst      |  1 +
>  docs/system/devices/virtio/virtio-pci.rst | 32 +++++++++++++++++++++++
>  hw/virtio/virtio-pci.c                    | 10 +++++++
>  include/hw/virtio/virtio-pci.h            |  2 ++
>  4 files changed, 45 insertions(+)
>  create mode 100644 docs/system/devices/virtio/virtio-pci.rst
> 
> diff --git a/docs/system/devices/virtio/index.rst b/docs/system/devices/virtio/index.rst
> index c292101ade..dab2756fd1 100644
> --- a/docs/system/devices/virtio/index.rst
> +++ b/docs/system/devices/virtio/index.rst
> @@ -25,5 +25,6 @@ can also be off-loaded to an external process via :ref:`vhost user
>     virtio-snd.rst
>     vhost-user.rst
>     vhost-user-contrib.rst
> +   virtio-pci.rst
>  
>  .. _VirtIO specification: https://docs.oasis-open.org/virtio/virtio/v1.3/virtio-v1.3.html
> diff --git a/docs/system/devices/virtio/virtio-pci.rst b/docs/system/devices/virtio/virtio-pci.rst
> new file mode 100644
> index 0000000000..7d0b47ae5a
> --- /dev/null
> +++ b/docs/system/devices/virtio/virtio-pci.rst
> @@ -0,0 +1,32 @@
> +..
> +   SPDX-License-Identifier: GPL-2.0-or-later
> +
> +.. _virtio_pci:
> +
> +VirtIO PCI
> +==========
> +
> +This document explains the setup and usage of the additional pci
> +properties for virtio devices.
> +
> +PCI Express Device Serial Number
> +--------------------------------
> +
> +The ``pci-express-device-serial-number`` property sets the 64-bit
> +Device Serial Number reported by a virtio-pci endpoint attached
> +behind a PCI Express port. Assign a unique value to each endpoint
> +and keep it when moving the endpoint to a different PCI address.
> +
> +The capability is omitted when the property is unset, set to ``0``,

I guess 0 is to make it easy to unset it?
if we reserve 0 anyway, let's not bother with
0xffffffffffffffff too.

Sorry I said earlier to do it.

> +or set to ``0xffffffffffffffff``.
> +
> +The following example assigns a serial number to a virtio-scsi
> +controller behind a PCI Express root port on Q35.
> +
> +.. code-block:: shell
> +
> +   serial_opt=pci-express-device-serial-number=0x52540012020100a1
> +
> +   qemu-system-x86_64 -machine q35 \
> +       -device pcie-root-port,id=rp0,bus=pcie.0,chassis=1 \
> +       -device virtio-scsi-pci-non-transitional,bus=rp0,"$serial_opt"
> diff --git a/hw/virtio/virtio-pci.c b/hw/virtio/virtio-pci.c
> index 9ff8b63d09..0260ce69bd 100644
> --- a/hw/virtio/virtio-pci.c
> +++ b/hw/virtio/virtio-pci.c
> @@ -43,6 +43,8 @@
>  #include "system/replay.h"
>  #include "trace.h"
>  
> +#define UI64_NULL (~0ULL)
> +
>  #define VIRTIO_PCI_REGION_SIZE(dev)     VIRTIO_PCI_CONFIG_OFF(msix_present(dev))
>  
>  #undef VIRTIO_PCI_CONFIG

I thought we have this in the common header. I checked and we don't.
Either move this to a common header or just stick to 0.
Either fine by me.


> @@ -2306,6 +2308,12 @@ static void virtio_pci_realize(PCIDevice *pci_dev, Error **errp)
>              proxy->last_pcie_cap_offset += PCI_EXT_CAP_ATS_SIZEOF;
>          }
>  
> +        if (proxy->pcie_dev_serial && proxy->pcie_dev_serial != UI64_NULL) {
> +            pcie_dev_ser_num_init(pci_dev, proxy->last_pcie_cap_offset,
> +                                  proxy->pcie_dev_serial);
> +            proxy->last_pcie_cap_offset += PCI_EXT_CAP_DSN_SIZEOF;
> +        }
> +
>          /* Set Function Level Reset capability bit */
>          pcie_cap_flr_init(pci_dev);
>      } else {
> @@ -2415,6 +2423,8 @@ static const Property virtio_pci_properties[] = {
>                      VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET_BIT, false),
>      DEFINE_PROP_BIT("aer", VirtIOPCIProxy, flags,
>                      VIRTIO_PCI_FLAG_AER_BIT, false),
> +    DEFINE_PROP_UINT64("pci-express-device-serial-number", VirtIOPCIProxy,
> +                       pcie_dev_serial, UI64_NULL),
>  };
>  
>  static void virtio_pci_dc_realize(DeviceState *qdev, Error **errp)
> diff --git a/include/hw/virtio/virtio-pci.h b/include/hw/virtio/virtio-pci.h
> index b2738ceafa..f760c7b36e 100644
> --- a/include/hw/virtio/virtio-pci.h
> +++ b/include/hw/virtio/virtio-pci.h
> @@ -147,6 +147,8 @@ struct VirtIOPCIProxy {
>      VirtIOIRQFD *vector_irqfd;
>      int nvqs_with_notifiers;
>      VirtioBusState bus;
> +
> +    uint64_t pcie_dev_serial;
>  };
>  
>  static inline bool virtio_pci_modern(VirtIOPCIProxy *proxy)
> 
> base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
> -- 
> 2.47.3

