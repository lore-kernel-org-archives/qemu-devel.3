Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D48606A687
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 01:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=haLuN3pj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb6xO-0006et-Rg; Tue, 08 Dec 2026 20:58:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xb6xM-0006eD-T6; Tue, 08 Dec 2026 20:58:56 -0500
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xb6xJ-0004YT-2Z; Tue, 08 Dec 2026 20:58:56 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=8Ihb3ed7JgHbtq5qrCwNHnlrsu0jgKu8UOxJdgZ6Qdg=;
 b=haLuN3pjFWtz35ArcaeiH4rH25I5SXDzfVAdXcCtiSLNKc9cdVFQfp7wabarDagI2lSugqDEm
 HnUoZCJD7SqoUnzeVipqEmpEbnS5p0vRUm7VMKAtId/visJJF4jJaKab4GC2femfdTIC0bEpBt1
 NPEEPZEeX2VhSi5FMpwYD6s=
Received: from mail.maildlp.com (unknown [172.19.162.197])
 by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jkf966hM3z1prk3;
 Wed,  9 Dec 2026 09:57:14 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id EC6B140579;
 Wed,  9 Dec 2026 09:58:42 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 09:58:42 +0800
Message-ID: <0be653d0-67f9-4b6f-b4f8-9cf57e2d72f9@huawei.com>
Date: Wed, 9 Dec 2026 09:58:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 29/29] qapi: Add MPAM cache introspection schema and
 stub
To: Markus Armbruster <armbru@pond.sub.org>
CC: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <jonathan.cameron@oss.qualcomm.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>, <jic23@kernel.org>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-30-ruanjinjie@huawei.com>
 <87wlpjr6bt.fsf@pond.sub.org>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <87wlpjr6bt.fsf@pond.sub.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.219;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout04.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Markus,

在 2026/12/9 2:11, Markus Armbruster 写道:
> Jinjie Ruan <ruanjinjie@huawei.com> writes:
> 
>> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>>
>> Add the query-mpam-cache QMP command: the MpamBm bitmap type, the
>> per-RIS MpamRegs register state and the MpamCacheInfo summary of a
>> cache MSC.  The stub keeps non-system targets linking; the
>> implementation walks the QOM tree for the board-created cache MSCs.
>>
>> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
>> ---
>> v2:
>> - Drop the dedicated section heading and include the schema after
>>   misc-arm.json and misc-i386.json, so the definitions stay in the
>>   Miscellanea section.
>> - Drop the blank line between @Name: and the introduction, and move the
>>   MpamBm member detail from the introduction to @words.
>> - Use uint32 for the bitmap words and register fields, uint64 for
>>   MPAMF_IDR and MPAMF_ESR.
>> - Bump Since: to 11.2.
>> - Drop the stray "#lazy" comment and the redundant Returns: text, and
>>   remove the optional @level filter.
>> - Put the QMP stub in stubs/ so non-ARM targets link.
>> - Restore Jonathan Cameron as the author, as in v1: the QMP
>>   schema and implementation are derived from his RFC.
> 
> [...]
> 
>> diff --git a/qapi/meson.build b/qapi/meson.build
>> index 7477953492..57508217ff 100644
>> --- a/qapi/meson.build
>> +++ b/qapi/meson.build
>> @@ -42,6 +42,7 @@ qapi_all_modules = [
>>    'machine-s390x',
>>    'migration',
>>    'misc',
>> +  'mpam',
>>    'net',
>>    'pragma',
>>    'qom',
>> diff --git a/qapi/mpam.json b/qapi/mpam.json
>> new file mode 100644
>> index 0000000000..ac9b68a940
>> --- /dev/null
>> +++ b/qapi/mpam.json
>> @@ -0,0 +1,107 @@
>> +# -*- Mode: Python -*-
>> +# vim: filetype=python
>> +# SPDX-License-Identifier: GPL-2.0-or-later
>> +
>> +##
>> +# @MpamBm:
>> +#     A bitmap control value, as used by MPAM cache-portion (CPBM) and
>> +#     memory-bandwidth-portion (MBW_PBM) controls.
>> +#
>> +# @words: The bitmap, one 32-bit word per element, least significant
>> +#     first.
>> +#
>> +# Since: 11.2
>> +##
>> +{ 'struct': 'MpamBm',
>> +  'data' : { 'words' : [ 'uint32' ]
>> +           }
>> +}
>> +
>> +##
>> +# @MpamRegs:
>> +#     Per RIS register state of an emulated MPAM Memory System
>> +#     Component.
>> +#
>> +# @idr: MPAMF_IDR, the MPAM features identification register
>> +#
>> +# @iidr: MPAMF_IIDR, the MPAM implementer identification register
>> +#
>> +# @aidr: MPAMF_AIDR, the MPAM architecture identification register
>> +#
>> +# @cpor-idr: MPAMF_CPOR_IDR, cache-portion feature register
>> +#
>> +# @ccap-idr: MPAMF_CCAP_IDR, cache-capacity feature register
>> +#
>> +# @mbw-idr: MPAMF_MBW_IDR, memory-bandwidth feature register
>> +#
>> +# @pri-idr: MPAMF_PRI_IDR, priority feature register
>> +#
>> +# @partid-nrw-idr: MPAMF_PARTID_NRW_IDR, PARTID narrowing register
>> +#
>> +# @msmon-idr: MPAMF_MSMON_IDR, monitor feature register
>> +#
>> +# @csumon-idr: MPAMF_CSUMON_IDR, cache-usage monitor register
>> +#
>> +# @mbwumon-idr: MPAMF_MBWUMON_IDR, memory-bandwidth monitor register
>> +#
>> +# @ecr: MPAMF_ECR, the error control register
>> +#
>> +# @esr: MPAMF_ESR, the error status register
>> +#
>> +# @cfg-part-sel: MPAMCFG_PART_SEL, the partition-selection register
>> +#
>> +# @cfg-cpbm: The configured cache-portion bitmaps, one per
>> +#     internal PARTID
>> +#
>> +# Since: 11.2
> 
> 12.0 now.  Same elsewhere, not noting it again.

OK.

> 
>> +##
>> +{ 'struct' : 'MpamRegs',
>> +  'data' : { 'idr' : 'uint64',
>> +             'iidr' : 'uint32',
>> +             'aidr' : 'uint32',
>> +             'cpor-idr': 'uint32',
>> +             'ccap-idr': 'uint32',
>> +             'mbw-idr': 'uint32',
>> +             'pri-idr': 'uint32',
>> +             'partid-nrw-idr': 'uint32',
>> +             'msmon-idr': 'uint32',
>> +             'csumon-idr': 'uint32',
>> +             'mbwumon-idr': 'uint32',
>> +             'ecr': 'uint32',
>> +             'esr': 'uint64',
>> +             'cfg-part-sel': 'uint32',
>> +             'cfg-cpbm': ['MpamBm']
>> +          }
>> +}
>> +
>> +##
>> +# @MpamCacheInfo:
>> +#     Information about an MPAM cache Memory System Component.
>> +#
>> +# @cpu: First CPU of the set associated with the cache
>> +#
>> +# @level: Level of cache
>> +#
>> +# @type: Type of cache
>> +#
>> +# @regs: The per RIS register state
>> +#
>> +# Since: 11.2
>> +##
>> +{ 'struct': 'MpamCacheInfo',
>> +  'data' : { 'cpu' : 'uint16',
>> +             'level' : 'uint8',
>> +             'type' : 'uint8',
>> +             'regs' : ['MpamRegs']
>> +           }
>> +}
>> +
>> +##
>> +# @query-mpam-cache:
>> +#     Get a list of MpamCacheInfo for all cache-related MSCs
> 
> Most query- commands have a description starting with 'Return'.  Perhaps

Ok.

> 
>    #     Return MpamCacheInfo for all cache-related MSCs
> 
>> +#
>> +# Since: 11.2
>> +##
>> +{ 'command': 'query-mpam-cache',
>> +  'returns' : ['MpamCacheInfo'],
>> +  'allow-preconfig': true }
>> diff --git a/qapi/qapi-schema.json b/qapi/qapi-schema.json
>> index b93dd68d94..9acc13640e 100644
>> --- a/qapi/qapi-schema.json
>> +++ b/qapi/qapi-schema.json
>> @@ -66,6 +66,7 @@
>>  { 'include': 'misc.json' }
>>  { 'include': 'misc-arm.json' }
>>  { 'include': 'misc-i386.json' }
>> +{ 'include': 'mpam.json' }
> 
> Isn't MPAM an ARM thing?  If yes, should it be rendered after
> misc-arm.json?

Yes, fine to do so.

> 
>>  { 'include': 'audio.json' }
>>  { 'include': 'acpi.json' }
>>  { 'include': 'acpi-hest.json' }
> 
> [...]


