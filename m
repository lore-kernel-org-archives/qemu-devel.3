Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5CB606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 01:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=N+GObqP9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0h6-0007XW-9j; Wed, 16 Dec 2026 20:54:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xe0gz-0007UY-7c; Wed, 16 Dec 2026 20:54:02 -0500
Received: from zero.eik.bme.hu ([2001:738:2001:2001::2001])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xe0gv-0001wW-PI; Wed, 16 Dec 2026 20:54:00 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id C89BE60C0C9;
 Thu, 17 Dec 2026 02:53:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1797472430;
 bh=Vwy8zfMNbTFsV7R9HoLhWgJwwGS5BPnZv8OixTsf2ak=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=N+GObqP9Wi99t1WLF7FmSrDXr3Wt9OS1AVs7qWZaE4WOmzhZVPHRTddE/Tcj3RyVJ
 sZxxi7BIlQDPNPyYSACcNnjZbvqaC6JfUpDanBLSFnQYhsZg2WinVQu8mN6/rerzbn
 zg8NbNeES5FEBZIwEpk2/RBB3YcDLUyypJ83JsYu9bx6xTSARHsLKu5QAowjkCr0al
 qQzoyEKPDN48TKuat4Lg+hm7bxlN/5c+Q5kERl77wNa+6wrtKNo8T3feP7Bbpj1A+3
 pNDQBqofaJhG5Vb1UaAzHX2lbHPJUXyMd1jw25WBdPg6fB9wZd3JR/3WcpIJTymD+n
 qZP152ct34TkA==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id IedFbLk9j9dl; Thu, 17 Dec 2026 02:53:48 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id BE5E260C0A9; Thu, 17 Dec 2026 02:53:48 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id BC7D7139924;
 Thu, 17 Dec 2026 02:53:48 +0100 (CET)
Date: Thu, 17 Dec 2026 02:53:48 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: =?ISO-8859-15?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-ppc@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH v2 4/5] hw/dma/i8257: Use own AddressSpace for DMA
In-Reply-To: <20261216153336.84683-5-philmd@oss.qualcomm.com>
Message-ID: <d8640602-cbb0-c51e-f950-eacf20545eb8@eik.bme.hu>
References: <20261216153336.84683-1-philmd@oss.qualcomm.com>
 <20261216153336.84683-5-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 BOUNDARY="3866299591-1026717355-1797472370=:11518"
Content-ID: <12d0730d-8929-67aa-c352-498accd6d06a@eik.bme.hu>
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

--3866299591-1026717355-1797472370=:11518
Content-Type: text/plain; CHARSET=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 8BIT
Content-ID: <8f988691-2425-1898-2bfd-43df45ad6557@eik.bme.hu>

On Wed, 16 Dec 2026, Philippe Mathieu-Daudé wrote:
> From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>
> physical_memory_read() and physical_memory_write() access the
> global address_space_memory. Use a private address space rooted
> at system memory instead, to later make that root configurable.
> No functional change.
>
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> [PMD: Rebased, reworded, use address_space_rw() in i8257_dma_rw()]
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
> include/hw/dma/i8257.h |  1 +
> hw/dma/i8257.c         | 18 ++++++++++++------
> 2 files changed, 13 insertions(+), 6 deletions(-)
>
> diff --git a/include/hw/dma/i8257.h b/include/hw/dma/i8257.h
> index 33b6286d5a4d..325aea3d0d90 100644
> --- a/include/hw/dma/i8257.h
> +++ b/include/hw/dma/i8257.h
> @@ -36,6 +36,7 @@ struct I8257State {
>     uint8_t flip_flop;
>     I8257Regs regs[4];
>     MemoryRegion channel_io;
> +    AddressSpace dma_as;
>     MemoryRegion cont_io;
>
>     QEMUBH *dma_bh;
> diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
> index 29e7e93c4e77..43a11fdd4f22 100644
> --- a/hw/dma/i8257.c
> +++ b/hw/dma/i8257.c
> @@ -28,7 +28,7 @@
> #include "migration/vmstate.h"
> #include "hw/dma/i8257.h"
> #include "exec/cpu-common.h"
> -#include "system/physmem.h"
> +#include "system/address-spaces.h"
> #include "qapi/error.h"
> #include "qemu/main-loop.h"
> #include "qemu/module.h"
> @@ -425,6 +425,7 @@ static hwaddr i8257_dma_addr(I8257State *d, I8257Regs *r, int pos)
> static void i8257_dma_rw(I8257State *d, I8257Regs *r,
>                          uint8_t *buf, int pos, int len, bool is_write)
> {
> +    const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
>     int unit = 1 << d->dshift;
>
>     while (len > 0) {
> @@ -435,11 +436,7 @@ static void i8257_dma_rw(I8257State *d, I8257Regs *r,
>             n = MIN(n, unit - (pos & (unit - 1)));
>         }
>
> -        if (is_write) {
> -            physical_memory_write(addr, buf, n);
> -        } else {
> -            physical_memory_read(addr, buf, n);
> -        }
> +        address_space_rw(&d->dma_as, addr, &attrs, buf, n, is_write);
>
>         buf += n;
>         pos += n;
> @@ -619,6 +616,14 @@ static void i8257_realize(DeviceState *dev, Error **errp)
>     }
>
>     d->dma_bh = qemu_bh_new(i8257_dma_run, d);
> +    address_space_init(&d->dma_as, get_system_memory(), "i8257");
> +}
> +
> +static void i8257_unrealize(DeviceState *dev)
> +{
> +    I8257State *d = I8257(dev);
> +
> +    address_space_destroy(&d->dma_as);

Is it OK to do this on system memory? If the device did not create the as 
does it need to destroy it or can it assume it's managed independently of 
it and it just gets a link but does not take over ownership by that? (Also 
if all callers just set this to system memory then what is the dma_as link 
for? Are there patches coming up which will set it to something else?)

Regards,
BALATON Zoltan

> }
>
> static const Property i8257_properties[] = {
> @@ -634,6 +639,7 @@ static void i8257_class_init(ObjectClass *klass, const void *data)
>     IsaDmaClass *idc = ISADMA_CLASS(klass);
>
>     dc->realize = i8257_realize;
> +    dc->unrealize = i8257_unrealize;
>     device_class_set_legacy_reset(dc, i8257_reset);
>     dc->vmsd = &vmstate_i8257;
>     device_class_set_props(dc, i8257_properties);
>
--3866299591-1026717355-1797472370=:11518--

