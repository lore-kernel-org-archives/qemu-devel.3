Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0F1606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A8QqU7nm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=REdqw8va
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjT5-0004hW-RA; Wed, 02 Dec 2026 07:29:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xYjT4-0004hK-24
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:29:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xYjT2-0001l4-Ei
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 07:29:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796214587;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/3xswmCDgKVJ9oGgvfLO/WgNLIQ+pdMDZL+aEIku6kI=;
 b=A8QqU7nmQMpup7/N2ERaJFpp2ecG+r4XEdpik7ZDpCA02eK2dDOr+ZwDllsTGuBA3QuiEf
 SYaffqJk/Nx/D58ST3rQ36MDDaWZUbFMNTkYSF5Ktwg+ukMmKCmJmCmnitUSKc2tqWKNgF
 GHsI4NwdGHVayesn43+7GeVfiDPddXE=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-13-i8qo4F63Me-HKdPGX3wREg-1; Wed, 2 Dec 2026 12:29:45 +0000
X-MC-Unique: i8qo4F63Me-HKdPGX3wREg-1
X-Mimecast-MFC-AGG-ID: i8qo4F63Me-HKdPGX3wREg_1796214584
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-48e1d839ddaso7521806f8f.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 04:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796214584; x=1796819384; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/3xswmCDgKVJ9oGgvfLO/WgNLIQ+pdMDZL+aEIku6kI=;
 b=REdqw8va8HTtpyCL6KXlP7M+Qm0k3aTo4Ych2kmJzle25hwM/npnlTKX7Nas03aJ/C
 cvLq+LwgzV2NTu5avkiFhr77RlMsxdsFB2OWvcgMR+XupPeB871gYR4QEPm2NYrY/siL
 JgYfIEI7a2kbTNoQbUmVH5g+NdarTqGudxEm0ZVlUQcM4yZcMER5K4ftqPlrPbCNKt5+
 K6Mw38h2jTg5n3QN4QPD3F2Nbrzg55iHJjjQBuZ0GmgJYpmA2ZdNMEQ/Mpq7uM0Mm63x
 UAgEKXiuAGOkjV+0lbI6Kgbs4BXH4KajY3C93H3RNAk7CkurKGT+eIQBasTFM+O49fJz
 0PiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796214584; x=1796819384;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/3xswmCDgKVJ9oGgvfLO/WgNLIQ+pdMDZL+aEIku6kI=;
 b=NIkHyQA7Y/W79uKG9MuMcqg0uvf3HZSzNJqY3M0i+GeksTIXh4/i+2IbZGxYYN/EUQ
 QXvMEbXvBz46/g/4t0vfvSBdkY+m/U4bcgzKWfd3rJSsthZyury6KCrjiK+WgWH2qijV
 MDyDt75/unwAnoPH4z8j6lSOnucmbli8KyHgF/day///yzhptbkOaxzF0aZD7h1zm56R
 Xciii8oj3gzMSmKFk7qLkUds8X2by0q4/gl5IJXuUTHh/dYKQ/hbDZloY42xAMZULeNs
 OcDeR7gWEubBQiwxb73Vv2NNFTWNBlNR8uewio6tm5tmgtXIxaatAHyk/rMJslfs4zNv
 hbvg==
X-Gm-Message-State: APuU4Z9v2bEw5QQrbP5at3246x77N2hAm3jx+ahr4Rl1O2XuFCtUdnif
 dVEhFCeSsMDb1OwfxODtYqCYJT0Tj0511DBByb+evCMaF4zHPeQF7p9BtdxEP+4zCfRg5WEEFLp
 mFhNyC3ZLEnTrzDq71B+ATr8q++VNH1PUZLpwUD8K17AVFGwkM1v7s579YO7EaFpJ
X-Gm-Gg: AZFdTZecgbZwDKbNakEw1NoC+Vpc2YTJXVPqUou48egU5peJace+fhmdt9CpsF1FMRc
 /jd30NvFATS7VK/aLGO4Rk3V5RGALQzbEZgOMYzVv2+kyGMUGKgXTTglwPMTniwP7hj6PcjeN6Z
 FIIXPgrJOwqNTaavrF6aoQjhhwFvRS36MAMHpcQ4RKLBX9Qor83PBkkbvKcNW85UJ2UT5vOYb5J
 q/bQQr4QXRvizcL9GeDdN7I/NQdCbDuooICZ2oLInsZO677RkITNnR7PDQGWABg+ofH6S4KXCMR
 8wNwrhJNQDdxLVkGyZXKbSUrJY/2oqLC6LjrKKMdDPm/Znpv7fNdfddowz99rdVD5uUR6ws9IPJ
 jdTxvnwlD1OYQD5sWbbnzdQM1fs25ZgGSqnW5fYsW1g==
X-Received: by 2002:a05:6000:2003:b0:4c7:d3ec:39a2 with SMTP id
 ffacd0b85a97d-4c7d3ec3d4dmr15144483f8f.7.1796214584305; 
 Wed, 02 Dec 2026 04:29:44 -0800 (PST)
X-Received: by 2002:a05:6000:2003:b0:4c7:d3ec:39a2 with SMTP id
 ffacd0b85a97d-4c7d3ec3d4dmr15144423f8f.7.1796214583584; 
 Wed, 02 Dec 2026 04:29:43 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab9cf005f2sm64661661f8f.45.2026.12.02.04.29.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:29:42 -0800 (PST)
Date: Wed, 2 Dec 2026 07:29:40 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alex Fishman <afishman@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH] virtio-pci: add a PCIe Device Serial Number (DSN)
Message-ID: <20261202072712-mutt-send-email-mst@kernel.org>
References: <20261202104935.29518-1-afishman@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202104935.29518-1-afishman@redhat.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:49:35PM +0200, Alex Fishman wrote:
> Add a 64-bit x-pcie-dsn property to the shared virtio-pci transport.
> This lets a user supply a stable PCIe identity for endpoints such
> as virtio-blk devices and virtio-scsi controllers.
> 
> When Windows processes the PCIe DSN capability, it can use the DSN
> to construct a PnP instance ID that remains stable across PCI
> topology changes.
> 
> Signed-off-by: Alex Fishman <afishman@redhat.com>
> ---
>  hw/virtio/virtio-pci.c         | 7 +++++++
>  include/hw/virtio/virtio-pci.h | 1 +
>  2 files changed, 8 insertions(+)
> 
> diff --git a/hw/virtio/virtio-pci.c b/hw/virtio/virtio-pci.c
> index 9ff8b63..f2f6cb6 100644
> --- a/hw/virtio/virtio-pci.c
> +++ b/hw/virtio/virtio-pci.c
> @@ -2306,6 +2306,12 @@ static void virtio_pci_realize(PCIDevice *pci_dev, Error **errp)
>              proxy->last_pcie_cap_offset += PCI_EXT_CAP_ATS_SIZEOF;
>          }
>  
> +        if (proxy->dsn) {
> +            pcie_dev_ser_num_init(pci_dev, proxy->last_pcie_cap_offset,
> +                                  proxy->dsn);
> +            proxy->last_pcie_cap_offset += PCI_EXT_CAP_DSN_SIZEOF;
> +        }
> +
>          /* Set Function Level Reset capability bit */
>          pcie_cap_flr_init(pci_dev);
>      } else {
> @@ -2415,6 +2421,7 @@ static const Property virtio_pci_properties[] = {
>                      VIRTIO_PCI_FLAG_PM_NO_SOFT_RESET_BIT, false),
>      DEFINE_PROP_BIT("aer", VirtIOPCIProxy, flags,
>                      VIRTIO_PCI_FLAG_AER_BIT, false),
> +    DEFINE_PROP_UINT64("x-pcie-dsn", VirtIOPCIProxy, dsn, 0),
>  };

this dsn is "pcie" as opposed to what? is there another dsn
we are disambiguiating against?


>  static void virtio_pci_dc_realize(DeviceState *qdev, Error **errp)
> diff --git a/include/hw/virtio/virtio-pci.h b/include/hw/virtio/virtio-pci.h
> index b2738ce..d4f3ba7 100644
> --- a/include/hw/virtio/virtio-pci.h
> +++ b/include/hw/virtio/virtio-pci.h
> @@ -141,6 +141,7 @@ struct VirtIOPCIProxy {
>      uint32_t nvectors;
>      uint32_t dfselect;
>      uint32_t gfselect;
> +    uint64_t dsn;
>      uint32_t guest_features[VIRTIO_FEATURES_NU32S];
>      VirtIOPCIQueue vqs[VIRTIO_QUEUE_MAX];
>  
> -- 
> 2.54.0 (Apple Git-157)

