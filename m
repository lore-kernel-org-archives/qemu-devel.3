Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB53C606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JEVcnKHl;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aQ2pmv0n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbxoa-00059j-Jy; Fri, 11 Dec 2026 05:25:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xbxoY-000579-1E
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:25:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xbxoW-0003ae-EK
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:25:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796984718;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HNdOAcoCmZxMBKei74XLPyLHNggMQaAHsE+9EgVZIEo=;
 b=JEVcnKHlQCRxm6lrHOxH4cTmeOKRpnHQ/fPYObIbNlfMTEpGFL+0Zf89Epm99+we7IcPCO
 ckYcU3R6sJNbxHQ90lRRt9ybn+7u+DUf9JMba4uK1ItqCgM9Kb59jHJozuzmKwTrHiial/
 RiA39fSq4vo6hyuTJmFgbjIb8swlc0U=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-134-Veh6LZG7MLaoksUIQNN2aQ-1; Fri, 11 Dec 2026 10:25:16 +0000
X-MC-Unique: Veh6LZG7MLaoksUIQNN2aQ-1
X-Mimecast-MFC-AGG-ID: Veh6LZG7MLaoksUIQNN2aQ_1796984715
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b49dd1e77cso772041a91.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 02:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796984715; x=1797589515; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HNdOAcoCmZxMBKei74XLPyLHNggMQaAHsE+9EgVZIEo=;
 b=aQ2pmv0nnfdbyOATtIfjJVrYCoCGCGabgJFzUv5SZObz6c7JvnJNM65X1UawetxYnM
 6m0Kh5ePK9CS49zIhcsIMTH/3hmMLscgki/s4ckb+RW79RY4Sl/O3jdsMP0dwkQEBJNm
 A1rNvkY9lMoL0cso++2ccJA7Dta7Yv1Nfx+Pq7lsxVJU4spnQDhmGib2UCr3WdtO1WiL
 buRHu1wmvZPovaDEiS0tFyq2Lb4yWBkSWJwQjAPQeE7UuBwKjf46dXuN2ieDuYBgKGKN
 Fhb6xo3IhAHvWMuIZUPmqk3MsUfVMmoFflffeYHe5R0b2MYMu2sVTIOSwXfo++ucwcjK
 0jfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796984715; x=1797589515;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HNdOAcoCmZxMBKei74XLPyLHNggMQaAHsE+9EgVZIEo=;
 b=kHHDBHeOpt4lIlz1MTA9uIHua+ECJ0J42ysoF5rZFv+uip7YVuhXhtbHv7gC/cp9Cb
 Dkr74ny3LFkEkGH/upJkSIZw2OmOqrvV8G6M22UfTcnsG+FpBKm1a70Bcf661jPpGA9m
 zacL4zGe/QPTK2GObfNH0HOzClH+k19o2SwpxLcr+ZO1pHaEsqOck2wRivug75dfMiF/
 WFm70HXlYq6iT8zrzA6QF7UUjeZCzGexkoXTHPzWQ8L5rFVGUjTYU4K9Un2o/0d93M07
 hAr1wue0sS2Yi/ofi1oS3fGPjU2/IDSOGeK7fGJcr2YAwtKi5YhzDZD09WkHiaIz67+C
 PkpQ==
X-Gm-Message-State: AB4q+uGTStsmR+EoTRMiN9DOGtU5mkK/oKG077j97vPfNkI/kktLorMM
 x+BMWY+9KDECKV1zCXImEamIPGM3uxRWC+Fepi/2OwDDh0SpiAT+sVgCXBVOQddlocbUeul+FhN
 q+skfw2diL7Z5Rk44PPQFLD3jqTKpPzl5uc5I2wdscuqRw1L6e7jlxQnJ
X-Gm-Gg: AZFdTZc46fUrZSz0eIiRTV4+tIKUArMorgHRhrv/kUESdRVdYpHmGXHTyM4Wf7qoE+6
 N5imIlIeSZDQHajWcUIbgxt0ANJubAncUm70ctAPhGZq/PiL/ml4qvaGEzK4JdI9t+xPazstup6
 qBrZtb/+LKnPUvncNSpNqA/TaHw3/V5cvr3K6b+cctBsKIjGLtz4xjv43J7jdApAnRDUd45ODh0
 M3WaNeGWhoxscvOHYjbPLAD10GLXHu9dyep8laHcVrxBJK9f4cy3PiKZBR/6zmVF/3SLqJUm+ce
 BZ7oqw2Ol0sn9+IOZFtWy+dDJlyfaWRzxekWDFMEra5dlat1VV+k8M0YkUuqnA8hctYSKEokAd8
 JaTi+j1fegZqwNIwNSxJRFLqYC2NSslxohqAC593Hv0jCwRzfczV/M6bgdQ360Pckonc+n0ve7m
 D36aY/srjKfM+A3Y17Lfmrn9cKSw==
X-Received: by 2002:a17:90a:1009:b0:3b4:a7b8:7d97 with SMTP id
 98e67ed59e1d1-3b8ba1c7290mr1280924a91.9.1796984715164; 
 Fri, 11 Dec 2026 02:25:15 -0800 (PST)
X-Received: by 2002:a17:90a:1009:b0:3b4:a7b8:7d97 with SMTP id
 98e67ed59e1d1-3b8ba1c7290mr1280915a91.9.1796984714621; 
 Fri, 11 Dec 2026 02:25:14 -0800 (PST)
Received: from smtpclient.apple ([106.219.133.34])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4897a2sm2861479a91.7.2026.12.11.02.25.12
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Fri, 11 Dec 2026 02:25:14 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH] hw/i386/acpi-build: Replace DPRINTF with trace events
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <20261211050625.73376-1-daviolimen2007@gmail.com>
Date: Fri, 11 Dec 2026 15:54:59 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>, "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <2AAC46B7-A389-4445-9EB8-B6351B88B71D@redhat.com>
References: <20261211050625.73376-1-daviolimen2007@gmail.com>
To: =?utf-8?Q?Davi_de_Oliveira_Mendon=C3=A7a?= <daviolimen2007@gmail.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
Received-SPF: pass client-ip=170.10.133.124; envelope-from=anisinha@redhat.com;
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



> On 11 Dec 2026, at 10:36=E2=80=AFAM, Davi de Oliveira Mendon=C3=A7a =
<daviolimen2007@gmail.com> wrote:
>=20
> Clean the codebase by removing the outdated ACPI_BUILD_DPRINTF macro
> from the acpi-build.c file and replacing it with modern QEMU trace
> events. This avoids having to recompile to see debug info and
> standardizes the codebase even more, instead of relying on macros
> defined independently in each file.
>=20
> Signed-off-by: Davi de Oliveira Mendon=C3=A7a =
<daviolimen2007@gmail.com>

Reviewed-by: Ani Sinha <anisinha@redhat.com>

> ---
> hw/i386/acpi-build.c | 18 ++++++------------
> hw/i386/trace-events |  6 ++++++
> 2 files changed, 12 insertions(+), 12 deletions(-)
>=20
> diff --git a/hw/i386/acpi-build.c b/hw/i386/acpi-build.c
> index 9855154349..8a7835bce9 100644
> --- a/hw/i386/acpi-build.c
> +++ b/hw/i386/acpi-build.c
> @@ -57,6 +57,8 @@
> #include "system/reset.h"
> #include "hw/hyperv/vmbus-bridge.h"
>=20
> +#include "trace.h"
> +
> /* Supported chipsets: */
> #include "hw/southbridge/ich9.h"
> #include "hw/acpi/pcihp.h"
> @@ -92,14 +94,6 @@
>=20
> #define ACPI_BUILD_TABLE_SIZE             0x20000
>=20
> -/* #define DEBUG_ACPI_BUILD */
> -#ifdef DEBUG_ACPI_BUILD
> -#define ACPI_BUILD_DPRINTF(fmt, ...)        \
> -    do {printf("ACPI_BUILD: " fmt, ## __VA_ARGS__); } while (0)
> -#else
> -#define ACPI_BUILD_DPRINTF(fmt, ...)
> -#endif
> -
> typedef struct AcpiPmInfo {
>     bool s3_disabled;
>     bool s4_disabled;
> @@ -2081,7 +2075,7 @@ void acpi_build(AcpiBuildTables *tables, =
MachineState *machine)
>=20
>     table_offsets =3D g_array_new(false, true /* clear */,
>                                         sizeof(uint32_t));
> -    ACPI_BUILD_DPRINTF("init ACPI tables\n");
> +    trace_acpi_build_init();
>=20
>     bios_linker_loader_alloc(tables->linker,
>                              ACPI_BUILD_TABLE_FILE, tables_blob,
> @@ -2316,17 +2310,17 @@ void acpi_setup(void)
> #endif
>=20
>     if (!x86ms->fw_cfg) {
> -        ACPI_BUILD_DPRINTF("No fw cfg. Bailing out.\n");
> +        trace_acpi_build_no_fw_cfg();
>         return;
>     }
>=20
>     if (!pcms->acpi_build_enabled) {
> -        ACPI_BUILD_DPRINTF("ACPI build disabled. Bailing out.\n");
> +        trace_acpi_build_disabled_build();
>         return;
>     }
>=20
>     if (!x86_machine_is_acpi_enabled(X86_MACHINE(pcms))) {
> -        ACPI_BUILD_DPRINTF("ACPI disabled. Bailing out.\n");
> +        trace_acpi_build_disabled_acpi();
>         return;
>     }
>=20
> diff --git a/hw/i386/trace-events b/hw/i386/trace-events
> index 3337a7e19c..a2ddb981a8 100644
> --- a/hw/i386/trace-events
> +++ b/hw/i386/trace-events
> @@ -142,3 +142,9 @@ vmmouse_request_relative(void) ""
> vmmouse_request_absolute(void) ""
> vmmouse_disable(void) ""
> vmmouse_data(uint32_t size) "data: size=3D%" PRIu32
> +
> +# acpi-build.c
> +acpi_build_init(void) "init ACPI tables"
> +acpi_build_no_fw_cfg(void) "bailing out"
> +acpi_build_disabled_build(void) "bailing out"
> +acpi_build_disabled_acpi(void) "bailing out"
> --=20
> 2.56.0
>=20
>=20


