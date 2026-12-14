Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB02F606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=T5skk4Rx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd5iq-0004lJ-Qu; Mon, 14 Dec 2026 08:04:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xd5iW-0004ZX-H4; Mon, 14 Dec 2026 08:04:01 -0500
Received: from zero.eik.bme.hu ([2001:738:2001:2001::2001])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xd5iS-0001Eh-TI; Mon, 14 Dec 2026 08:03:47 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 945AC60C093;
 Mon, 14 Dec 2026 14:03:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1797253416;
 bh=pJz1ZjkiXrmBRDf0H2Tgs83UeezpLLs7DDFbtLxFLrU=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=T5skk4Rx+ddM/xrpfXVcaV/Rg9FTi/1yTj1uLKZvtEJDzmZNJaA/bRwnqDwRQpXv+
 q53wzgliiTuaml6CXNnqMgWIna1ogJa8XhUjWSUoFLoUWprVtQH3Tgvsw+dsO3QORi
 hF7bcCo/FFtovF0Lt1K96LeU4uL+yNqXG72h/kixb/EWEz9amsXnhZx4ZU4LYL34he
 ubkiMrgJpw03xNJcWqFJk6c8Q2qnx5VQTM2m7wypYwwLAZlcV5flHBn3hwkMU3KkKT
 1zGYZ2hbgDGXVLsn76wE0Xxk3PbvZ9GJRQM74xTilrKKoKnE5e2rgJ6x5oBRnL3owA
 Tf4iI6RxPmyeQ==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id mz_p8dfY1cMu; Mon, 14 Dec 2026 14:03:34 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 8C2ED60C092; Mon, 14 Dec 2026 14:03:34 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 8A069139BDE;
 Mon, 14 Dec 2026 14:03:34 +0100 (CET)
Date: Mon, 14 Dec 2026 14:03:34 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: =?ISO-8859-15?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
cc: qemu-devel@nongnu.org, Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 qemu-ppc@nongnu.org, qemu-stable@nongnu.org
Subject: Re: [PATCH] hw/pci-host/uninorth: Initialise AGP and internal PCI
 regions
In-Reply-To: <20261214092527.49746-1-philmd@oss.qualcomm.com>
Message-ID: <afc93b7c-634e-ad6b-1ff4-ece183bbc80e@eik.bme.hu>
References: <20261214092527.49746-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="3866299591-1628972610-1797253414=:48489"
Received-SPF: pass client-ip=2001:738:2001:2001::2001;
 envelope-from=balaton@eik.bme.hu; helo=zero.eik.bme.hu
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--3866299591-1628972610-1797253414=:48489
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT

On Mon, 14 Dec 2026, Philippe Mathieu-Daudé wrote:
> The AGP and internal host bridges pass their pci_mmio and pci_io
> regions to pci_register_root_bus() without initialising them, so
> mapping anything on either bus (PCI bridge, device BAR) crashes.
> Initialise them as the main host does.
>
>  $ qemu-system-ppc -M mac99 \
>    -nodefaults -display none -S -monitor none \
>    -device pci-bridge,chassis_nr=1,bus=pci.1
>  Segmentation fault: 11
>
>  (lldb) bt
>  * thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x0)
>    * frame #0: 0x1002e5564 qemu-system-ppc`memory_region_update_container_subregions(...) at memory.c:2511:5
>      frame #1: 0x1002e5508 qemu-system-ppc`memory_region_add_subregion_common(...) at memory.c:2529:5
>      frame #2: 0x1002e55e4 qemu-system-ppc`memory_region_add_subregion_overlap(...) at memory.c:2546:5
>      frame #3: 0x1002402a4 qemu-system-ppc`pci_bridge_init_alias(...) at pci_bridge.c:162:5
>      frame #4: 0x10023f794 qemu-system-ppc`pci_bridge_region_init(br=0x13e017200) at pci_bridge.c:195:5 [opt]
>      frame #5: 0x10023fd94 qemu-system-ppc`pci_bridge_initfn(dev=0x13e017200, typename=...) at pci_bridge.c:389:5
>      frame #6: 0x100248480 qemu-system-ppc`pci_bridge_dev_realize(dev=0x13e017200, errp=0x16fdfe248) at pci_bridge_dev.c:63:5
>  (lldb) fr sel 4
>  frame #4: 0x000000010023f794 qemu-system-ppc`pci_bridge_region_init(br=0x000000012a809400) at pci_bridge.c:195:5
>     192 	    PCIBridgeWindows *w = &br->windows;
>     193 	    uint16_t cmd = pci_get_word(pd->config + PCI_COMMAND);
>     194
>  -> 195 	    pci_bridge_init_alias(br, &w->alias_pref_mem,
>     196 	                          PCI_BASE_ADDRESS_MEM_PREFETCH,
>     197 	                          "pci_bridge_pref_mem",
>     198 	                          &br->address_space_mem,
>  (lldb) x/x parent->address_space_mem
>  0x14b019850: 0x00000000
>                 ^^^^^^^^
>
> Cc: qemu-stable@nongnu.org
> Fixes: 1ff861d289bf ("uninorth: enable internal PCI host bridge")
> Fixes: 32cde6154cd2 ("uninorth: move PCI host bridge bus initialisation into device realize")
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
> hw/pci-host/uninorth.c | 10 ++++++++++
> 1 file changed, 10 insertions(+)
>
> diff --git a/hw/pci-host/uninorth.c b/hw/pci-host/uninorth.c
> index 10972de694df..82a3e2ba047b 100644
> --- a/hw/pci-host/uninorth.c
> +++ b/hw/pci-host/uninorth.c
> @@ -235,6 +235,11 @@ static void pci_unin_agp_init(Object *obj)
>     memory_region_init_io(&h->data_mem, OBJECT(h), &pci_host_data_le_ops,
>                           obj, "unin-agp-conf-data", 0x1000);
>
> +    memory_region_init(&s->pci_mmio, OBJECT(s), "unin-agp-pci-mmio",
> +                       0x100000000ULL);
> +    memory_region_init_io(&s->pci_io, OBJECT(s), &unassigned_io_ops, obj,
> +                          "unin-agp-pci-io", 0x00800000);
> +
>     sysbus_init_mmio(sbd, &h->conf_mem);
>     sysbus_init_mmio(sbd, &h->data_mem);
>
> @@ -268,6 +273,11 @@ static void pci_unin_internal_init(Object *obj)
>     memory_region_init_io(&h->data_mem, OBJECT(h), &pci_host_data_le_ops,
>                           obj, "unin-pci-conf-data", 0x1000);
>
> +    memory_region_init(&s->pci_mmio, OBJECT(s), "unin-internal-pci-mmio",
> +                       0x100000000ULL);
> +    memory_region_init_io(&s->pci_io, OBJECT(s), &unassigned_io_ops, obj,
> +                          "unin-internal-pci-io", 0x00800000);
> +
>     sysbus_init_mmio(sbd, &h->conf_mem);
>     sysbus_init_mmio(sbd, &h->data_mem);

I'm not sure this would work because s->pci_mmio is already initialised in 
pci_unin_main_init and is used by the main PCI bus. Should the other buses 
reuse the same region, have aliases or use different regions? This device 
model is quite a mess, incomplete and confusing. I think a few people have 
already told LLMs to fix it, maybe we could look there for a better 
working implementation. I think Mark already knows about those efforts.

Regards,
BALATON Zoltan
--3866299591-1628972610-1797253414=:48489--

