Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EA8606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=BhH/fB2G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xazey-0001Cr-Bm; Tue, 08 Dec 2026 13:11:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xazej-0001A9-G3; Tue, 08 Dec 2026 13:11:17 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xazee-0007mz-GE; Tue, 08 Dec 2026 13:11:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796753449; bh=4Jhw6hZhvb25FU4fjqQu3lFUgwAm3UhFXCdiprwJi6E=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=BhH/fB2GUl8XszukkBFhfZaTnCvm1zxDSnzMusITRIx8mkgIiT5vR7RJdu4l21YmE
 TtQfRz37bk9KMcBoAAyqGnrltFNPzmpH4Idyx1GplNqa5Q1U/nrGvGI+OQSQzqtZQK
 fxqYGACC467GFG7a19Z9Ywzco9Gta5eccZvsjjBQ=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 36D622158F;
 Tue, 08 Dec 2026 19:10:49 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id CB35321E6A04; Tue, 08 Dec 2026 19:11:02 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>,  <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>,  <imammedo@redhat.com>,  <anisinha@redhat.com>,
 <pbonzini@redhat.com>,  <jonathan.cameron@oss.qualcomm.com>,
 <michael.roth@amd.com>,  <eblake@redhat.com>,  <farosas@suse.de>,
 <lvivier@redhat.com>,  <qemu-arm@nongnu.org>,  <qemu-devel@nongnu.org>,
 <fustini@kernel.org>,  <jic23@kernel.org>
Subject: Re: [PATCH v2 29/29] qapi: Add MPAM cache introspection schema and
 stub
In-Reply-To: <20261208035813.3983305-30-ruanjinjie@huawei.com> (Jinjie Ruan's
 message of "Tue, 8 Dec 2026 11:58:13 +0800")
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-30-ruanjinjie@huawei.com>
Date: Tue, 08 Dec 2026 19:11:02 +0100
Message-ID: <87wlpjr6bt.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Jinjie Ruan <ruanjinjie@huawei.com> writes:

> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>
> Add the query-mpam-cache QMP command: the MpamBm bitmap type, the
> per-RIS MpamRegs register state and the MpamCacheInfo summary of a
> cache MSC.  The stub keeps non-system targets linking; the
> implementation walks the QOM tree for the board-created cache MSCs.
>
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
> v2:
> - Drop the dedicated section heading and include the schema after
>   misc-arm.json and misc-i386.json, so the definitions stay in the
>   Miscellanea section.
> - Drop the blank line between @Name: and the introduction, and move the
>   MpamBm member detail from the introduction to @words.
> - Use uint32 for the bitmap words and register fields, uint64 for
>   MPAMF_IDR and MPAMF_ESR.
> - Bump Since: to 11.2.
> - Drop the stray "#lazy" comment and the redundant Returns: text, and
>   remove the optional @level filter.
> - Put the QMP stub in stubs/ so non-ARM targets link.
> - Restore Jonathan Cameron as the author, as in v1: the QMP
>   schema and implementation are derived from his RFC.

[...]

> diff --git a/qapi/meson.build b/qapi/meson.build
> index 7477953492..57508217ff 100644
> --- a/qapi/meson.build
> +++ b/qapi/meson.build
> @@ -42,6 +42,7 @@ qapi_all_modules = [
>    'machine-s390x',
>    'migration',
>    'misc',
> +  'mpam',
>    'net',
>    'pragma',
>    'qom',
> diff --git a/qapi/mpam.json b/qapi/mpam.json
> new file mode 100644
> index 0000000000..ac9b68a940
> --- /dev/null
> +++ b/qapi/mpam.json
> @@ -0,0 +1,107 @@
> +# -*- Mode: Python -*-
> +# vim: filetype=python
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +##
> +# @MpamBm:
> +#     A bitmap control value, as used by MPAM cache-portion (CPBM) and
> +#     memory-bandwidth-portion (MBW_PBM) controls.
> +#
> +# @words: The bitmap, one 32-bit word per element, least significant
> +#     first.
> +#
> +# Since: 11.2
> +##
> +{ 'struct': 'MpamBm',
> +  'data' : { 'words' : [ 'uint32' ]
> +           }
> +}
> +
> +##
> +# @MpamRegs:
> +#     Per RIS register state of an emulated MPAM Memory System
> +#     Component.
> +#
> +# @idr: MPAMF_IDR, the MPAM features identification register
> +#
> +# @iidr: MPAMF_IIDR, the MPAM implementer identification register
> +#
> +# @aidr: MPAMF_AIDR, the MPAM architecture identification register
> +#
> +# @cpor-idr: MPAMF_CPOR_IDR, cache-portion feature register
> +#
> +# @ccap-idr: MPAMF_CCAP_IDR, cache-capacity feature register
> +#
> +# @mbw-idr: MPAMF_MBW_IDR, memory-bandwidth feature register
> +#
> +# @pri-idr: MPAMF_PRI_IDR, priority feature register
> +#
> +# @partid-nrw-idr: MPAMF_PARTID_NRW_IDR, PARTID narrowing register
> +#
> +# @msmon-idr: MPAMF_MSMON_IDR, monitor feature register
> +#
> +# @csumon-idr: MPAMF_CSUMON_IDR, cache-usage monitor register
> +#
> +# @mbwumon-idr: MPAMF_MBWUMON_IDR, memory-bandwidth monitor register
> +#
> +# @ecr: MPAMF_ECR, the error control register
> +#
> +# @esr: MPAMF_ESR, the error status register
> +#
> +# @cfg-part-sel: MPAMCFG_PART_SEL, the partition-selection register
> +#
> +# @cfg-cpbm: The configured cache-portion bitmaps, one per
> +#     internal PARTID
> +#
> +# Since: 11.2

12.0 now.  Same elsewhere, not noting it again.

> +##
> +{ 'struct' : 'MpamRegs',
> +  'data' : { 'idr' : 'uint64',
> +             'iidr' : 'uint32',
> +             'aidr' : 'uint32',
> +             'cpor-idr': 'uint32',
> +             'ccap-idr': 'uint32',
> +             'mbw-idr': 'uint32',
> +             'pri-idr': 'uint32',
> +             'partid-nrw-idr': 'uint32',
> +             'msmon-idr': 'uint32',
> +             'csumon-idr': 'uint32',
> +             'mbwumon-idr': 'uint32',
> +             'ecr': 'uint32',
> +             'esr': 'uint64',
> +             'cfg-part-sel': 'uint32',
> +             'cfg-cpbm': ['MpamBm']
> +          }
> +}
> +
> +##
> +# @MpamCacheInfo:
> +#     Information about an MPAM cache Memory System Component.
> +#
> +# @cpu: First CPU of the set associated with the cache
> +#
> +# @level: Level of cache
> +#
> +# @type: Type of cache
> +#
> +# @regs: The per RIS register state
> +#
> +# Since: 11.2
> +##
> +{ 'struct': 'MpamCacheInfo',
> +  'data' : { 'cpu' : 'uint16',
> +             'level' : 'uint8',
> +             'type' : 'uint8',
> +             'regs' : ['MpamRegs']
> +           }
> +}
> +
> +##
> +# @query-mpam-cache:
> +#     Get a list of MpamCacheInfo for all cache-related MSCs

Most query- commands have a description starting with 'Return'.  Perhaps

   #     Return MpamCacheInfo for all cache-related MSCs

> +#
> +# Since: 11.2
> +##
> +{ 'command': 'query-mpam-cache',
> +  'returns' : ['MpamCacheInfo'],
> +  'allow-preconfig': true }
> diff --git a/qapi/qapi-schema.json b/qapi/qapi-schema.json
> index b93dd68d94..9acc13640e 100644
> --- a/qapi/qapi-schema.json
> +++ b/qapi/qapi-schema.json
> @@ -66,6 +66,7 @@
>  { 'include': 'misc.json' }
>  { 'include': 'misc-arm.json' }
>  { 'include': 'misc-i386.json' }
> +{ 'include': 'mpam.json' }

Isn't MPAM an ARM thing?  If yes, should it be rendered after
misc-arm.json?

>  { 'include': 'audio.json' }
>  { 'include': 'acpi.json' }
>  { 'include': 'acpi-hest.json' }

[...]

