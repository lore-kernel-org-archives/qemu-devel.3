Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19BD606A69E
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vy1WFFdk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd45f-0007h6-Ko; Mon, 14 Dec 2026 06:19:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xd457-0007aV-75
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:19:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xd455-0002pT-7G
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:19:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797247137;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=D9oNI0DM5djI3ArMH72rJS+OoOXHXb01gId7/sEiUEc=;
 b=Vy1WFFdkDVCi8mPLaNfr/L8vdurbErHO6sM8F7TFhNvx5JEtAIgibo3TTBSOAJU7F4mnu2
 tK38Xkbc8KxLV4HrycSVYqreu36gU9D/75jTT0zmQESLRXU+7SuK4k75sMivRhTJ8iGmYC
 O9jdyZTfb9yhA7zfp/OB6R6i+4xvLMc=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-515-u-ziZX98NfGEPMSlV1Av5w-1; Mon,
 14 Dec 2026 11:18:54 +0000
X-MC-Unique: u-ziZX98NfGEPMSlV1Av5w-1
X-Mimecast-MFC-AGG-ID: u-ziZX98NfGEPMSlV1Av5w_1797247133
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DC81B19560BE; Mon, 14 Dec 2026 11:18:52 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2ECAE1956086; Mon, 14 Dec 2026 11:18:51 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:18:48 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Alex Fishman <afishman@redhat.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: Re: [PATCH v2] virtio-pci: add a PCIe Device Serial Number (DSN)
Message-ID: <ax_QmI3yE6GQ-ONd@redhat.com>
References: <20261214105030.94251-1-afishman@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214105030.94251-1-afishman@redhat.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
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
> ---
> Changes in v2
> - Rename the property to pci-express-device-serial-number.

This name is incredibly verbose. If we don't want to use the
abbreviation dsn, then 'pcie-dev-serial' is a bit more sane.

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
> 
> 
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


