Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32E1606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MljWS9PI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IFVi30Ah
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbyR9-00071T-37; Fri, 11 Dec 2026 06:05:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xbyR3-0006wa-0h
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:05:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xbyR1-000252-90
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:05:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796987107;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6xC2Q3WnmOGfGZF66lgn4A1t3OAXG3aopZsWRXXRKjI=;
 b=MljWS9PIVU4aJ6Gn8A+nkwy0m5TylmWoTk0yDg0wIchDyNLkTsD6KqOMcFHpjTNJybfew1
 E1GTUVHSRcyd3Oltb9QgqRKohEh5RCauKkC+Maq8012IyOfTsiEH11sDiVWIXTJdiCa7ek
 1+8etSIJ3FuN84ubxBH0cqTrZhV5iXo=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-694-POA3br5tPYSHFZVydg28ww-1; Fri, 11 Dec 2026 11:04:57 +0000
X-MC-Unique: POA3br5tPYSHFZVydg28ww-1
X-Mimecast-MFC-AGG-ID: POA3br5tPYSHFZVydg28ww_1796987095
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4e37b35f721so404840f8f.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 03:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796987095; x=1797591895; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6xC2Q3WnmOGfGZF66lgn4A1t3OAXG3aopZsWRXXRKjI=;
 b=IFVi30AhFbjvVZyyd64cN0PyBtHjF/r64Jv8s4dni2nA+FTbl9J47pb7LgHe/Us+E+
 J7bbdlvpzjKKh0BJf5A3D8R0yqHIV9Gqrv1cjVihqkS+sWwejd4JEDPHrYeexUpL/9aV
 rtCEshT5qzj/vxZQTV3MXqEk7PsCEQeNEgnQouBtrXso3e0FOztq/nDwMU1T+302ycU5
 JdezpSEzHBvOvRPjRfctZJ/VTburnjuHoNQoviHtOgAVMJLZ0XgTEB0wgJJ8sAQ4GA0D
 XBQkYZ4AWK5swE9EB8gGrEq/RRDp8wugt3LE45fHIKEU+jYd8L46QejnLBRdbOI8H724
 mwpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796987095; x=1797591895;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6xC2Q3WnmOGfGZF66lgn4A1t3OAXG3aopZsWRXXRKjI=;
 b=stcceRv8d553fFUXKtDZ9cTBb7ixK1wfSWclIDy+g5SlS+QXgTeH8hzZ3/BBJ+tLTA
 pE0jaSVgcowmM3C3rtoYUVKhfHfU9Sm/sRxLQgMTA4V3EJmFeOWKN9k+gqFNucCxQLrR
 q9sLxEA97rh/89RLrMwXlI/XgHhx7K3SCP/XxvkkMqPSrkN04AYsiXMkJWBFlLR1Rlvm
 LIwuZg9d602y9J/FOFM3DNvXOqG/7PqRO3Qrz9bW1rxGH7JfqJ+qLCKDl53N3bDwGOpx
 u1Hd1xsp5ba2mUfmuPxcOl1sNirsLXWi6LeGzyK9pqH8VVcJVseimwXDtFHg90pRlGHt
 AMTg==
X-Gm-Message-State: APuU4Z9fa6wXAEYhuXJzjXVqoou2lezB/sVhy/qwD9v8aqa3ej6ayAhf
 NdnsoG4gj4ac0r5Ll6cd9SlWpPB61yc2UUn6VEZawCty3IW57h6XeV32ZZLBIpsKRSJPd0vBOm8
 10kgcUA93Rmi8iC496DUrR/TPHj/sr4xj9o8+fWSmnxjikMb2X7yjMzMeIWiQaqTO
X-Gm-Gg: AZFdTZdA9F/jmbD0XHuq6Z7HS8XpIxbhSy8zPiTRLGgtxvVtrQQoaqeCUw4tmyRKV2L
 7wGS/PiZkkk4ckF71miQZBmgYlgpDCK5z32JaKrOOTtfzFWw0+3MMkvsqRjCRemycVA3q54WPdS
 cjRDvMPQggN65lWCjjUcknVLDnJwdrlvxtO2qBM8immXitXhlVExujklPICh2hXKSTSdXttWgmn
 9No6zmp0J7pBLWENsZdIGVAVMIMz0Eldwsc0oun78Nxf4xqTdFxqifKfQo6bYq7ON1OIKbV9WEJ
 a5CMbZoZmZKaFb5o0g3eTUogXaT2UDmJDhI5NmiL4/vT7fnGmKM1L3vjf8vcZiYYCBGu2nczMBg
 nQXBYOxX8zsy9hHf8MZvCO59+++ROT564aT8zhMSqR/lF
X-Received: by 2002:a05:600c:83cf:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bc27a0b6ecmr48343675e9.17.1796987095107; 
 Fri, 11 Dec 2026 03:04:55 -0800 (PST)
X-Received: by 2002:a05:600c:83cf:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bc27a0b6ecmr48342775e9.17.1796987094469; 
 Fri, 11 Dec 2026 03:04:54 -0800 (PST)
Received: from redhat.com ([2a06:c701:73fa:9a00:793e:eac1:d749:dcc7])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469bf6sm40159325e9.3.2026.12.11.03.04.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 03:04:53 -0800 (PST)
Date: Fri, 11 Dec 2026 06:04:51 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alex Fishman <afishman@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH] virtio-pci: add a PCIe Device Serial Number (DSN)
Message-ID: <20261211055803-mutt-send-email-mst@kernel.org>
References: <20261202104935.29518-1-afishman@redhat.com>
 <20261202073654-mutt-send-email-mst@kernel.org>
 <CAGqnWRYU47hU=6DskcFrPzBNhg+U4NCBNMndrrwx_=V54RadLQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGqnWRYU47hU=6DskcFrPzBNhg+U4NCBNMndrrwx_=V54RadLQ@mail.gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 04:54:37PM +0200, Alex Fishman wrote:
> I don't understand your comment.

About UI64_NULL? It's a special value you can use as a default value
in place of 0, for readability.

> Also what would you call it instead of 
> "x-pcie-dsn"? ""pcie-dsn", "dsn" ?

I would say "pci-express-device-serial-number". Let's eschew
abbreviation.

The acronym "dsn" does not seem to appear anywhere in
the spec.


> 
> On Wed, Dec 2, 2026 at 2:38 PM Michael S. Tsirkin <mst@redhat.com> wrote:
> 
>     On Wed, Dec 02, 2026 at 12:49:35PM +0200, Alex Fishman wrote:
>     > Add a 64-bit x-pcie-dsn property to the shared virtio-pci transport.
>     > This lets a user supply a stable PCIe identity for endpoints such
>     > as virtio-blk devices and virtio-scsi controllers.
>     >
>     > When Windows processes the PCIe DSN capability, it can use the DSN
>     > to construct a PnP instance ID that remains stable across PCI
>     > topology changes.
>     >
>     > Signed-off-by: Alex Fishman <afishman@redhat.com>
>     > ---
>     >  hw/virtio/virtio-pci.c         | 7 +++++++
>     >  include/hw/virtio/virtio-pci.h | 1 +
>     >  2 files changed, 8 insertions(+)
>     >
>     > diff --git a/hw/virtio/virtio-pci.c b/hw/virtio/virtio-pci.c
>     > index 9ff8b63..f2f6cb6 100644
>     > --- a/hw/virtio/virtio-pci.c
>     > +++ b/hw/virtio/virtio-pci.c
>     > @@ -2306,6 +2306,12 @@ static void virtio_pci_realize(PCIDevice *pci_dev,
>     Error **errp)
>     >              proxy->last_pcie_cap_offset += PCI_EXT_CAP_ATS_SIZEOF;
>     >          }
>     > 
>     > +        if (proxy->dsn) {
>     > +            pcie_dev_ser_num_init(pci_dev, proxy->last_pcie_cap_offset,
>     > +                                  proxy->dsn);
>     > +            proxy->last_pcie_cap_offset += PCI_EXT_CAP_DSN_SIZEOF;
>     > +        }
>     > +
>     >          /* Set Function Level Reset capability bit */
>     >          pcie_cap_flr_init(pci_dev);
>     >      } else {
>     > @@ -2415,6 +2421,7 @@ static const Property virtio_pci_properties[] = {
>     >                      VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET_BIT, false),
>     >      DEFINE_PROP_BIT("aer", VirtIOPCIProxy, flags,
>     >                      VIRTIO_PCI_FLAG_AER_BIT, false),
>     > +    DEFINE_PROP_UINT64("x-pcie-dsn", VirtIOPCIProxy, dsn, 0),
> 
>     maybe "dns"?
>     And maybe, UI64_NULL?
> 
> 
>     >  };
>     > 
>     >  static void virtio_pci_dc_realize(DeviceState *qdev, Error **errp)
>     > diff --git a/include/hw/virtio/virtio-pci.h b/include/hw/virtio/
>     virtio-pci.h
>     > index b2738ce..d4f3ba7 100644
>     > --- a/include/hw/virtio/virtio-pci.h
>     > +++ b/include/hw/virtio/virtio-pci.h
>     > @@ -141,6 +141,7 @@ struct VirtIOPCIProxy {
>     >      uint32_t nvectors;
>     >      uint32_t dfselect;
>     >      uint32_t gfselect;
>     > +    uint64_t dsn;
> 
>     why here, in the middle of the virtio transport implementation?
> 
> 
>     >      uint32_t guest_features[VIRTIO_FEATURES_NU32S];
>     >      VirtIOPCIQueue vqs[VIRTIO_QUEUE_MAX];
>     > 
>     > --
>     > 2.54.0 (Apple Git-157)
> 
> 

