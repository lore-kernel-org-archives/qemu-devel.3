Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EC8606A31D
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 20:55:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcU6n-000386-JJ; Sat, 12 Dec 2026 15:54:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mps@arvanta.net>)
 id 1xcU6l-00036k-En; Sat, 12 Dec 2026 15:54:19 -0500
Received: from 93-87-244-166.static.isp.telekom.rs ([93.87.244.166]
 helo=fx.arvanta.net) by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mps@arvanta.net>)
 id 1xcU6j-0004le-8u; Sat, 12 Dec 2026 15:54:19 -0500
Received: from air (m1pro.arvanta.net [10.5.1.11])
 by fx.arvanta.net (Postfix) with ESMTP id AD7E6412;
 Sat, 12 Dec 2026 21:54:11 +0100 (CET)
Date: Sat, 12 Dec 2026 21:54:11 +0100
From: Milan =?utf-8?Q?P=2E_Stani=C4=87?= <mps@arvanta.net>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Jeuk Kim <jeuk20.kim@samsung.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org, tgamblin@baylibre.com
Subject: Re: [PATCH v2 0/2] Implement some missing UFS Functionality
Message-ID: <20261212205411.GA20989@air>
References: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
Received-SPF: pass client-ip=93.87.244.166; envelope-from=mps@arvanta.net;
 helo=fx.arvanta.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, TVD_RCVD_IP=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-11 at 11:08, Anirudh Srinivasan wrote:
> This series contains 2 patches to implement missing functionality in the
> UFS implementation.
> 
> Patch 1 adds a qdev property to allow configuring num_lanes reported to
> the guest. Linux fails to probe the UFS controller if this value doesn't 
> match a corresponding value in the DT. Patch 2 adds a minimal
> implementation of M-PHY FSM states that are to do with entering
> hibernation. This is needed to surpress repeated error prints in Linux
> while the device is in use.
> 
> Both these patches are needed to get UFS working in Linux on the
> spacemit-k3 QEMU machine, which is under review [1]. UFS works in linux
> on this machine after adding the 2 patches in this series, plus this
> small fix to the machine to set num-lanes for the UFS controller to the
> correct alue.

Applied this series on top of qemu 11.2.0-rc3 and tested.
Works fine.

Tested-by: Milan P. Stanić <mps@arvanta.net

> 
> diff --git a/hw/ufs/spacemit_k3_ufs.c b/hw/ufs/spacemit_k3_ufs.c
> index 03a631e45f..addca022bb 100644
> --- a/hw/ufs/spacemit_k3_ufs.c
> +++ b/hw/ufs/spacemit_k3_ufs.c
> @@ -64,6 +64,7 @@ static void spacemit_k3_ufs_realize(DeviceState *dev, Error **errp)
>                         K3_UFS_VENDOR_BASE + K3_UFS_VENDOR_SIZE);
>      sysbus_init_mmio(sbd, &s->container);
>  
> +    qdev_prop_set_uint8(DEVICE(&s->ufs), "num-lanes", 2);
>      sysbus_realize(ufs_sbd, errp);
>      memory_region_add_subregion(&s->container, 0,
>                                  sysbus_mmio_get_region(ufs_sbd, 0));
> 
> [1] https://lore.kernel.org/qemu-riscv/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com/
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
> Changes in v2:
> - Add a check to reject num-lanes==0
> - Use STALL state instead of SLEEP in phy fsm
> - Link to v1: https://lore.kernel.org/qemu-devel/20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com
> 
> ---
> Anirudh Srinivasan (2):
>       hw/ufs: Make num rx/tx lanes reported to the guest configurable
>       hw/ufs: Add minimal model for M-PHY TX/RX FSM states
> 
>  docs/system/devices/ufs.rst | 11 ++++++++---
>  hw/ufs/ufs-pci.c            |  1 +
>  hw/ufs/ufs-sysbus.c         |  1 +
>  hw/ufs/ufs.c                | 28 +++++++++++++++++++++++-----
>  hw/ufs/ufs.h                |  2 ++
>  include/block/ufs.h         | 10 ++++++++++
>  6 files changed, 45 insertions(+), 8 deletions(-)
> ---
> base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
> change-id: 20261129-ufs_fixes-da2a51db8b93
> 
> Best regards,
> --  
> Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> 

