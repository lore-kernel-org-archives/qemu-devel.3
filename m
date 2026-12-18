Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AA4606A69B
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MHS/bHS5;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=r9E6pZx3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXjh-0008FM-AZ; Fri, 18 Dec 2026 08:11:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xeXjQ-0008Bq-64
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:10:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xeXjL-0003HG-0x
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:10:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797599436;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+rKp4X8/QRwZx/DQ5PoTc3vGckbMyt+YcQHq8wqpm7g=;
 b=MHS/bHS5F0vuqRoYeTCr3uMp2/vsb9XvNQabCh3eAj+VSiNFw1FPDFkeL8RA/uNz4tnVea
 XNWY8cXTt+hXcxM/tQXk8lCMWltwQFDULcp8ClNGsKdmSGnMxId42FT4izJHbQ5ng8nFRt
 P7w/AlpazNIX4e3YBUKDUKoDozrfxGM=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-263-JmyI20EcOlC2hXbI0MUrUg-1; Fri, 18 Dec 2026 13:10:34 +0000
X-MC-Unique: JmyI20EcOlC2hXbI0MUrUg-1
X-Mimecast-MFC-AGG-ID: JmyI20EcOlC2hXbI0MUrUg_1797599433
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bd7eb04b46so14348095e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 05:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797599433; x=1798204233; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+rKp4X8/QRwZx/DQ5PoTc3vGckbMyt+YcQHq8wqpm7g=;
 b=r9E6pZx3XMMTNWwfAP36Ndvurm5I2aSB6yg8BmsRTuEd4VeucvGIMMafYWpPFG27qm
 M6mgzOs8o56FFzLCmZhYaSR597yLAHpkjvJTlxLNj7STkHwcVUMDPwUk5pczDVLbbpW9
 VagYOpXE4loptV7r3n5QkLON2ie7oJ4t6xmtXIR07UOa4Ob3MmsnKHYuWAY56OK0GC+H
 SDmrTJ9yQJnOjUytf1w+beFVkB4qmp58MeiQAW2oYhr19dm5HnBGLR87KNSWKZKA6OJK
 6gi+gG9kVYLS6TQ+hGVy7bS46f5258ygPa4VapaSJjoUENo8mFl+iaI7g/MEF9bn96cI
 zmKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599433; x=1798204233;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+rKp4X8/QRwZx/DQ5PoTc3vGckbMyt+YcQHq8wqpm7g=;
 b=M/DY/aKA741QOP7WFhQJ7uzcEnlsXQjyfjOh2aW95/CBdXpn5+nPsZS/7/0Qjl6k8C
 NL8EtyoQg7H6V1fH/9AmFHlqx2e4GVPFpSLTwiuGyXGSINowMX91DlL3IV6GlgmYNib+
 0BHMXuiPqIgOWYVbXcfjXrZBhS0pY7o7NZuKd+va2gJv874rKMCFyF+WQVoKjztA4N2z
 V6/tBXmdu1kablS3hzZR9Upmf9d/JDKYNbw78oAmzJOnO8vD2gj/Qe+765xfDZUvTrDP
 6+DTGWMzZdA/fK7D1ovjVrsFuZRU1YZKzKAg79euQ4OQWbQP41I9dkhNQYWh6aHPTXcA
 pOMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGi2fmQbPm6eDq8nqrkEB3Cpia39vrpmZru1PT2nU/Rz0NC+VBq5H2QCJjJEjySfKQabg2hBhOadOPp@nongnu.org
X-Gm-Message-State: AB4q+uGIgr0OFxq6TkMjJkW7Cw0W25ACb6cRxdNobxr80iU9yzwKA1kT
 WBEojchibR8D1UcFnEi5Q/qZhL4NdtWgmIngp+4VondQytafKbHDy4zTtFO2DSHHiIMtJijqNeK
 r36fgUzQexr/0cvqkA2VIeLex2TTbiJp0ufWaZzizaOmuE+wzKBhiAPzA
X-Gm-Gg: AZFdTZfyBUXfzU6j4B9gWkTUIsmi30fGKZLv/OeI15uiWX/vmL7f3G/bbdJs6J1Qleg
 ryPiwUXdp0kkbrHUe0NRpf6WncM3qTIpqPXbYlG0+w+emGo1dnHthTCEK3CBNQbb3f/nRoV+KWh
 KmfjAoM/lu35RgqM2RMZYr3nqqIiJNkSORmNawDzfd2cq6iLFOa8v1p9351C7Jb/RkE/w10tYWp
 k9edUtEapUf8VxRhwbmbIwbd0k1nEltd5vhddip8ACKA6rCeYxndwb2Q7xalL4tl5mBe7NXpdHQ
 vUTJJZP0hkN6bV5cATw203EPDFweXAXdg0XG4rzwN8SZUdsnLB3lTexP2PUijIGuti9FTzRXORw
 YOmBJwL/X+CBDgtfNppGNqiOSdRThtVwiP8DZ/rUSaBkHdMoeVu6K
X-Received: by 2002:a05:600c:5395:b0:4bd:848b:553c with SMTP id
 5b1f17b1804b1-4bd9e0b42c7mr96705355e9.8.1797599432667; 
 Fri, 18 Dec 2026 05:10:32 -0800 (PST)
X-Received: by 2002:a05:600c:5395:b0:4bd:848b:553c with SMTP id
 5b1f17b1804b1-4bd9e0b42c7mr96703805e9.8.1797599431497; 
 Fri, 18 Dec 2026 05:10:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd31e9sm301292575e9.14.2026.12.18.05.10.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:10:30 -0800 (PST)
Date: Fri, 18 Dec 2026 08:10:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>
Cc: Alex Fishman <afishman@redhat.com>, qemu-devel@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: Re: [PATCH v3] virtio-pci: add a PCIe Device Serial Number (DSN)
Message-ID: <20261218075720-mutt-send-email-mst@kernel.org>
References: <20261215075941.8415-1-afishman@redhat.com>
 <ayUZoM6rT0lSKHn9@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayUZoM6rT0lSKHn9@redhat.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:31:44AM +0000, Daniel P. Berrangé wrote:
> On Tue, Dec 15, 2026 at 09:59:41AM +0200, Alex Fishman wrote:
> > Add the 64-bit pci-express-device-serial-number property to the shared
> > virtio-pci transport.
> > This lets a user supply a stable PCIe identity for endpoints such
> > as virtio-blk devices and virtio-scsi controllers.
> > 
> > When Windows processes the PCIe DSN capability, it can use the DSN
> > to construct a PnP instance ID that remains stable across PCI
> > topology changes.
> > 
> > Signed-off-by: Alex Fishman <afishman@redhat.com>
> > ---
> > Changes in v3
> > - Use 0 as the default unset value and remove UI64_NULL.
> > - Update the documentation as the result.
> > 
> > Changes in v2
> > - Rename the property to pci-express-device-serial-number.
> 
> Per the previous patch IMHO this is way too verbose - we don't
> need properties to be an entire sentence. It should be more like
> 'pcie-dev-serial'

I mean if we want to be short, "dev" means nothing - it is a device
property of course it is "device". So we if we want short,
we should do "pcie-serial".

There are 2 reasons I wanted a full one.
First is I wanted it like this is because this is the name in the
pci express spec.
Second is I wanted "number" there to make it clear it is an
integer, not a string. But see below.



> > - Use UI64_NULL as the default for an unset serial.
> > - Document the property and include a Q35 example.
> > 
> > First revision
> > https://lore.kernel.org/all/20261202104935.29518-1-afishman@redhat.com/
> > 
> >  docs/system/devices/virtio/index.rst      |  1 +
> >  docs/system/devices/virtio/virtio-pci.rst | 31 +++++++++++++++++++++++
> >  hw/virtio/virtio-pci.c                    |  8 ++++++
> >  include/hw/virtio/virtio-pci.h            |  2 ++
> >  4 files changed, 42 insertions(+)
> >  create mode 100644 docs/system/devices/virtio/virtio-pci.rst
> > 
> > diff --git a/docs/system/devices/virtio/index.rst b/docs/system/devices/virtio/index.rst
> > index c292101ade..dab2756fd1 100644
> > --- a/docs/system/devices/virtio/index.rst
> > +++ b/docs/system/devices/virtio/index.rst
> > @@ -25,5 +25,6 @@ can also be off-loaded to an external process via :ref:`vhost user
> >     virtio-snd.rst
> >     vhost-user.rst
> >     vhost-user-contrib.rst
> > +   virtio-pci.rst
> >  
> >  .. _VirtIO specification: https://docs.oasis-open.org/virtio/virtio/v1.3/virtio-v1.3.html
> > diff --git a/docs/system/devices/virtio/virtio-pci.rst b/docs/system/devices/virtio/virtio-pci.rst
> > new file mode 100644
> > index 0000000000..55e42c0123
> > --- /dev/null
> > +++ b/docs/system/devices/virtio/virtio-pci.rst
> > @@ -0,0 +1,31 @@
> > +..
> > +   SPDX-License-Identifier: GPL-2.0-or-later
> > +
> > +.. _virtio_pci:
> > +
> > +VirtIO PCI
> > +==========
> > +
> > +This document explains the setup and usage of the additional pci
> > +properties for virtio devices.
> > +
> > +PCI Express Device Serial Number
> > +--------------------------------
> > +
> > +The ``pci-express-device-serial-number`` property sets the 64-bit
> > +Device Serial Number reported by a virtio-pci endpoint attached
> > +behind a PCI Express port. Assign a unique value to each endpoint
> > +and keep it when moving the endpoint to a different PCI address.
> > +
> > +The capability is omitted when the property is unset or set to ``0``.
> > +
> > +The following example assigns a serial number to a virtio-scsi
> > +controller behind a PCI Express root port on Q35.
> > +
> > +.. code-block:: shell
> > +
> > +   serial_opt=pci-express-device-serial-number=0x52540012020100a1
> > +
> > +   qemu-system-x86_64 -machine q35 \
> > +       -device pcie-root-port,id=rp0,bus=pcie.0,chassis=1 \
> > +       -device virtio-scsi-pci-non-transitional,bus=rp0,"$serial_opt"
> > diff --git a/hw/virtio/virtio-pci.c b/hw/virtio/virtio-pci.c
> > index 9ff8b63d09..da97a79291 100644
> > --- a/hw/virtio/virtio-pci.c
> > +++ b/hw/virtio/virtio-pci.c
> > @@ -2306,6 +2306,12 @@ static void virtio_pci_realize(PCIDevice *pci_dev, Error **errp)
> >              proxy->last_pcie_cap_offset += PCI_EXT_CAP_ATS_SIZEOF;
> >          }
> >  
> > +        if (proxy->pcie_dev_serial) {
> > +            pcie_dev_ser_num_init(pci_dev, proxy->last_pcie_cap_offset,
> > +                                  proxy->pcie_dev_serial);
> > +            proxy->last_pcie_cap_offset += PCI_EXT_CAP_DSN_SIZEOF;
> > +        }
> > +
> >          /* Set Function Level Reset capability bit */
> >          pcie_cap_flr_init(pci_dev);
> >      } else {
> > @@ -2415,6 +2421,8 @@ static const Property virtio_pci_properties[] = {
> >                      VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET_BIT, false),
> >      DEFINE_PROP_BIT("aer", VirtIOPCIProxy, flags,
> >                      VIRTIO_PCI_FLAG_AER_BIT, false),
> > +    DEFINE_PROP_UINT64("pci-express-device-serial-number", VirtIOPCIProxy,
> > +                       pcie_dev_serial, 0),
> >  };
> >  

I feel we need to find a way to force these to the hex format.

Because right now I can write:

1122334455667788

and this unexpectedly does not seem to give me

11-22-33-44-55-66-77-88

but instead

00-03-FC-C1-DA-8C-9C-4C


and I fully expect users to get bitten by it.


Ideally the parser would also ignore dashes and columns, for
readability.



> >  static void virtio_pci_dc_realize(DeviceState *qdev, Error **errp)
> > diff --git a/include/hw/virtio/virtio-pci.h b/include/hw/virtio/virtio-pci.h
> > index b2738ceafa..f760c7b36e 100644
> > --- a/include/hw/virtio/virtio-pci.h
> > +++ b/include/hw/virtio/virtio-pci.h
> > @@ -147,6 +147,8 @@ struct VirtIOPCIProxy {
> >      VirtIOIRQFD *vector_irqfd;
> >      int nvqs_with_notifiers;
> >      VirtioBusState bus;
> > +
> > +    uint64_t pcie_dev_serial;
> >  };
> >  
> >  static inline bool virtio_pci_modern(VirtIOPCIProxy *proxy)
> > 
> > base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
> > -- 
> > 2.47.3
> > 
> > 
> > 
> 
> With regards,
> Daniel
> -- 
> |: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
> |: https://libvirt.org          ~~          https://entangle-photo.org :|
> |: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|

