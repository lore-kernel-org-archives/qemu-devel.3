Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939F7606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=QtkKH8eO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd5hK-0004LS-VJ; Mon, 14 Dec 2026 08:02:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xd5gQ-00043R-6H; Mon, 14 Dec 2026 08:01:53 -0500
Received: from canpmsgout03.his.huawei.com ([113.46.200.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xd5gJ-00050M-Qw; Mon, 14 Dec 2026 08:01:36 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=k2p2ehoFGsN2QPkTv+IBCiegLeOZleJN5x1XcuDr+uI=;
 b=QtkKH8eO4WNlgWtKOiImxrs4/5AHMfrjJ5Yn4Lv+LdXtMhILEHLTEL+ujmTsD7hNrQSFTNnXb
 7Tty0gS9FxTVhjAcXhJNWm1YlllHYW5TY5KyHLk5JWL3lAW6Y1yDsgEcW+jQEIjwVRp/59wHyCF
 wVJK3gYzh2US2df4aUGB0xg=
Received: from mail.maildlp.com (unknown [172.19.162.140])
 by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jp0d16yF9zpTLV;
 Mon, 14 Dec 2026 20:59:33 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 6CE4C202E6;
 Mon, 14 Dec 2026 21:01:10 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 21:01:09 +0800
Message-ID: <c1895697-1985-4ca6-b9a9-65023b14514a@huawei.com>
Date: Mon, 14 Dec 2026 21:01:08 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/29] hw/acpi: Build PPTT rev 3 with cache IDs for
 MPAM cross-references
To: Drew Fustini <fustini@kernel.org>
CC: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <jonathan.cameron@oss.qualcomm.com>,
 <armbru@redhat.com>, <michael.roth@amd.com>, <eblake@redhat.com>,
 <farosas@suse.de>, <lvivier@redhat.com>, <qemu-arm@nongnu.org>,
 <qemu-devel@nongnu.org>, <jic23@kernel.org>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-6-ruanjinjie@huawei.com> <ax-qZpLZIm62GUNL@thelio>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <ax-qZpLZIm62GUNL@thelio>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.218;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout03.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Drew,

在 2026/12/14 16:35, Drew Fustini 写道:
> On Tue, Dec 08, 2026 at 11:57:49AM +0800, Jinjie Ruan wrote:
>> The MPAM ACPI table points at cache MSCs via a cache_reference that
>> is resolved against a PPTT cache node carrying a Cache ID (only
>> present in PPTT revision 3, with the Cache ID valid flag).  Without
>> it, cache MSCs cannot be associated with caches and are rejected.
>>
>> Bump the PPTT to revision 3 and give every cache node an ID. The
>> encoding is implementation defined, build a 32-bit ID as below:
>>
>>   bits 31:24  cache type
>>   bits 23:16  cache level
>>   bits 15:0   index of the first CPU in the cache's topology container
> 
> I noticed while working on the RISC-V RQSC series [1] these cache IDs
> result in odd looking resctrl schemata. Linux uses the cache ID as the
> resctrl domain ID so a machine with two L2 caches and one L3 shows:
>     
>   L2:33685504=fff;33685508=fff
>   L3:33751040=ffff
> 
> This is not a big problem, but I am wondering if we could do something
> more user friendly. Maybe it would be better to 
>   
>   bits 31:4  index of the first CPU in the cache's topology container
>   bits 3:1   cache level
>   bit 0      set for an instruction cache
> 
> The macro would then be:
> 
> #define PPTT_CACHE_ID(type, level, cpu)                          \
>     (((uint32_t)(cpu) << 4) | ((uint32_t)(level) << 1) |         \
>      ((type) == INSTRUCTION_CACHE))
> 
> The schemata for my example would become:
> 
>   L2:4=fff;68=fff
>   L3:6=ffff

I'm fine with both of the two encodings. What suggestions does everyone
have?

Thanks,
Jinjie

> 
> Thanks,
> Drew
>   
> [1] https://lore.kernel.org/qemu-devel/20261129-riscv-rqsc-v3-0-dc15db6e9915@kernel.org/


